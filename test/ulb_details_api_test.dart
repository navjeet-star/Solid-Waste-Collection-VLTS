import 'dart:convert';

import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/home/items/ulb_details_item.dart';
import 'package:vlts_swc/features/home/items/ulb_progress_card_item.dart';
import 'package:vlts_swc/features/home/modules/ulb_list_performance_screen.dart';
import 'package:vlts_swc/features/home/modules/ulbProgressReport/ulb_progress_report_screen.dart';
import 'package:vlts_swc/features/home/modules/ulbWiseReport/ulb_wise_report_screen.dart';
import 'package:vlts_swc/features/home/repositories/home_repository.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository.dart';
import 'package:vlts_swc/features/home/viewModels/home_view_model.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class _FakeHomeRepository implements HomeRepository {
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

void _registerFakeHomeViewModel() {
  final homeVm = HomeViewModel(repository: _FakeHomeRepository());
  homeVm.ulbMasterList.assignAll([
    UlbMasterModel(
      isHeader: false,
      ulbId: '248449',
      ulbName: 'Almora',
      ulbTypeId: '4',
    ),
  ]);
  Get.put<HomeViewModel>(homeVm);
}

class _FakeUlbDetailsRepository implements UlbDetailsRepository {
  Map<String, dynamic>? lastRequestBody;
  Map<String, dynamic>? lastProgressRequestBody;
  Map<String, dynamic>? lastAllProgressRequestBody;
  Either<Failure, ApiResponse<List<UlbDetailsModel>>>? nextResult;
  Either<Failure, ApiResponse<List<UlbDetailsModel>>>? nextProgressResult;
  Either<Failure, ApiResponse<List<UlbDetailsModel>>>? nextAllProgressResult;
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> Function()?
      onFetch;
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> Function()?
      onFetchProgress;

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> getUlbWiseDetails({
    required Map<String, dynamic> requestBody,
  }) async {
    lastRequestBody = requestBody;
    if (onFetch != null) {
      return onFetch!();
    }
    return nextResult ??
        Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: const <UlbDetailsModel>[],
          ),
        );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({
    required Map<String, dynamic> requestBody,
  }) async {
    return Right(
      ApiResponse<List<UlbMasterModel>>(
        status: 200,
        message: 'OK',
        data: [
          UlbMasterModel(
            isHeader: false,
            ulbId: '248449',
            ulbName: 'Almora',
            ulbTypeId: '4',
          ),
        ],
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  }) async {
    return Right(
      ApiResponse<List<UlbDetailsModel>>(
        status: 200,
        message: 'OK',
        data: const <UlbDetailsModel>[],
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getUlbWiseProgressSummary({
    required Map<String, dynamic> requestBody,
  }) async {
    lastProgressRequestBody = requestBody;
    if (onFetchProgress != null) {
      return onFetchProgress!();
    }
    return nextProgressResult ??
        Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: const <UlbDetailsModel>[],
          ),
        );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAllUlbProgressList({
    required Map<String, dynamic> requestBody,
  }) async {
    lastAllProgressRequestBody = requestBody;
    return nextAllProgressResult ??
        Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: const <UlbDetailsModel>[],
          ),
        );
  }
}

Map<String, dynamic> _sampleProgressJson() => {
      'ulb_id': '248409',
      'ulb_name': 'Barkot',
      'ulb_type_id': '5',
      'ulb_type_name': 'Nagar Palika Parishad',
      'score': '0',
      'total_wards': '7',
      'wards_covered': '0',
      'wards_not_covered': '7',
      'vehicles_reached_ward': '0',
      'vehicles_not_reached_ward': '0',
      'route_coverage_pct': '0.00',
      'total_assigned_route_km': '0.00',
      'total_matched_route_km': '0.00',
      'uncovered_route_km': '0.00',
      'total_vehicles': '0',
      'active_vehicles': '0',
      'not_reporting': '0',
      'vehicles_never_sent_data': '0',
    };

