import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  static final Uri _productsUri = Uri.parse('https://dummyjson.com/products');

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(_productsUri);

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data produk.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final products = data['products'] as List<dynamic>? ?? [];
    return products
        .map((item) => Product.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }
}
