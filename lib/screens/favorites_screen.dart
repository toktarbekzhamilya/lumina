import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/favorites_store.dart';
import 'product_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.allProducts});

  final List<Product> allProducts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7EF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Favorites', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: FavoritesStore.ids,
        builder: (context, favIds, _) {
          final favProducts = allProducts.where((p) => favIds.contains(p.id)).toList();

          if (favProducts.isEmpty) {
            return const Center(
              child: Text(
                'No favorites yet 💗',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            itemCount: favProducts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final p = favProducts[i];
              return InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: p)),
                ),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: 64,
                          height: 64,
                          color: const Color(0xFFF8DCE3),
                          child: Image.network(
                            p.imageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.brand,
                              style: const TextStyle(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              p.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.price,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF6B7A66),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => FavoritesStore.toggle(p.id),
                        icon: const Icon(Icons.favorite, color: Color(0xFFF26A8D)),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}