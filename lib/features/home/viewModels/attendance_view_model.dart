import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';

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


  void updateActiveEmployeeStatus(String employeeId, String newStatus) {
    final targetList =
        activeTabIndex.value == 0 ? wardEmployees : parkingEmployees;
    final index = targetList.indexWhere((e) => e.employeeId == employeeId);
    if (index == -1) return;
    targetList[index] = targetList[index].copyWith(attendanceStatus: newStatus);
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
          parkingList.assignAll([
            Items(id: '', name: ''),
            ...list,
          ]);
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
}
