import 'package:flutter/material.dart';
import '../models/product.dart';

class BeautyPlannerScreen extends StatelessWidget {
  const BeautyPlannerScreen({super.key, required this.selectedProducts});

  final List<Product> selectedProducts;

  @override
  Widget build(BuildContext context) {
    final plan = _buildPlan(selectedProducts);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7EF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Smart Beauty Planner',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        children: [
          _infoCard(),
          const SizedBox(height: 12),

          ...plan.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _planCard(item),
          )),

          const SizedBox(height: 8),
          _ecoTips(),
        ],
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your plan is generated from your products ✅",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
          SizedBox(height: 6),
          Text(
            "...",
            style: TextStyle(fontWeight: FontWeight.w600, height: 1.25),
          ),
        ],
      ),
    );
  }

  Widget _planCard(_PlanItem p) {
    final color = p.type == _PlanType.green
        ? const Color(0xFFD9F4D2)
        : (p.type == _PlanType.red
        ? const Color(0xFFF6C7C7)
        : const Color(0xFFFFE3C6));

    final icon = p.type == _PlanType.green
        ? Icons.eco
        : (p.type == _PlanType.red ? Icons.warning_rounded : Icons.event_note);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  p.subtitle,
                  style: const TextStyle(fontWeight: FontWeight.w600, height: 1.25),
                ),
                const SizedBox(height: 6),
                Text(
                  "⏰ ${p.whenText}",
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ecoTips() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("🌿 Eco habits", style: TextStyle(fontWeight: FontWeight.w900)),
          SizedBox(height: 6),
          Text("• Recycle boxes & paper inserts if clean and dry.",
              style: TextStyle(fontWeight: FontWeight.w600)),
          Text("• Rinse containers before recycling (if needed).",
              style: TextStyle(fontWeight: FontWeight.w600)),
          Text("• Prefer refills or multi-use products.",
              style: TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  List<_PlanItem> _buildPlan(List<Product> items) {
    final text = items.map((e) => "${e.brand} ${e.name}".toLowerCase()).join(" ");

    final hasSpf = text.contains('spf') || text.contains('sunscreen');
    final hasMascara = text.contains('mascara') || text.contains('lash');
    final hasCleanser = text.contains('cleanser') || text.contains('wash');
    final hasMoisturizer = text.contains('cream') || text.contains('moist');

    final plan = <_PlanItem>[];

    // Skincare routine
    if (hasCleanser) {
      plan.add(const _PlanItem(
        type: _PlanType.green,
        title: "Daily skincare routine",
        subtitle: "Use cleanser in the evening to remove makeup/SPF and pollution.",
        whenText: "Every day (PM)",
      ));
    }
    if (hasMoisturizer) {
      plan.add(const _PlanItem(
        type: _PlanType.green,
        title: "Hydration reminder",
        subtitle: "Moisturizer supports skin barrier and can reduce irritation.",
        whenText: "Morning + Evening",
      ));
    }

    // SPF
    if (hasSpf) {
      plan.add(const _PlanItem(
        type: _PlanType.orange,
        title: "SPF reapply",
        subtitle: "Reapply every 2–3 hours when outdoors for real protection.",
        whenText: "Outdoor days",
      ));
      plan.add(const _PlanItem(
        type: _PlanType.orange,
        title: "SPF check",
        subtitle: "Check expiration date and storage (heat reduces effectiveness).",
        whenText: "Once per month",
      ));
    } else {
      plan.add(const _PlanItem(
        type: _PlanType.red,
        title: "No SPF selected",
        subtitle: "Add sunscreen to reduce UV damage and support long-term skin health.",
        whenText: "Recommended",
      ));
    }

    // Mascara replacement
    if (hasMascara) {
      plan.add(const _PlanItem(
        type: _PlanType.orange,
        title: "Replace mascara",
        subtitle: "Mascara should be replaced every 3–6 months for hygiene.",
        whenText: "Every 4 months",
      ));
    }

    // Composition check
    plan.add(const _PlanItem(
      type: _PlanType.green,
      title: "Ingredient check",
      subtitle: "Re-check ingredients when you buy a new product or reformulation happens.",
      whenText: "Before repurchase",
    ));

    return plan;
  }
}

enum _PlanType { green, orange, red }

class _PlanItem {
  final _PlanType type;
  final String title;
  final String subtitle;
  final String whenText;

  const _PlanItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.whenText,
  });
}