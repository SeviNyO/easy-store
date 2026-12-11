import 'dart:convert';
import 'dart:io';

import 'package:easy_store/features/home/infrastructure/remote/category_dto.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_dto.dart';
import 'package:http/http.dart' as http;

class ProductApi {
  // CASO URL: escribe las rutas sin / inicial.
  final String baseUrl = 'https://dummyjson.com';
  final String productsPath = 'products';
  final String searchPath = 'products/search';
  final String searchParameter = 'q';
  final String categoryPath = 'products/category';
  final String categoriesPath = 'products/categories';

  // CASO A: respuesta [{"id":1},{"id":2}] → lista const [].
  // CASO B: {"count":2,"results":[{"id":1},{"id":2}]} → ['results'].
  // CASO C: {"data":{"items":[{"id":1},{"id":2}]}} → ['data','items'].
  // En búsqueda cambia searchListPath; en inicio cambia productListPath.
  final List<String> productListPath = const ['products'];
  final List<String> searchListPath = const ['products'];
  final List<String> categoryListPath = const [];

  // CASO D: [{"show":{"id":1}},{"show":{"id":2}}] → ['show'].
  // Si cada elemento YA tiene id, usa const [].
  final List<String> productItemPath = const [];
  final List<String> searchItemPath = const [];

  // CASO E: {"count":2,"uno":{"id":1},"dos":{"id":2}} → true.
  // En otros casos deja false; solo se usa si NO existe una lista.
  final bool productListIsObject = false;
  final bool searchListIsObject = false;

  Future<List<ProductDto>> getProducts() {
    final Uri uri = Uri.parse('$baseUrl/$productsPath');
    return _getProducts(uri);
  }

  Future<List<ProductDto>> searchProducts(String query) {
    final Uri uri = Uri.parse('$baseUrl/$searchPath')
        .replace(queryParameters: {searchParameter: query});
    return _getProducts(uri, isSearch: true);
  }

  Future<List<ProductDto>> getProductsByCategory(String category) {
    final Uri uri = Uri.parse(
      '$baseUrl/$categoryPath/${Uri.encodeComponent(category)}',
    );
    return _getProducts(uri);
  }

  Future<List<CategoryDto>> getCategories() async {
    final Uri uri = Uri.parse('$baseUrl/$categoriesPath');
    final items = await _getList(uri, categoryListPath);
    return items.map(CategoryDto.fromJson).toList();
  }

  Future<List<ProductDto>> _getProducts(
    Uri uri, {
    bool isSearch = false,
  }) async {
    final items = await _getList(
      uri,
      isSearch ? searchListPath : productListPath,
      itemPath: isSearch ? searchItemPath : productItemPath,
      listIsObject: isSearch ? searchListIsObject : productListIsObject,
    );
    return items.map(ProductDto.fromJson).toList();
  }

  Future<List<Map<String, dynamic>>> _getList(
    Uri uri,
    List<String> listPath, {
    List<String> itemPath = const [],
    bool listIsObject = false,
  }) async {
    final http.Response response = await http.get(uri);
    if (response.statusCode != HttpStatus.ok) {
      throw Exception('HTTP ${response.statusCode} while loading $uri');
    }

    Object? value = jsonDecode(response.body);
    for (final key in listPath) {
      if (value is! Map<String, dynamic>) {
        throw FormatException('Expected an object before "$key" at $uri');
      }
      value = value[key];
    }
    final List items;
    if (value is List) {
      items = value;
    } else if (listIsObject && value is Map<String, dynamic>) {
      items = value.values.whereType<Map<String, dynamic>>().toList();
    } else {
      throw FormatException('Expected a list at $uri (path: $listPath)');
    }
    return items.map((item) {
      if (item is! Map<String, dynamic>) {
        throw FormatException('Expected an object in the list at $uri');
      }
      Object? entry = item;
      for (final key in itemPath) {
        if (entry is! Map<String, dynamic>) {
          throw FormatException('Expected an object before "$key" at $uri');
        }
        entry = entry[key];
      }
      if (entry is! Map<String, dynamic>) {
        throw FormatException('Expected an object at $uri (item: $itemPath)');
      }
      return entry;
    }).toList();
  }
}
