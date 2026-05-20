import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_details_screen.dart';
import 'brand_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.allProducts,
    required this.allBrands,
  });

  final List<Product> allProducts;
  final List<String> allBrands;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();

  String _query = '';

  List<Product> get _filteredProducts {
    if (_query.isEmpty) return [];
    return widget.allProducts.where((p) {
      final text = '${p.brand} ${p.name}'.toLowerCase();
      return text.contains(_query.toLowerCase());
    }).toList();
  }

  List<String> get _filteredBrands {
    if (_query.isEmpty) return [];
    return widget.allBrands.where((b) {
      return b.toLowerCase().contains(_query.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7EF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          // SEARCH FIELD
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFC7D5BF),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  const Icon(Icons.search),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: 'Search products or brands...',
                        border: InputBorder.none,
                      ),
                      onChanged: (v) {
                        setState(() => _query = v);
                      },
                    ),
                  ),
                  if (_query.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _controller.clear();
                        setState(() => _query = '');
                      },
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: _query.isEmpty
                ? const Center(
              child: Text(
                'Start typing to search 💄',
                style:
                TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            )
                : ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // BRANDS
                if (_filteredBrands.isNotEmpty) ...[
                  const Text(
                    'Brands',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  ..._filteredBrands.map((brand) => _AnimatedItem(
                    child: ListTile(
                      leading: const Icon(Icons.store),
                      title: Text(brand),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                BrandScreen(brandName: brand),
                          ),
                        );
                      },
                    ),
                  )),
                  const SizedBox(height: 20),
                ],

                // PRODUCTS
                if (_filteredProducts.isNotEmpty) ...[
                  const Text(
                    'Products',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  ..._filteredProducts.map((product) => _AnimatedItem(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          product.imageUrl,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(product.name),
                      subtitle: Text(product.brand),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailsScreen(
                                    product: product),
                          ),
                        );
                      },
                    ),
                  )),
                ],

                if (_filteredBrands.isEmpty &&
                    _filteredProducts.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'No results found 😔',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🔥 PREMIUM ANIMATION
class _AnimatedItem extends StatefulWidget {
  const _AnimatedItem({required this.child});

  final Widget child;

  @override
  State<_AnimatedItem> createState() => _AnimatedItemState();
}

class _AnimatedItemState extends State<_AnimatedItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}