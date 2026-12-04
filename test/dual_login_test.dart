import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/features/login/repositories/login_repository.dart';
import 'package:vlts_swc/features/login/viewModels/login_view_model.dart';
import 'package:vlts_swc/features/login/views/login_view.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/LoginModel.dart';

class _FakeLoginRepository implements LoginRepository {
  @override
  Future<Either<Failure, LoginModel>> login({
    required String loginId,
    required String password,
    required String? salt,
  }) async {
    return const Left(ServerFailure(message: 'Not called in widget test'));
  }
}

Widget _buildTestApp({
  Locale locale = const Locale('en'),
  ThemeMode themeMode = ThemeMode.light,
}) {
  appLocale.value = locale;
  return AppLocaleScope(
    notifier: appLocale,
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const LoginView(),
    ),
  );
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
    Get.put<LoginRepository>(_FakeLoginRepository());
  });

  tearDown(() {
    appLocale.value = const Locale('en');
    Get.reset();
  });

  testWidgets(
      'UserTypeSwitch renders Admin (default) and Citizen tabs with dynamic button labels',
      (tester) async {
    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Admin'), findsOneWidget);
    expect(find.text('Citizen'), findsOneWidget);
    expect(find.text('Login as Admin'), findsOneWidget);
    expect(find.text('Login as Citizen'), findsNothing);

    final vm = Get.find<LoginViewModel>();
    expect(vm.selectedMode.value, LoginMode.admin);
    expect(find.text('Enter email'), findsOneWidget);
    expect(find.text('Enter mobile number'), findsNothing);

    await tester.tap(find.text('Citizen'));
    await tester.pumpAndSettle();

    expect(find.text('Login as Citizen'), findsOneWidget);
    expect(find.text('Login as Admin'), findsNothing);
    expect(find.text('Enter mobile number'), findsOneWidget);
    expect(find.text('Enter email'), findsNothing);
  });

  testWidgets('Supports Hindi localization and Dark theme', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        locale: const Locale('hi'),
        themeMode: ThemeMode.dark,
      ),
    );
    await tester.pumpAndSettle();

    final l10n = await AppLocalizations.delegate.load(const Locale('hi'));
    expect(find.text(l10n.admin), findsOneWidget);
    expect(find.text(l10n.citizen), findsOneWidget);
    expect(find.text(l10n.loginAsAdmin), findsOneWidget);

    await tester.tap(find.text(l10n.citizen));
    await tester.pumpAndSettle();

    expect(find.text(l10n.enterMobileNumber), findsOneWidget);
    expect(find.text(l10n.loginAsCitizen), findsOneWidget);
    expect(find.text('+91 '), findsOneWidget);
  });

  testWidgets(
      'Citizen login validates empty, short, and valid 10-digit mobile numbers',
      (tester) async {
    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Citizen'));
    await tester.pumpAndSettle();

    expect(find.text('Enter mobile number'), findsOneWidget);
    expect(find.text('+91 '), findsOneWidget);

    // Empty submission (matches both hintText and validator errorText)
    await tester.ensureVisible(find.text('Login as Citizen'));
    await tester.tap(find.text('Login as Citizen'));
    await tester.pumpAndSettle();
    expect(find.text('Enter 10-digit mobile number'), findsNWidgets(2));

    // Short (< 10 digits) submission
    await tester.enterText(
      find.byType(TextFormField).last,
      '98765',
    );
    await tester.ensureVisible(find.text('Login as Citizen'));
    await tester.tap(find.text('Login as Citizen'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter a valid 10-digit mobile number'),
      findsOneWidget,
    );

    // Valid 10-digit submission
    await tester.enterText(
      find.byType(TextFormField).last,
      '9876543210',
    );
    await tester.ensureVisible(find.text('Login as Citizen'));
    await tester.tap(find.text('Login as Citizen'));
    await tester.pump();
    expect(
      find.text('Please enter a valid 10-digit mobile number'),
      findsNothing,
    );
    expect(
      find.text('Citizen login API is not configured yet.'),
      findsOneWidget,
    );
  });

  testWidgets(
      'Admin and Citizen form states remain independent when switching tabs',
      (tester) async {
    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    final vm = Get.find<LoginViewModel>();
    vm.emailController.clear();
    vm.passwordController.clear();

    // Trigger Admin validation error
    await tester.ensureVisible(find.text('Login as Admin'));
    await tester.tap(find.text('Login as Admin'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email'), findsNWidgets(2));

    // Switch to Citizen, enter mobile number
    await tester.tap(find.text('Citizen'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).last, '9876543210');

    // Switch back to Admin — Admin validation state is preserved
    await tester.tap(find.text('Admin'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email'), findsNWidgets(2));
    expect(find.text('Enter your password'), findsNWidgets(2));

    // Switch back to Citizen — Citizen input is preserved
    await tester.tap(find.text('Citizen'));
    await tester.pumpAndSettle();
    expect(vm.mobileController.text, '9876543210');
  });
}
