## !! CASO 5 — Quitar carrito

> Rutas de código desde la raíz del proyecto.

### Paso 1 · `lib/features/main/main_page.dart` (busca `// CARRITO`)

**Antes**
```dart
late final CartViewModel cartViewModel;
cartViewModel = getIt<CartViewModel>();
pages = [
  HomePage(viewModel: viewModel, cartViewModel: cartViewModel),
  FavoritesPage(viewModel: viewModel, cartViewModel: cartViewModel),
  CartPage(viewModel: cartViewModel),
];
```
**Después**
```dart
// En _MainPageState, conserva el HomeViewModel:
late final HomeViewModel viewModel;
late final List<Widget> pages;

// Dentro de initState(), después de super.initState():
viewModel = getIt<HomeViewModel>();
pages = [
  HomePage(viewModel: viewModel),
  FavoritesPage(viewModel: viewModel),
];
```

**Antes — tercer destino en `NavigationBar`**
```dart
NavigationDestination(
  icon: Icon(Icons.shopping_cart_outlined),
  selectedIcon: Icon(Icons.shopping_cart),
  label: 'Cart',
),
```
**Después — elimina ese bloque; quedan los destinos `Home` y `Favorites`.** Elimina también estas dos líneas de imports:
```dart
import 'package:easy_store/features/cart/presentation/cart_page.dart';
import 'package:easy_store/features/cart/presentation/cart_view_model.dart';
```

### Paso 2 · `lib/features/home/presentation/home_page.dart` y `lib/features/favorites/presentation/favorites_page.dart`

**Antes — en `HomePage`**
```dart
final CartViewModel cartViewModel;
const new({super.key, required this.viewModel, required this.cartViewModel});
// Al abrir ProductDetailPage:
cartViewModel: widget.cartViewModel,
```
**Después — en `HomePage`**
```dart
const new({super.key, required this.viewModel});
// En ProductDetailPage queda: product: product, viewModel: widget.viewModel,
```

**Antes — en `FavoritesPage`**
```dart
final CartViewModel cartViewModel;
const new({super.key, required this.viewModel, required this.cartViewModel});
// Al abrir ProductDetailPage:
cartViewModel: cartViewModel,
```
**Después — en `FavoritesPage`**
```dart
const new({super.key, required this.viewModel});
// En ProductDetailPage queda: product: product, viewModel: viewModel,
```
Elimina de ambos archivos el import de `features/cart/presentation/cart_view_model.dart`. En Ghibli, los constructores tienen varias líneas: elimina únicamente `required this.cartViewModel,`.

### Paso 3 · `lib/features/home/presentation/product_detail_page.dart` (busca `// CARRITO`)

**Antes — campos y constructor**
```dart
final CartViewModel cartViewModel;
const new({
  super.key,
  required this.product,
  required this.viewModel,
  required this.cartViewModel,
});
```
**Después**
```dart
const new({
  super.key,
  required this.product,
  required this.viewModel,
});
```

**Antes — al final de `Column.children`** (desde el espacio hasta el cierre del botón):
```dart
const SizedBox(height: 24),
FilledButton.icon(
  onPressed: () async {
    await cartViewModel.addProduct(product);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Added to cart')),
    );
  },
  icon: const Icon(Icons.add_shopping_cart),
  label: const Text('Add to cart'),
),
```
**Después — el `Column.children` termina así**
```dart
Text('Brand: ${product.brand ?? 'No brand'}'),
const SizedBox(height: 16),
Text(product.description),
],
```
Elimina también el comentario `// CARRITO` y el import de `features/cart/presentation/cart_view_model.dart`. **No** quites el `IconButton` de favoritos del `SliverAppBar`.

### Paso 4 · `lib/core/service_locator.dart` (busca los DOS comentarios `// CARRITO`)

**Antes — bloque completo entre favoritos y productos**
```dart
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
```
**Después — este bloque desaparece; `ProductApi` sigue justo después de los favoritos:**
```dart
getIt.registerLazySingleton<RemoveFavoriteUseCase>(
  () => RemoveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
);
getIt.registerLazySingleton<ProductApi>(() => ProductApi());
```

**Antes — otro bloque más abajo:**
```dart
getIt.registerLazySingleton<CartViewModel>(
  () => CartViewModel(
    getCartItems: getIt<GetCartItemsUseCase>(),
    addCartItem: getIt<AddCartItemUseCase>(),
    updateCartItemQuantity: getIt<UpdateCartItemQuantityUseCase>(),
    removeCartItem: getIt<RemoveCartItemUseCase>(),
  ),
);
```
**Después:** este bloque también desaparece. Elimina todos los imports de `features/cart/` en este archivo. **Conserva** `AppDatabase`, `FavoriteDao`, `ProductApi` y `HomeViewModel`.

### Paso 5 · Limpiar (opcional)

**Comprueba primero:** Run → solo quedan Home y Favoritos; abre detalle y Favoritos. Si Dart menciona `CartViewModel`, todavía hay un constructor, import o registro que lo usa.

Sin referencias al carrito, puedes borrar `lib/features/cart/`. **Deja** la tabla `cart_items` en `lib/core/app_database.dart`: no estorba y evitas migrar bases instaladas. No borres `sqflite`: favoritos lo usa.
