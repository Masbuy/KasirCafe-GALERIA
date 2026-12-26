import '../../kasir/models/cart_item_model.dart';

class InvoiceItemData {
  final String namaProduk;
  final int jumlah;
  final int subtotal;

  const InvoiceItemData({
    required this.namaProduk,
    required this.jumlah,
    required this.subtotal,
  });

  factory InvoiceItemData.fromCartItem(CartItemModel item) => InvoiceItemData(
    namaProduk: item.produk.namaProduk,
    jumlah: item.jumlah,
    subtotal: item.subtotal,
  );
}

class InvoiceData {
  final String nomorTransaksi;
  final String jenisLayanan;
  final String namaKasir;
  final String metodePembayaran;
  final int totalDibayar;
  final List<InvoiceItemData> items;

  const InvoiceData({
    required this.nomorTransaksi,
    required this.jenisLayanan,
    required this.namaKasir,
    required this.metodePembayaran,
    required this.totalDibayar,
    required this.items,
  });
}
