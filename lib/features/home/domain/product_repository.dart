import 'package:easy_store/features/home/domain/category.dart';
import 'package:easy_store/features/home/domain/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<List<Category>> getCategories();
  Future<List<Product>> getProductsByCategory(String category);
  Future<List<Product>> searchProducts(String query);
}
