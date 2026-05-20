import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'real_scan_screen.dart';
import '../models/product.dart';
import '../services/favorites_store.dart';
import '../services/profile_service.dart';
import 'about_us_screen.dart';
import 'allergens_screen.dart';
import 'eco_chat_overlay_screen.dart';
import 'green_brands_screen.dart';
import 'planner_setup_screen.dart';
import 'product_details_screen.dart';
import 'profile_screen.dart';
import 'scan_demo_screen.dart';
import 'search_screen.dart';
import 'top_brands_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bottomIndex = 0;

  final PageController _topController = PageController(viewportFraction: 0.88);
  final PageController _productController = PageController(viewportFraction: 0.72);

  Timer? _topTimer;
  Timer? _productTimer;

  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  String _query = '';

  String? _userSkinType;
  List<String> _userGoals = [];
  bool _profileLoaded = false;

  final _topBanners = const [
    _TopBanner(title: 'SKINCARE', icon: Icons.spa),
    _TopBanner(title: 'MAKEUP', icon: Icons.brush),
    _TopBanner(title: 'FRAGRANCE', icon: Icons.local_florist),
  ];

  final _categories = const [
    _CategoryChip(label: 'TOP brands', color: Color(0xFF9FA7E9), icon: Icons.star),
    _CategoryChip(label: 'GREEN\nbrands', color: Color(0xFF28A745), icon: Icons.eco),
    _CategoryChip(label: 'RED brands', color: Color(0xFFE53935), icon: Icons.local_fire_department),
    _CategoryChip(label: 'ALLERGENS', color: Color(0xFF1E56FF), icon: Icons.warning_amber_rounded),
    _CategoryChip(label: 'ABOUT US', color: Color(0xFFFF8A00), icon: Icons.info_outline),
  ];

  final List<Product> _products = [
    Product(
      id: 'spf_lrp_anthelios_u400',
      brand: 'La Roche-Posay',
      name: 'Anthelios UVMune 400 Invisible Fluid SPF50+',
      price: '9 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7f/Sunscreen_bottle.jpg/640px-Sunscreen_bottle.jpg',
      description: 'High protection SPF for daily use. Reapply outdoors every 2–3 hours.',
      skinTypes: ['Normal', 'Dry', 'Oily', 'Combination', 'Sensitive'],
      goals: ['Sun protection'],
    ),
    Product(
      id: 'spf_biore_uv_aqua',
      brand: 'Bioré',
      name: 'UV Aqua Rich Watery Essence SPF50+',
      price: '6 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0b/Lotion_bottle.jpg/640px-Lotion_bottle.jpg',
      description: 'Lightweight SPF with watery texture. Great under makeup.',
      skinTypes: ['Oily', 'Combination', 'Normal'],
      goals: ['Sun protection'],
    ),
    Product(
      id: 'cleanser_cerave_hydrating',
      brand: 'CeraVe',
      name: 'Hydrating Cleanser',
      price: '7 490 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Soap_dispenser.jpg/640px-Soap_dispenser.jpg',
      description: 'Gentle daily cleanser for normal to dry skin.',
      skinTypes: ['Dry', 'Normal', 'Sensitive'],
      goals: ['Hydration', 'Barrier repair'],
    ),
    Product(
      id: 'cleanser_cosrx_lowph',
      brand: 'COSRX',
      name: 'Low pH Good Morning Gel Cleanser',
      price: '5 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3c/Cosmetics_tube.jpg/640px-Cosmetics_tube.jpg',
      description: 'Low pH cleanser, helps keep barrier comfortable.',
      skinTypes: ['Combination', 'Oily', 'Sensitive'],
      goals: ['Barrier repair', 'Acne control'],
    ),
    Product(
      id: 'moist_neutrogena_hydroboost',
      brand: 'Neutrogena',
      name: 'Hydro Boost Water Gel',
      price: '8 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/78/Cream_jar.jpg/640px-Cream_jar.jpg',
      description: 'Light gel moisturizer for hydration and comfort.',
      skinTypes: ['Oily', 'Combination', 'Normal'],
      goals: ['Hydration'],
    ),
    Product(
      id: 'moist_kiehls_ultra_facial',
      brand: "Kiehl’s",
      name: 'Ultra Facial Cream',
      price: '12 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9d/Cream_in_jar.jpg/640px-Cream_in_jar.jpg',
      description: 'Comfortable everyday moisturizer. Supports barrier.',
      skinTypes: ['Dry', 'Normal', 'Sensitive'],
      goals: ['Hydration', 'Barrier repair'],
    ),
    Product(
      id: 'serum_theordinary_niacinamide',
      brand: 'The Ordinary',
      name: 'Niacinamide 10% + Zinc 1%',
      price: '4 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/86/Dropper_bottle.jpg/640px-Dropper_bottle.jpg',
      description: 'Serum for oiliness and texture. Patch test recommended.',
      skinTypes: ['Oily', 'Combination'],
      goals: ['Acne control', 'Brightening'],
    ),
    Product(
      id: 'serum_hyaluronic',
      brand: 'Generic',
      name: 'Hyaluronic Acid Serum',
      price: '3 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/11/Essential_oil_bottle.jpg/640px-Essential_oil_bottle.jpg',
      description: 'Hydration booster. Apply on slightly damp skin.',
      skinTypes: ['Dry', 'Normal', 'Combination', 'Sensitive'],
      goals: ['Hydration', 'Barrier repair'],
    ),
    Product(
      id: 'toner_klairs_unscented',
      brand: 'Klairs',
      name: 'Supple Preparation Unscented Toner',
      price: '6 490 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/Spray_bottle.jpg/640px-Spray_bottle.jpg',
      description: 'Hydrating toner for layering routine.',
      skinTypes: ['Dry', 'Sensitive', 'Normal'],
      goals: ['Hydration', 'Redness calm'],
    ),
    Product(
      id: 'laneige_lip_sleeping_mask',
      brand: 'LANEIGE',
      name: 'Lip Sleeping Mask',
      price: '11 990 ₸',
      imageUrl: 'https://us.laneige.com/cdn/shop/files/PDPImage_1000x1000_LSM.jpg?v=1771426377',
      description: 'Overnight leave-on lip mask for softer lips by morning.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Hydration'],
    ),
    Product(
      id: 'lip_balm',
      brand: 'Generic',
      name: 'Lip Balm (Daily)',
      price: '1 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9b/Lipstick.jpg/640px-Lipstick.jpg',
      description: 'Daily lip care. Helps prevent dryness.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Hydration'],
    ),
    Product(
      id: 'mascara_maybelline_lash_sensational',
      brand: 'Maybelline',
      name: 'Lash Sensational Mascara',
      price: '4 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4f/Mascara.jpg/640px-Mascara.jpg',
      description: 'Mascara. Replace every 3–6 months for hygiene.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Brightening'],
    ),
    Product(
      id: 'foundation_fitme',
      brand: 'Maybelline',
      name: 'Fit Me Foundation',
      price: '5 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/03/Foundation_bottle.jpg/640px-Foundation_bottle.jpg',
      description: 'Everyday foundation. Remove properly with cleanser.',
      skinTypes: ['Oily', 'Combination', 'Normal'],
      goals: ['Brightening'],
    ),
    Product(
      id: 'blush_nars_orgasm',
      brand: 'NARS',
      name: 'Blush “Orgasm”',
      price: '15 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1b/Compact_powder.jpg/640px-Compact_powder.jpg',
      description: 'Classic blush shade. Use clean brushes.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Brightening'],
    ),
    Product(
      id: 'powder_huda_easybake',
      brand: 'Huda Beauty',
      name: 'Easy Bake Loose Powder',
      price: '18 990 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/Cosmetic_powder.jpg/640px-Cosmetic_powder.jpg',
      description: 'Sets makeup with soft-focus finish.',
      skinTypes: ['Oily', 'Combination'],
      goals: ['Acne control'],
    ),
    Product(
      id: 'glossier_boy_brow',
      brand: 'Glossier',
      name: 'Boy Brow',
      price: '9 990 ₸',
      imageUrl: 'https://glossier-prod.imgix.net/files/glossier-boy-brow-dark-brown-carousel-01.png?auto=compress,format&cs=srgb&w=900',
      description: 'Grooming pomade that shapes and holds brows.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Brightening'],
    ),
    Product(
      id: 'nyx_butter_gloss',
      brand: 'NYX',
      name: 'Butter Gloss',
      price: '3 990 ₸',
      imageUrl: 'https://www.nyxcosmetics.com/dw/image/v2/AANG_PRD/on/demandware.static/-/Sites-cpd-nyxusa-master-catalog/default/dwbde19334/ProductImages/2024/LIPS/BUTTER-GLOSS-BLING-EXT/BRING-THE-BLING/NYX-PMU-Makeup-Lip-Lip-Gloss-BUTTER-GLOSS-BLING-BLGB01-BRING-THE-BLING-0800897255428-PackshotWithTexture.jpg?q=70&sfrm=jpg&sw=900',
      description: 'Non-sticky buttery lip gloss with shine.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Hydration', 'Brightening'],
    ),
    Product(
      id: 'perfume_clean',
      brand: 'Fragrance',
      name: 'Eau de Parfum (Daily)',
      price: '9 490 ₸',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/56/Perfume_bottle.jpg/640px-Perfume_bottle.jpg',
      description: 'Fragrance. If sensitive skin — patch test on clothes, not skin.',
      skinTypes: ['Normal', 'Dry', 'Sensitive', 'Combination', 'Oily'],
      goals: ['Brightening'],
    ),
  ];

  Future<void> _loadUserProfile() async {
    final data = await ProfileService.loadProfile();
    if (!mounted) return;

    setState(() {
      _userSkinType = data?['skinType'] as String?;
      _userGoals = ((data?['goals'] as List?) ?? []).cast<String>();
      _profileLoaded = true;
    });
  }

  int _productMatchScore(Product p) {
    int score = 0;

    if (_userSkinType != null && p.skinTypes.contains(_userSkinType)) {
      score += 3;
    }

    for (final goal in _userGoals) {
      if (p.goals.contains(goal)) {
        score += 2;
      }
    }

    return score;
  }

  List<Product> get _recommendedProducts {
    final q = _query.trim().toLowerCase();

    final filtered = _products.where((p) {
      if (q.isEmpty) return true;
      final text = '${p.brand} ${p.name}'.toLowerCase();
      return text.contains(q);
    }).toList();

    filtered.sort((a, b) {
      final scoreB = _productMatchScore(b);
      final scoreA = _productMatchScore(a);
      return scoreB.compareTo(scoreA);
    });

    return filtered;
  }

  Product? get _bestMatch {
    if (_recommendedProducts.isEmpty) return null;
    if (_productMatchScore(_recommendedProducts.first) == 0) return null;
    return _recommendedProducts.first;
  }

  List<Product> get _carouselProducts {
    if (_bestMatch == null) return _recommendedProducts;
    return _recommendedProducts.where((p) => p.id != _bestMatch!.id).toList();
  }

  String _whyText(Product p) {
    final reasons = <String>[];

    if (_userSkinType != null && p.skinTypes.contains(_userSkinType)) {
      reasons.add('matches your skin type');
    }

    final matchedGoals = _userGoals.where((g) => p.goals.contains(g)).toList();
    if (matchedGoals.isNotEmpty) {
      reasons.add('supports ${matchedGoals.join(', ').toLowerCase()}');
    }

    if (reasons.isEmpty) return 'Popular pick for everyday routine';
    return 'Why it fits: ${reasons.join(' and ')}';
  }

  void _openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchScreen(
          allProducts: _products,
          allBrands: _products.map((e) => e.brand).toSet().toList(),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    _loadUserProfile();

    _topTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_topController.hasClients) return;
      final next = (_topController.page ?? 0).round() + 1;
      _topController.animateToPage(
        next % _topBanners.length,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
      );
    });

    _productTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_productController.hasClients) return;
      if (_carouselProducts.isEmpty) return;

      final next = (_productController.page ?? 0).round() + 1;
      _productController.animateToPage(
        next % _carouselProducts.length,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
      );
    });

    _searchCtrl.addListener(() {
      setState(() => _query = _searchCtrl.text);
      if (_productController.hasClients) {
        _productController.jumpToPage(0);
      }
    });
  }

  @override
  void dispose() {
    _topTimer?.cancel();
    _productTimer?.cancel();
    _topController.dispose();
    _productController.dispose();
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF3F7EF);
    final card = const Color(0xFFF8DCE3);
    final bar = const Color(0xFFC7D5BF);
    final list = _carouselProducts;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 120),
          child: Column(
            children: [
              const SizedBox(height: 8),
              const Text(
                'LUMINA',
                style: TextStyle(
                  fontSize: 34,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2F3A2E),
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: _openSearch,
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: bar,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: const [
                              BoxShadow(
                                blurRadius: 10,
                                offset: Offset(0, 6),
                                color: Color(0x22000000),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 10),
                              _roundIconButton(
                                icon: Icons.menu,
                                onTap: () => _toast('Menu'),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  'Search',
                                  style: TextStyle(
                                    color: Color(0xFF4E5B4B),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              _roundIconButton(
                                icon: Icons.search,
                                onTap: _openSearch,
                              ),
                              const SizedBox(width: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfileScreen(allProducts: _products),
                        ),
                      ).then((_) => _loadUserProfile()),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFC6C6),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 10,
                              offset: Offset(0, 6),
                              color: Color(0x22000000),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.person_outline, color: Color(0xFF2F3A2E)),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              SizedBox(
                height: 135,
                child: PageView.builder(
                  controller: _topController,
                  itemCount: _topBanners.length,
                  itemBuilder: (context, i) {
                    final b = _topBanners[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: GestureDetector(
                        onTap: () => _toast(b.title),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(26),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFFD0D7),
                                Color(0xFFF1C7FF),
                                Color(0xFFD4D6FF),
                              ],
                            ),
                            boxShadow: const [
                              BoxShadow(
                                blurRadius: 12,
                                offset: Offset(0, 8),
                                color: Color(0x22000000),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 16),
                              Container(
                                width: 92,
                                height: 92,
                                decoration: const BoxDecoration(
                                  color: Color(0x66FFFFFF),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(b.icon, size: 40, color: const Color(0xFF2F3A2E)),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  b.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 20,
                                    color: Color(0xFF2F3A2E),
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),
              _dotsIndicator(),
              const SizedBox(height: 18),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'CATEGORIES',
                    style: TextStyle(
                      color: Color(0xFF6B7A66),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 104,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 18),
                  itemBuilder: (context, i) {
                    final c = _categories[i];
                    return GestureDetector(
                      onTap: () {
                        if (c.label.startsWith('TOP')) {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const TopBrandsScreen()));
                        } else if (c.label.startsWith('GREEN')) {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const GreenBrandsScreen()));
                        } else if (c.label.startsWith('ALLER')) {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const AllergensScreen()));
                        } else if (c.label == 'ABOUT US') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutUsScreen()));
                        } else {
                          _toast('Category: ${c.label.replaceAll('\n', ' ')}');
                        }
                      },
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: c.color,
                              shape: BoxShape.circle,
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 10,
                                  offset: Offset(0, 7),
                                  color: Color(0x22000000),
                                ),
                              ],
                            ),
                            child: Icon(c.icon, color: Colors.white.withOpacity(0.9)),
                          ),
                          const SizedBox(height: 6),
                          SizedBox(
                            width: 90,
                            child: Text(
                              c.label,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2F3A2E),
                                height: 1.15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 14),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _profileLoaded && (_userSkinType != null || _userGoals.isNotEmpty)
                        ? 'RECOMMENDED FOR YOU'
                        : 'PRODUCTS',
                    style: const TextStyle(
                      color: Color(0xFF6B7A66),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),

              if (_profileLoaded && (_userSkinType != null || _userGoals.isNotEmpty))
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      [
                        if (_userSkinType != null) _userSkinType!,
                        ..._userGoals,
                      ].join(' • '),
                      style: const TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 12),

              if (_bestMatch != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _BestMatchCard(
                    product: _bestMatch!,
                    whyText: _whyText(_bestMatch!),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsScreen(product: _bestMatch!),
                        ),
                      );
                    },
                  ),
                ),

              if (_bestMatch != null) const SizedBox(height: 18),

              SizedBox(
                height: 460,
                child: list.isEmpty
                    ? const Center(
                  child: Text(
                    'No results 😔',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                )
                    : PageView.builder(
                  controller: _productController,
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return AnimatedBuilder(
                      animation: _productController,
                      builder: (context, child) {
                        final page = _productController.hasClients
                            ? (_productController.page ?? index.toDouble())
                            : index.toDouble();
                        final diff = (page - index).abs();
                        final scale =
                        lerpDouble(1.0, 1.08, (1 - diff).clamp(0.0, 1.0))!;
                        return Transform.scale(scale: scale, child: child);
                      },
                      child: _ProductCard(
                        product: list[index],
                        cardColor: card,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailsScreen(product: list[index]),
                            ),
                          );
                        },
                        showBestBadge: _productMatchScore(list[index]) > 0,
                        userSkinType: _userSkinType,
                        userGoals: _userGoals,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(22, 0, 22, 18),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: bar,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              blurRadius: 14,
              offset: Offset(0, 10),
              color: Color(0x22000000),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _navItem(Icons.home_filled, 0),
            _navItem(Icons.article_outlined, 1),
            _navItem(Icons.camera_alt_outlined, 2),
            _navItem(Icons.calendar_month_outlined, 3),
            _navItem(Icons.person_outline, 4),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, int index) {
    final selected = _bottomIndex == index;

    return GestureDetector(
      onTap: () {
        if (index == 1) {
          Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false,
              pageBuilder: (_, __, ___) => const EcoChatOverlayScreen(),
            ),
          );
          return;
        }

        if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RealScanScreen(),
            ),
          );
          return;
        }

        if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlannerSetupScreen(allProducts: _products),
            ),
          );
          return;
        }

        if (index == 4) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProfileScreen(allProducts: _products),
            ),
          ).then((_) => _loadUserProfile());
          return;
        }

        setState(() => _bottomIndex = index);
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 180),
        scale: selected ? 1.15 : 1.0,
        child: Icon(
          icon,
          size: 26,
          color: selected ? const Color(0xFF2F3A2E) : const Color(0xFF6C7769),
        ),
      ),
    );
  }

  Widget _roundIconButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.45),
          borderRadius: BorderRadius.circular(21),
        ),
        child: Icon(icon, size: 20, color: const Color(0xFF2F3A2E)),
      ),
    );
  }

  Widget _dotsIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        5,
            (i) => Container(
          width: i == 2 ? 18 : 8,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: i == 2 ? const Color(0xFFF29AAA) : const Color(0xFFE5B3BF),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  void _toast(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(milliseconds: 700)),
    );
  }
}

