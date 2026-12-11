import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/domain/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  const new({required this.repository});

  Future<List<Product>> execute() async {
    return await repository.getProducts();
  }
}
