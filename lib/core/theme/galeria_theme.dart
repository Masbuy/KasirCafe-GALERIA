import 'package:flutter/material.dart';

import 'galeria_colors.dart';

abstract final class GaleriaTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: GaleriaColors.canvas,
      colorScheme: ColorScheme.fromSeed(
        seedColor: GaleriaColors.espresso,
        primary: GaleriaColors.espresso,
        surface: GaleriaColors.surface,
      ),
    );
  }
}
