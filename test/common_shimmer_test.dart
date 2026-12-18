import 'dart:async';

import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/core/theme/dark_theme.dart';
import 'package:vlts_swc/core/theme/light_theme.dart';
import 'package:vlts_swc/features/home/items/attendance_card_item.dart';
import 'package:vlts_swc/features/home/modules/attendance/attendance_screen.dart';
import 'package:vlts_swc/features/home/repositories/home_repository.dart';
import 'package:vlts_swc/features/home/viewModels/home_view_model.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/AttendanceStatusModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import 'package:vlts_swc/models/UlbModel.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class _TestHomeRepository implements HomeRepository {
  Completer<Either<Failure, ApiResponse<List<AttendanceStatusList>>>>?
      pendingAttendance;
  Either<Failure, ApiResponse<List<AttendanceStatusList>>> nextResponse =
      Right(ApiResponse.success(AttendanceStatusList.sampleList));

  @override
  Future<Either<Failure, UlbModel>> getUlbWiseProgressList({
    required Map<String, dynamic> requestBody,
  }) async {
    return Right(UlbModel(ulbWiseProgressList: UlbProgressData.sampleList));
  }

  @override
  Future<Either<Failure, ApiResponse<List<AttendanceStatusList>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  }) async {
    if (pendingAttendance != null) {
      return pendingAttendance!.future;
    }
    return nextResponse;
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>>
      getUlbNameList() async {
    return Right(ApiResponse.success([]));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CommonShimmer Widget Tests', () {
    testWidgets('renders cleanly in lightTheme without overflow',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: lightTheme,
          home: Scaffold(
            appBar: AppBar(title: const Text('Test')),
            body: const CommonShimmer(),
          ),
        ),
      );

      expect(find.byType(CommonShimmer), findsOneWidget);
      expect(find.byType(Shimmer), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'adapts cleanly to darkTheme and fills available height without overflow',
        (tester) async {
      tester.view.physicalSize = const Size(800, 1280);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: darkTheme,
          home: Scaffold(
            appBar: AppBar(title: const Text('Test')),
            body: const CommonShimmer(itemCount: 8, spacing: 14),
          ),
        ),
      );

      expect(find.byType(Shimmer), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('AttendanceScreen State & Shimmer Integration Tests', () {
    late _TestHomeRepository fakeRepo;
    late HomeViewModel homeViewModel;

    setUp(() async {
      Get.reset();
      SharedPreferences.setMockInitialValues({});
      await SharedPrefsService.init();
      appLocale.value = const Locale('en');
      fakeRepo = _TestHomeRepository();
      homeViewModel = Get.put(HomeViewModel(repository: fakeRepo));
    });

    tearDown(() {
      Get.reset();
    });

    Widget buildScreen() {
      return AppLocaleScope(
        notifier: appLocale,
        child: GetMaterialApp(
          theme: lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AttendanceScreen(),
        ),
      );
    }

    testWidgets(
        'displays shimmer immediately during API loading and hides when loaded',
        (tester) async {
      fakeRepo.pendingAttendance = Completer();

      await tester.pumpWidget(buildScreen());
      await tester.pump();

      expect(find.byType(Shimmer), findsOneWidget);
      expect(find.byType(AttendanceCardItem), findsNothing);

      fakeRepo.pendingAttendance!.complete(
        Right(ApiResponse.success(AttendanceStatusList.sampleList)),
      );
      await tester.pumpAndSettle();

      expect(find.byType(Shimmer), findsNothing);
      expect(find.byType(AttendanceCardItem), findsWidgets);
    });

    testWidgets('shows CommonEmptyView when API returns an empty list',
        (tester) async {
      fakeRepo.nextResponse =
          Right(ApiResponse.success(<AttendanceStatusList>[]));

      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.byType(Shimmer), findsNothing);
      expect(find.byType(CommonEmptyView), findsOneWidget);
      expect(find.text('No data found'), findsOneWidget);
      expect(find.byType(AttendanceCardItem), findsNothing);
    });

    testWidgets('displays sampleList fallback when API returns an error',
        (tester) async {
      fakeRepo.nextResponse =
          const Left(ServerFailure(message: 'Failed to load'));

      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(homeViewModel.isError, isTrue);
      expect(find.byType(Shimmer), findsNothing);
      expect(find.byType(AttendanceCardItem), findsWidgets);
      expect(find.text('Nagar Nigam, Kanvnagri Kotdwar'), findsOneWidget);
    });
  });
}
