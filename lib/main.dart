import 'package:flutter/material.dart';

import 'core/constants/galeria_constants.dart';
import 'core/network/api_client.dart';
import 'core/theme/galeria_theme.dart';
import 'modules/invoice/controllers/invoice_controller.dart';
import 'modules/invoice/models/invoice_model.dart';
import 'modules/invoice/views/invoice_pelanggan_page.dart';
import 'modules/invoice/views/tiket_barista_page.dart';
import 'modules/kasir/controllers/kasir_controller.dart';
import 'modules/kasir/models/kategori_model.dart';
import 'modules/kasir/models/produk_model.dart';
import 'modules/kasir/services/kasir_repository.dart';
import 'modules/kasir/views/kasir_page.dart';
import 'modules/pembayaran/controllers/pembayaran_controller.dart';
import 'modules/pembayaran/models/pembayaran_model.dart';
import 'modules/pembayaran/services/pembayaran_repository.dart';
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
  final _kasirRepo = KasirRepository();
  final _pembayaranRepo = PembayaranRepository();

  // State dari API / database
  List<KategoriModel> _kategori = _fallbackKategori;
  List<ProdukModel> _produk = _fallbackProduk;
  int _penggunaId = 1;
  String _namaKasir = GaleriaConstants.defaultKasirName;
  String _nomorTransaksi = _generateNomorTransaksi();
  bool _isLoadingMenu = true;

  static const _fallbackKategori = [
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

  static const _fallbackProduk = [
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
  void initState() {
    super.initState();
    _loadDataFromApi();
  }

  static String _generateNomorTransaksi() {
    final suffix = DateTime.now().millisecondsSinceEpoch.toString().substring(
      7,
    );
    return '#GL-$suffix';
  }

  Future<void> _loadDataFromApi() async {
    try {
      final bundle = await _kasirRepo.loadMenuBundle();
      if (!mounted) return;
      setState(() {
        if (bundle.kategori.isNotEmpty) _kategori = bundle.kategori;
        if (bundle.produk.isNotEmpty) _produk = bundle.produk;
        _penggunaId = bundle.penggunaId;
        _namaKasir = bundle.namaKasir;
        _isLoadingMenu = false;
      });
    } catch (e) {
      debugPrint('Gagal load menu dari API, pakai data fallback: $e');
      if (!mounted) return;
      setState(() => _isLoadingMenu = false);
    }
  }

  void _openInvoicePelanggan(BuildContext context, InvoiceController invCtrl) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (invCtx) => InvoicePelangganPage(
          controller: invCtrl,
          onKembali: () => Navigator.of(invCtx).pop(),
          onLihatTiketBarista: () => _openTiketBarista(invCtx, invCtrl),
        ),
      ),
    );
  }

  void _openTiketBarista(BuildContext context, InvoiceController invCtrl) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (barCtx) => TiketBaristaPage(
          controller: invCtrl,
          onKembali: () => Navigator.of(barCtx).pop(),
          onLihatInvoicePelanggan: () => _openInvoicePelanggan(barCtx, invCtrl),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: GaleriaTheme.light(),
      home: _isLoadingMenu
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : Builder(
              builder: (homeCtx) => KasirPage(
                kasirName: _namaKasir,
                nomorTransaksi: _nomorTransaksi,
                kategoriList: _kategori,
                produkList: _produk,
                controller: _kasirController,
                onLanjutPembayaran:
                    ({
                      required items,
                      required jenisLayanan,
                      required totalHarga,
                    }) {
                      final draft = PembayaranDraft(
                        penggunaId: _penggunaId,
                        namaKasir: _namaKasir,
                        nomorTransaksi: _nomorTransaksi,
                        jenisLayanan: jenisLayanan,
                        totalTagihan: totalHarga,
                        items: items,
                      );
                      final payCtrl = PembayaranController(draft);

                      Navigator.of(homeCtx).push(
                        MaterialPageRoute(
                          builder: (payCtx) => PembayaranPage(
                            controller: payCtrl,
                            onKembali: () => Navigator.of(payCtx).pop(),
                            onKonfirmasiSukses: (hasil) async {
                              payCtrl.setSubmitting(true);
                              try {
                                final saved = await _pembayaranRepo
                                    .simpanTransaksi(hasil);
                                if (!payCtx.mounted) return;

                                final invData = InvoiceData(
                                  nomorTransaksi: saved.nomorTransaksi,
                                  jenisLayanan: saved.jenisLayanan,
                                  namaKasir: saved.namaKasir,
                                  metodePembayaran: saved.metodeLabel,
                                  totalDibayar: saved.totalDibayar,
                                  items: saved.items
                                      .map(InvoiceItemData.fromCartItem)
                                      .toList(),
                                );
                                final invCtrl = InvoiceController(invData);

                                Navigator.of(payCtx).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (suksesCtx) => PembayaranBerhasilPage(
                                      hasil: saved,
                                      onInvoicePelanggan: () =>
                                          Navigator.of(suksesCtx).push(
                                            MaterialPageRoute(
                                              builder: (invCtx) =>
                                                  InvoicePelangganPage(
                                                    controller: invCtrl,
                                                    onKembali: () =>
                                                        Navigator.of(invCtx)
                                                            .pop(),
                                                    onLihatTiketBarista: () =>
                                                        _openTiketBarista(
                                                          invCtx,
                                                          invCtrl,
                                                        ),
                                                  ),
                                            ),
                                          ),
                                      onTiketBarista: () =>
                                          Navigator.of(suksesCtx).push(
                                            MaterialPageRoute(
                                              builder: (barCtx) =>
                                                  TiketBaristaPage(
                                                    controller: invCtrl,
                                                    onKembali: () =>
                                                        Navigator.of(barCtx)
                                                            .pop(),
                                                    onLihatInvoicePelanggan: () =>
                                                        _openInvoicePelanggan(
                                                          barCtx,
                                                          invCtrl,
                                                        ),
                                                  ),
                                            ),
                                          ),
                                      onPesananBaru: () {
                                        _kasirController.clearCart();
                                        setState(() {
                                          _nomorTransaksi =
                                              _generateNomorTransaksi();
                                        });
                                        Navigator.of(suksesCtx)
                                            .popUntil((r) => r.isFirst);
                                      },
                                    ),
                                  ),
                                );
                              } on ApiException catch (e) {
                                if (!payCtx.mounted) return;
                                ScaffoldMessenger.of(payCtx).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Gagal simpan transaksi: ${e.message}',
                                    ),
                                  ),
                                );
                              } catch (e) {
                                if (!payCtx.mounted) return;
                                ScaffoldMessenger.of(payCtx).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Terjadi kesalahan koneksi: $e',
                                    ),
                                  ),
                                );
                              } finally {
                                payCtrl.setSubmitting(false);
                              }
                            },
                          ),
                        ),
                      );
                    },
              ),
            ),
    );
  }
}
