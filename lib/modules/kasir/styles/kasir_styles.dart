import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';

abstract final class KasirStyles {
  static final cardDecoration = BoxDecoration(
    color: GaleriaColors.surface,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: GaleriaColors.borderWarm),
  );

  static final cartDecoration = BoxDecoration(
    color: GaleriaColors.surface,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: GaleriaColors.borderWarm),
  );

  static final primaryButtonStyle = FilledButton.styleFrom(
    backgroundColor: GaleriaColors.espresso,
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}
