import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../models/pembayaran_model.dart';

class MetodeSelectorCard extends StatelessWidget {
  final MetodePembayaran selected;
  final ValueChanged<MetodePembayaran> onSelect;

  const MetodeSelectorCard({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _option(
            value: MetodePembayaran.qris,
            icon: Icons.qr_code_2,
            label: 'QRIS',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _option(
            value: MetodePembayaran.tunai,
            icon: Icons.payments_outlined,
            label: 'Tunai',
          ),
        ),
      ],
    );
  }

  Widget _option({
    required MetodePembayaran value,
    required IconData icon,
    required String label,
  }) {
    final isSelected = selected == value;
    return InkWell(
      onTap: () => onSelect(value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: GaleriaColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? GaleriaColors.espresso
                : GaleriaColors.borderWarm,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: GaleriaColors.espresso, size: 20),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                color: GaleriaColors.espresso,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
