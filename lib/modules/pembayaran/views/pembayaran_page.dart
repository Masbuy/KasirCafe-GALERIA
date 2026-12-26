import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/galeria_app_shell.dart';
import '../controllers/pembayaran_controller.dart';
import '../models/pembayaran_model.dart';
import '../styles/pembayaran_styles.dart';
import '../widgets/metode_selector_card.dart';

class PembayaranPage extends StatelessWidget {
  final PembayaranController controller;
  final VoidCallback onKembali;
  final ValueChanged<PembayaranHasil> onKonfirmasiSukses;

  const PembayaranPage({
    super.key,
    required this.controller,
    required this.onKembali,
    required this.onKonfirmasiSukses,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final draft = controller.draft;
        final isQris = controller.metode == MetodePembayaran.qris;

        return GaleriaAppShell(
          kasirName: draft.namaKasir,
          activeNavIndex: 0,
          onTapKasir: onKembali,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(48, 32, 48, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: onKembali,
                  child: const Text(
                    '← Kembali ke keranjang',
                    style: TextStyle(
                      color: GaleriaColors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'KASIR / CHECKOUT',
                  style: TextStyle(
                    color: GaleriaColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pembayaran',
                  style: TextStyle(
                    color: GaleriaColors.espresso,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Konfirmasi metode dan nominal pesanan.',
                  style: TextStyle(color: GaleriaColors.textMuted),
                ),
                const SizedBox(height: 24),
                Container(
                  width: 680,
                  padding: const EdgeInsets.all(24),
                  decoration: PembayaranStyles.cardDecoration,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Total tagihan',
                            style: TextStyle(
                              color: GaleriaColors.espresso,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            CurrencyFormatter.rupiah(draft.totalTagihan),
                            style: const TextStyle(
                              color: GaleriaColors.espresso,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 28),
                      const Text(
                        'Pilih metode',
                        style: TextStyle(
                          color: GaleriaColors.espresso,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      MetodeSelectorCard(
                        selected: controller.metode,
                        onSelect: controller.pilihMetode,
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: GaleriaColors.infoTint,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isQris ? 'QRIS dipilih' : 'Tunai dipilih',
                              style: const TextStyle(
                                color: GaleriaColors.espresso,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isQris
                                  ? 'Simulasi pembayaran nontunai; tidak ada dana yang ditagihkan.'
                                  : 'Pastikan nominal uang diterima sesuai total tagihan.',
                              style: const TextStyle(
                                color: GaleriaColors.textMuted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 48,
                        child: FilledButton(
                          style: PembayaranStyles.primaryButtonStyle,
                          onPressed: controller.canConfirm
                              ? () =>
                                    onKonfirmasiSukses(controller.buildHasil())
                              : null,
                          child: const Text('Konfirmasi pembayaran'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
