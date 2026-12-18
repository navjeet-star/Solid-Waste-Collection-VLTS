import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import '../repositories/home_repository.dart';
import '../repositoriesImpl/home_repository_impl.dart';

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
  final RxList<UlbMasterModel> ulbMasterList = <UlbMasterModel>[].obs;

  /// Derives ULB progress items from `type_id = 5` dashboard_modules in [dashboardDataList].
  List<UlbDetailsModel> get ulbList => dashboardDataList
      .where(
        (section) =>
            section.typeId?.toInt() == CommonConstants.ulbPerformanceTypeId,
      )
      .expand((section) => section.items ?? const <Items>[])
      .map((item) => UlbDetailsModel.fromJson(item.toJson()))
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
}

/// Backwards compatibility alias
typedef HomeController = HomeViewModel;
