import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';
import 'package:flutter_base_project/core/theme/extensions/app_colors_theme_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Single source of truth for how the app looks.
///
/// - Colors      -> [ColorScheme] (standard Material roles) + [AppColorsThemeExtension]
///                  (custom roles Material doesn't have, e.g. success).
/// - Typography  -> [_textTheme] (sizes & weights only, NO colors).
/// - Components  -> buttons, app bar, ... styled once here instead of per widget.
///
/// Read it in widgets through `theme_extension.dart`:
///   context.bodyLarge, context.colorScheme.primary, context.appColors.success
class AppTheme {
  const AppTheme._();

  static ThemeData get light =>
      _buildTheme(_lightColorScheme, AppColorsThemeExtension.light);

  static ThemeData get dark =>
      _buildTheme(_darkColorScheme, AppColorsThemeExtension.dark);

  // =========================
  // Color schemes
  // =========================

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.black,
    onPrimary: AppColors.white,
    secondary: AppColors.mineShaft,
    onSecondary: AppColors.white,
    error: AppColors.red,
    onError: AppColors.white,
    surface: AppColors.white,
    onSurface: AppColors.black,
    // Secondary / muted text (subtitles, captions, hints)
    onSurfaceVariant: AppColors.doveGray,
    surfaceContainerHighest: AppColors.whisper,
    outline: AppColors.geyser,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.white,
    onPrimary: AppColors.black,
    secondary: AppColors.geyser,
    onSecondary: AppColors.black,
    error: AppColors.red,
    onError: AppColors.white,
    surface: AppColors.codGray,
    onSurface: AppColors.white,
    onSurfaceVariant: AppColors.silverChalice,
    surfaceContainerHighest: AppColors.mineShaft,
    outline: AppColors.mineShaft,
  );

  // =========================
  // Theme
  // =========================

  static ThemeData _buildTheme(
    ColorScheme colorScheme,
    AppColorsThemeExtension appColorsThemeExtension,
  ) {
    final RoundedRectangleBorder buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.r),
    );
    final TextStyle? buttonTextStyle = _textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      // ThemeData merges this with the default typography, so every style
      // automatically gets onSurface color for the current brightness.
      textTheme: _textTheme,
      extensions: <ThemeExtension<dynamic>>[appColorsThemeExtension],

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: _textTheme.titleLarge?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),

      // Buttons: the button's foregroundColor always wins over textStyle's
      // color, so don't set a color here.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: Size.fromHeight(52.h),
          shape: buttonShape,
          textStyle: buttonTextStyle,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.onSurface,
          minimumSize: Size.fromHeight(52.h),
          side: BorderSide(color: colorScheme.outline),
          shape: buttonShape,
          textStyle: buttonTextStyle,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: buttonTextStyle,
        ),
      ),

      dividerTheme: DividerThemeData(color: colorScheme.outline, thickness: 1),
    );
  }

  // =========================
  // Text theme
  // =========================

  // Material 3 default sizes and weights, scaled with ScreenUtil (.sp).
  // No colors here, so ThemeData picks the right light/dark text color
  // automatically. To change color for one usage, use copyWith(color: ...).
  //
  // To use a custom font: add it under `fonts:` in pubspec.yaml and wrap
  // this with `.apply(fontFamily: 'YourFont')`.
  static TextTheme get _textTheme => TextTheme(
    displayLarge: TextStyle(fontSize: 57.sp, fontWeight: FontWeight.w400),
    displayMedium: TextStyle(fontSize: 45.sp, fontWeight: FontWeight.w400),
    displaySmall: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.w400),

    headlineLarge: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w400),
    headlineMedium: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w400),
    headlineSmall: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w400),

    titleLarge: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500),
    titleMedium: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),

    bodyLarge: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),

    labelLarge: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
    labelMedium: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
    labelSmall: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w500),
  );
}
