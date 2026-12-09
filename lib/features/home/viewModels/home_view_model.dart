import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/models/AttendanceStatusModel.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import 'package:vlts_swc/models/UlbModel.dart';
import '../repositories/home_repository.dart';
import '../repositories/HomeRepositoryImpl.dart';

/// MVVM ViewModel for the Home screen.
/// Manages ULB progress data, metrics, loading states, and error handling.
class HomeViewModel extends BaseViewModel {
  final HomeRepository repository;

  HomeViewModel({HomeRepository? repository})
    : repository =
          repository ??
          (Get.isRegistered<HomeRepository>()
              ? Get.find<HomeRepository>()
              : HomeRepositoryImpl());

  // Reactive UI States
  final RxList<DashboardModel> dashboardDataList = <DashboardModel>[].obs;
  final RxList<AttendanceStatusList> attendanceStatusList = <AttendanceStatusList>[].obs;
  final RxList<UlbMasterModel> ulbMasterList = <UlbMasterModel>[].obs;

  /// Derives ULB progress items from `type_id = 5` sections in [dashboardDataList].
  List<UlbProgressData> get ulbList => dashboardDataList
      .where(
        (section) =>
            section.typeId?.toInt() == CommonConstants.ulbPerformanceTypeId,
      )
      .expand((section) => section.items ?? const <Items>[])
      .where((item) => item.details != null && item.details!.isNotEmpty)
      .map((item) => UlbProgressData.fromJson(item.details!))
      .toList();

  /// Fetches the ULB wise progress list using stored user credentials
  Future<void> fetchDashboardData() async {
    try {
      setLoading();

      final profile = await SharedPrefsService.getProfile();

      // Fallback defaults matching backend super-admin credentials if prefs empty

      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: profile?.loginId ?? '',
      );

      final requestBody = {
        "LoginID": encryptedLoginId,
      };

      final result = await repository.getDashboardData(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (response) {
          setSuccess();
          dashboardDataList.assignAll(response.data ?? <DashboardModel>[]);
        },
      );
    } catch (e) {
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }

  /// Fetches the attendance status list using the GetAttendanceStatus API
  /// Accepts [loginId], [ulbId], and [date] (or formatted [attendanceDate])
  Future<void> fetchAttendanceStatus({
    String? ulbId,
    DateTime? date,
  }) async {
    try {
      setLoading();

      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(plainText:  profile?.loginId??'',);
      final encryptedUlbID = encryptionHelper.aesEncryption(plainText: ulbId?? '');

      // Encrypt AttendanceDate in yyyy/MM/dd format if date is provided; otherwise pass empty string
      final String encryptedDate;
      if (date != null) {
        final formattedDate = DateTimeUtils.formatApiDate(date);
        encryptedDate = encryptionHelper.aesEncryption(plainText: formattedDate);
      } else {
        encryptedDate = '';
      }

      final requestBody = {
       "LoginID": encryptedLoginId,
        "ULBID": encryptedUlbID,
        "AttendanceDate": encryptedDate,
      };
      final result = await repository.getAttendanceStatus(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
          attendanceStatusList.assignAll(AttendanceStatusList.sampleList);
        },
        (response) {
          setSuccess();
          final items = response.data ?? <AttendanceStatusList>[];
          attendanceStatusList.assignAll(items);
        },
      );
    } catch (e) {
      setError(e.toString());
      attendanceStatusList.assignAll(AttendanceStatusList.sampleList);
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }

  /// Fetches the ULB Master list (grouped by ULBType) from ULBNameList API
  Future<void> fetchUlbNameList() async {
    try {

      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(plainText:  profile?.loginId??'',);
      final requestBody = {
        "LoginID": encryptedLoginId,
      };

      Log.d("HomeViewModel", "UlbModel fetched successfully: ${requestBody} items",);

      final result = await repository.getUlbNameList(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          },
        (response) {
          final list = response.data ?? <UlbMasterModel>[];
          if (list.isNotEmpty) {
            ulbMasterList.assignAll(list);
          } else if (ulbMasterList.isEmpty) {
           ulbMasterList.assignAll(UlbMasterModel.sampleList);
          }
        },
      );
    } catch (e) {
      if (ulbMasterList.isEmpty) {
        ulbMasterList.assignAll(UlbMasterModel.sampleList);
      }
    }
  }
}

/// Backwards compatibility alias
typedef HomeController = HomeViewModel;
