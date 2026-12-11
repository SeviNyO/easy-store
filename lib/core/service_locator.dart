import 'package:easy_store/core/app_database.dart';
import 'package:easy_store/features/auth/application/login_use_case.dart';
import 'package:easy_store/features/auth/domain/auth_repository.dart';
import 'package:easy_store/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:easy_store/features/auth/infrastructure/remote/auth_api.dart';
import 'package:easy_store/features/auth/presentation/login_view_model.dart';
import 'package:easy_store/features/cart/application/add_cart_item_use_case.dart';
import 'package:easy_store/features/cart/application/get_cart_items_use_case.dart';
import 'package:easy_store/features/cart/application/remove_cart_item_use_case.dart';
import 'package:easy_store/features/cart/application/update_cart_item_quantity_use_case.dart';
import 'package:easy_store/features/cart/domain/cart_repository.dart';
import 'package:easy_store/features/cart/infrastructure/cart_repository_impl.dart';
import 'package:easy_store/features/cart/infrastructure/local/cart_dao.dart';
import 'package:easy_store/features/cart/presentation/cart_view_model.dart';
import 'package:easy_store/features/favorites/application/get_favorites_use_case.dart';
import 'package:easy_store/features/favorites/application/remove_favorite_use_case.dart';
import 'package:easy_store/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:easy_store/features/favorites/domain/favorite_repository.dart';
import 'package:easy_store/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:easy_store/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:easy_store/features/home/application/get_categories_use_case.dart';
import 'package:easy_store/features/home/application/get_products_by_category_use_case.dart';
import 'package:easy_store/features/home/application/get_products_use_case.dart';
import 'package:easy_store/features/home/application/search_products_use_case.dart';
import 'package:easy_store/features/home/domain/product_repository.dart';
import 'package:easy_store/features/home/infrastructure/product_repository_impl.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_api.dart';
import 'package:easy_store/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<ToggleFavoriteUseCase>(
    () => ToggleFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<RemoveFavoriteUseCase>(
    () => RemoveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  // CARRITO (caso 5): quita de CartDao a RemoveCartItemUseCase; CartViewModel va abajo.
  getIt.registerLazySingleton<CartDao>(
    () => CartDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(dao: getIt<CartDao>()),
  );
  getIt.registerLazySingleton<GetCartItemsUseCase>(
    () => GetCartItemsUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<AddCartItemUseCase>(
    () => AddCartItemUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<UpdateCartItemQuantityUseCase>(
    () => UpdateCartItemQuantityUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<RemoveCartItemUseCase>(
    () => RemoveCartItemUseCase(repository: getIt<CartRepository>()),
  );

  getIt.registerLazySingleton<ProductApi>(() => ProductApi());
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(api: getIt<ProductApi>()),
  );
  getIt.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(repository: getIt<ProductRepository>()),
  );
  // BUSCADOR (caso 7): elimina este registro y el argumento searchProducts.
  getIt.registerLazySingleton<SearchProductsUseCase>(
    () => SearchProductsUseCase(repository: getIt<ProductRepository>()),
  );
  // CATEGORÍAS (caso 8): elimina los dos registros y argumentos del HomeViewModel.
  getIt.registerLazySingleton<GetProductsByCategoryUseCase>(
    () => GetProductsByCategoryUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getProducts: getIt<GetProductsUseCase>(),
      searchProducts: getIt<SearchProductsUseCase>(),
      getProductsByCategory: getIt<GetProductsByCategoryUseCase>(),
      getCategories: getIt<GetCategoriesUseCase>(),
      getFavorites: getIt<GetFavoritesUseCase>(),
      toggleFavorite: getIt<ToggleFavoriteUseCase>(),
      removeFavorite: getIt<RemoveFavoriteUseCase>(),
    ),
  );
  // CARRITO (caso 5): quita también este registro y sus imports.
  getIt.registerLazySingleton<CartViewModel>(
    () => CartViewModel(
      getCartItems: getIt<GetCartItemsUseCase>(),
      addCartItem: getIt<AddCartItemUseCase>(),
      updateCartItemQuantity: getIt<UpdateCartItemQuantityUseCase>(),
      removeCartItem: getIt<RemoveCartItemUseCase>(),
    ),
  );

  // LOGIN (caso 4): elimina registros AuthApi ... LoginViewModel e imports.
  getIt.registerLazySingleton<AuthApi>(() => AuthApi());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(api: getIt<AuthApi>()),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<LoginViewModel>(
    () => LoginViewModel(login: getIt<LoginUseCase>()),
  );
}
