import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository.dart';
import 'package:vlts_swc/features/home/repositoriesImpl/ulb_details_repository_impl.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';

/// MVVM ViewModel for fetching and managing ULB-wise details.
class UlbDetailsViewModel extends BaseViewModel {
  final UlbDetailsRepository repository;

  UlbDetailsViewModel({UlbDetailsRepository? repository})
      : repository = repository ??
            (Get.isRegistered<UlbDetailsRepository>()
                ? Get.find<UlbDetailsRepository>()
                : UlbDetailsRepositoryImpl());

  final RxList<UlbDetailsModel> ulbDetailsList = <UlbDetailsModel>[].obs;
  RxList<UlbDetailsModel> get ulbWiseReportList => ulbDetailsList;
  final RxList<UlbDetailsModel> attendanceStatusList = <UlbDetailsModel>[].obs;
  final RxList<UlbDetailsModel> ulbProgressSummaryList = <UlbDetailsModel>[].obs;
  RxList<UlbDetailsModel> get ulbProgressReportList => ulbProgressSummaryList;
  final RxList<UlbDetailsModel> allUlbProgressList = <UlbDetailsModel>[].obs;
  final RxList<UlbMasterModel> ulbMasterList = <UlbMasterModel>[].obs;
  final RxBool isEmpty = false.obs;

  /// Fetches ULB-wise details for the logged-in user and optional [ulbId].
  Future<void> fetchUlbWiseDetails({
    String? ulbId,
  }) async {
    try {
      setLoading();
      isEmpty.value = false;


      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: profile?.loginId ?? '',
      );
      final requestBody = <String, dynamic>{
        'LoginID': encryptedLoginId,
        if (ulbId != null && ulbId.isNotEmpty)
          'ULBID': encryptionHelper.aesEncryption(plainText: ulbId),
      };

      final result = await repository.getUlbWiseDetails(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (response) {
          final items = response.data ?? <UlbDetailsModel>[];
          ulbDetailsList.assignAll(items);
          isEmpty.value = items.isEmpty;
          setSuccess();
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

  /// Fetches the ULB Master list (grouped by ULBType) from ULBNameList API.
  Future<void> fetchUlbNameList() async {
    try {
      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: profile?.loginId ?? '',
      );
      final requestBody = {
        'LoginID': encryptedLoginId,
      };

      Log.d(
        'UlbDetailsViewModel',
        'UlbModel fetched successfully: $requestBody items',
      );

      final result = await repository.getUlbNameList(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {},
        (response) {
          final list = response.data ?? <UlbMasterModel>[];
          if (list.isNotEmpty) {
            ulbMasterList.assignAll(list);
          }
        },
      );
    } catch (e) {
      showToast(e.toString());
    }
  }

  /// Fetches the attendance status list using the GetAttendanceStatus API.
  Future<void> fetchAttendanceStatus({
    String? ulbId,
    DateTime? date,
  }) async {
    try {
      setLoading();

      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: profile?.loginId ?? '',
      );
      final encryptedUlbID = encryptionHelper.aesEncryption(
        plainText: ulbId ?? '',
      );

      final String encryptedDate;
      if (date != null) {
        final formattedDate = DateTimeUtils.formatApiDate(date);
        encryptedDate = encryptionHelper.aesEncryption(plainText: formattedDate);
      } else {
        encryptedDate = '';
      }

      final requestBody = {
        'LoginID': encryptedLoginId,
        'ULBID': encryptedUlbID,
        'AttendanceDate': encryptedDate,
      };

      final result = await repository.getAttendanceStatus(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (response) {
          setSuccess();
          final items = response.data ?? <UlbDetailsModel>[];
          attendanceStatusList.assignAll(items);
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

  /// Fetches ULB-wise progress summary using the GetULBWiseProgressSummary API.
  Future<void> fetchUlbWiseProgressSummary({
    String? ulbId,
    DateTime? date,
  }) async {
    try {
      setLoading();

      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: profile?.loginId ?? '',
      );
      final requestBody = <String, dynamic>{
        'LoginID': encryptedLoginId,
        if (ulbId != null && ulbId.isNotEmpty)
          'ULBID': encryptionHelper.aesEncryption(plainText: ulbId),
        if (date != null)
          'AttendanceDate': encryptionHelper.aesEncryption(
            plainText: DateTimeUtils.formatApiDate(date),
          ),
      };

      final result = await repository.getUlbWiseProgressSummary(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          ulbProgressSummaryList.clear();
          setError(failure.message);
        },
        (response) {
          setSuccess();
          final items = response.data ?? <UlbDetailsModel>[];
          ulbProgressSummaryList.assignAll(items);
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

  /// Fetches all ULB performance records using the GetAllULBProgressList API.
  Future<void> fetchAllUlbProgressList({String? ulbId}) async {
    try {
      setLoading();

      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();
      final encryptedLoginId = encryptionHelper.aesEncryption(
        plainText: profile?.loginId ?? '',
      );

      final requestBody = <String, dynamic>{
        'LoginID': encryptedLoginId,
        if (ulbId != null && ulbId.isNotEmpty)
          'ULBID': encryptionHelper.aesEncryption(plainText: ulbId),
      };

      final result = await repository.getAllUlbProgressList(
        requestBody: requestBody,
      );

      result.fold(
        (failure) {
          allUlbProgressList.clear();
          setError(failure.message);
        },
        (response) {
          setSuccess();
          final items = response.data ?? <UlbDetailsModel>[];
          allUlbProgressList.assignAll(items);
        },
      );
    } catch (e) {
      allUlbProgressList.clear();
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }
}
