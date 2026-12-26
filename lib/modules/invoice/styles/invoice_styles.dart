import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';

abstract final class InvoiceStyles {
  static final receiptCardDecoration = BoxDecoration(
    color: GaleriaColors.surface,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: GaleriaColors.borderWarm),
  );

  static final actionButtonStyle = FilledButton.styleFrom(
    backgroundColor: GaleriaColors.espresso,
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );
}
