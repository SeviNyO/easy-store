import 'package:easy_store/features/favorites/application/get_favorites_use_case.dart';
import 'package:easy_store/features/favorites/application/remove_favorite_use_case.dart';
import 'package:easy_store/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:easy_store/features/home/application/get_categories_use_case.dart';
import 'package:easy_store/features/home/application/get_products_by_category_use_case.dart';
import 'package:easy_store/features/home/application/get_products_use_case.dart';
import 'package:easy_store/features/home/application/search_products_use_case.dart';
import 'package:easy_store/features/home/domain/category.dart';
import 'package:easy_store/features/home/domain/product.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetProductsUseCase getProducts;
  final SearchProductsUseCase searchProducts;
  final GetProductsByCategoryUseCase getProductsByCategory;
  final GetCategoriesUseCase getCategories;
  final GetFavoritesUseCase getFavorites;
  final ToggleFavoriteUseCase toggleFavorite;
  final RemoveFavoriteUseCase removeFavorite;

  List<Product> products = [];
  List<Category> categories = [];
  List<Product> favorites = [];
  bool isLoading = false;
  String? errorMessage;
  String? selectedCategory;

  new({
    required this.getProducts,
    required this.searchProducts,
    required this.getProductsByCategory,
    required this.getCategories,
    required this.getFavorites,
    required this.toggleFavorite,
    required this.removeFavorite,
  }) {
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await getProducts.execute();
      // CATEGORÍAS (caso 8): sin endpoint, quita esta llamada y el filtro.
      categories = await getCategories.execute();
      favorites = await getFavorites.execute();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // BUSCADOR (caso 7): si lo quitas, elimina este método y sus dependencias.
  Future<void> search(String query) async {
    selectedCategory = null;
    await _loadProducts(() => searchProducts.execute(query));
  }

  // CATEGORÍAS (caso 8): si lo quitas, elimina este método y sus dependencias.
  Future<void> filterByCategory(String? category) async {
    selectedCategory = category;

    if (category == null) {
      await _loadProducts(getProducts.execute);
      return;
    }

    await _loadProducts(() => getProductsByCategory.execute(category));
  }

  bool isFavorite(int id) {
    return favorites.any((product) => product.id == id);
  }

  Future<void> toggleFavoriteProduct(Product product) async {
    await toggleFavorite.execute(product);
    favorites = await getFavorites.execute();
    notifyListeners();
  }

  Future<void> removeFavoriteProduct(int id) async {
    favorites = favorites.where((product) => product.id != id).toList();
    notifyListeners();

    await removeFavorite.execute(id);
    favorites = await getFavorites.execute();
    notifyListeners();
  }

  Future<void> _loadProducts(Future<List<Product>> Function() action) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await action();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
