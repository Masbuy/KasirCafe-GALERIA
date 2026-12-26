import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';

abstract final class PembayaranStyles {
  static final cardDecoration = BoxDecoration(
    color: GaleriaColors.surface,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: GaleriaColors.borderWarm),
  );

  static final primaryButtonStyle = FilledButton.styleFrom(
    backgroundColor: GaleriaColors.espresso,
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );

  static final outlineButtonStyle = OutlinedButton.styleFrom(
    foregroundColor: GaleriaColors.espresso,
    side: const BorderSide(color: GaleriaColors.borderWarm),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );
}
