import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/product_repository.dart';
import '../services/cart_service.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';

// Ana ekran: banner, arama, kategori filtresi ve GridView ürün listesi.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _all = [];
  bool _loading = true;
  String _query = '';
  String _category = 'Tümü';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final products = await ProductRepository.loadProducts();
    if (!mounted) return;
    setState(() {
      _all = products;
      _loading = false;
    });
  }

  List<String> get _categories {
    final set = <String>{'Tümü', ..._all.map((p) => p.category)};
    return set.toList();
  }

  List<Product> get _filtered {
    return _all.where((p) {
      final matchesQuery =
          p.name.toLowerCase().contains(_query.toLowerCase());
      final matchesCat = _category == 'Tümü' || p.category == _category;
      return matchesQuery && matchesCat;
    }).toList();
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CartScreen()),
    );
  }

  void _openDetail(Product product) {
    // Sayfalar arası veri taşıma: Route Arguments ile ürünü gönder.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductDetailScreen(),
        settings: RouteSettings(arguments: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keşfet',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          // Sepet ikonu + adet rozeti (basit state - ValueListenableBuilder)
          ValueListenableBuilder(
            valueListenable: CartService.instance.items,
            builder: (context, value, _) {
              final count = CartService.instance.count;
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined),
                    onPressed: _openCart,
                  ),
                  if (count > 0)
                    Positioned(right: 6, top: 6, child: _Badge(count: count)),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _header()),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  sliver: _filtered.isEmpty
                      ? const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.only(top: 60),
                            child: Center(child: Text('Ürün bulunamadı')),
                          ),
                        )
                      : SliverGrid(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.72,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, i) {
                              final p = _filtered[i];
                              return ProductCard(
                                  product: p, onTap: () => _openDetail(p));
                            },
                            childCount: _filtered.length,
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sana en uygun teknolojiyi bul',
              style: TextStyle(color: Colors.grey[600])),
          const SizedBox(height: 14),
          // Arama kutusu
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Ürün ara...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Banner görseli (Image.asset)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset('assets/images/banner.png',
                height: 140, width: double.infinity, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          // Kategori filtreleri
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _categories.map((c) {
                final selected = c == _category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: selected,
                    onSelected: (_) => setState(() => _category = c),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final int count;
  const _Badge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
      child: Text(
        '$count',
        textAlign: TextAlign.center,
        style: const TextStyle(
            color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
