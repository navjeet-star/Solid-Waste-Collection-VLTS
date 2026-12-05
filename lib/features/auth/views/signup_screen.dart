import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/auth/viewModels/auth_view_model.dart';
import 'package:vlts_swc/widgets/LanguageSelector.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';
import 'package:vlts_swc/widgets/theme_toggle_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  late final AuthViewModel _authController;

  @override
  void initState() {
    super.initState();
    _authController = Get.isRegistered<AuthViewModel>()
        ? Get.find<AuthViewModel>()
        : Get.put(AuthViewModel());
  }

  void _handleSignUp() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final strings = context.l10n;

    CommonFunctions.showSnackBar(context, strings.signUpSuccessfully);

    Get.offAllNamed(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          physics: const BouncingScrollPhysics(),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Top Bar with Back Button, Theme Switcher & Language Selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: colorScheme.outline.withValues(alpha: 0.4),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          ThemeToggleButton(),
                          SizedBox(width: 2),
                          LanguageSelector(),
                        ],
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 20),

                // Header Info
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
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
                          Icons.person_add_rounded,
                          color: colorScheme.onPrimary,
                          size: 36,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        strings.createAccount,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        strings.signUpToGetStarted,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // Sign Up Form Card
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
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Name
                      CommonText(
                        text: strings.enterFullName,
                        prefixIcon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 8),
                      CommonTextField(
                        controller: _authController.nameController,
                        hintText: strings.enterYourFullName,
                        prefixIcon: Icons.badge_outlined,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return strings.enterYourFullName;
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      // Sign Up Button
                      CommonButton(
                        text: strings.signUp,
                        onPressed: _handleSignUp,
                      ),

                      const SizedBox(height: 16),

                    ],
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

