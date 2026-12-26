import '../models/pembayaran_model.dart';

abstract final class PembayaranLogic {
  static int hitungKembalian({
    required MetodePembayaran metode,
    required int totalTagihan,
    required int jumlahBayar,
  }) {
    if (metode == MetodePembayaran.qris) return 0;
    return jumlahBayar > totalTagihan ? jumlahBayar - totalTagihan : 0;
  }

  static bool canConfirm({
    required MetodePembayaran metode,
    required int totalTagihan,
    required int jumlahBayar,
    required bool isSubmitting,
  }) {
    if (metode == MetodePembayaran.qris) return true;
    return jumlahBayar >= totalTagihan;
  }
}
