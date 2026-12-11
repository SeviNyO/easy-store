import 'package:easy_store/features/cart/domain/cart_item.dart';
import 'package:easy_store/features/home/domain/product.dart';

abstract class CartRepository {
  Future<List<CartItem>> getCartItems();
  Future<void> addProduct(Product product);
  Future<void> updateQuantity(int id, int quantity);
  Future<void> removeItem(int id);
}
