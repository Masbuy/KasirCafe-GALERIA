import 'package:flutter/material.dart';

import '../../../shared/widgets/galeria_app_shell.dart';
import '../models/pembayaran_model.dart';
import '../widgets/pembayaran_sukses_card.dart';

class PembayaranBerhasilPage extends StatelessWidget {
  final PembayaranHasil hasil;
  final VoidCallback onInvoicePelanggan;
  final VoidCallback onTiketBarista;
  final VoidCallback onPesananBaru;
  final VoidCallback? onLihatRiwayat;

  const PembayaranBerhasilPage({
    super.key,
    required this.hasil,
    required this.onInvoicePelanggan,
    required this.onTiketBarista,
    required this.onPesananBaru,
    this.onLihatRiwayat,
  });

  @override
  Widget build(BuildContext context) {
    return GaleriaAppShell(
      kasirName: hasil.namaKasir,
      activeNavIndex: 0,
      onTapKasir: onPesananBaru,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: PembayaranSuksesCard(
            hasil: hasil,
            onInvoicePelanggan: onInvoicePelanggan,
            onTiketBarista: onTiketBarista,
            onPesananBaru: onPesananBaru,
            onLihatRiwayat: onLihatRiwayat,
          ),
        ),
      ),
    );
  }
}
