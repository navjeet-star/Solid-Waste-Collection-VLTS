import 'package:get/get.dart';
import 'package:vlts_swc/core/network/api_client.dart';
import 'package:vlts_swc/features/auth/repositories/AuthRepositoryImpl.dart';
import 'package:vlts_swc/features/auth/repositories/auth_repository.dart';
import 'package:vlts_swc/features/home/repositoriesImpl/home_repository_impl.dart';
import 'package:vlts_swc/features/home/repositories/attendance_repository.dart';
import 'package:vlts_swc/features/home/repositories/home_repository.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository.dart';
import 'package:vlts_swc/features/home/repositoriesImpl/attendance_repository_impl.dart';
import 'package:vlts_swc/features/home/repositoriesImpl/ulb_details_repository_impl.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';


class InitialBinding extends Bindings {
  @override
  void dependencies() {

    // Global ApiClient instance
    Get.lazyPut<ApiClient>(() => ApiClient.instance, fenix: true);

    // Global LoginRepository instance
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(apiClient: Get.find<ApiClient>()),
      fenix: true,
    );

    // Global HomeRepository instance
    Get.lazyPut<HomeRepository>(
      () => HomeRepositoryImpl(apiClient: Get.find<ApiClient>()),
      fenix: true,
    );

    // Global UlbDetailsRepository & UlbDetailsViewModel instances
    Get.lazyPut<UlbDetailsRepository>(
      () => UlbDetailsRepositoryImpl(apiClient: Get.find<ApiClient>()),
      fenix: true,
    );

    // Global AttendanceRepository instance
    Get.lazyPut<AttendanceRepository>(
      () => AttendanceRepositoryImpl(apiClient: Get.find<ApiClient>()),
      fenix: true,
    );

  }
}
