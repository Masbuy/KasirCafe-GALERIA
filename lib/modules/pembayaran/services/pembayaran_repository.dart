import 'dart:async';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../models/pembayaran_model.dart';

class PembayaranRepository {
  final ApiClient _api;
  final bool offlineMock;

  PembayaranRepository({ApiClient? api, this.offlineMock = true})
    : _api = api ?? ApiClient();

  Future<PembayaranHasil> simpanTransaksi(PembayaranHasil hasil) async {
    if (offlineMock) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      return hasil;
    }

    final payload = {
      'pengguna_id': hasil.penggunaId,
      'nomor_transaksi': hasil.nomorTransaksi,
      'jenis_layanan': hasil.jenisLayanan,
      'tanggal_transaksi': hasil.tanggalTransaksi.toIso8601String(),
      'total_harga': hasil.totalDibayar,
      'metode_pembayaran': hasil.metodeLabel,
      'jumlah_bayar': hasil.jumlahBayar,
      'kembalian': hasil.kembalian,
      'status_pembayaran': hasil.statusPembayaran,
      'detail_transaksi': hasil.items.map((e) => e.toDetailJson()).toList(),
    };

    final res = await _api.postJson(ApiEndpoints.transaksi, payload);
    final data = res['data'] is Map<String, dynamic>
        ? res['data'] as Map<String, dynamic>
        : res;

    return PembayaranHasil(
      penggunaId: hasil.penggunaId,
      namaKasir: hasil.namaKasir,
      nomorTransaksi:
          data['nomor_transaksi']?.toString() ?? hasil.nomorTransaksi,
      jenisLayanan: data['jenis_layanan']?.toString() ?? hasil.jenisLayanan,
      totalDibayar:
          (data['total_harga'] as num?)?.toInt() ?? hasil.totalDibayar,
      jumlahBayar: (data['jumlah_bayar'] as num?)?.toInt() ?? hasil.jumlahBayar,
      kembalian: (data['kembalian'] as num?)?.toInt() ?? hasil.kembalian,
      metode: hasil.metode,
      statusPembayaran:
          data['status_pembayaran']?.toString() ?? hasil.statusPembayaran,
      tanggalTransaksi: hasil.tanggalTransaksi,
      items: hasil.items,
    );
  }
}
