import 'dart:async';
import 'package:flutter/material.dart';
import '../services/ingredient_analyzer.dart';

class ScanDemoScreen extends StatefulWidget {
  const ScanDemoScreen({super.key});

  @override
  State<ScanDemoScreen> createState() => _ScanDemoScreenState();
}

class _ScanDemoScreenState extends State<ScanDemoScreen> {
  final TextEditingController _inciCtrl = TextEditingController();
  AnalysisResult? _result;
  bool _quickView = false;
  Timer? _scanTimer;
  double _scanLineY = 0.0;
  bool _down = true;

  @override
  void initState() {
    super.initState();

    _scanTimer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      if (!mounted) return;

      setState(() {
        if (_down) {
          _scanLineY += 1.8;
          if (_scanLineY >= 150) _down = false;
        } else {
          _scanLineY -= 1.8;
          if (_scanLineY <= 0) _down = true;
        }
      });
    });
  }

  void _analyze() {
    final text = _inciCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _result = IngredientAnalyzer.analyze(text);
      _quickView = true;
    });
  }

  @override
  void dispose() {
    _scanTimer?.cancel();
    _inciCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = _result;

    final badgeText = r == null ? "READY" : "${r.ecoLabel.toUpperCase()} ${r.ecoScore}/100";
    final badgeColor = r == null
        ? const Color(0xFF2F3A2E)
        : r.ecoLabel == 'Green'
        ? const Color(0xFF1F8B37)
        : r.ecoLabel == 'Yellow'
        ? const Color(0xFFE6A700)
        : const Color(0xFFE53935);

    return Scaffold(
      backgroundColor: const Color(0xFFF6E6E0),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  const Spacer(),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFC6C6),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.reply, size: 20),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  height: 250,
                  color: const Color(0xFF2F3A2E),
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 300,
                          height: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.75),
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 14,
                        top: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: badgeColor.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            badgeText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        right: 18,
                        top: 50 + _scanLineY,
                        child: Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4D6D).withOpacity(0.9),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                blurRadius: 14,
                                offset: Offset(0, 6),
                                color: Color(0x55FF4D6D),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Text(
                          "Demo scan: paste INCI below 👇",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => setState(() => _quickView = !_quickView),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC6C6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Quick View", style: TextStyle(fontWeight: FontWeight.w900)),
                        SizedBox(width: 8),
                        Icon(Icons.visibility_outlined, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFC7D5BF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: TextField(
                  controller: _inciCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: "Paste INCI here...\nExample: Aqua, Glycerin, Parfum, Polyethylene",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2F3A2E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _analyze,
                  child: const Text("Analyze", style: TextStyle(fontWeight: FontWeight.w900)),
                ),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF2F3A2E)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    _inciCtrl.text =
                    "Aqua, Glycerin, Aloe Barbadensis Leaf Juice, Panthenol, Niacinamide, Ceramide NP";
                    _analyze();
                  },
                  child: const Text(
                    "Try Demo (Eco Product)",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2F3A2E),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE53935)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    _inciCtrl.text =
                    "Aqua, Parfum, Polyethylene, BHT, Sodium Lauryl Sulfate, Alcohol Denat, Gelatin";
                    _analyze();
                  },
                  child: const Text(
                    "Try Demo (Risky Product)",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFE53935),
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              child: !_quickView
                  ? const Center(
                child: Text(
                  "Tap Quick View to see result 🧪",
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              )
                  : (r == null)
                  ? const Center(
                child: Text(
                  "Paste ingredients to get GREEN/RED 🌿",
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              )
                  : _ResultBlocks(result: r),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultBlocks extends StatelessWidget {
  const _ResultBlocks({required this.result});
  final AnalysisResult result;

  Color _labelColor(String label) {
    if (label == 'Green') return const Color(0xFF1F8B37);
    if (label == 'Yellow') return const Color(0xFFE6A700);
    return const Color(0xFFE53935);
  }

  @override
  Widget build(BuildContext context) {
    final greens = result.greenIngredients.isEmpty
        ? ['No clearly positive ingredients found in offline database yet.']
        : result.greenIngredients;

    final reds = result.redIngredients.isEmpty
        ? ['No major red flags detected in offline database.']
        : result.redIngredients;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      child: Column(
        children: [
          // Scores
          Row(
            children: [
              Expanded(
                child: _scoreCard(
                  title: 'Eco score',
                  score: result.ecoScore,
                  label: result.ecoLabel,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _scoreCard(
                  title: 'Safety score',
                  score: result.allergenScore,
                  label: result.allergenLabel,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          if (result.porkWarnings.isNotEmpty)
            _warningBlock(
              title: '🐷 Pork warning',
              color: const Color(0xFFFFD7D7),
              items: result.porkWarnings,
            ),

          if (result.porkWarnings.isNotEmpty) const SizedBox(height: 14),

          if (result.animalWarnings.isNotEmpty)
            _warningBlock(
              title: '⚠️ Animal-derived ingredients',
              color: const Color(0xFFFFE7CF),
              items: result.animalWarnings,
            ),

          if (result.animalWarnings.isNotEmpty) const SizedBox(height: 14),

          if (result.warnings.isNotEmpty)
            _warningBlock(
              title: '⚠️ Warnings',
              color: const Color(0xFFFFE7CF),
              items: result.warnings,
            ),

          if (result.warnings.isNotEmpty) const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFD9F4D2),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "✅ Green Ingredients",
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 10),
                ...greens.map(_bullet),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF6C7C7),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "🔴 Red Ingredients",
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 10),
                ...reds.map(_bullet),
              ],
            ),
          ),

          const SizedBox(height: 14),

          if (result.positives.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE7F2FF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "🌿 Positive Notes",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 10),
                  ...result.positives.map(_bullet),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _scoreCard({
    required String title,
    required int score,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xFF2F3A2E),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '$score/100',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF2F3A2E),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _labelColor(label).withOpacity(0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: _labelColor(label),
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _warningBlock({
    required String title,
    required Color color,
    required List<String> items,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 10),
          ...items.map(_bullet),
        ],
      ),
    );
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("•  ", style: TextStyle(fontWeight: FontWeight.w900)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                height: 1.25,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}