import 'package:easy_store/features/cart/domain/cart_repository.dart';

class RemoveCartItemUseCase {
  final CartRepository repository;

  const new({required this.repository});

  Future<void> execute(int id) {
    return repository.removeItem(id);
  }
}
