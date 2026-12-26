import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../models/pembayaran_model.dart';
import '../styles/pembayaran_styles.dart';

class PembayaranSuksesCard extends StatelessWidget {
  final PembayaranHasil hasil;
  final VoidCallback onInvoicePelanggan;
  final VoidCallback onTiketBarista;
  final VoidCallback onPesananBaru;
  final VoidCallback? onLihatRiwayat;

  const PembayaranSuksesCard({
    super.key,
    required this.hasil,
    required this.onInvoicePelanggan,
    required this.onTiketBarista,
    required this.onPesananBaru,
    this.onLihatRiwayat,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 560,
      padding: const EdgeInsets.all(32),
      decoration: PembayaranStyles.cardDecoration,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: GaleriaColors.successBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.check,
                color: GaleriaColors.successFg,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'PESANAN ${hasil.nomorTransaksi}',
            style: const TextStyle(
              color: GaleriaColors.espressoSoft,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pembayaran berhasil',
            style: TextStyle(
              color: GaleriaColors.espresso,
              fontSize: 32,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Transaksi tersimpan di riwayat. Kedua struk siap ditinjau.',
            style: TextStyle(color: GaleriaColors.textMuted),
          ),
          const Divider(height: 28),
          Row(
            children: [
              const Text(
                'Total dibayar',
                style: TextStyle(
                  color: GaleriaColors.espresso,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                CurrencyFormatter.rupiah(hasil.totalDibayar),
                style: const TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text(
                'Metode',
                style: TextStyle(color: GaleriaColors.textMuted),
              ),
              const Spacer(),
              Text(
                hasil.metodeLabel,
                style: const TextStyle(
                  color: GaleriaColors.espresso,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Divider(height: 28),
          SizedBox(
            height: 46,
            child: OutlinedButton.icon(
              style: PembayaranStyles.outlineButtonStyle,
              onPressed: onInvoicePelanggan,
              icon: const Icon(Icons.receipt_long_outlined, size: 18),
              label: const Text('Invoice pelanggan →'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 46,
            child: OutlinedButton.icon(
              style: PembayaranStyles.outlineButtonStyle,
              onPressed: onTiketBarista,
              icon: const Icon(Icons.coffee_outlined, size: 18),
              label: const Text('Tiket pesanan barista →'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: FilledButton(
              style: PembayaranStyles.primaryButtonStyle,
              onPressed: onPesananBaru,
              child: const Text('Pesanan baru'),
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: TextButton(
              onPressed: onLihatRiwayat,
              child: const Text(
                'Lihat riwayat',
                style: TextStyle(
                  color: GaleriaColors.espressoSoft,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
