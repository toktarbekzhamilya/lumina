import 'package:flutter/material.dart';
import 'brand_screen.dart';

class TopBrandsScreen extends StatelessWidget {
  const TopBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6E6E0);
    const purple = Color(0xFF8B2BE2);
    const textMain = Color(0xFF7A4A4A);
    const barFill = Color(0xFFE7B9B5);

    final items = const [
      _BrandItem('HUDA BEAUTY', 0.85),
      _BrandItem('Rare Beauty', 0.78),
      _BrandItem('FENTY BEAUTY', 0.75),
      _BrandItem('MAYBELLINE\nNEW YORK', 0.71),
      _BrandItem('MAC', 0.68),
      _BrandItem('L’ORÉAL', 0.63),
      _BrandItem('NARS', 0.60),
      _BrandItem('Too Faced', 0.58),
      _BrandItem('Charlotte Tilbury', 0.55),
      _BrandItem('NYX', 0.52),
    ];

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // top mini-lines (как на макете)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  _topLine(purple, width: 70),
                  const SizedBox(width: 10),
                  _topLine(purple, width: 120),
                  const SizedBox(width: 10),
                  _topLine(purple, width: 90),
                  const Spacer(),
                  // маленькая точка справа (optional)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: purple.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),

            // header row
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFF9FA7E9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.star, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'TOP brands',
                    style: TextStyle(
                      color: purple,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: purple, size: 28),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 18),
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3DAD4),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 4),
                          const Text(
                            'TOP 10\nMOST POPULAR\nMAKEUP BRANDS\nWORLDWIDE 2025',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textMain,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              height: 1.05,
                            ),
                          ),
                          const SizedBox(height: 22),

                          // кликабельные строки
                          ...items.map(
                                (e) => _BrandRow(
                              name: e.name,
                              value: e.value,
                              fillColor: barFill,
                              textColor: const Color(0xFF3A2B2B),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BrandScreen(brandName: e.name.replaceAll('\n', ' ')),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    // декор слева (без lipstick чтобы не было ошибок)
                    Positioned(
                      left: 4,
                      top: 52,
                      child: Transform.rotate(
                        angle: -0.25,
                        child: Icon(
                          Icons.brush,
                          color: textMain.withOpacity(0.28),
                          size: 90,
                        ),
                      ),
                    ),

                    // декор справа снизу
                    Positioned(
                      right: 10,
                      bottom: 18,
                      child: Icon(
                        Icons.auto_awesome,
                        color: textMain.withOpacity(0.26),
                        size: 70,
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
        color: color.withOpacity(0.45),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _BrandRow extends StatelessWidget {
  final String name;
  final double value;
  final Color fillColor;
  final Color textColor;
  final VoidCallback onTap;

  const _BrandRow({
    required this.name,
    required this.value,
    required this.fillColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final percent = (value * 100).round();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 140,
              child: Text(
                name,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                  height: 1.05,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  height: 16,
                  color: Colors.white.withOpacity(0.5),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: value.clamp(0.0, 1.0),
                      child: Container(color: fillColor),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 44,
              child: Text(
                '$percent%',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.chevron_right, color: textColor.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }
}

class _BrandItem {
  final String name;
  final double value;
  const _BrandItem(this.name, this.value);
}