import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../models/kategori_model.dart';
import '../models/produk_model.dart';

class KasirMenuBundle {
  final List<KategoriModel> kategori;
  final List<ProdukModel> produk;
  final int penggunaId;
  final String namaKasir;

  const KasirMenuBundle({
    required this.kategori,
    required this.produk,
    required this.penggunaId,
    required this.namaKasir,
  });
}

class KasirRepository {
  final ApiClient _api;

  KasirRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<KasirMenuBundle> loadMenuBundle() async {
    final katRaw = await _api.getJson(ApiEndpoints.kategori);
    final prodRaw = await _api.getJson(ApiEndpoints.produk);

    final katList = _extractList(katRaw)
        .map((e) => KategoriModel.fromJson(e as Map<String, dynamic>))
        .where((k) => k.statusAktif)
        .toList();

    final prodList = _extractList(prodRaw)
        .map((e) => ProdukModel.fromJson(e as Map<String, dynamic>))
        .toList();

    int penggunaId = 1;
    String namaKasir = 'Raka Pratama';
    try {
      final userRaw = await _api.getJson(ApiEndpoints.penggunaAktif);
      final userMap = userRaw is Map<String, dynamic> && userRaw['data'] is Map
          ? Map<String, dynamic>.from(userRaw['data'] as Map)
          : (userRaw is Map<String, dynamic> ? userRaw : null);
      if (userMap != null) {
        penggunaId = (userMap['id'] as num?)?.toInt() ?? penggunaId;
        namaKasir = userMap['nama']?.toString() ?? namaKasir;
      }
    } catch (_) {
      // Fallback ke kasir default jika endpoint pengguna aktif belum tersedia.
    }

    return KasirMenuBundle(
      kategori: katList,
      produk: prodList,
      penggunaId: penggunaId,
      namaKasir: namaKasir,
    );
  }

  List<dynamic> _extractList(dynamic raw) {
    if (raw is List) return raw;
    if (raw is Map<String, dynamic> && raw['data'] is List) {
      return raw['data'] as List;
    }
    return const [];
  }
}
