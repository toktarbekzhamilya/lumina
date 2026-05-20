import 'package:flutter/material.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  // 6 блоков – по очереди
  late final Animation<double> _a1;
  late final Animation<double> _a2;
  late final Animation<double> _a3;
  late final Animation<double> _a4;
  late final Animation<double> _a5;
  late final Animation<double> _a6;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _a1 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.00, 0.55, curve: Curves.easeOutCubic));
    _a2 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.10, 0.65, curve: Curves.easeOutCubic));
    _a3 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.20, 0.75, curve: Curves.easeOutCubic));
    _a4 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.30, 0.85, curve: Curves.easeOutCubic));
    _a5 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.40, 0.95, curve: Curves.easeOutCubic));
    _a6 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.50, 1.00, curve: Curves.easeOutCubic));

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6E6DD);
    const orange = Color(0xFFFF8A00);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // top orange lines
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  _topLine(orange, width: 90),
                  const SizedBox(width: 12),
                  _topLine(orange, width: 130),
                  const SizedBox(width: 12),
                  _topLine(orange, width: 110),
                ],
              ),
            ),

            // header row
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: orange,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          offset: Offset(0, 7),
                          color: Color(0x22000000),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.star, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'ABOUT US',
                    style: TextStyle(
                      color: orange,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: orange, size: 28),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _PremiumIn(
                      anim: _a1,
                      child: const Text(
                        'Did you know how clean your\ncosmetics really are?',
                        style: TextStyle(
                          fontSize: 28,
                          height: 1.08,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F1B2A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _PremiumIn(
                      anim: _a2,
                      child: const Center(
                        child: Text(
                          'Our app makes it simple.',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2B2B2B),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    _PremiumIn(
                      anim: _a3,
                      child: const Text(
                        'What it does',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F1B2A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _PremiumIn(
                      anim: _a3,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Bullet(
                                  text:
                                  'Scans the ingredients of any cosmetic product in seconds',
                                ),
                                _Bullet(
                                  text:
                                  'Instantly shows which components are safe — which may cause allergies or harm',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          _MagnifierCard(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    _PremiumIn(
                      anim: _a4,
                      child: Row(
                        children: [
                          _legendDot(
                            color: const Color(0xFF2E7D32),
                            label: 'Green',
                            sub: '(eco-friendly,\ncertified, cruelty-free)',
                          ),
                          const SizedBox(width: 16),
                          _legendDot(
                            color: const Color(0xFFE53935),
                            label: 'Red',
                            sub: '(linked to\nharmful chemicals or poor\neco-standards)',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    _PremiumIn(
                      anim: _a5,
                      child: const Text(
                        'More than just scanning',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F1B2A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _PremiumIn(
                      anim: _a5,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Bullet(
                                  text:
                                  'Explore our own articles and guides about allergens, safe alternatives, and eco-cosmetics',
                                ),
                                _Bullet(
                                  text:
                                  'Check the full product composition right inside the app',
                                ),
                                _Bullet(
                                  text:
                                  'Discover different visual charts and tags that make it easy to understand',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          _SafeCard(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    _PremiumIn(
                      anim: _a6,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFC85A).withOpacity(0.55),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.lightbulb_outline,
                                color: Color(0xFF6A5A44)),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Why it matters',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF0F1B2A),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'In a world full of complicated labels, our app turns research into quick, clear answers.',
                                  style: TextStyle(
                                    fontSize: 14.8,
                                    height: 1.35,
                                    color: Color(0xFF1A2A3A),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topLine(Color color, {required double width}) {
    return Container(
      width: width,
      height: 2.5,
      decoration: BoxDecoration(
        color: color.withOpacity(0.60),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  Widget _legendDot({
    required Color color,
    required String label,
    required String sub,
  }) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                Text(
                  sub,
                  style: const TextStyle(
                    fontSize: 12.8,
                    height: 1.25,
                    color: Color(0xFF1A2A3A),
                    fontWeight: FontWeight.w500,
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

/// Premium: fade + slide up (staggered)
class _PremiumIn extends StatelessWidget {
  const _PremiumIn({required this.anim, required this.child});
  final Animation<double> anim;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: anim,
      child: child,
      builder: (context, child) {
        final t = anim.value;
        final dy = (1 - t) * 18; // slide from below
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, dy),
            child: child,
          ),
        );
      },
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14.8,
                height: 1.35,
                color: Color(0xFF1A2A3A),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MagnifierCard extends StatelessWidget {
  const _MagnifierCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.35),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 10,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFEAD8CC),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Aqua', style: TextStyle(fontWeight: FontWeight.w700)),
                  Text('Glycerin', style: TextStyle(fontWeight: FontWeight.w700)),
                  Text('Parabens', style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFBFA78B).withOpacity(0.25),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.search, size: 28, color: Color(0xFF6A5A44)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SafeCard extends StatelessWidget {
  const _SafeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.35),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.18),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2E7D32).withOpacity(0.35)),
            ),
            child: const Text(
              'SAFE',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: Color(0xFF2E7D32),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Icon(Icons.percent, color: Color(0xFF6A5A44), size: 28),
        ],
      ),
    );
  }
}