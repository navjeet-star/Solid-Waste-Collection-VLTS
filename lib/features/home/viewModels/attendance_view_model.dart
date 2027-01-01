import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/models/attendance_submission_item_req.dart';

import '../../../models/EmployeDetails.dart';
import '../../../models/Items.dart';
import '../../../models/MarkAttendanceModel.dart';
import '../repositories/attendance_repository.dart';
import '../repositoriesImpl/attendance_repository_impl.dart';

/// MVVM ViewModel for fetching attendance wards, parkings, and employee lists.
class AttendanceViewModel extends BaseViewModel {
  final AttendanceRepository repository;

  AttendanceViewModel({AttendanceRepository? repository})
      : repository = repository ??
            (Get.isRegistered<AttendanceRepository>()
                ? Get.find<AttendanceRepository>()
                : AttendanceRepositoryImpl());

  final RxList<Items> wardList = <Items>[].obs;
  final RxList<Items> parkingList = <Items>[].obs;
  final Rxn<MarkAttendanceModel> markAttendanceModel = Rxn<MarkAttendanceModel>();
  final RxList<MarkAttendanceModel> markAttendanceList = <MarkAttendanceModel>[].obs;
  final RxBool isEmpty = false.obs;

  final RxInt activeTabIndex = 0.obs;
  final RxString selectedWardId = ''.obs;
  final RxString selectedParkingId = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString attendanceWindow = ''.obs;

  final RxList<EmployeDetails> wardEmployees = <EmployeDetails>[].obs;
  final RxList<EmployeDetails> parkingEmployees = <EmployeDetails>[].obs;
  final RxList<EmployeDetails> summaryReportList = <EmployeDetails>[].obs;
  final RxList<EmployeDetails> attendanceReportList = <EmployeDetails>[].obs;
  final Rx<DateTime> startDate = DateTime.now().obs;
  final RxBool isSubmitting = false.obs;

  void updateStartDate(DateTime date) {
    startDate.value = date;
  }

  bool get isCurrentListFinal =>
      (activeTabIndex.value == 0 ? wardEmployees : parkingEmployees)
          .any((e) => e.isFinal == true);

  bool get hasParking =>
      parkingList.any((e) => (e.id ?? '').toString().trim().isNotEmpty);

  final Rx<DateTime> currentTime = DateTime.now().obs;
  final Rx<AttendanceWindowStatus> windowState = AttendanceWindowStatus.withinWindow.obs;
  Timer? _clockTimer;

