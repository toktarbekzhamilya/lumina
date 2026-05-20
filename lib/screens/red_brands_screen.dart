import 'package:flutter/material.dart';

class RedBrandsScreen extends StatelessWidget {
  const RedBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFFFEFEF);
    const red = Color(0xFFE53935);

    final items = const [
      _RedItem(
        title: 'Innisfree',
        text:
        'The South Korean brand was caught in a greenwashing scandal: the so-call “paper bottle” turned out to be plastic wrapped in paper.',
        icon: Icons.spa,
      ),
      _RedItem(
        title: "L’Oréal",
        text:
        'Claims that 50% of its total ecological footprint comes from packaging, but efforts to use recycled plastic or biodegradable materials do not solve the problem on a large scale.',
        icon: Icons.brush,
      ),
      _RedItem(
        title: 'Big polluters',
        text:
        'Procter & Gamble, Nestlé, Coca-Cola, PepsiCo, Danone and others are among the world’s top plastic producers and have historically slowed legislation aimed at reducing plastic waste.',
        icon: Icons.factory,
      ),
    ];

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // top lines like макет
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  _topLine(red, width: 90),
                  const SizedBox(width: 10),
                  _topLine(red, width: 120),
                  const SizedBox(width: 10),
                  _topLine(red, width: 110),
                ],
              ),
            ),

            // header row (иконка + текст + X)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: red,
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
                    'RED brands',
                    style: TextStyle(
                      color: red,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: red, size: 28),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'RED brands',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 18),
                child: Column(
                  children: items
                      .map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: _RedRow(item: e),
                  ))
                      .toList(),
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
        color: color.withOpacity(0.55),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _RedRow extends StatelessWidget {
  const _RedRow({required this.item});
  final _RedItem item;

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFE53935);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // "photo-like" card with big icon
        Container(
          width: 160,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: [
                const Color(0xFFFFC6C6).withOpacity(0.70),
                const Color(0xFFFFE0E0).withOpacity(0.85),
              ],
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 12,
                offset: Offset(0, 10),
                color: Color(0x22000000),
              ),
            ],
          ),
          child: Stack(
            children: [
              // soft highlight
              Positioned(
                left: -20,
                top: -20,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.35),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Center(
                child: Icon(
                  item.icon,
                  size: 58,
                  color: red.withOpacity(0.85),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 14),

        // text
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 15.5,
                height: 1.35,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const TextSpan(text: '\n'),
                TextSpan(
                  text: item.text,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF2A2A2A),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RedItem {
  final String title;
  final String text;
  final IconData icon;

  const _RedItem({
    required this.title,
    required this.text,
    required this.icon,
  });
}