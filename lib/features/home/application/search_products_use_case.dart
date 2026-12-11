import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/domain/product_repository.dart';

class SearchProductsUseCase {
  final ProductRepository repository;

  const new({required this.repository});

  Future<List<Product>> execute(String query) async {
    return await repository.searchProducts(query);
  }
}