  @override
  void onInit() {
    super.onInit();
    _syncWindowState(currentTime.value);
    _clockTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      final now = DateTime.now();
      currentTime.value = now;
      _syncWindowState(now);
    });
  }

  void _syncWindowState(DateTime now) {
    final next = DateTimeUtils.getAttendanceWindowStatus(
      now: now,
      attendanceTimes: markAttendanceModel.value?.attendanceTimes,
    );
    if (windowState.value != next) {
      windowState.value = next;
    }
  }

  @override
  void onClose() {
    _clockTimer?.cancel();
    super.onClose();
  }

  /// Fetches supervisor ward list from `GetSupervisorWardList` API.
  /// Falls back to [Items.defaultWards] on error or missing login.
  Future<void> fetchWardList() async {
    try {
      final profile = await SharedPrefsService.getProfile();
      final loginId = profile?.loginId ?? '';
      if (loginId.isEmpty) {
        wardList.assignAll(Items.defaultWards);
        return;
      }

      final encryptionHelper = AESENCRYPTION();
      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: loginId,
      );
      final requestBody = {
        'LoginID': encryptedLoginId,
      };

      final result = await repository.getWardList(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          showToast(failure.message);
          wardList.assignAll(Items.defaultWards);
        },
        (response) {
          final list = response.data ?? <Items>[];
          wardList.assignAll([
            Items(id: '', name: ''),
            ...list,
          ]);
        },
      );
    } catch (e) {
      showToast(e.toString());
      wardList.assignAll(Items.defaultWards);
    }
  }

  /// Fetches supervisor parking list from `GetSupervisorParkingList` API.
  /// Falls back to [Items.defaultParkings] on error or missing login.
  Future<void> fetchParkingList() async {
    try {
      final profile = await SharedPrefsService.getProfile();
      final loginId = profile?.loginId ?? '';
      if (loginId.isEmpty) {
        parkingList.assignAll(Items.defaultParkings);
        return;
      }

      final encryptionHelper = AESENCRYPTION();
      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: loginId,
      );
      final requestBody = {
        'LoginID': encryptedLoginId,
      };

      final result = await repository.getParkingList(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          showToast(failure.message);
          parkingList.assignAll(Items.defaultParkings);
        },
        (response) {
          final list = response.data ?? <Items>[];
          if (list.isEmpty) {
            parkingList.clear();
          } else {
            parkingList.assignAll([
              Items(id: '', name: ''),
              ...list,
            ]);
          }
        },
      );
    } catch (e) {
      showToast(e.toString());
      parkingList.assignAll(Items.defaultParkings);
    }
  }

  void _assignFallbackEmployees() {
    if (activeTabIndex.value == 0) {
      wardEmployees.assignAll(EmployeDetails.defaultWardEmployees);
    } else {
      parkingEmployees.assignAll(EmployeDetails.defaultParkingEmployees);
    }
  }

  /// Fetches employees from `GetAttendanceEmployeeList` API.
  Future<void> fetchAttendanceEmployeeList({
    String? wardId,
    String? parkingId,
  }) async {
    try {
      final profile = await SharedPrefsService.getProfile();
      final loginId = profile?.loginId ?? '';
      if (loginId.isEmpty) {
        _assignFallbackEmployees();
        return;
      }

      setLoading();
      final encryptionHelper = AESENCRYPTION();
      final requestBody = <String, dynamic>{
        'LoginID': encryptionHelper.aesEncryption(plainText: loginId),
        if (activeTabIndex.value == 0)
          'WardID': encryptionHelper.aesEncryption(
            plainText: wardId?.isNotEmpty == true ? wardId! : '0',
          )
        else
          'ParkingID': encryptionHelper.aesEncryption(
            plainText: parkingId?.isNotEmpty == true ? parkingId! : '0',
          ),
      };

      final result = await repository.getAttendanceEmployeeList(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
          showToast(failure.message);
          _assignFallbackEmployees();
        },
        (response) {
          markAttendanceModel.value = response;
          markAttendanceList.assignAll([response]);
          _syncWindowState(currentTime.value);

          final times = response.attendanceTimes;
          if (times != null && times.isNotEmpty) {
            final start = times.first.startTime ?? '';
            final end = times.first.endTime ?? '';
            if (start.isNotEmpty && end.isNotEmpty) {
              attendanceWindow.value = '$start to $end';
            }
          }

          final list = response.data ?? const <EmployeDetails>[];
          if (activeTabIndex.value == 0) {
            wardEmployees.assignAll(list);
          } else {
            parkingEmployees.assignAll(list);
          }

          setSuccess();
          debugPrint('INFO: AttendanceEmployeeList Response: ${response.toJson()}');
        },
      );
    } catch (e) {
      setError(e.toString());
      showToast(e.toString());
      _assignFallbackEmployees();
    }
  }

  void updateActiveEmployeeStatus(String employeeId, String newStatus) {
    final employees = activeTabIndex.value == 0 ? wardEmployees : parkingEmployees;

    final index = employees.indexWhere(
          (e) => e.employeeId == employeeId,
    );
    if (index == -1) return;

    // Update employee status in the list
    employees[index] = employees[index].copyWith(
      attendanceStatus: newStatus,
    );
  }

  /// Submits the entire active employee list to `SaveAttendance` API
  /// with `IsDraft` and `IsFinal` flags set for every employee.
  Future<void> saveAttendance({
    required bool isDraft,
  }) async {
    final employees = activeTabIndex.value == 0 ? wardEmployees : parkingEmployees;
    if (employees.isEmpty) {
      showToast('Please mark attendance for at least one employee');
      return;
    }

    final attendance = employees.map((e) {
      final id = e.employeeId ?? '';
      return AttendanceSubmissionItemReq(
        employeeId: int.tryParse(id) ?? id,
        status: (e.attendanceStatus ?? '').trim().toUpperCase(),
        isDraft: isDraft,
        isFinal: !isDraft,
      );
    }).toList();

    await _postSaveAttendance(attendance: attendance);
  }

  /// Submits a single employee's updated status and remark when attendance
  /// has already been finally submitted (`IsFinal = true`).
  Future<void> submitFinalEmployeeRemark({
    required String employeeId,
    required String newStatus,
    required String remark,
    String? previousStatus,
  }) async {
    final item = AttendanceSubmissionItemReq(
      employeeId: int.tryParse(employeeId) ?? employeeId,
      status: newStatus,
      remark: remark,
      isDraft: false,
      isFinal: true,
    );

    final saved = await _postSaveAttendance(attendance: [item]);
    if (!saved && previousStatus != null) {
      updateActiveEmployeeStatus(employeeId, previousStatus);
    }
  }

  Future<bool> _postSaveAttendance({
    required List<AttendanceSubmissionItemReq> attendance,
  }) async {
    if (isSubmitting.value || isLoading.value) return false;

    isSubmitting.value = true;
    setLoading();
    var isSuccess = false;

    try {
      final profile = await SharedPrefsService.getProfile();
      final requestBody = <String, dynamic>{
        'LoginID': AESENCRYPTION().aesEncryption(
          plainText: profile?.loginId ?? '',
        ),
        'Date': DateTimeUtils.formatDate(currentTime.value),
        'Attendance': attendance.map((e) => e.toJson()).toList(),
      };

      final result = await repository.saveAttendance(
        requestBody: requestBody,
      );

      await result.fold(
        (failure) {
          setError(failure.message);
          showToast(failure.message);
        },
        (response) async {
          isSuccess = true;
          setSuccess();
          final apiMessage = (response.message ?? '').trim();
          showToast(apiMessage,);

          await fetchAttendanceEmployeeList(
            wardId: activeTabIndex.value == 0 ? selectedWardId.value : null,
            parkingId:
                activeTabIndex.value == 1 ? selectedParkingId.value : null,
          );
        },
      );
    } catch (e) {
      setError(e.toString());
      showToast(e.toString());
    } finally {
      isSubmitting.value = false;
    }

    return isSuccess;
  }

  /// Fetches attendance summary report from `GetAttendanceSummaryReport` API
  /// and stores the returned [EmployeDetails] list in [summaryReportList].
  Future<void> fetchAttendanceSummaryReport({
    DateTime? fromDate,
    DateTime? toDate,
    String? wardId,
    String? parkingId,
  }) async {
    try {
      final profile = await SharedPrefsService.getProfile();
      final loginId = profile?.loginId ?? '';
      if (loginId.isEmpty) {
        summaryReportList.clear();
        return;
      }

      setLoading();
      final encryptionHelper = AESENCRYPTION();
      final requestBody = <String, dynamic>{
        'LoginID': encryptionHelper.aesEncryption(plainText: loginId),
        'FromDate': encryptionHelper.aesEncryption(
          plainText: DateTimeUtils.formatApiDate(fromDate ?? currentTime.value),
        ),
        'ToDate': encryptionHelper.aesEncryption(
          plainText: DateTimeUtils.formatApiDate(toDate ?? currentTime.value),
        ),
        if (activeTabIndex.value == 0)
          'WardID': encryptionHelper.aesEncryption(
            plainText: wardId?.isNotEmpty == true ? wardId! : '0',
          )
        else
          'ParkingID': encryptionHelper.aesEncryption(
            plainText: parkingId?.isNotEmpty == true ? parkingId! : '0',
          ),
      };

      final result = await repository.getAttendanceSummaryReport(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
          showToast(failure.message);
        },
        (response) {
          summaryReportList.assignAll(response.data ?? <EmployeDetails>[]);
          setSuccess();
        },
      );
    } catch (e) {
      setError(e.toString());
      showToast(e.toString());
    }
  }

  /// Fetches attendance report from `GetAttendanceReport` API
  /// and stores the returned [EmployeDetails] list in [attendanceReportList].
  Future<void> fetchAttendanceReport({
    DateTime? fromDate,
    DateTime? toDate,
    String? wardId,
    String? parkingId,
  }) async {
    try {
      final profile = await SharedPrefsService.getProfile();
      final loginId = profile?.loginId ?? '';
      if (loginId.isEmpty) {
        attendanceReportList.clear();
        return;
      }

      setLoading();
      final encryptionHelper = AESENCRYPTION();
      final requestBody = <String, dynamic>{
        'LoginID': encryptionHelper.aesEncryption(plainText: loginId),
        'FromDate': encryptionHelper.aesEncryption(
          plainText: DateTimeUtils.formatApiDate(fromDate ?? currentTime.value),
        ),
        'ToDate': encryptionHelper.aesEncryption(
          plainText: DateTimeUtils.formatApiDate(toDate ?? currentTime.value),
        ),
        if (activeTabIndex.value == 0)
          'WardID': encryptionHelper.aesEncryption(
            plainText: wardId?.isNotEmpty == true ? wardId! : '0',
          )
        else
          'ParkingID': encryptionHelper.aesEncryption(
            plainText: parkingId?.isNotEmpty == true ? parkingId! : '0',
          ),
      };

      final result = await repository.getAttendanceReport(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
          showToast(failure.message);
        },
        (response) {
          attendanceReportList.assignAll(response.data ?? <EmployeDetails>[]);
          setSuccess();
        },
      );
    } catch (e) {
      setError(e.toString());
      showToast(e.toString());
    }
  }
}
