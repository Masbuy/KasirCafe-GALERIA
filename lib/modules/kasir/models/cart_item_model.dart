import 'produk_model.dart';

class CartItemModel {
  final ProdukModel produk;
  int jumlah;
  String? catatan;

  CartItemModel({required this.produk, this.jumlah = 1, this.catatan});

  int get hargaSatuan => produk.harga;
  int get subtotal => hargaSatuan * jumlah;

  Map<String, dynamic> toDetailJson() => {
    'produk_id': produk.id,
    'jumlah': jumlah,
    'harga_satuan': hargaSatuan,
    'subtotal': subtotal,
    'catatan': (catatan == null || catatan!.trim().isEmpty)
        ? null
        : catatan!.trim(),
  };
}
