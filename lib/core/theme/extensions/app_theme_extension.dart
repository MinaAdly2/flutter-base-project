import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/theme/extensions/app_colors_theme_extension.dart';

extension AppThemeExtension on BuildContext {
  ThemeData get themeData => Theme.of(this);

  TextTheme get textTheme => themeData.textTheme;

  /// Standard Material colors for the current theme (light / dark).
  /// e.g. context.colorScheme.primary, .error, .onSurfaceVariant
  ColorScheme get colorScheme => themeData.colorScheme;

  /// Custom app colors for the current theme, e.g. context.appColors.success
  AppColorsThemeExtension get appColorsThemeExtension =>
      themeData.extension<AppColorsThemeExtension>()!;

  bool get isDarkMode => themeData.brightness == Brightness.dark;

  /// Display styles — the largest text on screen, reserved for short,
  /// high-impact content like hero numbers or splash headlines.

  TextStyle? get displayLarge => textTheme.displayLarge;
  TextStyle? get displayMedium => textTheme.displayMedium;
  TextStyle? get displaySmall => textTheme.displaySmall;

  /// Headline styles — high-emphasis text for section or screen headers,
  /// smaller than Display but still meant to stand out at a glance.

  TextStyle? get headlineLarge => textTheme.headlineLarge;
  TextStyle? get headlineMedium => textTheme.headlineMedium;
  TextStyle? get headlineSmall => textTheme.headlineSmall;

  /// Title styles — medium-emphasis text for shorter strings like
  /// list item titles, dialog titles, and card headers.

  TextStyle? get titleLarge => textTheme.titleLarge;
  TextStyle? get titleMedium => textTheme.titleMedium;
  TextStyle? get titleSmall => textTheme.titleSmall;

  /// Body styles — the default styles for longer-form, readable text
  /// such as paragraphs, descriptions, and general UI copy.

  TextStyle? get bodyLarge => textTheme.bodyLarge;
  TextStyle? get bodyMedium => textTheme.bodyMedium;
  TextStyle? get bodySmall => textTheme.bodySmall;

  /// Label styles — the smallest text, used for buttons, chips,
  /// captions, and other compact UI elements.

  TextStyle? get labelLarge => textTheme.labelLarge;
  TextStyle? get labelMedium => textTheme.labelMedium;
  TextStyle? get labelSmall => textTheme.labelSmall;
}
