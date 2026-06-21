import 'product.dart';

// Sepetteki tek bir kalem: ürün + adet.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;
}
