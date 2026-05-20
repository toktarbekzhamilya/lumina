import 'package:flutter/material.dart';
import '../models/product.dart';
import 'beauty_planner_screen.dart';

class PlannerSetupScreen extends StatefulWidget {
  const PlannerSetupScreen({super.key, required this.allProducts});

  final List<Product> allProducts;

  @override
  State<PlannerSetupScreen> createState() => _PlannerSetupScreenState();
}

class _PlannerSetupScreenState extends State<PlannerSetupScreen> {
  final Set<String> _selectedIds = {};

  @override
  Widget build(BuildContext context) {
    final products = widget.allProducts;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7EF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Planner setup',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF3EC),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                "Select your products — the planner will create reminders automatically.\n\nTip: choose skincare, SPF, makeup.",
                style: TextStyle(fontWeight: FontWeight.w700, height: 1.25),
              ),
            ),
            const SizedBox(height: 14),

            Expanded(
              child: ListView.separated(
                itemCount: products.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final p = products[i];
                  final selected = _selectedIds.contains(p.id);

                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selectedIds.remove(p.id);
                        } else {
                          _selectedIds.add(p.id);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFFCFE7D7) : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFF1F8B37)
                              : const Color(0x22000000),
                        ),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 58,
                              height: 58,
                              color: const Color(0xFFF8DCE3),
                              child: Image.network(
                                p.imageUrl,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) =>
                                const Icon(Icons.broken_image_outlined),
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
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF2F3A2E),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  p.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF1F8B37)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFF1F8B37)
                                    : const Color(0xFF9AA59A),
                              ),
                            ),
                            child: selected
                                ? const Icon(Icons.check,
                                size: 18, color: Colors.white)
                                : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F3A2E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: _selectedIds.isEmpty
                    ? null
                    : () {
                  final selectedProducts = products
                      .where((p) => _selectedIds.contains(p.id))
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BeautyPlannerScreen(
                        selectedProducts: selectedProducts,
                      ),
                    ),
                  );
                },
                child: Text(
                  _selectedIds.isEmpty
                      ? 'Select at least 1 product'
                      : 'Create my planner (${_selectedIds.length})',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}