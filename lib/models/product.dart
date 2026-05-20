class Product {
  final String id;
  final String brand;
  final String name;
  final String price;
  final String imageUrl;
  final String description;

  // Для персональных рекомендаций
  final List<String> skinTypes;
  final List<String> goals;

  Product({
    required this.id,
    required this.brand,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.skinTypes,
    required this.goals,
  });
}