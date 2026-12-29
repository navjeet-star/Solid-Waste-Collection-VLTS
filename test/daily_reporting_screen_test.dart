import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_text.dart';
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

  testWidgets('CommonText renders red asterisk only when isRequired is true',
      (tester) async {
    await tester.pumpWidget(
      _wrapApp(
        const Scaffold(
          body: Column(
            children: [
              CommonText(text: 'Optional Label'),
              CommonText(text: 'Mandatory Label', isRequired: true),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Optional Label'), findsOneWidget);
    expect(find.text('Mandatory Label *'), findsOneWidget);
  });

  testWidgets(
      'DailyReportingScreen navigates through all 7 steps, validates, uploads photos, and requires certification',
      (tester) async {
    await tester.pumpWidget(_wrapApp(const DailyReportingScreen()));
    await tester.pumpAndSettle();

    final vm = Get.find<DailyReportingViewModel>();

    // Step 1: Basic Information
    expect(find.text('1/7 • Basic Info'), findsOneWidget);

    await tester.tap(find.byType(DropdownButton<String>).at(0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nagar Nigam Dehradun').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DropdownButton<String>).at(1));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dehradun').last);
    await tester.pumpAndSettle();

    final step1Fields = find.byType(CommonTextField);
    await tester.enterText(step1Fields.at(0), 'Sanitary Inspector');
    await tester.enterText(step1Fields.at(1), '9876543210');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save & Next'));
    await tester.pumpAndSettle();

    // Step 2: Enter Activities
    expect(find.text('2/7 • Activities'), findsOneWidget);
    await tester.enterText(
      find.byType(CommonTextField),
      'Door to door waste collection completed',
    );
    await tester.tap(find.text('Save & Next'));
    await tester.pumpAndSettle();

    // Step 3: Daily Activity Statistics (14 fields)
    expect(find.text('3/7 • Statistics'), findsOneWidget);
    expect(find.byType(CommonTextField), findsNWidgets(14));
    await tester.enterText(find.byType(CommonTextField).at(0), '3');
    await tester.tap(find.text('Save & Next'));
    await tester.pumpAndSettle();

    // Step 4: Ward and Location Details + Photo Upload
    expect(find.text('4/7 • Ward & Photo'), findsOneWidget);
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ward 01 - Mallital').last);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(CommonTextField), 'Mall Road');
    await tester.tap(find.text('Upload Photo').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Camera'));
    await tester.pumpAndSettle();
    expect(vm.uploadedPhotos.length, 1);

    await tester.tap(find.text('Save & Next'));
    await tester.pumpAndSettle();

    // Step 5: Activity Summary and Challenges
    expect(find.text('5/7 • Summary'), findsOneWidget);
    await tester.enterText(
      find.byType(CommonTextField).at(0),
      'All routes covered on time',
    );
    await tester.tap(find.text('Save & Next'));
    await tester.pumpAndSettle();

    // Step 6: Overall Performance
    expect(find.text('6/7 • Performance'), findsOneWidget);
    await tester.enterText(find.byType(CommonTextField).at(0), '5');
    await tester.enterText(find.byType(CommonTextField).at(1), '1200');
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excellent').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save & Next'));
    await tester.pumpAndSettle();

    // Step 7: Certification and Final Submission
    expect(find.text('7/7 • Review & Submit'), findsOneWidget);
    expect(find.text('Nagar Nigam Dehradun'), findsOneWidget);
    expect(find.text('Sanitary Inspector'), findsOneWidget);

    // Submit disabled until certification checkbox is checked
    final submitButtonBefore =
        tester.widget<CommonButton>(find.byType(CommonButton));
    expect(submitButtonBefore.onPressed, isNull);

    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();

    final submitButtonAfter =
        tester.widget<CommonButton>(find.byType(CommonButton));
    expect(submitButtonAfter.onPressed, isNotNull);

    await tester.tap(find.text('Submit Report'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 2));
    expect(vm.isSubmitted.value, isTrue);
  });
}
