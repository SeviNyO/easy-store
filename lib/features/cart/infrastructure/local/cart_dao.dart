import 'package:easy_store/core/app_database.dart';
import 'package:easy_store/features/cart/infrastructure/local/cart_item_entity.dart';
import 'package:sqflite/sqflite.dart';

class CartDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<CartItemEntity>> getCartItems() async {
    final Database database = await appDatabase.database;
    final List maps = await database.query('cart_items');
    return maps.map((map) => CartItemEntity.fromMap(map)).toList();
  }

  Future<void> addItem(CartItemEntity entity) async {
    final Database database = await appDatabase.database;
    final List<Map<String, Object?>> maps = await database.query(
      'cart_items',
      where: 'id = ?',
      whereArgs: [entity.id],
    );

    if (maps.isNotEmpty) {
      final CartItemEntity current = CartItemEntity.fromMap(maps.first);
      await database.update(
        'cart_items',
        {'quantity': current.quantity + entity.quantity},
        where: 'id = ?',
        whereArgs: [entity.id],
      );
      return;
    }

    await database.insert('cart_items', entity.toMap());
  }

  Future<void> updateQuantity(int id, int quantity) async {
    if (quantity <= 0) {
      await removeItem(id);
      return;
    }

    final Database database = await appDatabase.database;
    await database.update(
      'cart_items',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> removeItem(int id) async {
    final Database database = await appDatabase.database;
    await database.delete('cart_items', where: 'id = ?', whereArgs: [id]);
  }
}
