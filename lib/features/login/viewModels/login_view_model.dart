import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/login/repositories/LoginRepositoryImpl.dart';
import '../repositories/login_repository.dart';

/// Supported user roles on the login screen.
enum LoginMode { admin, citizen }

/// MVVM ViewModel for the Login screen.
/// Extends [BaseViewModel] for centralized loading and error states.
class LoginViewModel extends BaseViewModel {
  final LoginRepository repository;

  LoginViewModel({LoginRepository? repository})
      : repository = repository ??
            (Get.isRegistered<LoginRepository>()
                ? Get.find<LoginRepository>()
                : LoginRepositoryImpl());

  final emailController = TextEditingController(text: 'super-admin');
  final passwordController = TextEditingController(text: 'Nic@2025');
  final formKey = GlobalKey<FormState>();

  // Citizen login controllers & form key (kept independent of Admin state)
  final mobileController = TextEditingController();
  final citizenFormKey = GlobalKey<FormState>();

  // Reactive UI States
  final Rx<LoginMode> selectedMode = LoginMode.admin.obs;
  final RxBool isPasswordHidden = true.obs;
  final RxBool rememberMe = true.obs;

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

      // Centralized API call via repository:
      // - Pre-flight internet check, BaseApiResponse status check, and user-facing error toasts
      //   are all handled centrally by safeApiCall.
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

  /// Placeholder Citizen login action until Citizen auth API is available.
  Future<void> loginCitizen(BuildContext context) async {
    if (!(citizenFormKey.currentState?.validate() ?? false)) {
      return;
    }
    CommonFunctions.showSnackBar(
      context,
      context.l10n.citizenLoginUnavailable,
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    mobileController.dispose();
    super.onClose();
  }
}

/// Backwards compatibility alias for LoginController
typedef LoginController = LoginViewModel;
