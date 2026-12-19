import 'package:flutter/material.dart';
import 'package:vlts_swc/widgets/common_alert_dialog.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/widgets/common_button.dart';

export 'package:vlts_swc/widgets/common_alert_dialog.dart';

/// Centralized reusable dialog helper following project styling, theme,
/// localization, and GetX conventions.
class CommonDialog {
  CommonDialog._();

  /// Displays a reusable [CommonAlertDialog] with dynamic text.
  static Future<bool?> showLogoutDialog(
    BuildContext context, {
    String? title,
    String? message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => CommonAlertDialog(
        title: title,
        message: message,
        confirmText: confirmText,
        cancelText: cancelText,
        onConfirm: onConfirm,
        onCancel: onCancel,
      ),
    );
  }

  /// Displays an attendance submission popup with **Save as Draft** and
  /// **Final Submission** (which prompts a confirmation dialog before submitting).
  static Future<void> showAttendanceSubmitDialog(
    BuildContext context, {
    required VoidCallback onSaveDraft,
    required VoidCallback onFinalSubmit,
  }) async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final action = await showDialog<int>(
      context: context,
      builder: (ctx) => CommonAlertDialog(
        title: strings.submitAttendanceTitle,
        message: strings.submitAttendanceMessage,
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonOutlinedButton(
                text: strings.saveAsDraft,
                height: 46,
                width: double.infinity,
                textColor: colorScheme.blue,
                borderColor: colorScheme.blue.withValues(alpha: 0.45),
                onPressed: () => Navigator.of(ctx).pop(1),
              ),
              const SizedBox(height: 10),
              CommonButton(
                text: strings.finalSubmission,
                height: 46,
                font_size: 14,
                onPressed: () => Navigator.of(ctx).pop(2),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(
                  strings.cancel,
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (!context.mounted || action == null) return;

    if (action == 1) {
      onSaveDraft();
      return;
    }

    if (action == 2) {
      onFinalSubmit();
      return;
    }
  }
}
