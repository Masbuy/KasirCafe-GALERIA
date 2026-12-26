import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../shared/widgets/galeria_app_shell.dart';
import '../controllers/invoice_controller.dart';
import '../styles/invoice_styles.dart';
import '../widgets/invoice_pelanggan_card.dart';

class InvoicePelangganPage extends StatelessWidget {
  final InvoiceController controller;
  final VoidCallback onKembali;
  final VoidCallback onLihatTiketBarista;

  const InvoicePelangganPage({
    super.key,
    required this.controller,
    required this.onKembali,
    required this.onLihatTiketBarista,
  });

  @override
  Widget build(BuildContext context) {
    final data = controller.data;
    return GaleriaAppShell(
      kasirName: data.namaKasir,
      activeNavIndex: 0,
      onTapKasir: onKembali,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(48, 32, 48, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: onKembali,
              child: const Text(
                '← Kembali',
                style: TextStyle(
                  color: GaleriaColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'KASIR / PRATINJAU STRUK',
              style: TextStyle(
                color: GaleriaColors.textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Invoice pelanggan',
              style: TextStyle(
                color: GaleriaColors.espresso,
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Untuk pelanggan · Bukti pembayaran',
              style: TextStyle(color: GaleriaColors.textMuted),
            ),
            const SizedBox(height: 22),
            InvoicePelangganCard(data: data),
            const SizedBox(height: 16),
            SizedBox(
              width: 620,
              height: 48,
              child: FilledButton(
                style: InvoiceStyles.actionButtonStyle,
                onPressed: onLihatTiketBarista,
                child: const Text('Lihat tiket barista →'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
