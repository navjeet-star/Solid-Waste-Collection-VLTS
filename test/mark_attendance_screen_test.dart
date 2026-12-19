import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/modules/markattendance/mark_attendance_screen.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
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
      'MarkAttendanceScreen defaults to Not Marked, filters by ward/search, and updates status',
      (tester) async {
    await tester.pumpWidget(_wrapApp(const MarkAttendanceScreen()));
    await tester.pumpAndSettle();

    final vm = Get.find<MarkAttendanceViewModel>();
    expect(
      vm.employees.every((e) => e.status == AttendanceMarkStatus.notMarked),
      isTrue,
    );
    expect(find.text('Rajesh Kumar'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);

    // Filter by Ward 02 - Tallital
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ward 02 - Tallital').last);
    await tester.pumpAndSettle();

    expect(find.text('Amit Verma'), findsOneWidget);
    expect(find.text('Priya Rawat'), findsOneWidget);
    expect(find.text('Rajesh Kumar'), findsNothing);

    // Search by phone number
    await tester.enterText(find.byType(CommonSearchBar), '9876543213');
    await tester.pumpAndSettle();
    expect(find.text('Priya Rawat'), findsOneWidget);
    expect(find.text('Amit Verma'), findsNothing);

    // Mark Priya Rawat as Present
    await tester.tap(find.text('Present').last);
    await tester.pumpAndSettle();
    expect(
      vm.employees.firstWhere((e) => e.id == 'E04').status,
      AttendanceMarkStatus.present,
    );

    // Search non-existent employee -> CommonEmptyView
    await tester.enterText(find.byType(CommonSearchBar), 'zzzzz');
    await tester.pumpAndSettle();
    expect(find.byType(CommonEmptyView), findsOneWidget);

    // Reset filters
    await tester.tap(find.text('Reset Filters'));
    await tester.pumpAndSettle();
    expect(find.text('Rajesh Kumar'), findsOneWidget);

    // Tap Submit button
    await tester.tap(find.text('Submit'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });
}
