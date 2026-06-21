import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import '../utils/format.dart';

// Ürün detay ekranı. Ürünü Route Arguments üzerinden alır.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sayfalar arası veri taşıma: gelen argümanı Product olarak oku.
    final product = ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: AppBar(title: const Text('Ürün Detayı')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'product-${product.id}',
              child: Image.asset(
                product.image,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(product.name,
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold)),
                      ),
                      Row(children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        Text(' ${product.rating}',
                            style: const TextStyle(fontSize: 16)),
                      ]),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(product.category,
                      style:
                          TextStyle(color: Colors.grey[600], fontSize: 15)),
                  const SizedBox(height: 16),
                  Text(
                    formatPrice(product.price),
                    style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4F46E5)),
                  ),
                  const SizedBox(height: 20),
                  const Text('Açıklama',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text(product.description,
                      style: TextStyle(color: Colors.grey[700], height: 1.5)),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () {
              CartService.instance.add(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product.name} sepete eklendi'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('Sepete Ekle', style: TextStyle(fontSize: 16)),
            ),
          ),
        ),
      ),
    );
  }
}
