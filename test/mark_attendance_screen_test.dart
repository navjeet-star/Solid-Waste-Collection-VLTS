import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/items/employee_attendance_item.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/markAttendance/mark_attendance_screen.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/MarkAttendanceModel.dart';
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

    final vm = Get.find<AttendanceViewModel>();
    expect(
      vm.employees.every(
        (e) =>
            EmployeeAttendanceItem.normalizeStatus(e.attendanceStatus) == '',
      ),
      isTrue,
    );
    expect(find.text('Rajesh Kumar'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);

    // Verify Today Date & Time and Attendance Marking Window banner
    expect(find.textContaining('Today Date & Time:'), findsOneWidget);
    expect(
      find.text('Attendance Marking Window: 06:00:00 to 14:00:00'),
      findsOneWidget,
    );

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
      vm.employees.firstWhere((e) => e.employeeId == 'E04').attendanceStatus,
      'P',
    );

    // Search non-existent employee -> CommonEmptyView
    await tester.enterText(find.byType(CommonSearchBar), 'zzzzz');
    await tester.pumpAndSettle();
    expect(find.byType(CommonEmptyView), findsOneWidget);

    // Clear search and reset ward filter to All Wards
    await tester.enterText(find.byType(CommonSearchBar), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ward 02 - Tallital'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('All Wards').last);
    await tester.pumpAndSettle();
    expect(find.text('Rajesh Kumar'), findsOneWidget);

    // Tap Submit button and dismiss dialog
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    // Switch to Parking tab
    await tester.tap(find.text('Parking'));
    await tester.pumpAndSettle();

    expect(find.text('Ramesh Chandra'), findsOneWidget);
    expect(find.text('9876501234'), findsOneWidget);

    // Filter by Parking 02 - Kathgodam
    await tester.tap(find.text('All Parkings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Parking 02 - Kathgodam').last);
    await tester.pumpAndSettle();

    expect(find.text('Meena Pant'), findsOneWidget);
    expect(find.text('Ramesh Chandra'), findsNothing);
  });

  test('EmployeeAttendanceItem.normalizeStatus maps P/A/L/empty correctly',
      () {
    expect(EmployeeAttendanceItem.normalizeStatus('P'), 'P');
    expect(EmployeeAttendanceItem.normalizeStatus('A'), 'A');
    expect(EmployeeAttendanceItem.normalizeStatus('L'), 'L');
    expect(EmployeeAttendanceItem.normalizeStatus(''), '');
    expect(EmployeeAttendanceItem.normalizeStatus(null), '');

    final model = MarkAttendanceModel.fromJson({
      'code': 'S',
      'status': 200,
      'message': 'Employee list fetched successfully',
      'attendance_times': [
        {'start_time': '00:00:00', 'end_time': '17:00:00'}
      ],
      'data': [
        {
          'employee_id': '2147',
          'employee_name': 'munni',
          'father_name': 'bindar',
          'mobile_number': '9536763752',
          'attendance_status': 'P',
          'ward_id': '7',
        }
      ],
    });
    expect(model.data?.length, 1);
    expect(model.data?.first.employeeId, '2147');
    expect(model.data?.first.employeeName, 'munni');
    expect(model.data?.first.attendanceStatus, 'P');
  });
}
