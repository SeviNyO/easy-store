import 'package:easy_store/features/cart/domain/cart_repository.dart';
import 'package:easy_store/features/home/domain/product.dart';

class AddCartItemUseCase {
  final CartRepository repository;

  const new({required this.repository});

  Future<void> execute(Product product) {
    return repository.addProduct(product);
  }
}
