import 'package:easy_store/core/app_database.dart';
import 'package:easy_store/features/favorites/infrastructure/local/favorite_product_entity.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<FavoriteProductEntity>> getFavorites() async {
    final Database database = await appDatabase.database;
    final List maps = await database.query('favorites');
    return maps.map((map) => FavoriteProductEntity.fromMap(map)).toList();
  }

  Future<void> addFavorite(FavoriteProductEntity entity) async {
    final Database database = await appDatabase.database;
    await database.insert(
      'favorites',
      entity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(int id) async {
    final Database database = await appDatabase.database;
    await database.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
