import 'package:easy_store/features/cart/domain/cart_item.dart';
import 'package:easy_store/features/cart/domain/cart_repository.dart';
import 'package:easy_store/features/cart/infrastructure/local/cart_dao.dart';
import 'package:easy_store/features/cart/infrastructure/local/cart_item_entity.dart';
import 'package:easy_store/features/home/domain/product.dart';

class CartRepositoryImpl implements CartRepository {
  final CartDao dao;

  const new({required this.dao});

  @override
  Future<List<CartItem>> getCartItems() async {
    final List<CartItemEntity> entities = await dao.getCartItems();
    return entities
        .map(
          (entity) => CartItem(
            productId: entity.id,
            title: entity.title,
            price: entity.price,
            thumbnail: entity.thumbnail,
            quantity: entity.quantity,
          ),
        )
        .toList();
  }

  @override
  Future<void> addProduct(Product product) async {
    await dao.addItem(
      CartItemEntity(
        id: product.id,
        title: product.title,
        price: product.price,
        thumbnail: product.thumbnail,
        quantity: 1,
      ),
    );
  }

  @override
  Future<void> updateQuantity(int id, int quantity) {
    return dao.updateQuantity(id, quantity);
  }

  @override
  Future<void> removeItem(int id) {
    return dao.removeItem(id);
  }
}
