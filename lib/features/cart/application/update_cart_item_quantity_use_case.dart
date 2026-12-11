import 'package:easy_store/features/cart/domain/cart_repository.dart';

class UpdateCartItemQuantityUseCase {
  final CartRepository repository;

  const new({required this.repository});

  Future<void> execute(int id, int quantity) {
    return repository.updateQuantity(id, quantity);
  }
}
