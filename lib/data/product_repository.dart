import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

// Veri kaynağı: lokal JSON asset (gerçek API çağrısının simülasyonu).
// Gün 4 hedefi: JSON mantığı, model sınıfı ve fromJson ile veri okuma.
class ProductRepository {
  static Future<List<Product>> loadProducts() async {
    final raw = await rootBundle.loadString('assets/data/products.json');
    final List<dynamic> data = json.decode(raw) as List<dynamic>;
    return data
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
