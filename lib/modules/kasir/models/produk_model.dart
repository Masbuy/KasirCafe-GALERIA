class ProdukModel {
  final int id;
  final int kategoriId;
  final String namaProduk;
  final int harga;
  final String? foto;
  final bool statusTersedia;

  const ProdukModel({
    required this.id,
    required this.kategoriId,
    required this.namaProduk,
    required this.harga,
    this.foto,
    required this.statusTersedia,
  });

  factory ProdukModel.fromJson(Map<String, dynamic> json) => ProdukModel(
    id: (json['id'] as num).toInt(),
    kategoriId: (json['kategori_id'] as num).toInt(),
    namaProduk: json['nama_produk']?.toString() ?? '',
    harga: (json['harga'] as num).toInt(),
    foto: json['foto']?.toString(),
    statusTersedia:
        json['status_tersedia'] == 1 || json['status_tersedia'] == true,
  );
}
