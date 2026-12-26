import 'package:flutter/foundation.dart';

import '../models/cart_item_model.dart';
import '../models/produk_model.dart';
import '../services/kasir_logic.dart';

class KasriController extends ChangeNotifier {
  String _jenisLayanan = 'Dine-in';
  final List<CartItemModel> _items = [];

  String get jenisLayanan => _jenisLayanan;
  List<CartItemModel> get items => List.unmodifiable(_items);
  int get totalHarga => KasirLogic.hitungTotal(_items);
  int get totalJumlahItem => KasirLogic.hitungJumlahItem(_items);
  bool get isEmpty => _items.isEmpty;

  void setJenisLayanan(String value) {
    _jenisLayanan = value;
    notifyListeners();
  }

  void tambahProduk(ProdukModel produk) {
    if (!produk.statusTersedia) return;
    final idx = _items.indexWhere((e) => e.produk.id == produk.id);
    if (idx >= 0) {
      _items[idx].jumlah += 1;
    } else {
      _items.add(CartItemModel(produk: produk, jumlah: 1));
    }
    notifyListeners();
  }

  void ubahJumlah(int index, int delta) {
    final next = _items[index].jumlah + delta;
    if (next <= 0) {
      _items.removeAt(index);
    } else {
      _items[index].jumlah = next;
    }
    notifyListeners();
  }

  void updateCatatan(int index, String catatan) {
    _items[index].catatan = catatan.trim().isEmpty ? null : catatan.trim();
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
