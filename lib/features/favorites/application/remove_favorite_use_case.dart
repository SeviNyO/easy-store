import 'package:easy_store/features/favorites/domain/favorite_repository.dart';

class RemoveFavoriteUseCase {
  final FavoriteRepository repository;

  const new({required this.repository});

  Future<void> execute(int id) {
    return repository.removeFavorite(id);
  }
}
