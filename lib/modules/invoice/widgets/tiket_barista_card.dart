// tiket_barista_card.dart
import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../controllers/invoice_controller.dart';
import '../styles/invoice_styles.dart';

class TiketBaristaCard extends StatelessWidget {
  final InvoiceController controller;

  const TiketBaristaCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final data = controller.data;
    return Container(
      width: 620,
      padding: const EdgeInsets.all(24),
      decoration: InvoiceStyles.receiptCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.coffee, color: GaleriaColors.espresso, size: 18),
              SizedBox(width: 8),
              Text(
                'GALERIA',
                style: TextStyle(
                  color: GaleriaColors.espresso,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'PESANAN BARISTA',
            style: TextStyle(
              color: GaleriaColors.espressoSoft,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const Divider(height: 22),
          _row('No. pesanan', data.nomorTransaksi),
          _row('Jenis layanan', data.jenisLayanan),
          const Divider(height: 22),
          ...data.items.map(
            (it) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Text(
                    '${it.jumlah} × ',
                    style: const TextStyle(
                      color: GaleriaColors.espresso,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    it.namaProduk,
                    style: const TextStyle(
                      color: GaleriaColors.espresso,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 22),
          Row(
            children: [
              const Text(
                'Jumlah item',
                style: TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '${controller.totalJumlahItem}',
                style: const TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Siapkan sesuai jumlah pada tiap baris.',
            style: TextStyle(color: GaleriaColors.textMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _row(String k, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Text(k, style: const TextStyle(color: GaleriaColors.espressoSoft)),
        const Spacer(),
        Text(
          v,
          style: const TextStyle(
            color: GaleriaColors.espresso,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
