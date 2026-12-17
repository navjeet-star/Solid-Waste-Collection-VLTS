import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/home/home_screen.dart';
import 'package:vlts_swc/features/home/repositories/home_repository.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import 'package:vlts_swc/widgets/common_bottom_nav_bar.dart';

class _StubHomeRepository implements HomeRepository {
  @override
  Future<Either<Failure, ApiResponse<List<DashboardModel>>>> getDashboardData({
    required Map<String, dynamic> requestBody,
  }) async =>
      Right(ApiResponse<List<DashboardModel>>(status: 200, data: const []));

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  }) async =>
          Right(ApiResponse<List<UlbDetailsModel>>(status: 200, data: const []));

  @override
  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({
    required Map<String, dynamic> requestBody,
  }) async =>
      Right(ApiResponse<List<UlbMasterModel>>(status: 200, data: const []));
}

class _StubUlbDetailsRepository implements UlbDetailsRepository {
  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAllUlbProgressList({
    required Map<String, dynamic> requestBody,
  }) async =>
          Right(ApiResponse<List<UlbDetailsModel>>(status: 200, data: const []));

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  }) async =>
          Right(ApiResponse<List<UlbDetailsModel>>(status: 200, data: const []));

  @override
  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({
    required Map<String, dynamic> requestBody,
  }) async =>
      Right(ApiResponse<List<UlbMasterModel>>(status: 200, data: const []));

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> getUlbWiseDetails({
    required Map<String, dynamic> requestBody,
  }) async =>
      Right(ApiResponse<List<UlbDetailsModel>>(status: 200, data: const []));

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getUlbWiseProgressSummary({
    required Map<String, dynamic> requestBody,
  }) async =>
          Right(ApiResponse<List<UlbDetailsModel>>(status: 200, data: const []));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedPrefsService.init();
    Get.reset();
    Get.testMode = true;
    Get.put<HomeRepository>(_StubHomeRepository());
    Get.put<UlbDetailsRepository>(_StubUlbDetailsRepository());
    Get.put<UlbDetailsViewModel>(
      UlbDetailsViewModel(repository: Get.find<UlbDetailsRepository>()),
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
    Get.reset();
  });

  testWidgets('Back from non-Home tab switches to Home tab, double-back exits',
      (tester) async {
    var systemPopCalled = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.pop') {
        systemPopCalled = true;
      }
      return null;
    });

    await tester.pumpWidget(
      GetMaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: const HomeScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // Switch to Profile tab (index 3) via bottom nav bar
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<CommonBottomNavBar>(find.byType(CommonBottomNavBar)).currentIndex,
      3,
    );

    // 1. Back press on non-Home tab returns to Home tab (index 0)
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(
      tester.widget<CommonBottomNavBar>(find.byType(CommonBottomNavBar)).currentIndex,
      0,
    );
    expect(systemPopCalled, isFalse);

    // 2. First back press on Home tab shows toast and does not exit
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text('Press back again to exit'), findsOneWidget);
    expect(systemPopCalled, isFalse);

    // 3. Second back press within 2 seconds exits the app
    await tester.pump(const Duration(milliseconds: 500));
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(systemPopCalled, isTrue);

    // Let Get.rawSnackbar 2s timer fire and reverse animation settle cleanly
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });
}
