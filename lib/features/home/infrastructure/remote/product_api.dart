import 'dart:convert';
import 'dart:io';

import 'package:easy_store/features/home/infrastructure/remote/category_dto.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_dto.dart';
import 'package:http/http.dart' as http;

class ProductApi {
  final String baseUrl = 'https://dummyjson.com';

  Future<List<ProductDto>> getProducts() {
    final Uri uri = Uri.parse('$baseUrl/products')
        .replace(queryParameters: {'limit': '0'});
    return _getProducts(uri);
  }

  Future<List<CategoryDto>> getCategories() async {
    final Uri uri = Uri.parse('$baseUrl/products/categories');
    final http.Response response = await http.get(uri);

    if (response.statusCode == HttpStatus.ok) {
      final List jsons = jsonDecode(response.body);
      return jsons.map((json) => CategoryDto.fromJson(json)).toList();
    }

    throw Exception('Failed to load categories');
  }

  Future<List<ProductDto>> getProductsByCategory(String category) {
    final Uri uri = Uri.parse(
      '$baseUrl/products/category/${Uri.encodeComponent(category)}',
    ).replace(queryParameters: {'limit': '0'});
    return _getProducts(uri);
  }

  Future<List<ProductDto>> searchProducts(String query) {
    final Uri uri = Uri.parse('$baseUrl/products/search')
        .replace(queryParameters: {'q': query, 'limit': '0'});
    return _getProducts(uri);
  }

  Future<List<ProductDto>> _getProducts(Uri uri) async {
    final http.Response response = await http.get(uri);

    if (response.statusCode == HttpStatus.ok) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      final List jsons = json['products'];
      return jsons.map((json) => ProductDto.fromJson(json)).toList();
    }

    throw Exception('Failed to load products');
  }
}
