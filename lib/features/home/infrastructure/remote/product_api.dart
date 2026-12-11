import 'dart:convert';
import 'dart:io';

import 'package:easy_store/features/home/infrastructure/remote/category_dto.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_dto.dart';
import 'package:http/http.dart' as http;

class ProductApi {
  // API (caso 9): cambia endpoint, búsqueda y ruta de la lista según el JSON.
  final String baseUrl = 'https://dummyjson.com';
  final String productsPath = 'products';
  final String searchPath = 'products/search';
  final String searchParameter = 'q';
  final String categoryPath = 'products/category';
  final String categoriesPath = 'products/categories';
  final List<String> productListPath = const ['products'];
  final List<String> categoryListPath = const [];
  // 'limit=0' SOLO es de DummyJSON. Para otra API usa const {} o su paginación.
  final Map<String, String> listParameters = const {'limit': '0'};

  Future<List<ProductDto>> getProducts() {
    final Uri uri = Uri.parse(
      '$baseUrl/$productsPath',
    ).replace(queryParameters: listParameters.isEmpty ? null : listParameters);
    return _getProducts(uri);
  }

  Future<List<ProductDto>> searchProducts(String query) {
    final Uri uri = Uri.parse('$baseUrl/$searchPath')
        .replace(queryParameters: {...listParameters, searchParameter: query});
    return _getProducts(uri);
  }

  Future<List<ProductDto>> getProductsByCategory(String category) {
    final Uri uri = Uri.parse(
      '$baseUrl/$categoryPath/${Uri.encodeComponent(category)}',
    ).replace(queryParameters: listParameters.isEmpty ? null : listParameters);
    return _getProducts(uri);
  }

  Future<List<CategoryDto>> getCategories() async {
    final Uri uri = Uri.parse('$baseUrl/$categoriesPath');
    final items = await _getList(uri, categoryListPath);
    return items.map(CategoryDto.fromJson).toList();
  }

  Future<List<ProductDto>> _getProducts(Uri uri) async {
    final items = await _getList(uri, productListPath);
    return items.map(ProductDto.fromJson).toList();
  }

  Future<List<Map<String, dynamic>>> _getList(
    Uri uri,
    List<String> path,
  ) async {
    final http.Response response = await http.get(uri);
    if (response.statusCode != HttpStatus.ok) {
      throw Exception('HTTP ${response.statusCode} while loading $uri');
    }

    Object? value = jsonDecode(response.body);
    for (final key in path) {
      if (value is! Map<String, dynamic>) {
        throw FormatException('Expected an object before "$key" at $uri');
      }
      value = value[key];
    }
    if (value is! List) {
      throw FormatException('Expected a list at $uri (path: $path)');
    }
    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw FormatException('Expected an object in the list at $uri');
      }
      return item;
    }).toList();
  }
}
