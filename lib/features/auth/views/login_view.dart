import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import '../../../app/routes/app_pages.dart';
import '../../../core/app_locale.dart';
import '../../../widgets/LanguageSelector.dart';
import '../../../widgets/common_button.dart';
import '../../../widgets/common_text.dart';
import '../../../widgets/common_text_field.dart';
import '../../../widgets/theme_toggle_button.dart';
import '../../../widgets/user_type_switch.dart';
import '../viewModels/auth_view_model.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthViewModel());

    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Stack(
        children: [
          SafeArea(
            child: Stack(
              children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: colorScheme.outline.withValues(alpha: 0.4),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ThemeToggleButton(),
                            SizedBox(width: 2),
                            LanguageSelector(),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Brand Icon & Identity
                    Center(
                      child: Column(
                        children: [
                          // Dual Layered Green Shield / Vehicle Badge
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              // Outer Glow Ring
                              Container(
                                width: 104,
                                height: 104,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: colorScheme.primary.withValues(alpha: 0.12),
                                ),
                              ),
                              // Inner Icon Card
                              Container(
                                width: 84,
                                height: 84,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      colorScheme.primary,
                                      colorScheme.primary.withValues(alpha: 0.85),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colorScheme.primary.withValues(alpha: 0.35),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.local_shipping_rounded,
                                  color: colorScheme.onPrimary,
                                  size: 42,
                                ),
                              ),
                              // Small GPS location badge
                              Positioned(
                                bottom: 4,
                                right: 4,
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surface,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: colorScheme.primary,
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.gps_fixed_rounded,
                                    color: colorScheme.primary,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          // Enterprise System Tag
                          Text(
                            strings.appTitle.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: colorScheme.primary,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),

                          SizedBox(height: 36),

                          // Subtitle
                          Text(
                            strings.loginToYourAccount,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Login Card Container
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: colorScheme.outline.withValues(alpha: 0.5),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.shadow.withValues(alpha: 0.06),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => UserTypeSwitch<LoginMode>(
                              selectedValue: controller.selectedMode.value,
                              onChanged: controller.switchLoginMode,
                              options: [
                                UserTypeOption(
                                  value: LoginMode.admin,
                                  label: strings.admin,
                                ),
                                UserTypeOption(
                                  value: LoginMode.citizen,
                                  label: strings.citizen,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Obx(() {
                            final isAdmin = controller.selectedMode.value == LoginMode.admin;
                            return Column(
                              children: [
                                Visibility(
                                  visible: isAdmin,
                                  maintainState: true,
                                  child: _buildAdminForm(context, controller),
                                ),
                                Visibility(
                                  visible: !isAdmin,
                                  maintainState: true,
                                  child: _buildCitizenForm(context, controller),
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                    ),

                    SizedBox(height: 36),

                    // Official Trust & Footer Info
                    Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.verified_user_rounded,
                                size: 16,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                strings.departmentName,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            strings.footerTagline,
                            style: TextStyle(
                              fontSize: 11,
                              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (!controller.isLoading.value) {
            return const SizedBox.shrink();
          }
          return Positioned.fill(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.35),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }),
      ],
    ),
  );
  }

  Widget _buildAdminForm(BuildContext context, AuthViewModel controller) {
    final colorScheme = Theme.of(context).colorScheme;
    final strings = context.l10n;

    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: strings.enterEmail,
            prefixIcon: Icons.email_outlined,
          ),

          const SizedBox(height: 8),

          CommonTextField(
            controller: controller.emailController,
            hintText: strings.enterYourEmail,
            prefixIcon: Icons.badge_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return strings.enterYourEmail;
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          CommonText(
            text: strings.enterPassword,
            prefixIcon: Icons.lock_outline_rounded,
          ),

          const SizedBox(height: 8),

          Obx(
            () => CommonTextField(
              controller: controller.passwordController,
              hintText: strings.enterYourPassword,
              prefixIcon: Icons.key_outlined,
              obscureText: controller.isPasswordHidden.value,
              textInputAction: TextInputAction.done,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return strings.enterYourPassword;
                }
                return null;
              },
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isPasswordHidden.value
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: colorScheme.onSurfaceVariant,
                  size: 20,
                ),
                onPressed: controller.togglePasswordVisibility,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: controller.toggleRememberMe,
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 20,
                        width: 20,
                        child: Obx(
                          () => Checkbox(
                            value: controller.rememberMe.value,
                            activeColor: colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            onChanged: controller.toggleRememberMe,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        strings.rememberMe,
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  CommonFunctions.showSnackBar(
                    context,
                    strings.forgotPasswordPrompt,
                  );
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  strings.forgotPassword,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Obx(
            () => CommonButton(
              text: strings.login,
              onPressed: controller.isLoading.value ? null : controller.login,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                strings.dontHaveAccount,
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              TextButton(
                onPressed: () {
                  Get.toNamed(Routes.signUp);
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  strings.signUp,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCitizenForm(BuildContext context,
      AuthViewModel controller) {
    final colorScheme = Theme.of(context).colorScheme;
    final strings = context.l10n;

    return Form(
      key: controller.citizenFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: strings.enterMobileNumber,
            prefixIcon: Icons.phone_android_rounded,
          ),

          const SizedBox(height: 8),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.5),
                    width: 1.2,
                  ),
                ),
                child: Text(
                  '+91 ',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CommonTextField(
                  controller: controller.mobileController,
                  hintText: strings.enterYourMobileNumber,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  maxLength: 10,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return strings.enterYourMobileNumber;
                    }
                    if (!RegExp(r'^\d{10}$').hasMatch(trimmed)) {
                      return strings.invalidMobileNumber;
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Obx(
            () => CommonButton(
              text: strings.login,
              onPressed: controller.isLoading.value
                  ? null
                  : () => controller.loginCitizen(context),
            ),
          ),
        ],
      ),
    );
  }
}

/// Backwards compatibility alias for LoginScreen
typedef LoginScreen = LoginView;

