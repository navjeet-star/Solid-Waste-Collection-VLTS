import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/features/home/hero_header_content.dart';
import 'package:vlts_swc/features/home/items/dashboard_card_item.dart';
import 'package:vlts_swc/features/home/items/ulb_progress_card_item.dart';
import 'package:vlts_swc/features/home/items/vehicle_stat_card.dart';
import 'package:vlts_swc/features/home/dashboard_modules/dashboard_modules_section.dart';
import 'package:vlts_swc/features/home/dashboard_modules/employee_type_section.dart';
import 'package:vlts_swc/features/home/dashboard_modules/ulb_performance_section.dart';
import 'package:vlts_swc/features/home/dashboard_modules/vehicle_type_section.dart';
import 'package:vlts_swc/features/home/widgets/dashboard_section_header.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/widgets/common_stat_card.dart';

List<DashboardModel> _buildSampleSections() {
  return [
    DashboardModel.fromJson({
      'header': 'Dashboard Summary',
      'type_id': 1,
      'items': [
        {'id': 1, 'name': 'Summary ULBs', 'count': 107, 'icon': 'location_city'},
        {'id': 2, 'name': 'Summary Wards', 'count': 1260, 'icon': 'map'},
        {'id': 3, 'name': 'Summary Fleet', 'count': 812, 'icon': 'truck'},
      ],
    }),
    DashboardModel.fromJson({
      'header': 'Operational Modules',
      'type_id': 2,
      'items': [
        {'id': 1, 'name': 'Attendance Module', 'icon': 'how_to_reg'},
        {'id': 2, 'name': 'ULB Wise Module', 'icon': 'pie_chart'},
      ],
    }),
    DashboardModel.fromJson({
      'header': 'Employee Breakdown',
      'type_id': 3,
      'items': [
        {'id': 1, 'name': 'Driver', 'count': 921},
        {'id': 2, 'name': 'Helper', 'count': 875},
      ],
    }),
    DashboardModel.fromJson({
      'header': 'Vehicle Breakdown',
      'type_id': 4,
      'items': [
        {'id': 1, 'name': 'D2D Tipper', 'count': 623, 'icon': 'truck'},
        {'id': 2, 'name': 'Tractor', 'count': 3, 'icon': 'tractor'},
      ],
    }),
    DashboardModel.fromJson({
      'header': 'ULB Performance Today',
      'type_id': 5,
      'items': [
        {
          'ulb_id': 248409,
          'ulb_name': 'Barkot',
          'ulb_type_id': 5,
          'ulb_type_name': 'Nagar Palika Parishad',
          'score': 0,
          'route_coverage_pct': 0.00,
          'total_assigned_route_km': 0.00,
          'total_matched_route_km': 0.00,
          'uncovered_route_km': 0.00,
          'total_vehicles': 0,
          'active_vehicles': 0,
          'not_reporting': 0,
          'vehicles_never_sent_data': 0,
        },
      ],
    }),
    DashboardModel.fromJson({
      'header': 'Empty Section',
      'type_id': 3,
      'items': null,
    }),
  ];
}

Widget _wrapApp(Widget home) {
  appLocale.value = const Locale('en');
  return AppLocaleScope(
    notifier: appLocale,
    child: GetMaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      getPages: [
        GetPage(
          name: Routes.attendance,
          page: () => const Scaffold(body: Text('Attendance Screen')),
        ),
      ],
      home: home,
    ),
  );
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  tearDown(() {
    Get.reset();
  });

  test('DashboardModel and Items parse id, name, count, icon, and details safely',
      () {
    final sections = _buildSampleSections();
    expect(sections[0].typeId, 1);
    expect(sections[0].items?.length, 3);
    expect(sections[4].items?.first.toJson()['ulb_name'], 'Barkot');
    expect(sections[5].items, isNull);

    final envelope = ApiResponse<List<DashboardModel>>.fromJson(
      {
        'status': 200,
        'message': 'Success',
        'data': sections.map((s) => s.toJson()).toList(),
      },
      (data) => (data is List)
          ? data.map((e) => DashboardModel.fromJson(e)).toList()
          : <DashboardModel>[],
    );
    expect(envelope.isSuccess, isTrue);
    expect(envelope.data?.length, sections.length);
  });

  testWidgets('HeroHeaderContent renders type_id 1 items without ListView',
      (tester) async {
    final summary = _buildSampleSections().first;

    await tester.pumpWidget(
      _wrapApp(
        Scaffold(
          body: HeroHeaderContent(
            onProfileTap: () {},
            onNotificationTap: () {},
            summarySection: summary,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Summary ULBs'), findsOneWidget);
    expect(find.text('107'), findsOneWidget);
    expect(find.text('Summary Wards'), findsOneWidget);
    expect(find.text('1260'), findsOneWidget);
    expect(find.text('Summary Fleet'), findsOneWidget);
    expect(find.text('812'), findsOneWidget);
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets(
      'Dynamic section widgets render type_id 2-5 and handle empty items safely',
      (tester) async {
    final sections = _buildSampleSections();

    await tester.pumpWidget(
      _wrapApp(
        Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                DashboardModulesSection(section: sections[1]),
                EmployeeTypeSection(section: sections[2]),
                VehicleTypeSection(section: sections[3]),
                UlbPerformanceSection(section: sections[4]),
                EmployeeTypeSection(section: sections[5]),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(DashboardSectionHeader), findsNWidgets(4));
    expect(find.text('Operational Modules'), findsOneWidget);
    expect(find.text('Employee Breakdown'), findsOneWidget);
    expect(find.text('Vehicle Breakdown'), findsOneWidget);
    expect(find.text('ULB Performance Today'), findsOneWidget);

    expect(find.byType(DashboardCardItem), findsNWidgets(2));
    expect(find.text('Attendance Module'), findsOneWidget);

    expect(find.byType(CommonStatCard), findsNWidgets(2));
    expect(find.text('921'), findsOneWidget);

    expect(find.byType(VehicleStatCard), findsNWidgets(2));
    expect(find.text('623'), findsOneWidget);

    expect(find.byType(UlbProgressListItem), findsOneWidget);
    expect(find.text('Barkot'), findsOneWidget);

    expect(find.text('Empty Section'), findsNothing);
  });

  testWidgets('DashboardCardItem shows placeholder when image path is missing',
      (tester) async {
    final item = _buildSampleSections()[1].items!.first.copyWith(icon: '');

    await tester.pumpWidget(
      _wrapApp(
        Scaffold(
          body: SizedBox(
            width: 140,
            height: 100,
            child: DashboardCardItem(
              item: item,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Icon), findsOneWidget);
  });

  testWidgets('Tapping module item with id == 1 navigates to attendance',
      (tester) async {
    final section = _buildSampleSections()[1];

    await tester.pumpWidget(
      _wrapApp(
        Scaffold(
          body: DashboardModulesSection(section: section),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Attendance Module'));
    await tester.pumpAndSettle();

    expect(find.text('Attendance Screen'), findsOneWidget);
  });
}
