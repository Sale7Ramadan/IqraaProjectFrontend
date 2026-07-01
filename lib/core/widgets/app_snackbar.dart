import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';

class AppSnackBar {
  const AppSnackBar._();

  static void success(BuildContext context, String message) {
    _show(context, message, AppColors.success);
  }

  static void error(BuildContext context, String message) {
    _show(context, message, AppColors.danger);
  }

  static void info(BuildContext context, String message) {
    _show(context, message, AppColors.primaryBlue);
  }

  static void _show(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message, textDirection: TextDirection.rtl),
          backgroundColor: color,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}
