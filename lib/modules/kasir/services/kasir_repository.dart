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
        .map((e) => KategoriModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .where((k) => k.statusAktif)
        .toList();

    final prodList = _extractList(prodRaw)
        .map((e) => ProdukModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();

    var penggunaId = 1;
    var namaKasir = 'Raka Pratama';

    try {
      final userRaw = await _api.getJson(ApiEndpoints.penggunaAktif);
      final userMap = _extractObject(userRaw);
      if (userMap != null) {
        final rawId = userMap['id'];
        if (rawId is num) penggunaId = rawId.toInt();
        final rawNama = userMap['nama']?.toString().trim();
        if (rawNama != null && rawNama.isNotEmpty) namaKasir = rawNama;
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
    if (raw is Map) {
      final data = raw['data'];
      if (data is List) return data;
    }
    return const [];
  }

  Map<String, dynamic>? _extractObject(dynamic raw) {
    if (raw is! Map) return null;
    final data = raw['data'];
    if (data is Map) return Map<String, dynamic>.from(data);
    return Map<String, dynamic>.from(raw);
  }
}
