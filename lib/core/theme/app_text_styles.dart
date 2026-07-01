import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const titleLarge = TextStyle(
    color: AppColors.navy,
    fontSize: 28,
    fontWeight: FontWeight.w800,
    height: 1.35,
  );

  static const titleMedium = TextStyle(
    color: AppColors.navy,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    height: 1.35,
  );

  static const body = TextStyle(
    color: AppColors.mutedText,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 1.6,
  );

  static const button = TextStyle(
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );
}
