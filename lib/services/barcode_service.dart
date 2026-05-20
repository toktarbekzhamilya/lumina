import 'dart:convert';
import 'package:http/http.dart' as http;

class BarcodeService {
  static Future<Map<String, dynamic>?> fetchCosmeticByBarcode(String code) async {
    final url = Uri.parse(
      'https://world.openbeautyfacts.org/api/v0/product/$code.json',
    );

    final res = await http.get(url);

    if (res.statusCode != 200) return null;

    final data = jsonDecode(res.body);

    if (data['status'] != 1) return null;

    final product = data['product'] ?? {};

    return {
      'barcode': code,
      'name': product['product_name'] ?? 'Unknown product',
      'brand': product['brands'] ?? 'Unknown brand',
      'ingredients': product['ingredients_text'] ?? '',
      'imageUrl': product['image_url'] ?? '',
    };
  }
}