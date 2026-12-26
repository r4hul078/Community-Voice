import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Shared text styles. The font family comes from [AppTheme], so these only
/// set size, weight and colour.
class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Poppins';

  static const TextStyle display = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.4,
  );

  static const TextStyle headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.ink,
  );

  static const TextStyle title = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    height: 1.25,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.body,
    height: 1.45,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 14.5,
    color: AppColors.muted,
    height: 1.4,
  );

  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static const TextStyle fieldLabel = TextStyle(fontWeight: FontWeight.bold);

  static const TextStyle caption = TextStyle(
    fontSize: 12.5,
    color: AppColors.muted,
  );

  static const TextStyle logo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.3,
  );
}
