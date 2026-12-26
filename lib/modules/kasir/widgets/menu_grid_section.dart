import 'package:flutter/material.dart';

import '../../../core/theme/galeria_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../models/kategori_model.dart';
import '../models/produk_model.dart';
import '../services/kasir_logic.dart';
import '../styles/kasir_styles.dart';

class MenuGridSection extends StatelessWidget {
  final List<KategoriModel> kategoriList;
  final List<ProdukModel> produkList;
  final ValueChanged<ProdukModel> onAddProduk;

  const MenuGridSection({
    super.key,
    required this.kategoriList,
    required this.produkList,
    required this.onAddProduk,
  });

  @override
  Widget build(BuildContext context) {
    final items = KasirLogic.filterProdukTersedia(produkList);
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'KASIR / PESANAN BARU',
            style: TextStyle(
              color: GaleriaColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pilih menu',
            style: TextStyle(
              color: GaleriaColors.espresso,
              fontSize: 32,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tambahkan produk ke pesanan pelanggan.',
            style: TextStyle(color: GaleriaColors.textMuted, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 290,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.94,
              ),
              itemBuilder: (_, i) {
                final p = items[i];
                final kode = KasirLogic.resolveKodeKategori(
                  kategoriList,
                  p.kategoriId,
                );
                return Container(
                  decoration: KasirStyles.cardDecoration,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: p.foto != null && p.foto!.isNotEmpty
                            ? Image.network(
                                p.foto!,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => _placeholder(),
                              )
                            : _placeholder(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              kode,
                              style: const TextStyle(
                                color: GaleriaColors.textMuted,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.namaProduk,
                              style: const TextStyle(
                                color: GaleriaColors.espresso,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  CurrencyFormatter.rupiah(p.harga),
                                  style: const TextStyle(
                                    color: GaleriaColors.espresso,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () => onAddProduk(p),
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: GaleriaColors.canvas,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: GaleriaColors.borderWarm,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: GaleriaColors.espresso,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder() => Container(
    color: GaleriaColors.infoTint,
    alignment: Alignment.center,
    child: const Icon(
      Icons.coffee_outlined,
      color: GaleriaColors.textMuted,
      size: 36,
    ),
  );
}
