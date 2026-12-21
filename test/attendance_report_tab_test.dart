import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_screen.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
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
      'AttendanceReportScreen shows Start Date only, summary counts, and AttendanceReportItem fields',
      (tester) async {
    await tester.pumpWidget(_wrapApp(const AttendanceReportScreen()));
    await tester.pumpAndSettle();

    // Only Start Date picker (End Date removed)
    expect(find.byType(CommonDatePicker), findsOneWidget);
    expect(find.text('Start Date'), findsOneWidget);
    expect(find.text('End Date'), findsNothing);

    // Summary counts strip
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Present'), findsWidgets);
    expect(find.text('Absent'), findsWidgets);
    expect(find.text('Leave'), findsWidgets);
    expect(find.text('Not Marked'), findsWidgets);

    // AttendanceReportItem fields for E01
    expect(find.text('Rajesh Kumar'), findsOneWidget);
    expect(find.text('Employee ID: E01'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);
    expect(find.text('C/O Name: Mahesh Kumar'), findsOneWidget);
    expect(find.text('Supervisor: Suresh Bisht'), findsWidgets);
    expect(find.text('Ward 01 - Mallital'), findsWidgets);
    expect(find.textContaining('Date: '), findsWidgets);
    expect(find.text('Time: 06:42 AM'), findsOneWidget);

    // Filtering updates summary counts
    await tester.enterText(find.byType(CommonSearchBar), 'Priya');
    await tester.pumpAndSettle();
    expect(find.text('Priya Rawat'), findsOneWidget);
    expect(find.text('Rajesh Kumar'), findsNothing);
  });
}
