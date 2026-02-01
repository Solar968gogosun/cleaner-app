import 'package:flutter/material.dart';

import '../constants/app_config.dart';
import '../constants/theme_constants.dart';

class AppErrorHandler {
  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(AppConfig.scaffoldMessengerKey.currentContext!)
        .showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: AppColors.textOnPrimary),
            const SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
        ),
        margin: const EdgeInsets.all(AppDimensions.spacingMd),
      ),
    );
  }

  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(AppConfig.scaffoldMessengerKey.currentContext!)
        .showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: AppColors.textOnPrimary),
            const SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
        ),
        margin: const EdgeInsets.all(AppDimensions.spacingMd),
      ),
    );
  }

  static void showWarning(BuildContext context, String message) {
    ScaffoldMessenger.of(AppConfig.scaffoldMessengerKey.currentContext!)
        .showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.warning_amber, color: AppColors.textPrimary),
            const SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.warning,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
        ),
        margin: const EdgeInsets.all(AppDimensions.spacingMd),
      ),
    );
  }

  static void showInfo(BuildContext context, String message) {
    ScaffoldMessenger.of(AppConfig.scaffoldMessengerKey.currentContext!)
        .showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.info_outline, color: AppColors.textOnPrimary),
            const SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.info,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
        ),
        margin: const EdgeInsets.all(AppDimensions.spacingMd),
      ),
    );
  }

  static void showLoading(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: AppDimensions.spacingMd),
            Text(message),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
        ),
      ),
    );
  }

  static void hideLoading(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }
}

class LoadingOverlay {
  static final LoadingOverlay _instance = LoadingOverlay._internal();
  factory LoadingOverlay() => _instance;
  LoadingOverlay._internal();

  bool _isShowing = false;

  void show(BuildContext context, [String message = '載入中...']) {
    if (_isShowing) return;
    _isShowing = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: AppDimensions.spacingMd),
              Text(message),
            ],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
          ),
        ),
      ),
    );
  }

  void hide() {
    if (_isShowing) {
      _isShowing = false;
      if (AppConfig.navigatorKey.currentContext != null) {
        if (Navigator.of(AppConfig.navigatorKey.currentContext!).canPop()) {
          Navigator.of(AppConfig.navigatorKey.currentContext!).pop();
        }
      }
    }
  }
}
