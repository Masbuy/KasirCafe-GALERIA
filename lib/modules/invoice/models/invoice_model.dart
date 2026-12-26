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
