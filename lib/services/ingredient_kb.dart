class IngredientInfo {
  final String name;
  final String category;
  final String ecoNote;
  final String healthNote;
  final int ecoRisk; // 0..3
  final int allergenRisk; // 0..3

  const IngredientInfo({
    required this.name,
    required this.category,
    required this.ecoNote,
    required this.healthNote,
    required this.ecoRisk,
    required this.allergenRisk,
  });
}

const Map<String, IngredientInfo> ingredientKB = {
  // =========================
  // FRAGRANCE / PERFUME
  // =========================
  'parfum': IngredientInfo(
    name: 'Parfum',
    category: 'Fragrance',
    ecoNote: 'May include undisclosed fragrance compounds.',
    healthNote: 'Common trigger for irritation or allergy in sensitive skin.',
    ecoRisk: 1,
    allergenRisk: 3,
  ),
  'fragrance': IngredientInfo(
    name: 'Fragrance',
    category: 'Fragrance',
    ecoNote: 'May include undisclosed fragrance compounds.',
    healthNote: 'Common trigger for irritation or allergy.',
    ecoRisk: 1,
    allergenRisk: 3,
  ),
  'linalool': IngredientInfo(
    name: 'Linalool',
    category: 'Fragrance Allergen',
    ecoNote: 'Fragrance component with moderate eco concern.',
    healthNote: 'May trigger irritation in sensitive users.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'limonene': IngredientInfo(
    name: 'Limonene',
    category: 'Fragrance Allergen',
    ecoNote: 'Fragrance component with moderate eco concern.',
    healthNote: 'Can oxidize and become irritating.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'citronellol': IngredientInfo(
    name: 'Citronellol',
    category: 'Fragrance Allergen',
    ecoNote: 'Fragrance ingredient with moderate eco concern.',
    healthNote: 'Potential allergen for sensitive skin.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'geraniol': IngredientInfo(
    name: 'Geraniol',
    category: 'Fragrance Allergen',
    ecoNote: 'Fragrance ingredient with moderate eco concern.',
    healthNote: 'May cause irritation in reactive skin.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),

  // =========================
  // MICROPLASTICS / POLYMERS
  // =========================
  'polyethylene': IngredientInfo(
    name: 'Polyethylene',
    category: 'Microplastics',
    ecoNote: 'Potential microplastic concern, especially in rinse-off products.',
    healthNote: 'Usually low irritation risk.',
    ecoRisk: 3,
    allergenRisk: 0,
  ),
  'polypropylene': IngredientInfo(
    name: 'Polypropylene',
    category: 'Microplastics',
    ecoNote: 'Potential microplastic polymer.',
    healthNote: 'Usually low irritation risk.',
    ecoRisk: 3,
    allergenRisk: 0,
  ),
  'nylon-12': IngredientInfo(
    name: 'Nylon-12',
    category: 'Microplastics',
    ecoNote: 'Synthetic polymer that may contribute to microplastic pollution.',
    healthNote: 'Usually low irritation risk.',
    ecoRisk: 2,
    allergenRisk: 0,
  ),
  'acrylates copolymer': IngredientInfo(
    name: 'Acrylates Copolymer',
    category: 'Synthetic Polymer',
    ecoNote: 'Synthetic film-forming polymer with moderate eco concern.',
    healthNote: 'Usually low irritation risk.',
    ecoRisk: 2,
    allergenRisk: 0,
  ),

  // =========================
  // SILICONES
  // =========================
  'dimethicone': IngredientInfo(
    name: 'Dimethicone',
    category: 'Silicone',
    ecoNote: 'Not easily biodegradable; eco impact depends on formulation.',
    healthNote: 'Usually low irritation; can feel heavy for some.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),
  'cyclopentasiloxane': IngredientInfo(
    name: 'Cyclopentasiloxane',
    category: 'Silicone',
    ecoNote: 'Volatile silicone with some environmental concerns.',
    healthNote: 'Usually low irritation risk.',
    ecoRisk: 2,
    allergenRisk: 0,
  ),
  'cyclohexasiloxane': IngredientInfo(
    name: 'Cyclohexasiloxane',
    category: 'Silicone',
    ecoNote: 'Volatile silicone with environmental persistence concerns.',
    healthNote: 'Usually low irritation risk.',
    ecoRisk: 2,
    allergenRisk: 0,
  ),

  // =========================
  // SULFATES / CLEANSERS
  // =========================
  'sodium lauryl sulfate': IngredientInfo(
    name: 'Sodium Lauryl Sulfate',
    category: 'Sulfate',
    ecoNote: 'Common surfactant; moderate eco concern.',
    healthNote: 'Can be drying and irritating for sensitive skin.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'sodium laureth sulfate': IngredientInfo(
    name: 'Sodium Laureth Sulfate',
    category: 'Sulfate',
    ecoNote: 'Common cleansing surfactant; moderate eco concern.',
    healthNote: 'Can be drying for some users.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
  'ammonium lauryl sulfate': IngredientInfo(
    name: 'Ammonium Lauryl Sulfate',
    category: 'Sulfate',
    ecoNote: 'Strong cleansing surfactant with moderate eco concern.',
    healthNote: 'Can irritate sensitive or dry skin.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),

  // =========================
  // PARABENS / PRESERVATIVES
  // =========================
  'methylparaben': IngredientInfo(
    name: 'Methylparaben',
    category: 'Preservative (Paraben)',
    ecoNote: 'Preservative with generally low eco impact at cosmetic levels.',
    healthNote: 'Usually low allergy risk.',
    ecoRisk: 0,
    allergenRisk: 1,
  ),
  'propylparaben': IngredientInfo(
    name: 'Propylparaben',
    category: 'Preservative (Paraben)',
    ecoNote: 'Preservative with generally low eco impact.',
    healthNote: 'Usually low allergy risk.',
    ecoRisk: 0,
    allergenRisk: 1,
  ),
  'butylparaben': IngredientInfo(
    name: 'Butylparaben',
    category: 'Preservative (Paraben)',
    ecoNote: 'Preservative with some controversy.',
    healthNote: 'Low to moderate allergy concern.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
  'phenoxyethanol': IngredientInfo(
    name: 'Phenoxyethanol',
    category: 'Preservative',
    ecoNote: 'Common preservative with moderate eco concern.',
    healthNote: 'Usually safe in low concentration, but may irritate sensitive skin.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),

  // =========================
  // ALCOHOLS
  // =========================
  'alcohol denat': IngredientInfo(
    name: 'Alcohol Denat.',
    category: 'Alcohol',
    ecoNote: 'Moderate eco concern depending on source and formula.',
    healthNote: 'Can be drying and irritating, especially for dry/sensitive skin.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'denatured alcohol': IngredientInfo(
    name: 'Denatured Alcohol',
    category: 'Alcohol',
    ecoNote: 'Moderate eco concern depending on source and formula.',
    healthNote: 'Can be drying for skin barrier.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'ethanol': IngredientInfo(
    name: 'Ethanol',
    category: 'Alcohol',
    ecoNote: 'Moderate eco concern depending on source.',
    healthNote: 'Can be drying in high concentration.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
  'isopropyl alcohol': IngredientInfo(
    name: 'Isopropyl Alcohol',
    category: 'Alcohol',
    ecoNote: 'Moderate eco concern.',
    healthNote: 'Can be very drying and irritating.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),

  // =========================
  // UV FILTERS
  // =========================
  'oxybenzone': IngredientInfo(
    name: 'Oxybenzone',
    category: 'UV Filter',
    ecoNote: 'Often discussed in reef safety concerns.',
    healthNote: 'May irritate sensitive skin.',
    ecoRisk: 3,
    allergenRisk: 1,
  ),
  'octinoxate': IngredientInfo(
    name: 'Octinoxate',
    category: 'UV Filter',
    ecoNote: 'Often discussed in reef safety concerns.',
    healthNote: 'May irritate sensitive skin.',
    ecoRisk: 3,
    allergenRisk: 1,
  ),
  'avobenzone': IngredientInfo(
    name: 'Avobenzone',
    category: 'UV Filter',
    ecoNote: 'Moderate eco concern compared to mineral alternatives.',
    healthNote: 'Usually tolerated, but may irritate some users.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
  'zinc oxide': IngredientInfo(
    name: 'Zinc Oxide',
    category: 'Mineral UV Filter',
    ecoNote: 'Generally considered a better eco option than some chemical filters.',
    healthNote: 'Usually well tolerated.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'titanium dioxide': IngredientInfo(
    name: 'Titanium Dioxide',
    category: 'Mineral UV Filter',
    ecoNote: 'Generally lower eco concern than some chemical UV filters.',
    healthNote: 'Usually well tolerated.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),

  // =========================
  // GOOD / GREEN INGREDIENTS
  // =========================
  'glycerin': IngredientInfo(
    name: 'Glycerin',
    category: 'Humectant',
    ecoNote: 'Generally eco-friendly and widely used.',
    healthNote: 'Hydrating and low irritation for most skin types.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'squalane': IngredientInfo(
    name: 'Squalane',
    category: 'Emollient',
    ecoNote: 'Plant-derived squalane is considered a good eco option.',
    healthNote: 'Moisturizing and usually well tolerated.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'hyaluronic acid': IngredientInfo(
    name: 'Hyaluronic Acid',
    category: 'Humectant',
    ecoNote: 'Generally low eco concern.',
    healthNote: 'Hydrating and barrier-friendly for most users.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'sodium hyaluronate': IngredientInfo(
    name: 'Sodium Hyaluronate',
    category: 'Humectant',
    ecoNote: 'Low eco concern in cosmetic use.',
    healthNote: 'Hydrating and usually well tolerated.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'niacinamide': IngredientInfo(
    name: 'Niacinamide',
    category: 'Vitamin B3',
    ecoNote: 'Generally low eco concern.',
    healthNote: 'Supports barrier and may help with oil control.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'panthenol': IngredientInfo(
    name: 'Panthenol',
    category: 'Soothing Agent',
    ecoNote: 'Low eco concern.',
    healthNote: 'Soothing and hydrating for sensitive skin.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'allantoin': IngredientInfo(
    name: 'Allantoin',
    category: 'Soothing Agent',
    ecoNote: 'Low eco concern.',
    healthNote: 'Calming and skin-soothing ingredient.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'ceramide np': IngredientInfo(
    name: 'Ceramide NP',
    category: 'Barrier Support',
    ecoNote: 'Low eco concern.',
    healthNote: 'Helps support the skin barrier.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'ceramide ap': IngredientInfo(
    name: 'Ceramide AP',
    category: 'Barrier Support',
    ecoNote: 'Low eco concern.',
    healthNote: 'Helps support the skin barrier.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'ceramide eop': IngredientInfo(
    name: 'Ceramide EOP',
    category: 'Barrier Support',
    ecoNote: 'Low eco concern.',
    healthNote: 'Helps support the skin barrier.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'aloe vera': IngredientInfo(
    name: 'Aloe Vera',
    category: 'Botanical Soother',
    ecoNote: 'Generally low eco concern.',
    healthNote: 'Can calm and hydrate skin.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'aloe barbadensis leaf juice': IngredientInfo(
    name: 'Aloe Barbadensis Leaf Juice',
    category: 'Botanical Soother',
    ecoNote: 'Generally low eco concern.',
    healthNote: 'Calming and hydrating for many users.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'centella asiatica extract': IngredientInfo(
    name: 'Centella Asiatica Extract',
    category: 'Botanical Soother',
    ecoNote: 'Generally low eco concern.',
    healthNote: 'Often used to calm redness and irritation.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),
  'tocopherol': IngredientInfo(
    name: 'Tocopherol',
    category: 'Vitamin E',
    ecoNote: 'Low eco concern.',
    healthNote: 'Antioxidant support for skin.',
    ecoRisk: 0,
    allergenRisk: 0,
  ),

  // =========================
  // ANIMAL-DERIVED / WARNING
  // =========================
  'gelatin': IngredientInfo(
    name: 'Gelatin',
    category: 'Animal-Derived',
    ecoNote: 'Animal-derived ingredient.',
    healthNote: 'May be unsuitable for vegan/halal preferences.',
    ecoRisk: 2,
    allergenRisk: 0,
  ),
  'collagen': IngredientInfo(
    name: 'Collagen',
    category: 'Animal-Derived',
    ecoNote: 'Often animal-derived unless specified otherwise.',
    healthNote: 'May be unsuitable for vegan/halal preferences.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),
  'hydrolyzed collagen': IngredientInfo(
    name: 'Hydrolyzed Collagen',
    category: 'Animal-Derived',
    ecoNote: 'Often animal-derived unless clearly plant or marine specified.',
    healthNote: 'May be unsuitable for vegan/halal preferences.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),
  'beeswax': IngredientInfo(
    name: 'Beeswax',
    category: 'Animal-Derived',
    ecoNote: 'Animal-derived ingredient.',
    healthNote: 'Usually low irritation, but not vegan.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),
  'cera alba': IngredientInfo(
    name: 'Cera Alba (Beeswax)',
    category: 'Animal-Derived',
    ecoNote: 'Animal-derived ingredient.',
    healthNote: 'Usually low irritation, but not vegan.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),
  'lanolin': IngredientInfo(
    name: 'Lanolin',
    category: 'Animal-Derived',
    ecoNote: 'Animal-derived ingredient from wool.',
    healthNote: 'Can trigger reactions in some users.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'carmine': IngredientInfo(
    name: 'Carmine',
    category: 'Animal-Derived Colorant',
    ecoNote: 'Animal-derived color additive.',
    healthNote: 'May not suit vegan/halal preferences.',
    ecoRisk: 2,
    allergenRisk: 1,
  ),
  'shellac': IngredientInfo(
    name: 'Shellac',
    category: 'Animal-Derived',
    ecoNote: 'Animal-derived resin.',
    healthNote: 'Usually low irritation, but animal-derived.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),
  'propolis': IngredientInfo(
    name: 'Propolis',
    category: 'Animal-Derived',
    ecoNote: 'Bee-derived ingredient.',
    healthNote: 'May trigger allergy in sensitive users.',
    ecoRisk: 1,
    allergenRisk: 2,
  ),
  'milk protein': IngredientInfo(
    name: 'Milk Protein',
    category: 'Animal-Derived',
    ecoNote: 'Animal-derived ingredient.',
    healthNote: 'May not suit vegan preferences and may irritate some users.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
  'honey': IngredientInfo(
    name: 'Honey',
    category: 'Animal-Derived',
    ecoNote: 'Bee-derived ingredient.',
    healthNote: 'Usually soothing, but animal-derived.',
    ecoRisk: 1,
    allergenRisk: 0,
  ),

  // =========================
  // COMMON ACNE / CAUTION
  // =========================
  'coconut oil': IngredientInfo(
    name: 'Coconut Oil',
    category: 'Emollient',
    ecoNote: 'Moderate eco concern depending on sourcing.',
    healthNote: 'Can be comedogenic for acne-prone skin.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
  'isopropyl myristate': IngredientInfo(
    name: 'Isopropyl Myristate',
    category: 'Emollient',
    ecoNote: 'Moderate eco concern.',
    healthNote: 'Can be comedogenic for some users.',
    ecoRisk: 1,
    allergenRisk: 1,
  ),
};