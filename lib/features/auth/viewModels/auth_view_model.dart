import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/auth/repositories/AuthRepositoryImpl.dart';

import '../repositories/auth_repository.dart';

enum LoginMode { admin, citizen }

class AuthViewModel extends BaseViewModel {
  static const int otpLength = 4;

  final AuthRepository repository;

  AuthViewModel({AuthRepository? repository, String? mobileNumber})
    : repository =
          repository ??
          (Get.isRegistered<AuthRepository>()
              ? Get.find<AuthRepository>()
              : AuthRepositoryImpl());

  final emailController = TextEditingController(text: 'super-admin');
  final passwordController = TextEditingController(text: 'Nic@2025');
  final formKey = GlobalKey<FormState>();

  // Citizen login controllers & form key (kept independent of Admin state)
  final mobileController = TextEditingController(text: "9878766540");
  final otpController = TextEditingController();
  final nameController = TextEditingController();
  final citizenFormKey = GlobalKey<FormState>();


  // Reactive UI States
  final Rx<LoginMode> selectedMode = LoginMode.admin.obs;
  final RxBool isPasswordHidden = true.obs;
  final RxBool rememberMe = true.obs;
  final RxString otpText = ''.obs;
  final RxString otpError = ''.obs;


  static String _extractMobileFromArgs(dynamic args) {
    if (args is Map && args['mobile'] is String) {
      return args['mobile'] as String;
    }
    if (args is String) {
      return args;
    }
    return '';
  }

  void switchLoginMode(LoginMode mode) {
    if (selectedMode.value == mode) return;
    selectedMode.value = mode;
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe([bool? value]) {
    rememberMe.value = value ?? !rememberMe.value;
  }

  Future<void> login() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      setLoading();

      final encryptionHelper = AESENCRYPTION();
      final salt = encryptionHelper.getSalt(5);

      // Encrypt LoginID
      final userName = encryptionHelper.aesEncryption(
        plainText: emailController.text.trim(),
      );

      // Hash password + salt, then encrypt
      final hashedPassword = encryptionHelper.getSha256(
        passwordController.text + salt,
      );
      final password = encryptionHelper.aesEncryption(
        plainText: hashedPassword,
      );
      final encryptedSalt = encryptionHelper.aesEncryption(plainText: salt);

      final result = await repository.login(
        loginId: userName,
        password: password,
        salt: encryptedSalt,
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (userData) async {
          setSuccess();
          // 1. Save data in SharedPreferences & Secure Storage
          await SharedPrefsService.saveLoginResponse(userData);
          final savedResponse = await SharedPrefsService.getLoginResponse();
          debugPrint('INFO: Login Response: ${savedResponse?.toJson()}');
          Get.offAllNamed(Routes.home);
        },
      );
    } catch (e) {
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }

  /// Navigates to local OTP verification after Citizen mobile validation.
  Future<void> loginCitizen(BuildContext context) async {

    Get.offAllNamed(
      Routes.citizenOtp,
      arguments: {'mobile': mobileController.text.trim()},
    );

    if (!(citizenFormKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      setLoading();

      final encryptionHelper = AESENCRYPTION();

      final mobileNo = encryptionHelper.aesEncryption(
        plainText: mobileController.text.trim(),
      );

      final result = await repository.getOTP(
        mobileNo: mobileNo,
        smsSignature: "",
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (userData) async {
          setSuccess();
          debugPrint('INFO: getOTP Response: ${userData.toJson()}');
          Get.offAllNamed(
            Routes.citizenOtp,
            arguments: {'mobile': mobileController.text.trim()},
          );
        },
      );
    } catch (e) {
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }

  Future<void> citizenAuthentication(
    BuildContext context) async {

    Get.offAllNamed(
      Routes.signUp,
      arguments: {
        'mobile': mobileController.text.trim(),
        'otp': otpController.text.trim(),
      },
    );

    if (!(citizenFormKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      setLoading();

      final encryptionHelper = AESENCRYPTION();

      final mobileNo = encryptionHelper.aesEncryption(
        plainText: mobileController.text.trim(),
      );

      final result = await repository.userAuthentication(
        mobileNo: mobileNo,
        otp: otpController.text.trim(),
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (userData) async {
          setSuccess();
          debugPrint(
            'INFO: citizenAuthentication Response: ${userData.toJson()}',
          );
          Get.offAllNamed(Routes.signUp);
        },
      );
    } catch (e) {
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }

  Future<void> userRegistration(BuildContext context) async {
    if (!(citizenFormKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      setLoading();

      final encryptionHelper = AESENCRYPTION();

      final mobileNo = encryptionHelper.aesEncryption(
        plainText: mobileController.text.trim(),
      );

      final result = await repository.userRegistration(
        mobileNo: mobileNo,
        otp: otpController.text.trim(),
        name: nameController.text.trim(),
      );

      result.fold(
        (failure) {
          setError(failure.message);
        },
        (userData) async {
          setSuccess();
          debugPrint('INFO: userRegistration Response: ${userData.toJson()}');
          await SharedPrefsService.saveLoginResponse(userData);
          final savedResponse = await SharedPrefsService.getLoginResponse();
          debugPrint('INFO: Login Response: ${savedResponse?.toJson()}');
          Get.offAllNamed(Routes.home);
        },
      );
    } catch (e) {
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      emailController.dispose();
      passwordController.dispose();
      mobileController.dispose();
      otpController.dispose();
      nameController.dispose();
    });
    super.onClose();
  }
}

/// Backwards compatibility alias for LoginController
typedef AuthController = AuthViewModel;
