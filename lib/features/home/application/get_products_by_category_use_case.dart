import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/domain/product_repository.dart';

class GetProductsByCategoryUseCase {
  final ProductRepository repository;

  const new({required this.repository});

  Future<List<Product>> execute(String category) async {
    return await repository.getProductsByCategory(category);
  }
}
