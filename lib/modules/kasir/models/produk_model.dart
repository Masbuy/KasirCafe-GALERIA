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
}
