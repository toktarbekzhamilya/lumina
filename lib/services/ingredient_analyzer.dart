import 'ingredient_kb.dart';

class IngredientHit {
  final String matched;
  final IngredientInfo info;

  const IngredientHit({
    required this.matched,
    required this.info,
  });
}

class AnalysisResult {
  final List<IngredientHit> hits;
  final int ecoScore; // 0..100
  final int allergenScore; // 0..100

  final List<String> warnings;
  final List<String> positives;

  // 🔥 новое
  final List<String> greenIngredients;
  final List<String> redIngredients;
  final List<String> porkWarnings;
  final List<String> animalWarnings;

  const AnalysisResult({
    required this.hits,
    required this.ecoScore,
    required this.allergenScore,
    required this.warnings,
    required this.positives,
    required this.greenIngredients,
    required this.redIngredients,
    required this.porkWarnings,
    required this.animalWarnings,
  });

  String get ecoLabel {
    if (ecoScore >= 75) return 'Green';
    if (ecoScore >= 45) return 'Yellow';
    return 'Red';
  }

  String get allergenLabel {
    if (allergenScore >= 75) return 'Green';
    if (allergenScore >= 45) return 'Yellow';
    return 'Red';
  }

  bool get hasPork => porkWarnings.isNotEmpty;
  bool get hasAnimalDerived => animalWarnings.isNotEmpty;

  String toPrettyText() {
    final buf = StringBuffer();

    buf.writeln('Eco score: $ecoScore/100 ($ecoLabel)');
    buf.writeln('Safety score: $allergenScore/100 ($allergenLabel)');

    if (porkWarnings.isNotEmpty) {
      buf.writeln('\n🐷 Pork warnings:');
      for (final w in porkWarnings) {
        buf.writeln('• $w');
      }
    }

    if (animalWarnings.isNotEmpty) {
      buf.writeln('\n⚠️ Animal-derived ingredients:');
      for (final w in animalWarnings) {
        buf.writeln('• $w');
      }
    }

    if (warnings.isNotEmpty) {
      buf.writeln('\n⚠️ Warnings:');
      for (final w in warnings) {
        buf.writeln('• $w');
      }
    }

    if (greenIngredients.isNotEmpty) {
      buf.writeln('\n✅ Green ingredients:');
      for (final g in greenIngredients) {
        buf.writeln('• $g');
      }
    }

    if (redIngredients.isNotEmpty) {
      buf.writeln('\n🛑 Red ingredients:');
      for (final r in redIngredients) {
        buf.writeln('• $r');
      }
    }

    if (positives.isNotEmpty) {
      buf.writeln('\n🌿 Positive notes:');
      for (final p in positives) {
        buf.writeln('• $p');
      }
    }

    if (hits.isNotEmpty) {
      buf.writeln('\n🔎 Found ingredients:');
      for (final h in hits) {
        buf.writeln('• ${h.info.name} — ${h.info.category}');
      }
    } else {
      buf.writeln('\n🔎 No known ingredients found in offline database yet.');
      buf.writeln('Tip: add more ingredients to ingredient_kb.dart');
    }

    return buf.toString().trim();
  }
}

class IngredientAnalyzer {
  static final List<String> _porkKeywords = [
    'lard',
    'pork fat',
    'porcine',
    'porcine collagen',
    'porcine gelatin',
    'pig collagen',
    'pig gelatin',
    'swine',
  ];

  static final List<String> _animalKeywords = [
    'gelatin',
    'collagen',
    'keratin',
    'beeswax',
    'lanolin',
    'carmine',
    'shellac',
    'propolis',
    'milk protein',
    'honey',
  ];

  static List<String> tokenize(String inci) {
    final cleaned = inci
        .replaceAll(RegExp(r'[()\[\]{}]'), ' ')
        .replaceAll(';', ',')
        .replaceAll('/', ',')
        .replaceAll('.', ',')
        .toLowerCase();

    return cleaned
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  static AnalysisResult analyze(String inci) {
    final tokens = tokenize(inci);

    final hits = <IngredientHit>[];
    int ecoRiskSum = 0;
    int allergenRiskSum = 0;

    final warnings = <String>[];
    final positives = <String>[];
    final greenIngredients = <String>[];
    final redIngredients = <String>[];
    final porkWarnings = <String>[];
    final animalWarnings = <String>[];

    for (final token in tokens) {
      final normalized = token.replaceAll(RegExp(r'\s+'), ' ').trim();

      IngredientInfo? info = ingredientKB[normalized];

      final partial = ingredientKB.entries.where((e) => normalized.contains(e.key));
      if (info == null && partial.isNotEmpty) {
        info = partial.first.value;
      }

      //  pork warnings
      for (final k in _porkKeywords) {
        if (normalized.contains(k)) {
          porkWarnings.add('Contains possible pork-derived ingredient: $token');
        }
      }

      //  animal-derived warnings
      for (final k in _animalKeywords) {
        if (normalized.contains(k)) {
          animalWarnings.add('Contains possible animal-derived ingredient: $token');
        }
      }

      if (info != null) {
        hits.add(IngredientHit(matched: token, info: info));
        ecoRiskSum += info.ecoRisk;
        allergenRiskSum += info.allergenRisk;

        if (info.ecoRisk >= 2) {
          warnings.add('${info.name}: ${info.ecoNote}');
          redIngredients.add(info.name);
        }

        if (info.allergenRisk >= 2) {
          warnings.add('${info.name}: ${info.healthNote}');
          if (!redIngredients.contains(info.name)) {
            redIngredients.add(info.name);
          }
        }

        if (info.ecoRisk == 0 && info.allergenRisk == 0) {
          positives.add('${info.name}: ${info.healthNote}');
          greenIngredients.add(info.name);
        }
      }
    }

    final count = hits.isEmpty ? 1 : hits.length;

    final ecoRiskAvg = ecoRiskSum / count;
    final allergenRiskAvg = allergenRiskSum / count;

    int ecoScore = (100 - (ecoRiskAvg * 30)).clamp(0, 100).round();
    int allergenScore = (100 - (allergenRiskAvg * 30)).clamp(0, 100).round();

    // штраф за pork / animal-derived
    if (porkWarnings.isNotEmpty) {
      ecoScore = (ecoScore - 20).clamp(0, 100);
      allergenScore = (allergenScore - 10).clamp(0, 100);
    }

    if (animalWarnings.isNotEmpty) {
      ecoScore = (ecoScore - 10).clamp(0, 100);
    }

    return AnalysisResult(
      hits: hits,
      ecoScore: ecoScore,
      allergenScore: allergenScore,
      warnings: warnings.toSet().toList(),
      positives: positives.toSet().toList(),
      greenIngredients: greenIngredients.toSet().toList(),
      redIngredients: redIngredients.toSet().toList(),
      porkWarnings: porkWarnings.toSet().toList(),
      animalWarnings: animalWarnings.toSet().toList(),
    );
  }
}