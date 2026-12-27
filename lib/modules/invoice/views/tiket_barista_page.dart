import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../shared/widgets/galeria_app_shell.dart';
import '../controllers/invoice_controller.dart';
import '../services/invoice_print_service.dart';
import '../styles/invoice_styles.dart';
import '../widgets/tiket_barista_card.dart';

class TiketBaristaPage extends StatefulWidget {
  final InvoiceController controller;
  final VoidCallback onKembali;
  final VoidCallback onLihatInvoicePelanggan;

  TiketBaristaPage({
    super.key,
    required this.controller,
    required this.onKembali,
    required this.onLihatInvoicePelanggan,
  });

  @override
  State<TiketBaristaPage> createState() => _TiketBaristaPageState();
}

class _TiketBaristaPageState extends State<TiketBaristaPage> {
  final _printService = InvoicePrintService();
  bool _isPrinting = false;

  Future<void> _handlePrint() async {
    if (_isPrinting) return;
    setState(() => _isPrinting = true);
    try {
      await _printService.printTiketBarista(
        widget.controller.data,
        widget.controller.totalJumlahItem,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal membuka dialog print: $e')));
    } finally {
      if (mounted) setState(() => _isPrinting = false);
    }
  }

  Future<void> _handleSharePdf() async {
    if (_isPrinting) return;
    setState(() => _isPrinting = true);
    try {
      await _printService.shareTiketBaristaPdf(
        widget.controller.data,
        widget.controller.totalJumlahItem,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal membagikan PDF tiket: $e')));
    } finally {
      if (mounted) setState(() => _isPrinting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.controller.data;

    return GaleriaAppShell(
      kasirName: data.namaKasir,
      activeNavIndex: 0,
      onTapKasir: widget.onKembali,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(48, 32, 48, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: widget.onKembali,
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
              'Tiket barista',
              style: TextStyle(
                color: GaleriaColors.espresso,
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Untuk barista · Tanpa informasi pembayaran',
              style: TextStyle(color: GaleriaColors.textMuted),
            ),
            const SizedBox(height: 22),
            TiketBaristaCard(controller: widget.controller),
            const SizedBox(height: 16),
            SizedBox(
              width: 620,
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton.icon(
                        onPressed: _isPrinting ? null : _handlePrint,
                        icon: _isPrinting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.print_outlined, size: 18),
                        label: const Text('Print tiket barista'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton.icon(
                        onPressed: _isPrinting ? null : _handleSharePdf,
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: const Text('Simpan / Share PDF'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: 620,
              height: 48,
              child: FilledButton(
                style: InvoiceStyles.actionButtonStyle,
                onPressed: widget.onLihatInvoicePelanggan,
                child: const Text('Lihat invoice pelanggan →'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
