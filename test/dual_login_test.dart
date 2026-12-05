import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/features/auth/repositories/auth_repository.dart';
import 'package:vlts_swc/features/auth/viewModels/auth_view_model.dart';
import 'package:vlts_swc/features/auth/views/login_view.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/LoginModel.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<Either<Failure, LoginModel>> login({
    required String loginId,
    required String password,
    required String? salt,
  }) async {
    return const Left(ServerFailure(message: 'Not called in widget test'));
  }

  @override
  Future<Either<Failure, LoginModel>> getOTP({
    required String mobileNo,
    required String smsSignature,
  }) async {
    return const Right(LoginModel(status: 200, message: 'OTP sent'));
  }

  @override
  Future<Either<Failure, LoginModel>> userAuthentication({
    required String mobileNo,
    required String otp,
  }) async {
    return const Right(LoginModel(status: 200, message: 'Authenticated'));
  }

  @override
  Future<Either<Failure, LoginModel>> userRegistration({
    required String mobileNo,
    required String otp,
    required String name,
  }) async {
    return const Right(LoginModel(status: 200, message: 'Registered'));
  }
}

Widget _buildTestApp({
  Locale locale = const Locale('en'),
  ThemeMode themeMode = ThemeMode.light,
}) {
  appLocale.value = locale;
  return AppLocaleScope(
    notifier: appLocale,
    child: GetMaterialApp(
      locale: locale,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      getPages: [
        GetPage(
          name: Routes.citizenOtp,
          page: () => const Scaffold(body: Text('OTP Screen')),
        ),
      ],
      home: const LoginView(),
    ),
  );
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
    Get.put<AuthRepository>(_FakeAuthRepository());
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
    expect(find.text('Login'), findsOneWidget);

    final vm = Get.find<AuthViewModel>();
    expect(vm.selectedMode.value, LoginMode.admin);
    expect(find.text('Enter email'), findsOneWidget);
    expect(find.text('Enter mobile number'), findsNothing);

    await tester.tap(find.text('Citizen'));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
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
    expect(find.text(l10n.login), findsOneWidget);

    await tester.tap(find.text(l10n.citizen));
    await tester.pumpAndSettle();

    expect(find.text(l10n.enterMobileNumber), findsOneWidget);
    expect(find.text(l10n.login), findsOneWidget);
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
    await tester.enterText(find.byType(TextFormField).last, '');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Enter 10-digit mobile number'), findsNWidgets(2));

    // Short (< 10 digits) submission
    await tester.enterText(
      find.byType(TextFormField).last,
      '98765',
    );
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter a valid 10-digit mobile number'),
      findsOneWidget,
    );

    // Valid 10-digit submission navigates to OTP screen
    await tester.enterText(
      find.byType(TextFormField).last,
      '9876543210',
    );
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter a valid 10-digit mobile number'),
      findsNothing,
    );
    expect(find.text('OTP Screen'), findsOneWidget);
  });

  testWidgets(
      'Admin and Citizen form states remain independent when switching tabs',
      (tester) async {
    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    final vm = Get.find<AuthViewModel>();
    vm.emailController.clear();
    vm.passwordController.clear();

    // Trigger Admin validation error
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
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
