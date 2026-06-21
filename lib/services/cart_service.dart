import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

// Basit state yönetimi (simülasyon): ekstra paket olmadan, ValueNotifier ile
// sepet durumu tüm ekranlar arasında paylaşılır. Singleton olarak kullanılır.
class CartService {
  CartService._();
  static final CartService instance = CartService._();

  final ValueNotifier<List<CartItem>> items = ValueNotifier<List<CartItem>>([]);

  int get count => items.value.fold(0, (sum, e) => sum + e.quantity);
  double get total => items.value.fold(0.0, (sum, e) => sum + e.total);

  // Sepete ekle (varsa adedi artır).
  void add(Product product) {
    final list = List<CartItem>.from(items.value);
    final idx = list.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      list[idx].quantity++;
    } else {
      list.add(CartItem(product: product));
    }
    items.value = list;
  }

  // Adedi azalt (1'in altına inerse kalemi kaldır).
  void decrease(Product product) {
    final list = List<CartItem>.from(items.value);
    final idx = list.indexWhere((e) => e.product.id == product.id);
    if (idx < 0) return;
    if (list[idx].quantity > 1) {
      list[idx].quantity--;
    } else {
      list.removeAt(idx);
    }
    items.value = list;
  }

  void clear() => items.value = [];
}
