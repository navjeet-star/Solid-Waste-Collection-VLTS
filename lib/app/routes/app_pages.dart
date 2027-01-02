import 'package:get/get.dart';
import 'package:vlts_swc/features/home/modules/attendance/attendance_screen.dart';
import 'package:vlts_swc/features/home/modules/citizen/complaintNagarNigam/complaint_nagar_nigam_screen.dart';
import 'package:vlts_swc/features/home/modules/citizen/vehicleStatus/add_address_screen.dart';
import 'package:vlts_swc/features/home/modules/citizen/vehicleStatus/address_list_screen.dart';
import 'package:vlts_swc/features/home/modules/citizen/vehicleStatus/vehicle_status_list_screen.dart';
import 'package:vlts_swc/features/compaints/view/complaints_tab.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/SummaryReport/summary_report_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/VehicleLoadEntry/vehicle_load_entry.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/VehicleLoadReport/vehicle_load_report_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/markAttendance/mark_attendance_screen.dart';
import 'package:vlts_swc/features/splash/viewModels/splash_view_model.dart';
import 'package:vlts_swc/features/splash/views/splash_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/home/modules/ulb_list_performance_screen.dart';
import '../../features/home/modules/ulbWiseReport/ulb_wise_report_screen.dart';
import '../../features/home/modules/ulbProgressReport/ulb_progress_report_screen.dart';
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
    GetPage(
      name: Routes.ulbListPerformance,
      page: () => const UlbListPerformanceScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.mark_attendance,
      page: () => const MarkAttendanceScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.summaryReport,
      page: () => const SummaryReportScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.attendanceReport,
      page: () => const AttendanceReportScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.vehicleLoadEntry,
      page: () => const VehicleLoadEntry(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.vehicleLoadSummaryReport,
      page: () => const VehicleLoadReportScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.dailyReporting,
      page: () => const DailyReportingScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.addressList,
      page: () => const AddressListScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.addAddress,
      page: () => const AddAddressScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.vehicleStatusList,
      page: () => const VehicleStatusListScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.complaintNagarNigam,
      page: () => const ComplaintNagarNigamScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
