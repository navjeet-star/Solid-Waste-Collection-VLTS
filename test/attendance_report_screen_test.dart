import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/SummaryReport/summary_report_screen.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';

Widget _wrapApp(Widget child) {
  return GetMaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: child,
  );
}

void main() {
  setUp(() {
    Get.reset();
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets(
      'AttendanceReportScreen supports Wards/Parking tabs, search, ward dropdown, date pickers, and Fetch Results',
      (tester) async {
    await tester.pumpWidget(_wrapApp(const SummaryReportScreen()));
    await tester.pumpAndSettle();

    // Wards tab initial state
    expect(find.text('Summary Report'), findsOneWidget);
    expect(find.byType(CommonDatePicker), findsNWidgets(2));
    expect(find.text('Start Date'), findsOneWidget);
    expect(find.text('End Date'), findsOneWidget);
    expect(find.text('Fetch Results'), findsOneWidget);
    expect(find.text('Rajesh Kumar'), findsOneWidget);
    expect(find.text('Sr. No. #1'), findsOneWidget);
    expect(find.text('Employee ID: E01'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);
    expect(find.text('Ward 01 - Mallital'), findsWidgets);
    expect(find.text('Working Days: 26'), findsWidgets);
    expect(find.text('Present'), findsWidgets);
    expect(find.text('Absent'), findsWidgets);
    expect(find.text('Leave'), findsWidgets);
    expect(find.text('Unknown Days'), findsWidgets);

    // Filter by Ward 02 - Tallital
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ward 02 - Tallital').last);
    await tester.pumpAndSettle();

    expect(find.text('Priya Rawat'), findsOneWidget);
    expect(find.text('Rajesh Kumar'), findsNothing);

    // Search non-existent record -> CommonEmptyView
    await tester.enterText(find.byType(CommonSearchBar), 'zzzzz');
    await tester.pumpAndSettle();
    expect(find.byType(CommonEmptyView), findsOneWidget);

    // Clear search and tap Fetch Results
    await tester.enterText(find.byType(CommonSearchBar), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fetch Results'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.text('Priya Rawat'), findsOneWidget);

    // Switch to Parking tab and filter by Parking 02 - Kathgodam
    await tester.tap(find.text('Parking'));
    await tester.pumpAndSettle();
    expect(find.text('Ramesh Chandra'), findsOneWidget);

    await tester.tap(find.text('All Parkings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Parking 02 - Kathgodam').last);
    await tester.pumpAndSettle();

    expect(find.text('Meena Pant'), findsOneWidget);
    expect(find.text('Ramesh Chandra'), findsNothing);
  });
}
