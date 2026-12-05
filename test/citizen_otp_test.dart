import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/features/auth/repositories/auth_repository.dart';
import 'package:vlts_swc/features/auth/viewModels/auth_view_model.dart';
import 'package:vlts_swc/features/auth/views/citizen_otp_view.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/LoginModel.dart';

class _FakeOtpAuthRepository implements AuthRepository {
  @override
  Future<Either<Failure, LoginModel>> login({
    required String loginId,
    required String password,
    required String? salt,
  }) async {
    return const Left(ServerFailure(message: 'Not called'));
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
    return const Right(LoginModel(status: 200, message: 'Verified'));
  }

  @override
  Future<Either<Failure, LoginModel>> userRegistration({
    required String mobileNo,
    required String otp,
    required String name,
  }) async {
    return const Right(LoginModel(status: 200, message: 'Resent'));
  }
}

Widget _buildOtpTestApp({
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
          name: Routes.signUp,
          page: () => const Scaffold(body: Text('Sign Up Screen')),
        ),
        GetPage(
          name: Routes.home,
          page: () => const Scaffold(body: Text('Citizen Dashboard')),
        ),
      ],
      home: const CitizenOtpView(),
    ),
  );
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
    Get.put<AuthRepository>(_FakeOtpAuthRepository());
    final vm = Get.put(AuthViewModel(mobileNumber: '9876543210'));
    vm.mobileController.text = '9876543210';
  });

  tearDown(() {
    appLocale.value = const Locale('en');
    Get.reset();
  });

  testWidgets('Renders OTP input with numeric keyboard and action buttons',
      (tester) async {
    await tester.pumpWidget(_buildOtpTestApp());
    await tester.pumpAndSettle();

    expect(find.text('OTP Verification'), findsOneWidget);
    expect(
      find.text('Enter the 4-digit OTP sent to +91 9876543210'),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNWidgets(4));
    expect(find.text('Verify OTP'), findsOneWidget);
    expect(find.text('Resend OTP'), findsOneWidget);

    final fields = tester.widgetList<TextField>(find.byType(TextField));
    for (final field in fields) {
      expect(field.keyboardType, TextInputType.number);
    }
  });

  testWidgets('Supports Hindi localization and Dark theme', (tester) async {
    await tester.pumpWidget(
      _buildOtpTestApp(
        locale: const Locale('hi'),
        themeMode: ThemeMode.dark,
      ),
    );
    await tester.pumpAndSettle();

    final l10n = await AppLocalizations.delegate.load(const Locale('hi'));
    expect(find.text(l10n.otpVerification), findsOneWidget);
    expect(find.text(l10n.verifyOtp), findsOneWidget);
    expect(find.text(l10n.resendOtp), findsOneWidget);
  });

  testWidgets('Allows tapping and entering 4-digit OTP across boxes',
      (tester) async {
    await tester.pumpWidget(_buildOtpTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextField).at(0));
    await tester.pump();
    await tester.enterText(find.byType(TextField).at(0), '1');
    await tester.enterText(find.byType(TextField).at(1), '2');
    await tester.enterText(find.byType(TextField).at(2), '3');
    await tester.enterText(find.byType(TextField).at(3), '4');
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(Get.find<AuthViewModel>().otpController.text, '1234');
  });
}
