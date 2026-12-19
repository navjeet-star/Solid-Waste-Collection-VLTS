import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Centralized utility class for common operations (snackbars, dialogs, helpers).
class CommonFunctions {
  CommonFunctions._();

  /// Displays an error snackbar at the bottom of the screen.
  static void errSnackbar(
    String message, {
    String title = "Error",
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    );
  }

  /// Displays a success snackbar at the bottom of the screen.
  static void successSnackbar(
    String message, {
    String title = "Success",
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    );
  }

  /// Displays an Android/iOS native-style floating capsule toast.
  static void showToast(
    String message, {
    bool isError = true,
    Duration duration = const Duration(seconds: 2),
  }) {
    if (Get.context == null) return;

    if (Get.isSnackbarOpen == true) {
      Get.closeCurrentSnackbar();
    }

    Get.rawSnackbar(
      messageText: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: isError
          ? const Color(0xE6212121)
          : const Color(0xE61B8E56),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 25,
      margin: const EdgeInsets.fromLTRB(40, 0, 40, 36),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      duration: duration,
      animationDuration: const Duration(milliseconds: 250),
      snackStyle: SnackStyle.FLOATING,
    );
  }

  /// Displays a standard ScaffoldMessenger snackbar with BuildContext.
  static void showSnackBar(BuildContext context, String message) {
    final colorScheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: colorScheme.onPrimary),
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: colorScheme.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static Widget buildNetworkIcon({
    required String? iconUrl,
    double width = 32,
    double height = 32,
    IconData fallbackIcon = Icons.dashboard_customize_rounded,
    Color? iconColor,
  }) {

    final url = iconUrl?.trim() ?? '';

    if (url.isEmpty) {
      return Icon(fallbackIcon, size: height, color: iconColor);
    }


    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.contain,
      color: iconColor,
      colorBlendMode: iconColor != null ? BlendMode.srcIn : null,
      errorBuilder: (_, _, _) => Icon(
        fallbackIcon,
        size: height,
        color: iconColor,
      ),
    );
  }



  /// Displays a full-screen modal loading dialog that blocks user interaction.
  static void showLoader({String? message}) {
    if (Get.isDialogOpen == true) return;
    Get.dialog(
      PopScope(
        canPop: false,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  color: Get.theme.colorScheme.primary,
                ),
                if (message != null && message.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Get.theme.colorScheme.onSurface,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.4),
    );
  }

  /// Closes the full-screen loading dialog if it is open.
  static void hideLoader() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}

/// Standalone global helper functions for loaders
void showLoader({String? message}) => CommonFunctions.showLoader(message: message);
void hideLoader() => CommonFunctions.hideLoader();

/// Backwards-compatibility alias for typo 'CommonFuntions'
typedef CommonFuntions = CommonFunctions;

/// Standalone global helper function for error snackbars
void errSnackbar(String message, {String title = "Error"}) {
  CommonFunctions.errSnackbar(message, title: title);
}

/// Standalone global helper function for toasts
void showToast(String message, {bool isError = true}) {
  CommonFunctions.showToast(message, isError: isError);
}

/// Android-style logging utility for Flutter developers
class Log {
  Log._();

  /// Debug log
  static void d(String tag, dynamic message) {
    debugPrint("[$tag] (DEBUG): $message");
  }

  /// Info log
  static void i(String tag, dynamic message) {
    debugPrint("[$tag] (INFO): $message");
  }

  /// Warning log
  static void w(String tag, dynamic message) {
    debugPrint("[$tag] (WARN): $message");
  }

  /// Error log
  static void e(String tag, dynamic message) {
    debugPrint("[$tag] (ERROR): $message");
  }

}





