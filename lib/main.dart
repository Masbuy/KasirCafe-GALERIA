import 'package:flutter/material.dart';

import 'core/constants/galeria_constants.dart';
import 'core/theme/galeria_theme.dart';
import 'modules/invoice/controllers/invoice_controller.dart';
import 'modules/invoice/models/invoice_model.dart';
import 'modules/invoice/views/invoice_pelanggan_page.dart';
import 'modules/invoice/views/tiket_barista_page.dart';
import 'modules/kasir/controllers/kasir_controller.dart';
import 'modules/kasir/models/kategori_model.dart';
import 'modules/kasir/models/produk_model.dart';
import 'modules/kasir/views/kasir_page.dart';
import 'modules/pembayaran/controllers/pembayaran_controller.dart';
import 'modules/pembayaran/models/pembayaran_model.dart';
import 'modules/pembayaran/views/pembayaran_berhasil_page.dart';
import 'modules/pembayaran/views/pembayaran_page.dart';

void main() => runApp(const GaleriaApp());

class GaleriaApp extends StatefulWidget {
  const GaleriaApp({super.key});

  @override
  State<GaleriaApp> createState() => _GaleriaAppState();
}

class _GaleriaAppState extends State<GaleriaApp> {
  final _kasirController = KasirController();

  static const _kategori = [
    KategoriModel(id: 1, namaKategori: 'Kopi', kode: 'KOPI', statusAktif: true),
    KategoriModel(
      id: 2,
      namaKategori: 'Non-Kopi',
      kode: 'NON-KOPI',
      statusAktif: true,
    ),
    KategoriModel(
      id: 3,
      namaKategori: 'Pastri',
      kode: 'PASTRI',
      statusAktif: true,
    ),
  ];

  static const _produk = [
    ProdukModel(
      id: 1,
      kategoriId: 1,
      namaProduk: 'Kopi Susu Galeria',
      harga: 28000,
      statusTersedia: true,
    ),
    ProdukModel(
      id: 2,
      kategoriId: 1,
      namaProduk: 'Cappuccino',
      harga: 32000,
      statusTersedia: true,
    ),
    ProdukModel(
      id: 3,
      kategoriId: 1,
      namaProduk: 'Iced Americano',
      harga: 24000,
      statusTersedia: true,
    ),
    ProdukModel(
      id: 4,
      kategoriId: 2,
      namaProduk: 'Iced Matcha',
      harga: 34000,
      statusTersedia: true,
    ),
    ProdukModel(
      id: 5,
      kategoriId: 2,
      namaProduk: 'Chocolate',
      harga: 30000,
      statusTersedia: true,
    ),
    ProdukModel(
      id: 6,
      kategoriId: 3,
      namaProduk: 'Butter Croissant',
      harga: 22000,
      statusTersedia: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: GaleriaTheme.light(),
      home: KasirPage(
        kasirName: GaleriaConstants.defaultKasirName,
        nomorTransaksi: GaleriaConstants.defaultOrderNumber,
        kategoriList: _kategori,
        produkList: _produk,
        controller: _kasirController,
        onLanjutPembayaran:
            ({required items, required jenisLayanan, required totalHarga}) {
              final draft = PembayaranDraft(
                penggunaId: 1,
                namaKasir: GaleriaConstants.defaultKasirName,
                nomorTransaksi: GaleriaConstants.defaultOrderNumber,
                jenisLayanan: jenisLayanan,
                totalTagihan: totalHarga,
                items: items,
              );
              final payCtrl = PembayaranController(draft);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => PembayaranPage(
                    controller: payCtrl,
                    onKembali: () => Navigator.of(ctx).pop(),
                    onKonfirmasiSukses: (hasil) {
                      final invData = InvoiceData(
                        nomorTransaksi: hasil.nomorTransaksi,
                        jenisLayanan: hasil.jenisLayanan,
                        namaKasir: hasil.namaKasir,
                        metodePembayaran: hasil.metodeLabel,
                        totalDibayar: hasil.totalDibayar,
                        items: hasil.items
                            .map(InvoiceItemData.fromCartItem)
                            .toList(),
                      );
                      final invCtrl = InvoiceController(invData);
                      Navigator.of(ctx).pushReplacement(
                        MaterialPageRoute(
                          builder: (suksesCtx) => PembayaranBerhasilPage(
                            hasil: hasil,
                            onInvoicePelanggan: () => Navigator.of(suksesCtx).push(
                              MaterialPageRoute(
                                builder: (invCtx) => InvoicePelangganPage(
                                  controller: invCtrl,
                                  onKembali: () => Navigator.of(invCtx).pop(),
                                  onLihatTiketBarista: () =>
                                      Navigator.of(invCtx).pushReplacement(
                                        MaterialPageRoute(
                                          builder: (barCtx) => TiketBaristaPage(
                                            controller: invCtrl,
                                            onKembali: () =>
                                                Navigator.of(barCtx).pop(),
                                            onLihatInvoicePelanggan: () =>
                                                Navigator.of(
                                                  barCtx,
                                                ).pushReplacement(
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                        InvoicePelangganPage(
                                                          controller: invCtrl,
                                                          onKembali: () =>
                                                              Navigator.of(
                                                                barCtx,
                                                              ).pop(),
                                                          onLihatTiketBarista:
                                                              () {},
                                                        ),
                                                  ),
                                                ),
                                          ),
                                        ),
                                      ),
                                ),
                              ),
                            ),
                            onTiketBarista: () => Navigator.of(suksesCtx).push(
                              MaterialPageRoute(
                                builder: (barCtx) => TiketBaristaPage(
                                  controller: invCtrl,
                                  onKembali: () => Navigator.of(barCtx).pop(),
                                  onLihatInvoicePelanggan: () =>
                                      Navigator.of(barCtx).pushReplacement(
                                        MaterialPageRoute(
                                          builder: (_) => InvoicePelangganPage(
                                            controller: invCtrl,
                                            onKembali: () =>
                                                Navigator.of(barCtx).pop(),
                                            onLihatTiketBarista: () {},
                                          ),
                                        ),
                                      ),
                                ),
                              ),
                            ),
                            onPesananBaru: () {
                              _kasirController.clearCart();
                              Navigator.of(suksesCtx)
                                  .popUntil((r) => r.isFirst);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
      ),
    );
  }
}
