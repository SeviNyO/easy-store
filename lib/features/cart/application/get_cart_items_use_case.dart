import 'package:easy_store/features/cart/domain/cart_item.dart';
import 'package:easy_store/features/cart/domain/cart_repository.dart';

class GetCartItemsUseCase {
  final CartRepository repository;

  const new({required this.repository});

  Future<List<CartItem>> execute() {
    return repository.getCartItems();
  }
}
