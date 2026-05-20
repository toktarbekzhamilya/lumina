import 'package:flutter/material.dart';
import 'brand_products_screen.dart';

class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key, required this.brandName});

  final String brandName;

  String _key(String s) =>
      s.replaceAll('\n', ' ').replaceAll('’', "'").trim().toLowerCase();

  Map<String, Map<String, String>> get _ecoInfo => {
    'huda beauty': {
      'tagline': 'Sustainability: mindful packaging & responsible choices.',
      'about':
      'Huda Beauty is often discussed for improving packaging efficiency and reducing unnecessary components. Sustainability-minded shoppers usually look for brands to expand recyclable materials and simplify outer boxes over time.',
      'focus':
      'Packaging reduction, recyclable materials, less over-packaging.',
    },
    'rare beauty': {
      'tagline': 'Purpose-led beauty with mindful impact.',
      'about':
      'Rare Beauty is known for a mission-driven brand identity. From an eco angle, consumers typically look for ongoing progress in packaging choices and responsible production as the brand grows.',
      'focus':
      'Mindful packaging, responsible growth, long-term impact mindset.',
    },
    'fenty beauty': {
      'tagline': 'Innovation with growing eco expectations.',
      'about':
      'Fenty Beauty is recognized for innovation and inclusivity. In sustainability conversations, people often watch for lower-waste packaging options, recyclability improvements, and future refill-style solutions.',
      'focus':
      'Lower-waste packaging, recyclability, potential refill direction.',
    },
    'maybelline new york': {
      'tagline': 'Big brand, big potential to reduce waste at scale.',
      'about':
      'Maybelline is a global mass-market brand, which means even small packaging improvements can create large impact. Eco-focused users usually follow progress in reducing plastic, increasing recyclability, and improving supply-chain responsibility.',
      'focus':
      'Recyclable packaging, reduced plastic, scalable sustainability steps.',
    },
    'mac': {
      'tagline': 'Recycling culture and responsible packaging habits.',
      'about':
      'MAC is frequently mentioned for encouraging recycling behaviors through brand programs and community habits. Sustainability-minded users often value brands that make returning and recycling packaging easier.',
      'focus':
      'Recycling programs, return habits, packaging responsibility.',
    },
    "l'oréal": {
      'tagline': 'Innovation + long-term sustainability commitments.',
      'about':
      'L’Oréal is often discussed for corporate sustainability goals and research-driven improvements. Eco-minded shoppers typically look at recyclable packaging progress and responsible sourcing efforts across large portfolios.',
      'focus':
      'Corporate sustainability goals, recyclable packaging, responsible sourcing.',
    },
    'nars': {
      'tagline': 'Premium beauty evolving toward eco design.',
      'about':
      'NARS is a premium brand with iconic packaging. Sustainability-focused consumers commonly look for reduced over-packaging and more recyclable or simplified designs while keeping the luxury feel.',
      'focus':
      'Less over-packaging, more recyclable materials, premium eco design.',
    },
    'too faced': {
      'tagline': 'Playful beauty with kinder choices.',
      'about':
      'Too Faced is known for fun branding and popular makeup. In eco discussions, people often focus on cruelty-free positioning and packaging improvements such as reducing plastic and unnecessary layers.',
      'focus':
      'Cruelty-free focus, reduced packaging layers, responsible materials.',
    },
    'charlotte tilbury': {
      'tagline': 'Luxury glow with eco progress.',
      'about':
      'Charlotte Tilbury is associated with luxury beauty routines. Eco-minded shoppers usually expect premium brands to move toward more recyclable and reduced-waste packaging while keeping the premium experience.',
      'focus':
      'Luxury packaging evolution, reduced waste, potential refill direction.',
    },
    'nyx': {
      'tagline': 'Affordable trend makeup with greener packaging potential.',
      'about':
      'NYX offers accessible, trend-driven makeup. Sustainability-focused customers often look for improvements in packaging recyclability and reduced plastic use while maintaining affordability.',
      'focus':
      'Recyclable packaging direction, reduced plastic, affordable eco progress.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final title = brandName.replaceAll('\n', ' ');
    final info = _ecoInfo[_key(title)];

    final tagline = info?['tagline'] ?? 'Sustainability: brand eco overview.';
    final about = info?['about'] ??
        'This page shows sustainability-focused information about the brand.';
    final focus = info?['focus'] ?? 'Packaging, sourcing, and waste reduction.';

    return Scaffold(
      backgroundColor: const Color(0xFFF6E6E0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF3DAD4),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF7A4A4A),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // tagline pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFC6C6).withOpacity(0.55),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.eco,
                                  color: Color(0xFF2F3A2E), size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  tagline,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF2F3A2E),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          'Eco overview',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF3A2B2B),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          about,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.4,
                            color: Color(0xFF3A2B2B),
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          'Sustainability focus',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF3A2B2B),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          focus,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.35,
                            color: Color(0xFF3A2B2B),
                          ),
                        ),

                        const SizedBox(height: 16),

                        _softBox(
                          title: 'Eco tips',
                          icon: Icons.recycling,
                          lines: const [
                            '• Recycle outer boxes and paper inserts if clean and dry.',
                            '• Separate plastic, glass, and metal parts when possible.',
                            '• Rinse containers (if needed) before recycling.',
                          ],
                        ),

                        const SizedBox(height: 12),

                        _softBox(
                          title: 'Eco checklist',
                          icon: Icons.check_circle_outline,
                          lines: const [
                            '• Look for recyclable or refill-friendly packaging.',
                            '• Prefer multi-use products to reduce waste.',
                            '• Buy only what you will actually finish.',
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ✅ fixed bottom button
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B2BE2),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BrandProductsScreen(brandName: brandName),
                        ),
                      );
                    },
                    child: const Text(
                      'View products',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _softBox({
    required String title,
    required IconData icon,
    required List<String> lines,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x33FFFFFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: const Color(0xFF2F3A2E)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF3A2B2B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...lines.map(
                (t) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                t,
                style: const TextStyle(
                  fontSize: 14.5,
                  height: 1.25,
                  color: Color(0xFF3A2B2B),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}