class KategoriModel {
  final int id;
  final String namaKategori;
  final String kode;
  final bool statusAktif;

  const KategoriModel({
    required this.id,
    required this.namaKategori,
    required this.kode,
    required this.statusAktif,
  });

  factory KategoriModel.fromJson(Map<String, dynamic> json) => KategoriModel(
    id: (json['id'] as num).toInt(),
    namaKategori: json['nama_kategori']?.toString() ?? '',
    kode: (json['kode']?.toString() ?? 'MENU').toUpperCase(),
    statusAktif: json['status_aktif'] == 1 || json['status_aktif'] == true,
  );
}
