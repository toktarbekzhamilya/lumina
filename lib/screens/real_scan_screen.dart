import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../services/barcode_service.dart';
import '../services/ingredient_analyzer.dart';

class RealScanScreen extends StatefulWidget {
  const RealScanScreen({super.key});

  @override
  State<RealScanScreen> createState() => _RealScanScreenState();
}

class _RealScanScreenState extends State<RealScanScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  bool _handled = false;
  bool _loading = false;
  String? _lastCode;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled || _loading) return;

    final barcode = capture.barcodes.firstOrNull;
    final code = barcode?.rawValue;

    if (code == null || code.isEmpty) return;

    setState(() {
      _handled = true;
      _loading = true;
      _lastCode = code;
    });

    await _controller.stop();

    try {
      final product = await BarcodeService.fetchCosmeticByBarcode(code);

      if (!mounted) return;

      if (product == null) {
        _showNotFoundSheet(code);
        return;
      }

      final ingredients = (product['ingredients'] ?? '').toString().trim();

      if (ingredients.isEmpty) {
        _showNoIngredientsSheet(
          code: code,
          name: (product['name'] ?? 'Unknown product').toString(),
          brand: (product['brand'] ?? 'Unknown brand').toString(),
        );
        return;
      }

      final result = IngredientAnalyzer.analyze(ingredients);

      _showResultSheet(
        code: code,
        name: (product['name'] ?? 'Unknown product').toString(),
        brand: (product['brand'] ?? 'Unknown brand').toString(),
        ingredients: ingredients,
        result: result,
      );
    } catch (e) {
      if (!mounted) return;
      _showErrorSheet(e.toString());
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _restartScanner() async {
    _handled = false;
    await _controller.start();
    if (mounted) setState(() {});
  }

  Color _labelColor(String label) {
    if (label == 'Green') return const Color(0xFF1F8B37);
    if (label == 'Yellow') return const Color(0xFFE6A700);
    return const Color(0xFFE53935);
  }

  void _showNotFoundSheet(String code) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFDF4F6),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Product not found',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF2F3A2E),
                ),
              ),
              const SizedBox(height: 12),
              _infoCard(code),
              const SizedBox(height: 16),
              const Text(
                'This barcode is not available in the beauty database yet.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B7A66),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              _sheetButton('Scan again', _restartAfterClose),
            ],
          ),
        );
      },
    );
  }

  void _showNoIngredientsSheet({
    required String code,
    required String name,
    required String brand,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFDF4F6),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Ingredients not found',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF2F3A2E),
                ),
              ),
              const SizedBox(height: 12),
              _infoCard('$brand • $name\n$code'),
              const SizedBox(height: 16),
              const Text(
                'The product was found, but the ingredient list is missing in the database.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B7A66),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              _sheetButton('Scan again', _restartAfterClose),
            ],
          ),
        );
      },
    );
  }

  void _showErrorSheet(String message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFFDF4F6),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Something went wrong',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF2F3A2E),
                ),
              ),
              const SizedBox(height: 12),
              _infoCard(message),
              const SizedBox(height: 18),
              _sheetButton('Scan again', _restartAfterClose),
            ],
          ),
        );
      },
    );
  }

  void _showResultSheet({
    required String code,
    required String name,
    required String brand,
    required String ingredients,
    required AnalysisResult result,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFDF4F6),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        final greens = result.greenIngredients.isEmpty
            ? ['No clearly positive ingredients found in offline database yet.']
            : result.greenIngredients;

        final reds = result.redIngredients.isEmpty
            ? ['No major red flags detected in offline database.']
            : result.redIngredients;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2F3A2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$brand • $code',
                  style: const TextStyle(
                    color: Color(0xFF6B7A66),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),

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

                _colorBlock(
                  title: '✅ Green Ingredients',
                  color: const Color(0xFFD9F4D2),
                  items: greens,
                ),

                const SizedBox(height: 14),

                _colorBlock(
                  title: '🔴 Red Ingredients',
                  color: const Color(0xFFF6C7C7),
                  items: reds,
                ),

                if (result.positives.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  _colorBlock(
                    title: '🌿 Positive Notes',
                    color: const Color(0xFFE7F2FF),
                    items: result.positives,
                  ),
                ],

                const SizedBox(height: 14),

                _colorBlock(
                  title: '🧪 INCI',
                  color: Colors.white,
                  items: [ingredients],
                ),

                const SizedBox(height: 18),

                _sheetButton('Scan again', _restartAfterClose),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _restartAfterClose() async {
    Navigator.pop(context);
    await _restartScanner();
  }

  Widget _infoCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _sheetButton(String text, Future<void> Function() onTap) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF26A8D),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () async => onTap(),
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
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
    return _colorBlock(title: title, color: color, items: items);
  }

  Widget _colorBlock({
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7EF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Scan product',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF2F3A2E),
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF2F3A2E)),
        actions: [
          IconButton(
            onPressed: () => _controller.toggleTorch(),
            icon: const Icon(Icons.flash_on_outlined),
          ),
          IconButton(
            onPressed: () => _controller.switchCamera(),
            icon: const Icon(Icons.cameraswitch_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE4EC),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Color(0xFFF26A8D)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Point the camera at the barcode on the cosmetic product package.',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF7A4A4A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    MobileScanner(
                      controller: _controller,
                      onDetect: _onDetect,
                    ),
                    if (_loading)
                      Container(
                        color: Colors.black.withOpacity(0.35),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    Center(
                      child: Container(
                        width: 260,
                        height: 160,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFF26A8D),
                            width: 3,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 24,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.45),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _lastCode == null
                                ? 'Ready to scan'
                                : 'Last code: $_lastCode',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}