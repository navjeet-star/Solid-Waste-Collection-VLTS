import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/items/vehicle_load_report_item.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/VehicleLoadReport/vehicle_load_report_screen.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';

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
      'VehicleLoadReportScreen filters by vehicle/ward/loadType/place, shows total count, and renders report cards',
      (tester) async {
    await tester.pumpWidget(_wrapApp(const VehicleLoadReportScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Vehicle Load Summary Report'), findsOneWidget);
    expect(find.byType(CommonDatePicker), findsNWidgets(2));
    expect(find.text('Total Reports: 3'), findsOneWidget);
    expect(find.byType(VehicleLoadReportItem), findsNWidgets(3));
    expect(find.text('24.30'), findsOneWidget);

    // Multi-select Ward via CommonBottomSheetWithCheckbox + chip removal
    await tester.tap(find.text('Select Wards'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ward 01 - Mallital').last);
    await tester.tap(find.text('Ward 03 - Rajpur').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsNWidgets(2));

    await tester.tap(find.byIcon(Icons.close_rounded).last);
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsNWidgets(1));

    // Filter by Get Report -> only Ward 01 record remains
    await tester.tap(find.text('Get Report'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('Total Reports: 1'), findsOneWidget);
    expect(find.byType(VehicleLoadReportItem), findsOneWidget);

    // Filter with mismatched Load Type -> CommonEmptyView
    await tester.tap(find.byType(DropdownButton<String>).at(1));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dry Waste').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Report'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.byType(CommonEmptyView), findsOneWidget);
  });
}
