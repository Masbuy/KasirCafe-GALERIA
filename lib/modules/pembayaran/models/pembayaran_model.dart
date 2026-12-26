import '../../kasir/models/cart_item_model.dart';

enum MetodePembayaran { qris, tunai }

class PembayaranDraft {
  final int penggunaId;
  final String namaKasir;
  final String nomorTransaksi;
  final String jenisLayanan;
  final int totalTagihan;
  final List<CartItemModel> items;

  const PembayaranDraft({
    required this.penggunaId,
    required this.namaKasir,
    required this.nomorTransaksi,
    required this.jenisLayanan,
    required this.totalTagihan,
    required this.items,
  });
}

class PembayaranHasil {
  final int penggunaId;
  final String namaKasir;
  final String nomorTransaksi;
  final String jenisLayanan;
  final int totalDibayar;
  final int jumlahBayar;
  final int kembalian;
  final MetodePembayaran metode;
  final String statusPembayaran;
  final DateTime tanggalTransaksi;
  final List<CartItemModel> items;

  const PembayaranHasil({
    required this.penggunaId,
    required this.namaKasir,
    required this.nomorTransaksi,
    required this.jenisLayanan,
    required this.totalDibayar,
    required this.jumlahBayar,
    required this.kembalian,
    required this.metode,
    required this.statusPembayaran,
    required this.tanggalTransaksi,
    required this.items,
  });

  String get metodeLabel => metode == MetodePembayaran.qris ? 'QRIS' : 'Tunai';
}
