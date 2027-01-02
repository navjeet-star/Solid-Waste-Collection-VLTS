import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/widgets/common_button.dart';

/// Centralized reusable dialog helper following project styling, theme,
/// localization, and GetX conventions.
///
/// [CommonDialog.show] is the single generic entry point for displaying custom
/// dialogs built on [CommonAlertDialog].
class CommonDialog {
  CommonDialog._();

  /// Single reusable dialog entry point.
  ///
  /// When called with no customization parameters (e.g.
  /// `CommonDialog.showLogoutDialog(context)`), displays the styled logout
  /// confirmation dialog and logs the user out on confirmation.
  static Future<T?> showLogoutDialog<T>(
    BuildContext context, {
    String? title,
    String? message,
    IconData? icon,
    Color? iconColor,
    Color? confirmColor,
    Widget? content,
    WidgetBuilder? contentBuilder,
    List<Widget>? actions,
    List<Widget> Function(BuildContext dialogContext)? actionsBuilder,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool barrierDismissible = true,
  }) async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final isDefaultLogout = title == null &&
        message == null &&
        content == null &&
        contentBuilder == null &&
        actions == null &&
        actionsBuilder == null;

    final effectiveTitle = title ?? (isDefaultLogout ? strings.logout : null);
    final effectiveMessage =
        message ?? (isDefaultLogout ? strings.logoutConfirmationMessage : null);
    final effectiveIcon =
        icon ?? (isDefaultLogout ? Icons.logout_rounded : null);
    final effectiveConfirmColor =
        confirmColor ?? (isDefaultLogout ? colorScheme.error : null);
    final effectiveConfirmText =
        confirmText ?? (isDefaultLogout ? strings.logout : null);
    final effectiveCancelText =
        cancelText ?? (isDefaultLogout ? strings.cancel : null);

    final result = await showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (ctx) {
        final ctxStrings = ctx.l10n;
        final accentColor =
            iconColor ?? effectiveConfirmColor ?? colorScheme.primary;
        final bodyWidget = contentBuilder?.call(ctx) ?? content;
        final resolvedContent = (effectiveMessage != null &&
                effectiveMessage.isNotEmpty &&
                bodyWidget != null)
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    effectiveMessage,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 12),
                  bodyWidget,
                ],
              )
            : bodyWidget ??
                Text(
                  effectiveMessage ?? '',
                  textAlign:
                      effectiveIcon != null ? TextAlign.center : TextAlign.start,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                );

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: colorScheme.surface,
          titlePadding:
              EdgeInsets.fromLTRB(20, effectiveIcon != null ? 22 : 20, 20, 8),
          contentPadding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          actionsPadding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
          title: effectiveIcon != null
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: accentColor.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Icon(effectiveIcon, color: accentColor, size: 28),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      effectiveTitle ?? ctxStrings.confirm,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Text(
                        effectiveTitle ?? ctxStrings.confirm,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
          content: resolvedContent,
          actions: actionsBuilder?.call(ctx) ??
              actions ??
              [
                Row(
                  children: [
                    Expanded(
                      child: CommonOutlinedButton(
                        text: effectiveCancelText ?? ctxStrings.cancel,
                        height: 44,
                        textColor: colorScheme.onSurfaceVariant,
                        borderColor:
                            colorScheme.outline.withValues(alpha: 0.35),
                        onPressed: () {
                          Navigator.of(ctx).pop(false);
                          onCancel?.call();
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                effectiveConfirmColor ?? colorScheme.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(ctx).pop(true);
                            onConfirm?.call();
                          },
                          child: Text(
                            effectiveConfirmText ?? ctxStrings.confirm,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
        );
      },
    );

    if (isDefaultLogout && result == true && onConfirm == null) {
      await SharedPrefsService.logout();
      Get.offAllNamed(Routes.login);
    }

    return result;
  }

  /// Displays an attendance submission popup with **Save as Draft** and
  /// **Final Submission** options.
  static Future<void> showAttendanceSubmitDialog(
    BuildContext context, {
    required VoidCallback onSaveDraft,
    required VoidCallback onFinalSubmit,
  }) async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final action = await showLogoutDialog<int>(
      context,
      title: strings.submitAttendanceTitle,
      message: strings.submitAttendanceMessage,
      actionsBuilder: (ctx) => [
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

  /// Displays a reusable remark input popup for updating a single
  /// already-finalized employee attendance record.
  static Future<void> showAttendanceRemarkDialog(
    BuildContext context, {
    required String employeeName,
    required ValueChanged<String> onSubmit,
    VoidCallback? onCancel,
  }) async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final controller = TextEditingController();

    final remark = await showLogoutDialog<String>(
      context,
      title: strings.remark,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Text(
              employeeName,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10),

          TextField(
            controller: controller,
            maxLines: 3,
            minLines: 2,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: strings.enterRemark,
              filled: true,
              fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),
        ],
      ),
      actionsBuilder: (ctx) => [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(
                  strings.cancel,
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CommonButton(
                text: strings.submit,
                height: 42,
                font_size: 13.5,
                onPressed: () {
                  final text = controller.text.trim();
                  if (text.isEmpty) {
                    showToast(strings.pleaseEnterRemark);
                    return;
                  }
                  Navigator.of(ctx).pop(text);
                },
              ),
            ),
          ],
        ),
      ],
    );

    if (remark != null && remark.isNotEmpty) {
      onSubmit(remark);
    } else {
      onCancel?.call();
    }
    Future.delayed(const Duration(milliseconds: 300), controller.dispose);
  }

  /// Displays a styled delete confirmation dialog and returns `true` when
  /// confirmed.
  static Future<bool> showDeleteConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
  }) async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final confirmed = await showLogoutDialog<bool>(
      context,
      title: title,
      message: message,
      icon: Icons.delete_outline_rounded,
      confirmColor: colorScheme.error,
      confirmText: confirmText ?? strings.delete,
      cancelText: cancelText ?? strings.cancel,
      onConfirm: onConfirm,
    );

    return confirmed == true;
  }
}
