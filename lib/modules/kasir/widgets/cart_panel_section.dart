import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../models/cart_item_model.dart';
import '../styles/kasir_styles.dart';

class CartPanelSection extends StatelessWidget {
  final String nomorTransaksi;
  final String jenisLayanan;
  final List<CartItemModel> items;
  final int totalHarga;
  final ValueChanged<String> onChangeJenisLayanan;
  final void Function(int index, int delta) onChangeQty;
  final VoidCallback onLanjutPembayaran;

  const CartPanelSection({
    super.key,
    required this.nomorTransaksi,
    required this.jenisLayanan,
    required this.items,
    required this.totalHarga,
    required this.onChangeJenisLayanan,
    required this.onChangeQty,
    required this.onLanjutPembayaran,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      margin: const EdgeInsets.fromLTRB(0, 24, 24, 24),
      padding: const EdgeInsets.all(20),
      decoration: KasirStyles.cartDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Keranjang',
                style: TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              PopupMenuButton<String>(
                initialValue: jenisLayanan,
                onSelected: onChangeJenisLayanan,
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'Dine-in', child: Text('Dine-in')),
                  PopupMenuItem(value: 'Takeaway', child: Text('Takeaway')),
                ],
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: GaleriaColors.canvas,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: GaleriaColors.borderWarm),
                  ),
                  child: Text(
                    jenisLayanan,
                    style: const TextStyle(
                      color: GaleriaColors.espressoSoft,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Pesanan baru · $nomorTransaksi',
            style: const TextStyle(
              color: GaleriaColors.textMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: items.isEmpty
                ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: GaleriaColors.canvas,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_bag_outlined,
                          color: GaleriaColors.textMuted,
                          size: 30,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Belum ada item',
                          style: TextStyle(
                            color: GaleriaColors.espresso,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Ketuk + pada produk untuk menambah.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: GaleriaColors.textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(height: 16),
                    itemBuilder: (_, i) {
                      final item = items[i];
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.produk.namaProduk,
                                  style: const TextStyle(
                                    color: GaleriaColors.espresso,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${item.jumlah} × ${CurrencyFormatter.rupiah(item.hargaSatuan)}',
                                  style: const TextStyle(
                                    color: GaleriaColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => onChangeQty(i, -1),
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              size: 18,
                            ),
                          ),
                          Text('${item.jumlah}'),
                          IconButton(
                            onPressed: () => onChangeQty(i, 1),
                            icon: const Icon(
                              Icons.add_circle_outline,
                              size: 18,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
          const Divider(height: 24),
          Row(
            children: [
              const Text(
                'Total',
                style: TextStyle(
                  color: GaleriaColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                CurrencyFormatter.rupiah(totalHarga),
                style: const TextStyle(
                  color: GaleriaColors.espresso,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              style: KasirStyles.primaryButtonStyle,
              onPressed: items.isEmpty ? null : onLanjutPembayaran,
              child: const Text('Lanjut ke pembayaran →'),
            ),
          ),
        ],
      ),
    );
  }
}
