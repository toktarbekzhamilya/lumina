import 'package:flutter/material.dart';

class AllergensScreen extends StatelessWidget {
  const AllergensScreen({super.key});

  void _showInfo(BuildContext context, {required String title, required String body}) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.35),
      builder: (_) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE53935).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.info_outline, color: Color(0xFFE53935)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                          color: Color(0xFF0F1B2A),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    )
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 14.8,
                    height: 1.35,
                    color: Color(0xFF1A2A3A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2457FF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Close',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFEFF4FF);
    const blue = Color(0xFF2457FF);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // top lines
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  _topLine(blue, width: 80),
                  const SizedBox(width: 12),
                  _topLine(blue, width: 130),
                  const SizedBox(width: 12),
                  _topLine(blue, width: 110),
                  const Spacer(),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: blue.withOpacity(0.25),
                      shape: BoxShape.circle,
                    ),
                  )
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
                      color: blue,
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
                    'Allergens',
                    style: TextStyle(
                      color: blue,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: blue, size: 28),
                  ),
                ],
              ),
            ),

            // title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Allergens in Cosmetics',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0F1B2A),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LEFT COLUMN
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _HTitle('5) Diagnostica\nand what to do\nin case of\nreaction'),
                          const SizedBox(height: 8),
                          const Text(
                            'Patch-testing at dermatologist –\nstandard for confirming ACD\nand identifying specific allergens',
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.35,
                              color: Color(0xFF1A2A3A),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 16),

                          const _LineWithBigNumber(
                            bigNumber: '2',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _HTitle('MI/MCI/BIT:'),
                                SizedBox(height: 6),
                                Text(
                                  'highlight with\na separate “red” tag',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    height: 1.35,
                                    color: Color(0xFF1A2A3A),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 10),

                          //  clickable stickers
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              GestureDetector(
                                onTap: () => _showInfo(
                                  context,
                                  title: 'PARFUM / FRAGRANCE',
                                  body:
                                  'Fragrance can contain multiple allergens. If you have sensitive skin or a history of reactions, prefer fragrance-free products. On labels it can appear as “Parfum” or “Fragrance”. In the EU, specific fragrance allergens may be listed separately when above certain thresholds.',
                                ),
                                child: const _StickerTag(text: 'PARFUM'),
                              ),
                              GestureDetector(
                                onTap: () => _showInfo(
                                  context,
                                  title: 'MI (Methylisothiazolinone)',
                                  body:
                                  'MI is a preservative linked to allergic contact dermatitis in some people. If you react, avoid MI/MCI/BIT and choose “MI-free” options. Patch testing helps confirm which preservative triggers your skin.',
                                ),
                                child: const _StickerTag(text: 'MI'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: const [
                              _MiniCard(title: 'CREAM\nPARFUM', icon: Icons.water_drop_outlined),
                              SizedBox(width: 10),
                              _MiniCard(title: 'OXY', icon: Icons.science_outlined),
                            ],
                          ),

                          const SizedBox(height: 16),

                          const _LineWithBigNumber(
                            bigNumber: '5',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _HTitle('PPD and related\nsubstances'),
                                SizedBox(height: 6),
                                Text(
                                  '(hair/eyebrows)\nwarn about risk',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    height: 1.35,
                                    color: Color(0xFF1A2A3A),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    // RIGHT COLUMN
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _HTitle('6. How to read the\nlabel: quick check-\nlist in the app'),
                          SizedBox(height: 10),

                          _LineWithBigNumber(
                            bigNumber: '1',
                            child: _NumText(
                              text:
                              'Mark all “Parfum/list” specific allergens from the EU list (old 26-list + new 56) – show to user if ≥0,01% (rinse-off) or ≥0,01%',
                            ),
                          ),

                          SizedBox(height: 12),

                          _LineWithBigNumber(
                            bigNumber: '3',
                            child: _NumText(
                              text:
                              'Formaldehyde donors: recognize by naming patterns (Hydantoin/Urea/Quaternium-15)',
                            ),
                          ),

                          SizedBox(height: 12),

                          _LineWithBigNumber(
                            bigNumber: '4',
                            child: _NumText(
                              text:
                              'Chemical UV filters: highlight Oxybenzone (Benzophenone-3)\nSuggest alternatives:\nZnO/TiO₂',
                            ),
                          ),

                          SizedBox(height: 12),

                          _LineWithBigNumber(
                            bigNumber: '5',
                            child: _NumText(
                              text: 'PPD and related substances (hair/eyebrows)',
                            ),
                          ),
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
        color: color.withOpacity(0.55),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _HTitle extends StatelessWidget {
  const _HTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16.5,
        height: 1.15,
        fontWeight: FontWeight.w900,
        color: Color(0xFF0F1B2A),
      ),
    );
  }
}

class _LineWithBigNumber extends StatelessWidget {
  const _LineWithBigNumber({required this.bigNumber, required this.child});

  final String bigNumber;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 22),
          child: child,
        ),
        Positioned(
          right: 0,
          top: 0,
          child: Text(
            bigNumber,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF0F1B2A).withOpacity(0.85),
            ),
          ),
        ),
      ],
    );
  }
}

class _NumText extends StatelessWidget {
  const _NumText({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14.5,
        height: 1.35,
        color: Color(0xFF1A2A3A),
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _StickerTag extends StatelessWidget {
  const _StickerTag({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFE53935);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: red.withOpacity(0.16),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: red.withOpacity(0.55), width: 1.2),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, 6),
            color: Color(0x16000000),
          )
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          color: red,
          fontSize: 12.5,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 104,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.62),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              offset: Offset(0, 8),
              color: Color(0x22000000),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34, color: const Color(0xFF0F1B2A)),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  color: Color(0xFF0F1B2A),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}