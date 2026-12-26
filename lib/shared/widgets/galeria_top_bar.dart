import 'package:flutter/material.dart';

import '../../core/constants/galeria_constants.dart';
import '../../core/theme/galeria_colors.dart';

class GaleriaTopBar extends StatelessWidget {
  final String roleLabel;
  final String shiftLabel;

  const GaleriaTopBar({
    super.key,
    this.roleLabel = GaleriaConstants.roleKasir,
    this.shiftLabel = GaleriaConstants.shiftLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: GaleriaColors.surface,
        border: Border(bottom: BorderSide(color: GaleriaColors.borderWarm)),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: GaleriaColors.espresso,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.coffee, color: Colors.white, size: 17),
          ),
          const SizedBox(width: 10),
          const Text(
            GaleriaConstants.brandName,
            style: TextStyle(
              color: GaleriaColors.espresso,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
              fontSize: 15,
            ),
          ),
          const SizedBox(width: 10),
          const Text('/', style: TextStyle(color: GaleriaColors.textMuted)),
          const SizedBox(width: 10),
          const Text(
            GaleriaConstants.shopSubtitle,
            style: TextStyle(color: GaleriaColors.textMuted, fontSize: 13),
          ),
          const Spacer(),
          Text(
            shiftLabel,
            style: const TextStyle(
              color: GaleriaColors.textMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: GaleriaColors.infoTint,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              roleLabel,
              style: const TextStyle(
                color: GaleriaColors.espresso,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
