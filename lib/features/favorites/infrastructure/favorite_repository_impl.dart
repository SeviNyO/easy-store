import 'package:easy_store/features/favorites/domain/favorite_repository.dart';
import 'package:easy_store/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:easy_store/features/favorites/infrastructure/local/favorite_product_entity.dart';
import 'package:easy_store/features/home/domain/product.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao dao;

  const new({required this.dao});

  @override
  Future<List<Product>> getFavorites() async {
    final List<FavoriteProductEntity> entities = await dao.getFavorites();
    return entities
        .map(
          (entity) => Product(
            id: entity.id,
            title: entity.title,
            description: entity.description,
            category: entity.category,
            price: entity.price,
            rating: entity.rating,
            stock: entity.stock,
            brand: entity.brand,
            thumbnail: entity.thumbnail,
          ),
        )
        .toList();
  }

  @override
  Future<void> addFavorite(Product product) async {
    await dao.addFavorite(
      FavoriteProductEntity(
        id: product.id,
        title: product.title,
        description: product.description,
        category: product.category,
        price: product.price,
        rating: product.rating,
        stock: product.stock,
        brand: product.brand,
        thumbnail: product.thumbnail,
      ),
    );
  }

  @override
  Future<void> removeFavorite(int id) async {
    await dao.removeFavorite(id);
  }
}
