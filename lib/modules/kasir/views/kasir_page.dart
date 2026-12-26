import 'package:flutter/material.dart';

import '../../../shared/widgets/galeria_app_shell.dart';
import '../controllers/kasir_controller.dart';
import '../models/cart_item_model.dart';
import '../models/kategori_model.dart';
import '../models/produk_model.dart';
import '../widgets/cart_panel_section.dart';
import '../widgets/menu_grid_section.dart';

class KasirPage extends StatelessWidget {
  final String kasirName;
  final String nomorTransaksi;
  final List<KategoriModel> kategoriList;
  final List<ProdukModel> produkList;
  final KasirController controller;
  final void Function({
    required List<CartItemModel> items,
    required String jenisLayanan,
    required int totalHarga,
  })
  onLanjutPembayaran;

  const KasirPage({
    super.key,
    required this.kasirName,
    required this.nomorTransaksi,
    required this.kategoriList,
    required this.produkList,
    required this.controller,
    required this.onLanjutPembayaran,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) => GaleriaAppShell(
        kasirName: kasirName,
        activeNavIndex: 0,
        onTapKasir: () {},
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: MenuGridSection(
                kategoriList: kategoriList,
                produkList: produkList,
                onAddProduk: controller.tambahProduk,
              ),
            ),
            CartPanelSection(
              nomorTransaksi: nomorTransaksi,
              jenisLayanan: controller.jenisLayanan,
              items: controller.items,
              totalHarga: controller.totalHarga,
              onChangeJenisLayanan: controller.setJenisLayanan,
              onChangeQty: controller.ubahJumlah,
              onLanjutPembayaran: () => onLanjutPembayaran(
                items: controller.items,
                jenisLayanan: controller.jenisLayanan,
                totalHarga: controller.totalHarga,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
