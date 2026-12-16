import 'package:get/get.dart';
import 'package:vlts_swc/core/network/api_client.dart';
import 'package:vlts_swc/features/home/modules/attendance_screen.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository_impl.dart';
import 'package:vlts_swc/features/home/tabs/complaints_tab.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/features/splash/viewModels/splash_view_model.dart';
import 'package:vlts_swc/features/splash/views/splash_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/home/modules/ulb_wise_report_screen.dart';
import '../../features/home/modules/ulb_progress_report_screen.dart';
import '../../features/auth/views/citizen_otp_view.dart';
import '../../features/auth/views/login_view.dart';
import '../../features/overview/view/overview_screen.dart';
import '../../features/auth/views/signup_screen.dart';

part 'app_routes.dart';

class AppPages {
  static const initial = Routes.splash;

  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SplashViewModel>(
              () => SplashViewModel(),
        );
      }),
    ),
    GetPage(
      name: Routes.overview,
      page: () => const OverviewScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.citizenOtp,
      page: () => const CitizenOtpView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.signUp,
      page: () => const SignUpScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.ulb_progress_Report,
      page: () => const UlbProgressReportScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ulb_wise_Report,
      page: () => const UlbWiseReportScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.complaints,
      page: () => const ComplaintsTab(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.attendance,
      page: () => const AttendanceScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