class _BestMatchCard extends StatelessWidget {
  const _BestMatchCard({
    required this.product,
    required this.whyText,
    required this.onTap,
  });

  final Product product;
  final String whyText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 220),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFD7E0),
              Color(0xFFF7E9ED),
            ],
          ),
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              blurRadius: 14,
              offset: Offset(0, 10),
              color: Color(0x22000000),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF26A8D),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Text(
                        'Best for you',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      product.brand,
                      style: const TextStyle(
                        color: Color(0xFF7A4A4A),
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product.name,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF2F3A2E),
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.price,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFF26A8D),
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      whyText,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.3,
                        color: Color(0xFF5E695C),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                flex: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 170,
                    color: Colors.white.withOpacity(0.45),
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                      const Center(child: Icon(Icons.broken_image_outlined)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.cardColor,
    required this.onTap,
    required this.showBestBadge,
    required this.userSkinType,
    required this.userGoals,
  });

  final Product product;
  final Color cardColor;
  final VoidCallback onTap;
  final bool showBestBadge;
  final String? userSkinType;
  final List<String> userGoals;

  @override
  Widget build(BuildContext context) {
    final p = product;

    final List<String> badges = [];
    if (userSkinType != null && p.skinTypes.contains(userSkinType)) {
      badges.add('For $userSkinType Skin');
    }
    for (final g in userGoals) {
      if (p.goals.contains(g) && badges.length < 3) {
        badges.add(g);
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 14,
                      offset: Offset(0, 10),
                      color: Color(0x22000000),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          p.imageUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                          const Center(
                            child: Icon(Icons.broken_image_outlined, size: 40),
                          ),
                        ),
                        Positioned.fill(
                          child: ColoredBox(
                            color: const Color(0xFFFFA6B8).withOpacity(0.18),
                          ),
                        ),
                        Positioned(
                          right: 12,
                          top: 12,
                          child: ValueListenableBuilder<Set<String>>(
                            valueListenable: FavoritesStore.ids,
                            builder: (context, favIds, _) {
                              final liked = favIds.contains(p.id);
                              return GestureDetector(
                                onTap: () async {
                                  await FavoritesStore.toggle(p.id);
                                },
                                child: Icon(
                                  liked ? Icons.favorite : Icons.favorite_border,
                                  color: liked
                                      ? const Color(0xFFF26A8D)
                                      : Colors.white.withOpacity(0.85),
                                ),
                              );
                            },
                          ),
                        ),
                        if (showBestBadge)
                          Positioned(
                            left: 10,
                            top: 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF26A8D),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Text(
                                'Best for you',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            if (badges.isNotEmpty)
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 6,
                runSpacing: 6,
                children: badges.map((b) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECE6E2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      b,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF7A4A4A),
                      ),
                    ),
                  );
                }).toList(),
              ),

            if (badges.isNotEmpty) const SizedBox(height: 8),

            Text(
              '${p.brand} • ${p.name}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFFF26A8D),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              p.price,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                color: Color(0xFF6B7A66),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBanner {
  final String title;
  final IconData icon;
  const _TopBanner({required this.title, required this.icon});
}

class _CategoryChip {
  final String label;
  final Color color;
  final IconData icon;
  const _CategoryChip({required this.label, required this.color, required this.icon});
}