import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/VehicleLoadEntry/vehicle_load_entry_report.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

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
      'VehicleWeighmentDetailsScreen calculates Net Weight, prevents negative values, and supports Ward multi-select chips',
      (tester) async {
    await tester.pumpWidget(_wrapApp(const VehicleLoadEntryReport()));
    await tester.pumpAndSettle();

    // Verify title and all 8 labels + Submit button
    expect(find.text('Vehicle Load Entry'), findsOneWidget);
    expect(find.text('Vehicle No'), findsOneWidget);
    expect(find.text('ULB'), findsWidgets);
    expect(find.text('Ward'), findsOneWidget);
    expect(find.text('In / Out'), findsOneWidget);
    expect(find.text('Place'), findsOneWidget);
    expect(find.text('Gross Weight'), findsOneWidget);
    expect(find.text('Empty Weight'), findsOneWidget);
    expect(find.text('Net Weight'), findsOneWidget);
    expect(find.byType(CommonButton), findsOneWidget);

    // Multi-select Ward checkboxes + chips with cross icon
    await tester.tap(find.text('Select Wards'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ward 01 - Mallital'));
    await tester.tap(find.text('Ward 02 - Tallital'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.byType(InputChip), findsNWidgets(2));

    // Remove one ward via chip cross icon
    await tester.tap(find.byIcon(Icons.close_rounded).first);
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsNWidgets(1));

    // Net Weight = Gross Weight - Empty Weight
    final textFields = find.byType(CommonTextField);
    // index 0 = ULB (read-only), 1 = Gross Weight, 2 = Empty Weight, 3 = Net Weight (read-only)
    await tester.enterText(textFields.at(1), '15.50');
    await tester.enterText(textFields.at(2), '5.25');
    await tester.pumpAndSettle();

    final netField = tester.widget<CommonTextField>(textFields.at(3));
    expect(netField.controller?.text, '10.25');
    expect(find.text('Empty Weight cannot exceed Gross Weight'), findsNothing);

    // Empty Weight > Gross Weight -> clamped to 0.00 and sets emptyWeightError
    await tester.enterText(textFields.at(2), '20.00');
    await tester.pumpAndSettle();
    expect(netField.controller?.text, '0.00');
    expect(
      Get.find<VehicleLoadEntryViewModel>().emptyWeightError.value,
      'Empty Weight cannot exceed Gross Weight',
    );
  });
}
