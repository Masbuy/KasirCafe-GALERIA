import 'package:flutter/foundation.dart';

import '../models/pembayaran_model.dart';
import '../services/pembayaran_logic.dart';

class PembayaranController extends ChangeNotifier {
  final PembayaranDraft draft;
  MetodePembayaran _metode = MetodePembayaran.qris;
  int _jumlahBayar;
  bool _isSubmitting = false;

  PembayaranController(this.draft) : _jumlahBayar = draft.totalTagihan;

  MetodePembayaran get metode => _metode;
  int get jumlahBayar =>
      _metode == MetodePembayaran.qris ? draft.totalTagihan : _jumlahBayar;
  bool get isSubmitting => _isSubmitting;

  int get kembalian => PembayaranLogic.hitungKembalian(
    metode: _metode,
    totalTagihan: draft.totalTagihan,
    jumlahBayar: jumlahBayar,
  );

  bool get canConfirm => PembayaranLogic.canConfirm(
    metode: _metode,
    totalTagihan: draft.totalTagihan,
    jumlahBayar: jumlahBayar,
    isSubmitting: _isSubmitting,
  );

  void pilihMetode(MetodePembayaran value) {
    _metode = value;
    if (value == MetodePembayaran.qris) {
      _jumlahBayar = draft.totalTagihan;
    }
    notifyListeners();
  }

  void setJumlahBayar(int value) {
    _jumlahBayar = value;
    notifyListeners();
  }

  PembayaranHasil buildHasil() {
    return PembayaranHasil(
      penggunaId: draft.penggunaId,
      namaKasir: draft.namaKasir,
      nomorTransaksi: draft.nomorTransaksi,
      jenisLayanan: draft.jenisLayanan,
      totalDibayar: draft.totalTagihan,
      jumlahBayar: jumlahBayar,
      kembalian: kembalian,
      metode: _metode,
      statusPembayaran: 'Lunas',
      tanggalTransaksi: DateTime.now(),
      items: draft.items,
    );
  }

  void setSubmitting(bool value) {
    _isSubmitting = value;
    notifyListeners();
  }
}
