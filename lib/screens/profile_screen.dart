import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../services/favorites_store.dart';
import 'product_details_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.allProducts});

  final List<Product> allProducts;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> _skinTypes = const [
    'Normal',
    'Dry',
    'Oily',
    'Combination',
    'Sensitive'
  ];

  final List<String> _goals = const [
    'Hydration',
    'Acne control',
    'Brightening',
    'Anti-aging',
    'Barrier repair',
    'Redness calm',
    'Sun protection'
  ];

  final TextEditingController _nameC = TextEditingController();

  String _email = '';
  String? _selectedSkinType;
  final Set<String> _selectedGoals = {};

  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameC.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final data = await ProfileService.loadProfile();

    if (!mounted) return;

    setState(() {
      _nameC.text = (data?['name'] ?? '').toString();
      _email = (data?['email'] ?? '').toString();
      _selectedSkinType = data?['skinType'] as String?;
      _selectedGoals
        ..clear()
        ..addAll(((data?['goals'] as List?) ?? []).cast<String>());
      _loading = false;
    });
  }

  Future<void> _saveProfile() async {
    if (_nameC.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your name')),
      );
      return;
    }

    setState(() => _saving = true);

    await ProfileService.saveProfile(
      name: _nameC.text.trim(),
      skinType: _selectedSkinType,
      goals: _selectedGoals.toList(),
    );

    if (!mounted) return;

    setState(() => _saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved ✅')),
    );
  }

  void _toggleGoal(String g) {
    setState(() {
      if (_selectedGoals.contains(g)) {
        _selectedGoals.remove(g);
      } else {
        _selectedGoals.add(g);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF3F7EF);
    const card = Color(0xFFF6E6E0);
    const soft = Color(0xFFF3DAD4);
    const titleColor = Color(0xFF2F3A2E);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        foregroundColor: titleColor,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // USER INFO
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 12,
                    offset: Offset(0, 8),
                    color: Color(0x22000000),
                  )
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: const Color(0xFFC7D5BF),
                    child: Text(
                      _nameC.text.isNotEmpty
                          ? _nameC.text.trim()[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF2F3A2E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _nameC.text.isEmpty ? 'User' : _nameC.text,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: titleColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _email,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // PROFILE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 12,
                    offset: Offset(0, 8),
                    color: Color(0x22000000),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your skin profile',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 12),

                  const Text(
                    'Name',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameC,
                    decoration: InputDecoration(
                      hintText: 'Enter your name',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Skin type',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFC7D5BF),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedSkinType,
                        hint: const Text('Choose skin type'),
                        isExpanded: true,
                        items: _skinTypes
                            .map(
                              (t) => DropdownMenuItem(
                            value: t,
                            child: Text(
                              t,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _selectedSkinType = v),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Goals',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _goals.map((g) {
                      final selected = _selectedGoals.contains(g);
                      return GestureDetector(
                        onTap: () => _toggleGoal(g),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? const Color(0xFFFFC6C6)
                                : const Color(0xFFECE6E2),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFFF26A8D)
                                  : const Color(0x22000000),
                            ),
                          ),
                          child: Text(
                            g,
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: selected
                                  ? const Color(0xFF7A4A4A)
                                  : const Color(0xFF2F3A2E),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2F3A2E),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: _saving ? null : _saveProfile,
                      child: _saving
                          ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : const Text(
                        'Save',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // FAVORITES
            const Text(
              'Favorites',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 10),

            ValueListenableBuilder<Set<String>>(
              valueListenable: FavoritesStore.ids,
              builder: (context, favIds, _) {
                final favProducts = widget.allProducts
                    .where((p) => favIds.contains(p.id))
                    .toList();

                if (favProducts.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: soft,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'No favorites yet 💗\nTap the heart on products to save them.',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  );
                }

                return Column(
                  children: favProducts.map((p) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductDetailsScreen(product: p),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: soft,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  width: 62,
                                  height: 62,
                                  color: Colors.white.withOpacity(0.45),
                                  child: Image.network(
                                    p.imageUrl,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) =>
                                    const Icon(
                                      Icons.broken_image_outlined,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.brand,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      p.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      p.price,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFFF26A8D),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () =>
                                    FavoritesStore.toggle(p.id),
                                icon: const Icon(
                                  Icons.favorite,
                                  color: Color(0xFFF26A8D),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 18),

            // LOGOUT
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF2F3A2E)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () async {
                  await AuthService.logout();
                  await FavoritesStore.clear();

                  if (!context.mounted) return;

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/auth',
                        (route) => false,
                  );
                },
                child: const Text(
                  'Log out',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2F3A2E),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}