import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';

/// Custom color roles that [ColorScheme] doesn't have (success, warning, ...).
///
/// Each role has a light and a dark value, and the right one is picked
/// automatically from the current theme:
///   Text('Saved', style: context.bodyMedium?.copyWith(color: context.appColors.success))
///
/// To add a role: add a field, give it a value in [light] and [dark],
/// then add it to [copyWith] and [lerp].
@immutable
class AppColorsThemeExtension extends ThemeExtension<AppColorsThemeExtension> {
  final Color success;
  final Color warning;

  const AppColorsThemeExtension({required this.success, required this.warning});

  static const AppColorsThemeExtension light = AppColorsThemeExtension(
    success: AppColors.successLight,
    warning: AppColors.warningLight,
  );

  static const AppColorsThemeExtension dark = AppColorsThemeExtension(
    success: AppColors.successDark,
    warning: AppColors.warningDark,
  );

  @override
  AppColorsThemeExtension copyWith({Color? success, Color? warning}) {
    return AppColorsThemeExtension(
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppColorsThemeExtension lerp(
    ThemeExtension<AppColorsThemeExtension>? other,
    double t,
  ) {
    if (other is! AppColorsThemeExtension) return this;
    return AppColorsThemeExtension(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}
