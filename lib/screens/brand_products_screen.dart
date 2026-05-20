import 'package:flutter/material.dart';
import 'product_details_screen.dart';
import '../models/product.dart';

class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({super.key, required this.brandName});

  final String brandName;

  List<_BrandProduct> _getProducts(String name) {
    final key = name.replaceAll('\n', ' ').toLowerCase();

    if (key.contains('dior')) {
      return const [
        _BrandProduct(
          id: 'dior_addict_lip_glow_oil',
          title: 'Dior Addict Lip Glow Oil',
          price: '₸20 160',
          imageUrl: 'https://media.ultainc.com/i/ulta/2650620_sw?fmt=auto&w=900',
          description: 'Hydrating lip oil with glossy finish.',
        ),
        _BrandProduct(
          id: 'dior_backstage_rosy_glow_blush',
          title: 'Dior Backstage Rosy Glow Blush',
          price: '₸19 900',
          imageUrl: 'https://media.ultainc.com/i/ulta/2569350_sw?fmt=auto&w=900',
          description: 'Iconic blush with natural glow.',
        ),
      ];
    }

    if (key.contains('rare')) {
      return const [
        _BrandProduct(
          id: 'rare_soft_pinch_liquid_blush',
          title: 'Soft Pinch Liquid Blush',
          price: '₸13 500',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2493212-main-zoom.jpg',
          description: 'Liquid blush with long-wear soft finish.',
        ),
        _BrandProduct(
          id: 'rare_positive_light_tinted_moisturizer',
          title: 'Positive Light Tinted Moisturizer',
          price: '₸16 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2578625-main-zoom.jpg',
          description: 'Light coverage, fresh glow.',
        ),
      ];
    }

    if (key.contains('fenty')) {
      return const [
        _BrandProduct(
          id: 'fenty_gloss_bomb_universal',
          title: 'Gloss Bomb Universal Lip Luminizer',
          price: '₸10 560',
          imageUrl: 'https://www.sephora.com/productimages/sku/s1973271-main-zoom.jpg',
          description: 'High shine, non-sticky feel.',
        ),
        _BrandProduct(
          id: 'fenty_pro_filtr_soft_matte_foundation',
          title: 'Pro Filt’r Soft Matte Foundation',
          price: '₸21 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2215467-main-zoom.jpg',
          description: 'Soft matte foundation, long wear.',
        ),
      ];
    }

    if (key.contains('huda')) {
      return const [
        _BrandProduct(
          id: 'huda_easy_bake_loose_powder',
          title: 'Easy Bake Loose Powder',
          price: '₸18 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2072445-main-zoom.jpg',
          description: 'Blurs, sets makeup, soft focus finish.',
        ),
        _BrandProduct(
          id: 'huda_fauxfilter_foundation',
          title: 'FauxFilter Foundation',
          price: '₸21 500',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2143642-main-zoom.jpg',
          description: 'Full coverage foundation, smooth finish.',
        ),
      ];
    }

    if (key.contains('maybelline')) {
      return const [
        _BrandProduct(
          id: 'maybelline_lash_sensational_mascara',
          title: 'Lash Sensational Mascara',
          price: '₸4 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2607026-main-zoom.jpg',
          description: 'Fan effect lashes, everyday mascara.',
        ),
        _BrandProduct(
          id: 'maybelline_fit_me_concealer',
          title: 'Fit Me Concealer',
          price: '₸3 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s1546544-main-zoom.jpg',
          description: 'Natural coverage concealer.',
        ),
      ];
    }

    if (key.contains('mac')) {
      return const [
        _BrandProduct(
          id: 'mac_matte_lipstick',
          title: 'MAC Matte Lipstick',
          price: '₸12 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2067361-main-zoom.jpg',
          description: 'Classic lipstick with matte finish.',
        ),
        _BrandProduct(
          id: 'mac_studio_fix_fluid_foundation',
          title: 'Studio Fix Fluid Foundation',
          price: '₸19 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2110931-main-zoom.jpg',
          description: 'Long-wear, matte foundation.',
        ),
      ];
    }

    if (key.contains("l’or") || key.contains("l'oreal") || key.contains('loreal')) {
      return const [
        _BrandProduct(
          id: 'loreal_voluminous_mascara',
          title: 'Voluminous Mascara',
          price: '₸4 500',
          imageUrl: 'https://www.sephora.com/productimages/sku/s1539473-main-zoom.jpg',
          description: 'Iconic mascara for volume.',
        ),
        _BrandProduct(
          id: 'loreal_infallible_fresh_wear_foundation',
          title: 'Infallible Fresh Wear Foundation',
          price: '₸7 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2297580-main-zoom.jpg',
          description: 'Lightweight long wear foundation.',
        ),
      ];
    }

    if (key.contains('nars')) {
      return const [
        _BrandProduct(
          id: 'nars_radiant_creamy_concealer',
          title: 'Radiant Creamy Concealer',
          price: '₸16 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s1411574-main-zoom.jpg',
          description: 'Creamy concealer with radiant finish.',
        ),
        _BrandProduct(
          id: 'nars_blush_orgasm',
          title: 'Blush “Orgasm”',
          price: '₸15 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2153914-main-zoom.jpg',
          description: 'Iconic blush shade.',
        ),
      ];
    }

    if (key.contains('too faced')) {
      return const [
        _BrandProduct(
          id: 'too_faced_better_than_sex_mascara',
          title: 'Better Than Sex Mascara',
          price: '₸15 500',
          imageUrl: 'https://www.sephora.com/productimages/sku/s1538269-main-zoom.jpg',
          description: 'Volumizing mascara.',
        ),
        _BrandProduct(
          id: 'too_faced_hangover_primer',
          title: 'Hangover Primer',
          price: '₸16 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s1835850-main-zoom.jpg',
          description: 'Hydrating primer for smooth base.',
        ),
      ];
    }

    if (key.contains('charlotte')) {
      return const [
        _BrandProduct(
          id: 'ct_hollywood_flawless_filter',
          title: 'Hollywood Flawless Filter',
          price: '₸22 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2075018-main-zoom.jpg',
          description: 'Glow booster for “lit-from-within” skin.',
        ),
        _BrandProduct(
          id: 'ct_airbrush_setting_spray',
          title: 'Airbrush Flawless Setting Spray',
          price: '₸18 900',
          imageUrl: 'https://www.sephora.com/productimages/sku/s2421247-main-zoom.jpg',
          description: 'Setting spray for long wear.',
        ),
      ];
    }

    return const [
      _BrandProduct(
        id: 'nyx_butter_gloss',
        title: 'Butter Gloss',
        price: '₸2 880',
        imageUrl: 'https://www.sephora.com/productimages/sku/s1932665-main-zoom.jpg',
        description: 'Buttery gloss with high shine.',
      ),
      _BrandProduct(
        id: 'nyx_epic_ink_liner',
        title: 'Epic Ink Liner',
        price: '₸4 900',
        imageUrl: 'https://www.sephora.com/productimages/sku/s2526409-main-zoom.jpg',
        description: 'Waterproof liner with sharp tip.',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final title = brandName.replaceAll('\n', ' ');
    final products = _getProducts(title);

    return Scaffold(
      backgroundColor: const Color(0xFFF6E6E0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          '$title products',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.68,
        ),
        itemCount: products.length,
        itemBuilder: (context, i) {
          final p = products[i];
          return _ProductTile(
            product: p,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsScreen(
                    product: Product(
                      id: p.id,
                      brand: title,
                      name: p.title,
                      price: p.price,
                      imageUrl: p.imageUrl,
                      description: p.description,
                      skinTypes: const ['Normal', 'Dry', 'Oily', 'Combination', 'Sensitive'],
                      goals: const ['Hydration'],
                    ),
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

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product, required this.onTap});

  final _BrandProduct product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF3DAD4),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        product.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Center(
                          child: Icon(Icons.broken_image_outlined),
                        ),
                      ),
                      Positioned.fill(
                        child: ColoredBox(
                          color: const Color(0xFFFFA6B8).withOpacity(0.16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                product.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF7A4A4A),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              product.price,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: Color(0xFF8B2BE2),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class _BrandProduct {
  final String id;
  final String title;
  final String price;
  final String imageUrl;
  final String description;

  const _BrandProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}