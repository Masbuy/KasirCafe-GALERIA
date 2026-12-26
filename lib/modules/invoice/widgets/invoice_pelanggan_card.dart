import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../models/invoice_model.dart';
import '../styles/invoice_styles.dart';

class InvoicePelangganCard extends StatelessWidget {
  final InvoiceData data;

  const InvoicePelangganCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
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
            'INVOICE PENJUALAN',
            style: TextStyle(
              color: GaleriaColors.espressoSoft,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const Divider(height: 22),
          _kv('No. invoice', data.nomorTransaksi),
          _kv('Jenis layanan', data.jenisLayanan),
          _kv('Kasir', data.namaKasir),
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
                  Expanded(
                    child: Text(
                      it.namaProduk,
                      style: const TextStyle(
                        color: GaleriaColors.espresso,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    CurrencyFormatter.rupiah(it.subtotal),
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
          _kv('Metode', data.metodePembayaran, mutedKey: true),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text(
                'Total dibayar',
                style: TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                CurrencyFormatter.rupiah(data.totalDibayar),
                style: const TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Terima kasih sudah mampir!',
            style: TextStyle(color: GaleriaColors.textMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _kv(String key, String value, {bool mutedKey = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Text(
          key,
          style: TextStyle(
            color: mutedKey
                ? GaleriaColors.textMuted
                : GaleriaColors.espressoSoft,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            color: GaleriaColors.espresso,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
