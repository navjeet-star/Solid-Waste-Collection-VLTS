import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/login/repositories/AuthRepositoryImpl.dart';
import '../repositories/auth_repository.dart';

enum LoginMode { admin, citizen }


class AuthViewModel extends BaseViewModel {
  static const int otpLength = 4;

  final AuthRepository repository;
  final String mobileNumber;

  AuthViewModel({AuthRepository? repository, String? mobileNumber})
      : repository = repository ??
            (Get.isRegistered<AuthRepository>()
                ? Get.find<AuthRepository>()
                : AuthRepositoryImpl()),
        mobileNumber = mobileNumber ?? _extractMobileFromArgs(Get.arguments);

  final emailController = TextEditingController(text: 'super-admin');
  final passwordController = TextEditingController(text: 'Nic@2025');
  final formKey = GlobalKey<FormState>();

  // Citizen login controllers & form key (kept independent of Admin state)
  final mobileController = TextEditingController();
  final citizenFormKey = GlobalKey<FormState>();

  // OTP controllers & focus nodes
  final List<TextEditingController> otpControllers =
      List.generate(otpLength, (_) => TextEditingController());
  final List<FocusNode> focusNodes =
      List.generate(otpLength, (_) => FocusNode());

  // Reactive UI States
  final Rx<LoginMode> selectedMode = LoginMode.admin.obs;
  final RxBool isPasswordHidden = true.obs;
  final RxBool rememberMe = true.obs;
  final RxString otpError = ''.obs;

  String get enteredOtp => otpControllers.map((c) => c.text.trim()).join();

  void onOtpDigitChanged(int index, String value) {
    if (otpError.value.isNotEmpty) {
      otpError.value = '';
    }

    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'\D'), '');
      for (var i = 0; i < otpLength; i++) {
        otpControllers[i].text = i < digits.length ? digits[i] : '';
      }
      final nextIndex =
          digits.length >= otpLength ? otpLength - 1 : digits.length;
      if (digits.length >= otpLength) {
        focusNodes[nextIndex].unfocus();
      } else {
        focusNodes[nextIndex].requestFocus();
      }
      return;
    }

    if (value.length == 1) {
      if (index < otpLength - 1) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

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
          Get.offAllNamed(Routes.citizenOtp);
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


  Future<void> citizenAuthentication
      (BuildContext context) async {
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
        otp: enteredOtp,
      );

      result.fold(
            (failure) {
          setError(failure.message);
        },
            (userData) async {
          setSuccess();
          debugPrint('INFO: citizenAuthentication Response: ${userData.toJson()}');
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



  Future<void> userRegistration
      (BuildContext context) async {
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
        otp: enteredOtp,
        name: ""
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
    emailController.dispose();
    passwordController.dispose();
    mobileController.dispose();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}

/// Backwards compatibility alias for LoginController
typedef AuthController = AuthViewModel;
