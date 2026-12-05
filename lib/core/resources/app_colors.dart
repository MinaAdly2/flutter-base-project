import 'package:flutter/material.dart';

/// to control all colors, app theme, without any need to dig into code
/// any new color or existing color will have a const with its value
/// there is a stand alone variable for any widget, text, image or icon
///
/// All name colors according to https://chir.ag/projects/name-that-color
///   100% - FF
///   95% - F2
///   90% - E6
///   85% - D9
///   80% - CC
///   75% - BF
///   70% - B3
///   65% - A6
///   60% - 99
///   55% - 8C
///   50% - 80
///   45% - 73
///   40% - 66
///   35% - 59
///   30% - 4D
///   25% - 40
///   20% - 33
///   15% - 26
///   10% - 1A
///   5% - 0D
///   0% - 00

class AppColors {
  const AppColors._();

  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color grey = Colors.grey;
  static const Color transparent = Colors.transparent;
  static const Color red = Colors.red;

  static const Color primary = black;
  static const Color secondary = white;

  static const Color whisper = Color(0xffEBEBF4);
  static const Color wildSand = Color(0xffEBEBF4);
  static const Color geyser = Color(0xffDEE2E6);
  static const Color doveGray = Color(0xff6B6B6B);
  static const Color silverChalice = Color(0xffA3A3A3);
  static const Color mineShaft = Color(0xff2B2B2B);
  static const Color codGray = Color(0xff121212);

  // =========================
  // Status (used by AppColorsExtension, light / dark variants)
  // =========================
  static const Color successLight = Color(0xff2E7D32);
  static const Color successDark = Color(0xff81C784);
  static const Color warningLight = Color(0xffED6C02);
  static const Color warningDark = Color(0xffFFB74D);

  // =========================
  // Pagination
  // =========================
  static const paginationLoadingBackground = white;

  // =========================
  // Bottom Sheet
  // =========================

  static const Color bottomSheetDivider = grey;
  static const Color bottomSheetCloseIconBackground = grey;
  static const Color bottomSheetCloseIcon = grey;

  // =========================
  // Bottom Sheet
  // =========================
  static const Color shimmerBase = whisper;
  static const Color shimmerHighlight = wildSand;

  // =========================
  // Text Form Field
  // =========================
  static const Color hintTextColor = grey;
  static const Color cursorColor = geyser;
  static const Color enabledAppFormFieldBorder = geyser;
  static const Color formFieldErrorBorder = red;
  static const Color formFieldFocusBorder = geyser;
}