Map<String, dynamic> _sampleUlbJson() => {
      'ulb_id': '248449',
      'ulb_name': 'Almora',
      'ulb_type_id': '4',
      'ulb_type_name': 'Nagar Nigam',
      'score': '0',
      'wards_registered': '40',
      'ward_target': '40',
      'total_wards': '40',
      'd2d_vehicles_registered': '6',
      'd2d_vehicle_target': '8',
      'total_vehicles': '7',
      'total_vehicle_target': '8',
      'active_vehicles': '0',
      'not_reporting': '7',
      'vehicles_never_sent_data': '0',
      'total_employees': '141',
      'sanitary_inspector_count': '1',
      'sanitary_inspectors_registered': '1',
      'sanitary_inspector_target': '1',
      'environment_supervisor_count': '10',
      'environment_supervisors_registered': '10',
      'environment_supervisor_target': '10',
      'sanitary_worker_count': '119',
      'sanitary_workers_registered': '119',
      'sanitary_worker_target': '130',
      'driver_count': '7',
      'drivers_registered': '7',
      'driver_target': '7',
      'helper_count': '4',
      'helpers_registered': '4',
      'helper_target': '14',
    };

Widget _wrapWithApp(Widget child) {
  return GetMaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: child,
  );
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'user_profile': jsonEncode({'login_id': 'super-admin'}),
    });
    await SharedPrefsService.init();
    Get.reset();
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  group('UlbDetailsModel', () {
    test('parses sample JSON with string-encoded numeric values', () {
      final model = UlbDetailsModel.fromJson(_sampleUlbJson());

      expect(model.ulbId, '248449');
      expect(model.ulbName, 'Almora');
      expect(model.ulbTypeId, '4');
      expect(model.ulbTypeName, 'Nagar Nigam');
      expect(model.score, '0');
      expect(model.wardsRegistered, '40');
      expect(model.wardTarget, '40');
      expect(model.totalWards, '40');
      expect(model.d2dVehiclesRegistered, '6');
      expect(model.d2dVehicleTarget, '8');
      expect(model.totalVehicles, '7');
      expect(model.totalVehicleTarget, '8');
      expect(model.activeVehicles, '0');
      expect(model.notReporting, '7');
      expect(model.vehiclesNeverSentData, '0');
      expect(model.totalEmployees, '141');
      expect(model.sanitaryInspectorCount, '1');
      expect(model.sanitaryWorkerCount, '119');
      expect(model.driverCount, '7');
      expect(model.helperCount, '4');
      expect(model.helperTarget, '14');
    });
  });

  group('UlbDetailsViewModel', () {
    test('encrypts LoginID and populates list on success', () async {
      final repo = _FakeUlbDetailsRepository();
      final item = UlbDetailsModel.fromJson(_sampleUlbJson());
      repo.nextResult = Right(
        ApiResponse<List<UlbDetailsModel>>(
          status: 200,
          message: 'ULB-wise details fetched successfully',
          data: [item],
        ),
      );

      final vm = UlbDetailsViewModel(repository: repo);
      await vm.fetchUlbWiseDetails();

      final expectedEncrypted = AESENCRYPTION().aesEncryption(
        plainText: 'super-admin',
      );
      expect(repo.lastRequestBody, {
        'LoginID': expectedEncrypted,
      });
      expect(vm.isLoading.value, isFalse);
      expect(vm.isSuccess, isTrue);
      expect(vm.isError, isFalse);
      expect(vm.isEmpty.value, isFalse);
      expect(vm.ulbDetailsList.length, 1);
      expect(vm.ulbDetailsList.first.ulbName, 'Almora');

      await vm.fetchUlbWiseDetails(ulbId: '248449');
      final expectedEncryptedUlbId = AESENCRYPTION().aesEncryption(
        plainText: '248449',
      );
      expect(repo.lastRequestBody, {
        'LoginID': expectedEncrypted,
        'ULBID': expectedEncryptedUlbId,
      });
    });

    test('sets isEmpty true when API returns an empty list', () async {
      final repo = _FakeUlbDetailsRepository()
        ..nextResult = Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'No data',
            data: const <UlbDetailsModel>[],
          ),
        );

      final vm = UlbDetailsViewModel(repository: repo);
      await vm.fetchUlbWiseDetails();

      expect(vm.isLoading.value, isFalse);
      expect(vm.isSuccess, isTrue);
      expect(vm.isEmpty.value, isTrue);
      expect(vm.ulbDetailsList, isEmpty);
    });

    test('sets error state when repository returns Failure', () async {
      final repo = _FakeUlbDetailsRepository()
        ..nextResult = Left(ServerFailure(message: 'Server error'));

      final vm = UlbDetailsViewModel(repository: repo);
      await vm.fetchUlbWiseDetails();

      expect(vm.isLoading.value, isFalse);
      expect(vm.isError, isTrue);
      expect(vm.errorMessage, 'Server error');
    });
  });

  group('UlbWiseReportScreen', () {
    testWidgets('shows loading shimmer while fetching', (tester) async {
      final repo = _FakeUlbDetailsRepository()
        ..onFetch = () => Future<
            Either<Failure, ApiResponse<List<UlbDetailsModel>>>>.delayed(
              const Duration(milliseconds: 200),
              () => Right(
                ApiResponse<List<UlbDetailsModel>>(
                  status: 200,
                  message: 'OK',
                  data: const <UlbDetailsModel>[],
                ),
              ),
            );

      _registerFakeHomeViewModel();
      final vm = UlbDetailsViewModel(repository: repo);
      Get.put<UlbDetailsViewModel>(vm);

      await tester.pumpWidget(_wrapWithApp(const UlbWiseReportScreen()));
      await tester.pump();
      await tester.pump();

      expect(find.byType(CommonShimmer), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
    });

    testWidgets('shows 0 count when API returns empty list',
        (tester) async {
      final repo = _FakeUlbDetailsRepository()
        ..nextResult = Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'Empty',
            data: const <UlbDetailsModel>[],
          ),
        );

      _registerFakeHomeViewModel();
      final vm = UlbDetailsViewModel(repository: repo);
      Get.put<UlbDetailsViewModel>(vm);

      await tester.pumpWidget(_wrapWithApp(const UlbWiseReportScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(UlbDetailsItem), findsNothing);
      expect(find.textContaining('0 '), findsOneWidget);
    });

    testWidgets('shows CommonEmptyView when repository returns Failure',
        (tester) async {
      final repo = _FakeUlbDetailsRepository()
        ..nextResult = Left(ServerFailure(message: 'Network error'));

      _registerFakeHomeViewModel();
      final vm = UlbDetailsViewModel(repository: repo);
      Get.put<UlbDetailsViewModel>(vm);

      await tester.pumpWidget(_wrapWithApp(const UlbWiseReportScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(CommonEmptyView), findsOneWidget);
    });
  });

  group('GetULBWiseProgressSummary', () {
    test('UlbDetailsModel parses progress summary fields safely', () {
      final model = UlbDetailsModel.fromJson(_sampleProgressJson());

      expect(model.ulbId, '248409');
      expect(model.ulbName, 'Barkot');
      expect(model.totalWards, '7');
      expect(model.wardsCovered, '0');
      expect(model.wardsNotCovered, '7');
      expect(model.vehiclesReachedWard, '0');
      expect(model.vehiclesNotReachedWard, '0');
      expect(model.routeCoveragePct, '0.00');
      expect(model.totalAssignedRouteKm, '0.00');
      expect(model.totalMatchedRouteKm, '0.00');
      expect(model.uncoveredRouteKm, '0.00');
      expect(model.totalVehicles, '0');
      expect(model.activeVehicles, '0');
      expect(model.notReporting, '0');
      expect(model.vehiclesNeverSentData, '0');
    });

    test('fetchUlbWiseProgressSummary encrypts LoginID, ULBID, AttendanceDate',
        () async {
      final repo = _FakeUlbDetailsRepository()
        ..nextProgressResult = Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: [UlbDetailsModel.fromJson(_sampleProgressJson())],
          ),
        );

      final vm = UlbDetailsViewModel(repository: repo);
      final date = DateTime(2026, 12, 17);
      await vm.fetchUlbWiseProgressSummary(ulbId: '248409', date: date);

      final enc = AESENCRYPTION();
      expect(repo.lastProgressRequestBody, {
        'LoginID': enc.aesEncryption(plainText: 'super-admin'),
        'ULBID': enc.aesEncryption(plainText: '248409'),
        'AttendanceDate': enc.aesEncryption(
          plainText: DateTimeUtils.formatApiDate(date),
        ),
      });
      expect(vm.isSuccess, isTrue);
      expect(vm.ulbProgressSummaryList.length, 1);
      expect(vm.ulbProgressSummaryList.first.ulbName, 'Barkot');

      await vm.fetchUlbWiseProgressSummary(ulbId: '');
      expect(repo.lastProgressRequestBody, {
        'LoginID': enc.aesEncryption(plainText: 'super-admin'),
      });
    });

    testWidgets('UlbProgressReportScreen renders telemetry from API',
        (tester) async {
      final repo = _FakeUlbDetailsRepository()
        ..nextProgressResult = Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: [UlbDetailsModel.fromJson(_sampleProgressJson())],
          ),
        );

      _registerFakeHomeViewModel();
      final vm = UlbDetailsViewModel(repository: repo);
      Get.put<UlbDetailsViewModel>(vm);

      await tester.pumpWidget(_wrapWithApp(const UlbProgressReportScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Barkot'), findsOneWidget);
      expect(find.text('7'), findsNWidgets(2));
    });
  });

  group('GetAllULBProgressList', () {
    test('fetchAllUlbProgressList encrypts LoginID and updates list', () async {
      final repo = _FakeUlbDetailsRepository()
        ..nextAllProgressResult = Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: [
              UlbDetailsModel.fromJson(_sampleProgressJson()),
              UlbDetailsModel.fromJson({
                ..._sampleProgressJson(),
                'ulb_id': '248449',
                'ulb_name': 'Almora',
              }),
            ],
          ),
        );

      final vm = UlbDetailsViewModel(repository: repo);
      await vm.fetchAllUlbProgressList();

      final enc = AESENCRYPTION();
      expect(repo.lastAllProgressRequestBody, {
        'LoginID': enc.aesEncryption(plainText: 'super-admin'),
      });
      expect(vm.isSuccess, isTrue);
      expect(vm.allUlbProgressList.length, 2);

      await vm.fetchAllUlbProgressList(ulbId: '248449');
      expect(repo.lastAllProgressRequestBody, {
        'LoginID': enc.aesEncryption(plainText: 'super-admin'),
        'ULBID': enc.aesEncryption(plainText: '248449'),
      });
    });

    testWidgets('UlbListPerformanceScreen renders list and filters by ulb_id',
        (tester) async {
      final repo = _FakeUlbDetailsRepository()
        ..nextAllProgressResult = Right(
          ApiResponse<List<UlbDetailsModel>>(
            status: 200,
            message: 'OK',
            data: [
              UlbDetailsModel.fromJson(_sampleProgressJson()),
              UlbDetailsModel.fromJson({
                ..._sampleProgressJson(),
                'ulb_id': '248449',
                'ulb_name': 'Almora',
              }),
            ],
          ),
        );

      final vm = UlbDetailsViewModel(repository: repo);
      vm.ulbMasterList.assignAll([
        UlbMasterModel(
          isHeader: false,
          ulbId: '248449',
          ulbName: 'Almora',
          ulbTypeId: '4',
        ),
        UlbMasterModel(
          isHeader: false,
          ulbId: '248409',
          ulbName: 'Barkot',
          ulbTypeId: '5',
        ),
      ]);
      Get.put<UlbDetailsViewModel>(vm);

      await tester.pumpWidget(_wrapWithApp(const UlbListPerformanceScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(UlbProgressListItem), findsNWidgets(2));
      expect(find.text('Barkot'), findsOneWidget);
      expect(find.text('Almora'), findsOneWidget);

      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Almora').last);
      await tester.pumpAndSettle();

      final enc = AESENCRYPTION();
      expect(repo.lastAllProgressRequestBody, {
        'LoginID': enc.aesEncryption(plainText: 'super-admin'),
        'ULBID': enc.aesEncryption(plainText: '248449'),
      });
    });
  });
}
