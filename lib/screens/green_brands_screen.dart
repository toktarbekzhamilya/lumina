import 'package:flutter/material.dart';

class GreenBrandsScreen extends StatelessWidget {
  const GreenBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFDDFBFF);
    const green = Color(0xFF2E7D32);

    final items = const [
      _GreenItem(
        title: "O’right (Taiwan)",
        body:
        '“the greenest brand”; 100% recycled PET, biodegradable caps, carbon neutrality',
        imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/Toiletries_icon.svg/512px-Toiletries_icon.svg.png',
      ),
      _GreenItem(
        title: "Ethique",
        body:
        'zero-waste packaging, fully biodegradable solid products, prevented millions of plastic bottles from being discarded',
        imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2f/Box_icon.svg/512px-Box_icon.svg.png',
      ),
      _GreenItem(
        title: "Weleda",
        body:
        'biodynamic agriculture, bottle recycling through TerraCycle',
        imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Cosmetics_icon.svg/512px-Cosmetics_icon.svg.png',
      ),
      _GreenItem(
        title: "Balance Me",
        body:
        'The brand positions itself as “Honestly Natural Skincare” – working on the balance between effectiveness and natural ingredients',
        imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7f/Soap_icon.svg/512px-Soap_icon.svg.png',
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
                  _topLine(green, width: 90),
                  const SizedBox(width: 10),
                  _topLine(green, width: 120),
                  const SizedBox(width: 10),
                  _topLine(green, width: 110),
                  const Spacer(),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: green.withOpacity(0.35),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),

            // header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2DBE41),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          offset: Offset(0, 7),
                          color: Color(0x22000000),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.eco, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'GREEN brands',
                    style: TextStyle(
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Color(0xFF2E7D32), size: 28),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                child: Column(
                  children: items
                      .map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: _GreenRow(item: e),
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
        color: color.withOpacity(0.45),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _GreenRow extends StatelessWidget {
  const _GreenRow({required this.item});
  final _GreenItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // left image
        Container(
          width: 92,
          height: 92,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.55),
            borderRadius: BorderRadius.circular(18),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
              const Center(child: Icon(Icons.broken_image_outlined)),
            ),
          ),
        ),
        const SizedBox(width: 14),

        // right text
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 16,
                height: 1.35,
                color: Color(0xFF0E2A2A),
                fontWeight: FontWeight.w500,
              ),
              children: [
                const TextSpan(text: '• '),
                TextSpan(
                  text: item.title,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const TextSpan(text: ' — '),
                TextSpan(text: item.body),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _GreenItem {
  final String title;
  final String body;
  final String imageUrl;

  const _GreenItem({
    required this.title,
    required this.body,
    required this.imageUrl,
  });
}