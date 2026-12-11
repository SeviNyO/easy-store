import 'package:easy_store/features/cart/application/add_cart_item_use_case.dart';
import 'package:easy_store/features/cart/application/get_cart_items_use_case.dart';
import 'package:easy_store/features/cart/application/remove_cart_item_use_case.dart';
import 'package:easy_store/features/cart/application/update_cart_item_quantity_use_case.dart';
import 'package:easy_store/features/cart/domain/cart_item.dart';
import 'package:easy_store/features/home/domain/product.dart';
import 'package:flutter/material.dart';

class CartViewModel extends ChangeNotifier {
  final GetCartItemsUseCase getCartItems;
  final AddCartItemUseCase addCartItem;
  final UpdateCartItemQuantityUseCase updateCartItemQuantity;
  final RemoveCartItemUseCase removeCartItem;

  List<CartItem> items = [];
  bool isLoading = false;
  String? errorMessage;

  double get total => items.fold(0.0, (sum, item) => sum + item.total);

  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);

  new({
    required this.getCartItems,
    required this.addCartItem,
    required this.updateCartItemQuantity,
    required this.removeCartItem,
  }) {
    loadCartItems();
  }

  Future<void> loadCartItems() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      items = await getCartItems.execute();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(Product product) async {
    await _run(() => addCartItem.execute(product));
  }

  Future<void> increment(CartItem item) async {
    await _updateQuantity(item.productId, item.quantity + 1);
  }

  Future<void> decrement(CartItem item) async {
    await _updateQuantity(item.productId, item.quantity - 1);
  }

  Future<void> removeItem(int id) async {
    items = items.where((item) => item.productId != id).toList();
    notifyListeners();
    await _run(() => removeCartItem.execute(id));
  }

  Future<void> _updateQuantity(int id, int quantity) async {
    await _run(() => updateCartItemQuantity.execute(id, quantity));
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
      items = await getCartItems.execute();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }
}
