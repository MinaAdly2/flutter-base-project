import 'package:flutter/material.dart';

extension ScreenSizerExtension on BuildContext {
  Size get _screenSize => MediaQuery.sizeOf(this);

  double get width => _screenSize.width;
  double get height => _screenSize.height;

  Orientation get orientation => MediaQuery.orientationOf(this);

  bool get isPortrait => orientation == Orientation.portrait;
  bool get isLandscape => orientation == Orientation.landscape;
}
