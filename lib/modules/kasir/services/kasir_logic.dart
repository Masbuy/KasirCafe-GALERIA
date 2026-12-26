import '../models/cart_item_model.dart';
import '../models/kategori_model.dart';
import '../models/produk_model.dart';

abstract final class KasirLogic {
  static String resolveKodeKategori(
    List<KategoriModel> categories,
    int kategoriId,
  ) {
    for (final k in categories) {
      if (k.id == kategoriId) return k.kode.toUpperCase();
    }
    return 'Menu';
  }

  static int hitungTotal(List<CartItemModel> items) =>
      items.fold(0, (sum, item) => sum + item.subtotal);

  static int hitungJumlahItem(List<CartItemModel> items) =>
      items.fold(0, (sum, item) => sum + item.jumlah);

  static List<ProdukModel> filterProdukTersedia(List<ProdukModel> produk) =>
      produk.where((p) => p.statusTersedia).toList();
}
