# Guía rápida de modificaciones

> **Abre solo el caso que necesitas.** Los ejemplos se aplican en este mismo proyecto: no tienes que crear ni copiar otro. Esta guía es válida para **Easy Store** (`easy_store`, «Easy Store») y **Easy Ghibli** (`easy_shop`, «Easy Shop»). Cuando un ejemplo diga `easy_store`, usa `easy_shop` si estás en Ghibli.
>
> **Busca el nombre o comentario, no el número de línea:** las líneas cambian al editar. Los `...` indican código que se conserva, **no texto que se escribe**. Para probar, pulsa **Run**; si cambiaste código o configuración, usa **Restart** si Hot Reload no lo refleja.

---

## Empieza aquí: adaptación en el examen

1. **Mira una respuesta real de la API**: endpoint de lista, endpoint de búsqueda, forma del JSON y nombres/tipos de campos. No hay parámetros de paginación por defecto.
2. **`lib/features/home/infrastructure/remote/product_api.dart` → caso 9:** busca `// CASO A`, `// CASO B`, `// CASO C`, `// CASO D` o `// CASO E` y cambia solo los valores que indiquen. Si no hay endpoint de categorías, **haz primero el caso 8**: Home también lo consulta al iniciar. Prueba **Run**: ¿aparece la primera página? Si ves HTTP 404, revisa la URL; si ves `FormatException`, revisa las rutas de lista y elemento.
3. **`lib/features/home/infrastructure/remote/product_dto.dart` → casos 9–11:** busca `// CAMPOS`, adapta **todos** los campos requeridos. Si quieres conservar varios datos de un objeto o una lista de objetos, sigue el **caso 11**. Prueba Run: ¿se ven datos en las tarjetas?
4. **Si la API no ofrece algo, quítalo con el caso correspondiente:** categorías → **8**, búsqueda → **7**, carrito → **5**, login → **4**, gesto de borrar → **6**. Busca en el código `// CATEGORÍAS`, `// BUSCADOR`, `// CARRITO`, etc. **El comentario señala dónde empezar; el caso incluye las otras referencias que también debes quitar.**
5. **Cambia lo que se ve:** `product_card.dart` y `product_detail_page.dart` tienen `// TEXTOS TARJETA` y `// TEXTOS DETALLE`. Conserva la imagen grande del detalle. Prueba Home → búsqueda → detalle → favoritos; carrito/login solo si los mantuviste.

> Quitar solo el widget **no** quita el método, la llamada a la API o el registro de dependencias. Sigue todos los pasos del caso y haz Restart. Los comentarios son pistas pequeñas: puedes borrarlos cuando termines.

---

## !! CASO 1 — Cambiar el icono de la aplicación

### Paso 1 · `assets/icons/icon.png`

Reemplaza esta imagen por tu PNG cuadrado (ideal: 1024 × 1024). **No** es `assets/images/background.png`: esa es la imagen del onboarding.

### Paso 2 · `flutter_launcher_icons.yaml` (líneas 2 y 9)

Si le pusiste otro nombre al archivo, cambia **las dos** rutas:

**Antes**
```yaml
image_path: "assets/icons/icon.png"
```
**Después**
```yaml
image_path: "assets/icons/mi_icono.png"
```

### Paso 3 · Regenerar

Aquí **Run no basta**: debe ejecutarse una vez `dart run flutter_launcher_icons` para actualizar iconos de Android/iOS/web. Si no utilizas la terminal de la universidad, pide ayuda para ejecutar **solo este paso**. Luego usa Run; si aún se ve el icono anterior, reinstala la app.

---

## !! CASO 2 — Cambiar el nombre **en este proyecto**

### Paso 1 · Solo nombre visible (suele ser suficiente)

Cambia «Easy Store» (o «Easy Shop» en Ghibli) por el nombre solicitado, por ejemplo «Mi Tienda»:

**`android/app/src/main/AndroidManifest.xml` — línea 4**

Antes: `android:label="Easy Store"`

Después: `android:label="Mi Tienda"`

**`lib/main.dart` — línea 18**

Antes: `title: 'Easy Store',`

Después: `title: 'Mi Tienda',`

**`lib/features/main/main_page.dart` — línea 37**

Antes: `appBar: AppBar(title: Text('Easy Store')),`

Después: `appBar: AppBar(title: Text('Mi Tienda')),`

**`lib/features/onboarding/onboarding_page.dart` — línea 7**

Antes: `static const String title = 'Easy Store';`

Después: `static const String title = 'Mi Tienda';`

**`ios/Runner/Info.plist` — `CFBundleDisplayName`, línea 10**

Antes: `<string>Easy Store</string>`

Después: `<string>Mi Tienda</string>`

Si usarás web, cambia el nombre también en `web/index.html` y `web/manifest.json`. **Puedes parar aquí:** no tienes que renombrar carpetas, base de datos ni paquetes.

### Paso 2 · Solo si piden renombrar el paquete Dart

**`pubspec.yaml` — línea 1**

Antes: `name: easy_store`

Después: `name: mi_tienda`

En **todos los imports de `lib/`**, cambia solo el prefijo:

Antes: `import 'package:easy_store/core/service_locator.dart';`

Después: `import 'package:mi_tienda/core/service_locator.dart';`

No renombres las clases. Si el editor marca imports sin resolver, usa la acción **Pub get** del editor y luego Restart/Run.

### Paso 3 · Solo si debe instalarse *junto a* la app original

**`android/app/build.gradle.kts` — líneas 8 y 19**

Antes: `namespace = "pe.edu.upc.easy_store"` y `applicationId = "pe.edu.upc.easy_store"`

Después: `namespace = "pe.edu.upc.mi_tienda"` y `applicationId = "pe.edu.upc.mi_tienda"`

**`android/app/src/main/kotlin/pe/edu/upc/easy_store/MainActivity.kt`**

Antes: `package pe.edu.upc.easy_store`

Después: `package pe.edu.upc.mi_tienda`

Mueve **ese mismo archivo**, sin crear otro proyecto, a `kotlin/pe/edu/upc/mi_tienda/MainActivity.kt`. En Ghibli, la carpeta inicial se llama `easy_shop`.

**`ios/Runner.xcodeproj/project.pbxproj` — busca `PRODUCT_BUNDLE_IDENTIFIER`**

Antes: `pe.edu.upc.easyStore`

Después: `pe.edu.upc.miTienda`

Cambia todas las apariciones de la app y conserva el sufijo `.RunnerTests` donde aparezca. En Ghibli el valor anterior es `pe.edu.upc.easyShop`.

> `lib/core/app_database.dart` contiene `easy_store.db` o `easy_shop.db`. **No hace falta cambiarlo.** Si lo cambias, obtendrás otra base sin los favoritos/carrito anteriores.

---

## !! CASO 3 — Imagen del onboarding como fondo

### Paso 1 · Elegir imagen y textos

En `lib/features/onboarding/onboarding_page.dart`, edita `imagePath` (línea 6), `title`, `message` y `buttonText`. Puedes sustituir `assets/images/background.png` sin tocar la ruta.

### Paso 2 · Sustituir el `body` (desde línea 17)

**Antes — imagen arriba**
```dart
body: SafeArea(
  child: LayoutBuilder(
    // ... Image.asset(imagePath, fit: BoxFit.contain) ...
  ),
),
```

**Después — imagen detrás de todo** (sustituye el `body` **completo**):
```dart
body: Stack(
  fit: StackFit.expand,
  children: [
    Image.asset(imagePath, fit: BoxFit.cover),
    Container(color: Colors.black.withValues(alpha: 0.45)),
    SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white)),
                const SizedBox(height: 16),
                Text(message, textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white)),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    ),
                    child: const Text(buttonText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ],
),
```

### Paso 3 · Si quitaste login

Cambia `LoginPage` por `MainPage` y su import (caso 4). `BoxFit.cover` llena la pantalla **recortando bordes**; `BoxFit.contain` muestra toda la foto, pero puede dejar huecos.

---

## !! CASO 4 — Quitar login (manteniendo onboarding)

### Paso 1 · `lib/features/onboarding/onboarding_page.dart` (busca `// LOGIN`)

**Antes**
```dart
import 'package:easy_store/features/auth/presentation/login_page.dart';
// En el botón:
builder: (context) => const LoginPage(),
```
**Después**
```dart
import 'package:easy_store/features/main/main_page.dart';
// En el botón:
builder: (context) => const MainPage(),
```

### Paso 2 · `lib/core/service_locator.dart` (busca `// LOGIN`)

**Antes — bloque completo al final de `setupDependencies()`**
```dart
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
```
**Después — desaparecen los cuatro registros; se conserva el `}` final**
```dart
}
```

**Antes — imports al principio del mismo archivo**
```dart
import 'package:easy_store/features/auth/application/login_use_case.dart';
import 'package:easy_store/features/auth/domain/auth_repository.dart';
import 'package:easy_store/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:easy_store/features/auth/infrastructure/remote/auth_api.dart';
import 'package:easy_store/features/auth/presentation/login_view_model.dart';
```
**Después — borra estas cinco líneas.** Los imports de `home`, `favorites` y `cart` se quedan.

### Paso 3 · Limpiar (opcional)

Si ya no hay referencias, puedes borrar `lib/features/auth/`. Si tampoco quieres onboarding, en `lib/main.dart` cambia `home: OnBoardingPage()` por `home: const MainPage()` y cambia el import correspondiente.

> No elimines autenticación si el nuevo backend exige token.

**Comprueba:** Run → Continuar debe abrir directamente las pestañas, sin pantalla de login. Si aparece un error por `LoginPage` o `LoginViewModel`, revisa imports y registros del paso 2.

---

## !! CASO 5 — Quitar carrito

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

---

## !! CASO 6 — Quitar `Dismissible` de Favoritos

### Paso 1 · `lib/features/favorites/presentation/favorites_page.dart`

Busca `// DESLIZAR` y `return Dismissible(`, no un número de línea.

**Antes**
```dart
return Dismissible(
  key: ValueKey(product.id),
  direction: DismissDirection.endToStart,
  background: Container(
    color: Theme.of(context).colorScheme.error,
    alignment: Alignment.centerRight,
    padding: const EdgeInsets.only(right: 20),
    child: Icon(
      Icons.delete,
      color: Theme.of(context).colorScheme.onError,
    ),
  ),
  onDismissed: (direction) {
    viewModel.removeFavoriteProduct(product.id);
  },
  child: GestureDetector(
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          product: product,
          viewModel: viewModel,
          cartViewModel: cartViewModel,
        ),
      ),
    ),
    child: ProductCard(
      product: product,
      onDelete: () => viewModel.removeFavoriteProduct(product.id),
    ),
  ),
);
```
**Después**
```dart
return GestureDetector(
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ProductDetailPage(
        product: product,
        viewModel: viewModel,
        cartViewModel: cartViewModel,
      ),
    ),
  ),
  child: ProductCard(
    product: product,
    onDelete: () => viewModel.removeFavoriteProduct(product.id),
  ),
);
```

### Paso 2 · Si también quitaste carrito

Elimina `cartViewModel:` del ejemplo. La papelera de Favoritos permanece.

---

## !! CASO 7 — Quitar buscador por nombre

### Paso 1 · `lib/features/home/presentation/home_page.dart`

**Antes** (controller y `Padding` del buscador al inicio del `Column`, busca `// BUSCADOR`):
```dart
final TextEditingController searchController = TextEditingController();
Padding(
  padding: const EdgeInsets.all(10),
  child: Row(
    children: [
      Expanded(
        child: TextField(
          controller: searchController,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hint: Text('Search products'),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
          onSubmitted: (value) => widget.viewModel.search(value),
        ),
      ),
      SizedBox(width: 10),
      FilledButton(
        onPressed: () => widget.viewModel.search(searchController.text),
        child: Text('Search'),
      ),
    ],
  ),
),
```
**Después — desaparecen el controller y TODO ese `Padding`.** El `Column.children` comienza por el `Padding` del dropdown (usa sus márgenes originales; Ghibli tiene márgenes distintos). Borra también el comentario `// BUSCADOR` que marcaba el bloque. En el mismo archivo cambia además:

**Antes — dentro de `DropdownButton.onChanged`**
```dart
onChanged: (value) {
  searchController.clear();
  widget.viewModel.filterByCategory(
    value == null || value.isEmpty ? null : value,
  );
},
```
**Después**
```dart
onChanged: (value) {
  widget.viewModel.filterByCategory(
    value == null || value.isEmpty ? null : value,
  );
},
```
**Antes — al final de `_HomePageState`**
```dart
@override
void dispose() {
  searchController.dispose();
  super.dispose();
}
```
**Después:** elimina el método completo: ya no queda controlador que liberar.

### Paso 2 · `lib/features/home/presentation/home_view_model.dart` (busca `// BUSCADOR`)

**Antes**
```dart
final SearchProductsUseCase searchProducts;
// Dentro de new({ ... }):
required this.searchProducts,
// Método completo:
Future<void> search(String query) async {
  selectedCategory = null;
  await _loadProducts(() => searchProducts.execute(query));
}
```
**Después:** ya no están esas líneas. En `new({ ... })`, `required this.getProducts,` va seguido por `required this.getProductsByCategory,`; `filterByCategory(...)` permanece y sigue usando `_loadProducts`. Elimina el import de `search_products_use_case.dart`.

### Paso 3 · `lib/core/service_locator.dart` (busca `// BUSCADOR`)

**Antes**
```dart
getIt.registerLazySingleton<SearchProductsUseCase>(
  () => SearchProductsUseCase(repository: getIt<ProductRepository>()),
);
// Dentro del registro de HomeViewModel:
searchProducts: getIt<SearchProductsUseCase>(),
```
**Después:** elimina el registro y la línea `searchProducts:`; `getProducts:` queda seguido por `getProductsByCategory:`. Elimina también el import de `search_products_use_case.dart`.

### Paso 4 · Capa de productos

**Archivos:** `lib/features/home/domain/product_repository.dart`, `lib/features/home/infrastructure/product_repository_impl.dart` y `lib/features/home/infrastructure/remote/product_api.dart`.

**Antes — `product_repository.dart`**
```dart
Future<List<Product>> searchProducts(String query);
```
**Después:** elimina esa línea; permanecen `getProducts`, `getCategories` y `getProductsByCategory`.

**Antes — `product_repository_impl.dart`**
```dart
@override
Future<List<Product>> searchProducts(String query) async {
  if (query.trim().isEmpty) {
    return getProducts();
  }
  final List<ProductDto> dtos = await api.searchProducts(query.trim());
  return dtos.map(_toProduct).toList();
}
```
**Después:** elimina ese método completo. `_toProduct(ProductDto dto)` permanece.

**Antes — `product_api.dart`**
```dart
Future<List<ProductDto>> searchProducts(String query) {
  final Uri uri = Uri.parse('$baseUrl/$searchPath').replace(
    queryParameters: {searchParameter: query},
  );
  return _getProducts(uri, isSearch: true);
}
```
**Después:** elimina ese método completo y `searchPath`, `searchParameter`, `searchListPath`, `searchItemPath` y `searchListIsObject`; conserva `_getProducts` y `_getList`. Ya puedes borrar `lib/features/home/application/search_products_use_case.dart`.

**Comprueba:** Run → ya no aparece la caja de búsqueda; Home y categorías todavía cargan. Si Dart menciona `searchProducts`, revisa los pasos 2–4.

---

## !! CASO 8 — Quitar filtro de categorías

### Paso 1 · `lib/features/home/presentation/home_page.dart` (busca `// CATEGORÍAS`)

**Antes — `Column.children` (bloque `DropdownButton`):**
```dart
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
  child: DropdownButton<String>(
    value: widget.viewModel.selectedCategory ?? '',
    isExpanded: true,
    items: [
      DropdownMenuItem(value: '', child: Text('All categories')),
      ...widget.viewModel.categories.map(
        (category) => DropdownMenuItem(
          value: category.slug,
          child: Text(category.name),
        ),
      ),
    ],
    onChanged: (value) {
      searchController.clear();
      widget.viewModel.filterByCategory(
        value == null || value.isEmpty ? null : value,
      );
    },
  ),
),
Expanded(
  child: widget.viewModel.isLoading
```
**Después — desaparece el `Padding` y su comentario `// CATEGORÍAS`; la lista empieza inmediatamente después del buscador:**
```dart
Expanded(
  child: widget.viewModel.isLoading
```
En Ghibli, `Padding` tiene otro margen: elimina el que **contiene `DropdownButton`**, no el del buscador. Si ya quitaste también el buscador (caso 7), `Expanded` será el primer hijo del `Column`.

### Paso 2 · `lib/features/home/presentation/home_view_model.dart` (busca `// CATEGORÍAS`)

**Antes — campos y constructor (`HomeViewModel`):**
```dart
final GetProductsByCategoryUseCase getProductsByCategory;
final GetCategoriesUseCase getCategories;
List<Category> categories = [];
String? selectedCategory;
// Dentro de new({ ... }):
required this.getProductsByCategory,
required this.getCategories,
```
**Después:** elimina esas seis líneas y los imports de `get_products_by_category_use_case.dart`, `get_categories_use_case.dart` y `category.dart`. Conserva `products`, `favorites`, `getProducts` y `searchProducts` si todavía tienes búsqueda.

**Antes — dentro de `loadInitialData()`**
```dart
products = await getProducts.execute();
categories = await getCategories.execute();
favorites = await getFavorites.execute();
```
**Después**
```dart
products = await getProducts.execute();
favorites = await getFavorites.execute();
```

**Antes — método `search`, si NO quitaste búsqueda**
```dart
Future<void> search(String query) async {
  selectedCategory = null;
  await _loadProducts(() => searchProducts.execute(query));
}
```
**Después**
```dart
Future<void> search(String query) async {
  await _loadProducts(() => searchProducts.execute(query));
}
```

**Antes — método completo de filtro**
```dart
Future<void> filterByCategory(String? category) async {
  selectedCategory = category;
  if (category == null) {
    await _loadProducts(getProducts.execute);
    return;
  }
  await _loadProducts(() => getProductsByCategory.execute(category));
}
```
**Después:** elimina el método completo. Mantén `_loadProducts` si sigue `search`.

### Paso 3 · `lib/core/service_locator.dart` (busca `// CATEGORÍAS`)

**Antes**
```dart
getIt.registerLazySingleton<GetProductsByCategoryUseCase>(
  () => GetProductsByCategoryUseCase(repository: getIt<ProductRepository>()),
);
getIt.registerLazySingleton<GetCategoriesUseCase>(
  () => GetCategoriesUseCase(repository: getIt<ProductRepository>()),
);
// Dentro de HomeViewModel(...):
getProductsByCategory: getIt<GetProductsByCategoryUseCase>(),
getCategories: getIt<GetCategoriesUseCase>(),
```
**Después:** elimina esos dos registros y dos argumentos. En `HomeViewModel(...)`, `searchProducts:` queda seguido por `getFavorites:` si conservaste búsqueda. Elimina los imports de los dos casos de uso.

### Paso 4 · Capa de productos

**Archivos:** `lib/features/home/domain/product_repository.dart`, `lib/features/home/infrastructure/product_repository_impl.dart` y `lib/features/home/infrastructure/remote/product_api.dart`.

**Antes — `product_repository.dart`:**
```dart
Future<List<Category>> getCategories();
Future<List<Product>> getProductsByCategory(String category);
```
**Después:** elimina ambas líneas y el import de `category.dart`; conserva `getProducts` y `searchProducts` si aún lo usas.

**Antes — `product_repository_impl.dart`:**
```dart
@override
Future<List<Category>> getCategories() async {
  final List<CategoryDto> dtos = await api.getCategories();
  return dtos.map((dto) => Category(slug: dto.slug, name: dto.name)).toList();
}
@override
Future<List<Product>> getProductsByCategory(String category) async {
  final List<ProductDto> dtos = await api.getProductsByCategory(category);
  return dtos.map(_toProduct).toList();
}
```
**Después:** elimina ambos métodos y los imports de `category.dart` y `category_dto.dart`. El resto permanece.

**Antes — `product_api.dart`:**
```dart
Future<List<CategoryDto>> getCategories() async {
  final Uri uri = Uri.parse('$baseUrl/$categoriesPath');
  final items = await _getList(uri, categoryListPath);
  return items.map(CategoryDto.fromJson).toList();
}
Future<List<ProductDto>> getProductsByCategory(String category) {
  final Uri uri = Uri.parse(
    '$baseUrl/$categoryPath/${Uri.encodeComponent(category)}',
  );
  return _getProducts(uri);
}
```
**Después:** elimina ambos métodos, `categoryPath`, `categoriesPath`, `categoryListPath` y el import de `category_dto.dart`. Deja `_getProducts`, `_getList`, `getProducts` y `searchProducts` si aún lo usas. Ya puedes borrar `get_categories_use_case.dart`, `get_products_by_category_use_case.dart`, `category.dart` y `category_dto.dart` de `lib/features/home/` si no quedan referencias.

> **Conserva `Product.category` y `ProductDto.category`:** quitar el *filtro* no significa quitar la categoría que muestran las tarjetas. Si eliminaste tanto búsqueda como filtro, `_loadProducts` ya no se usa y puedes quitarlo.

**Comprueba:** Run → no aparece el desplegable; Home muestra productos. Si todavía falla `/categories`, revisa `loadInitialData()` del paso 2.

---

## !! CASO 9 — Backend: lista sola, envoltorio o contador

### `lib/features/home/infrastructure/remote/product_api.dart` — cambia SOLO valores

**Configuración actual (DummyJSON):**
```dart
final String baseUrl = 'https://dummyjson.com';
final String productsPath = 'products';
final String searchPath = 'products/search';
final String searchParameter = 'q';
final String categoryPath = 'products/category';
final String categoriesPath = 'products/categories';
final List<String> productListPath = const ['products'];
final List<String> searchListPath = const ['products'];
final List<String> categoryListPath = const [];
final List<String> productItemPath = const [];
final List<String> searchItemPath = const [];
final bool productListIsObject = false;
final bool searchListIsObject = false;
```

**Compara tu JSON con estos casos. Cada ejemplo contiene DOS objetos, sin `...`.**

**CASO A — lista directa:**
```json
[
  {"id":1,"name":"Ana"},
  {"id":2,"name":"Luis"}
]
```
```dart
final List<String> productListPath = const [];
final List<String> productItemPath = const [];
final bool productListIsObject = false;
```

**CASO B — lista dentro de `results` (`count` NO es la lista):**
```json
{
  "count":2,
  "results":[{"id":1,"name":"Ana"},{"id":2,"name":"Luis"}]
}
```
```dart
final List<String> productListPath = const ['results'];
final List<String> productItemPath = const [];
final bool productListIsObject = false;
```

**CASO C — lista más profunda:**
```json
{
  "data":{"items":[{"id":1,"name":"Ana"},{"id":2,"name":"Luis"}]}
}
```
```dart
final List<String> productListPath = const ['data', 'items'];
final List<String> productItemPath = const [];
final bool productListIsObject = false;
```

**CASO D — lista directa, pero cada objeto guarda el dato en `show` (TVMaze búsqueda):**
```json
[
  {"score":0.8,"show":{"id":1,"name":"Ana"}},
  {"score":0.7,"show":{"id":2,"name":"Luis"}}
]
```
```dart
final List<String> searchListPath = const [];
final List<String> searchItemPath = const ['show'];
final bool searchListIsObject = false;
```
**No cambies `productItemPath` si `/shows` devuelve objetos directos.**

**CASO E — objeto con claves individuales, sin lista:**
```json
{
  "count":2,
  "uno":{"id":1,"name":"Ana"},
  "dos":{"id":2,"name":"Luis"}
}
```
```dart
final List<String> productListPath = const [];
final List<String> productItemPath = const [];
final bool productListIsObject = true;
```
Esto toma los valores que son objetos y omite el número `count`.

**Si la B/C/E corresponde a BÚSQUEDA**, pon esos mismos valores en `searchListPath`, `searchItemPath` y `searchListIsObject`, **no** en los de `product`. `product` es para la carga inicial. Edita las líneas existentes: **no declares las variables dos veces**.

**Ejemplo TVMaze (`/shows` y `/search/shows?q=office`):**
```dart
final String baseUrl = 'https://api.tvmaze.com';
final String productsPath = 'shows';
final String searchPath = 'search/shows';
final String searchParameter = 'q';
final List<String> productListPath = const [];
final List<String> searchListPath = const [];
final List<String> productItemPath = const [];
final List<String> searchItemPath = const ['show'];
```
Los otros dos booleanos quedan `false`. El endpoint `/shows` usa el **caso A**; `/search/shows` usa el **caso D**. Un ejemplo de URL de búsqueda es `https://api.tvmaze.com/search/shows?q=office`.

**Si la API no tiene búsqueda:** sigue el caso 7; NO inventes un endpoint. **Si no tiene categorías:** sigue el caso 8 (Home las consulta al iniciar). Las rutas se escriben sin `/` inicial. La plantilla no pide páginas adicionales automáticamente.

### `lib/features/home/infrastructure/remote/product_dto.dart` — campos de cada objeto

**Archivo:** `lib/features/home/infrastructure/remote/product_dto.dart`, método `ProductDto.fromJson`. `_getList` solo encuentra la lista, no traduce los campos de cada elemento.

**Antes — DummyJSON:**
```dart
title: json['title'],
thumbnail: json['thumbnail'],
category: json['category'],
```
**Después — ejemplo si la API trae `name`, `image`, `species`:**
```dart
title: json['name'],
thumbnail: json['image'],
category: json['species'],
```

**TVMaze requiere adaptar también el DTO:** `image` es objeto o `null`, `rating.average` puede ser `null`, `genres` es una lista de textos. `ProductDto` todavía exige `id`, `description`, `price`, `rating` y `stock`. La configuración del API **no convierte esos campos**. Mira casos 10–11.

### Paso 4 · Entiende `info.count` y la paginación

El lector ignora `count`/`total`; `products.length` es solo lo cargado. Si el examen exige total o más páginas, necesitas implementarlo aparte.

---

## !! CASO 10 — Campos que son objetos y pantallas fáciles de editar

**Ejemplo de JSON:** `"origin": {"name": "Earth", "url": "..."}`. En `lib/features/home/infrastructure/remote/product_dto.dart`, `fromJson`, elige qué dato necesitas. Para mostrar solo el nombre:

**Antes — si estabas leyendo todo el objeto:**
```dart
origin: json['origin'],
```
**Después — leer solo el nombre:**
```dart
origin: (json['origin'] as Map<String, dynamic>)['name'] as String,
```
`origin` es un **ejemplo**, no un campo que ya exista en `ProductDto`: si tu examen lo exige, añádelo como `String` también a `ProductDto`, `Product`, la conversión del repositorio y (si guardas favoritos) la entidad/tabla de SQLite. Si el objeto puede faltar, usa una comprobación y un valor por defecto. Si necesitas varios subcampos, léelos por separado o crea un modelo propio; **no guardes el `Map` directo en una columna `text`**.

**Para cambiar lo visible:** `lib/features/home/presentation/product_card.dart` (tarjeta) y `product_detail_page.dart` (detalle) tienen `Column(children: [...])` con `Text(product.campo)`. Agrega, cambia o quita los `Text` allí; la pantalla es desplazable. La **imagen grande del detalle** está en `SliverAppBar > FlexibleSpaceBar > Image.network(product.thumbnail)`, separada de los textos. No confundas cambiar un `Text` con añadir un campo: primero debe existir en DTO → modelo → repositorio (y favoritos si corresponde). Conserva los botones de favoritos y carrito si el examen los pide.

---

## !! CASO 11 — Atributos que no son String: copia solo el tipo que necesitas

**Ejemplo: `genres` es `[{"name":"Action","description":"Exciting"}]`. Este campo aún NO existe en la plantilla.** Para añadirlo, en cada archivo pon exactamente lo siguiente; conserva los otros campos.

**1 · `lib/features/home/domain/product.dart` → dentro de `class Product` y de `const new({ ... })`:**
```dart
final List<Map<String, dynamic>> genres;
// Dentro de const new({ ... }):
this.genres = const [],
```

**2 · `lib/features/home/infrastructure/remote/product_dto.dart` → campo, constructor y `fromJson`:**
```dart
final List<Map<String, dynamic>> genres;
// Dentro de const new({ ... }):
required this.genres,
// Dentro de return ProductDto( ... ):
genres: ((json['genres'] as List?) ?? [])
    .map((item) => Map<String, dynamic>.from(item as Map))
    .toList(),
```

**3 · `lib/features/home/infrastructure/product_repository_impl.dart` → dentro de `Product _toProduct`, en `return Product(`:**
```dart
genres: dto.genres,
```

**4 · `lib/features/home/presentation/product_detail_page.dart` → dentro de `Column(children: [ ... ])`, junto a los otros `Text`:**
```dart
const Text('Géneros:'),
...product.genres.map(
  (genre) => Text('${genre['name']}: ${genre['description']}'),
),
```
**Sí se copian los `...` delante de `product.genres.map`**: Dart los necesita para insertar todos los `Text` en la columna. **Si no guardarás géneros en Favoritos, termina aquí.**

**5 · Solo si también guardarás géneros en Favoritos:**

`lib/features/favorites/infrastructure/local/favorite_product_entity.dart` → al inicio importa `dart:convert`; añade el campo, constructor, lectura y escritura:
```dart
import 'dart:convert';
// Dentro de class FavoriteProductEntity:
final List<Map<String, dynamic>> genres;
// Dentro de const new({ ... }):
required this.genres,
// Dentro de FavoriteProductEntity.fromMap → return FavoriteProductEntity(:
genres: (jsonDecode((map['genres'] as String?) ?? '[]') as List)
    .map((item) => Map<String, dynamic>.from(item as Map))
    .toList(),
// Dentro de toMap() → return {:
'genres': jsonEncode(genres),
```
`lib/features/favorites/infrastructure/favorite_repository_impl.dart` → en `getFavorites()` dentro de `Product(`, y en `addFavorite()` dentro de `FavoriteProductEntity(`:
```dart
genres: entity.genres, // getFavorites → Product(
genres: product.genres, // addFavorite → FavoriteProductEntity(
```
`lib/core/app_database.dart` → dentro de `create table favorites`, antes de `thumbnail text`:
```sql
genres text not null default '[]',
```
Si ya abriste la app y **necesitas conservar favoritos**, sube `version: 1` a `version: 2` y añade a `openDatabase`:
```dart
onUpgrade: (db, oldVersion, newVersion) async {
  if (oldVersion < 2) {
    await db.execute(
      "alter table favorites add column genres text not null default '[]'",
    );
  }
},
```
**No** hagas esa migración dos veces si ya existe la columna; tampoco desinstales la app si necesitas conservar datos.

**Otros tipos — en `ProductDto.fromJson` usa la asignación indicada; mismo tipo en DTO y Product, y `campo: dto.campo` en `_toProduct`:**

| JSON | Tipo | `fromJson` | En tarjeta/detalle |
|---|---|---|---|
| `5` | `int` | `stock: json['stock'] as int,` | `Text('${product.stock}')` |
| `4.5` o `4` | `double` | `rating: (json['rating'] as num).toDouble(),` | `Text(product.rating.toStringAsFixed(1))` |
| `true` | `bool` | `active: json['active'] as bool,` | `Text(product.active ? 'Sí' : 'No')` |
| `["A","B"]` | `List<String>` | `tags: List<String>.from(json['tags'] as List),` | `Text(product.tags.join(', '))` |
| `{"name":"Earth"}` | `Map<String, dynamic>` | `origin: Map<String, dynamic>.from(json['origin'] as Map),` | `Text('${product.origin['name']}')` |
| `"2025-03-07"` | **`String` (fecha)** | `publishedAt: json['publishedAt'] as String,` | `Text('Fecha: ${product.publishedAt}')` |

**Fecha:** sí, **déjala como `String`** si solo quieres verla o guardarla: no necesitas `DateTime` ni paquetes. Si añades un campo nuevo que NO guardarás en Favoritos, en el constructor de `Product` pon un valor por defecto (`this.genres = const []`, `this.tags = const []`, `this.active = false` o `this.publishedAt = ''`) para que los favoritos existentes sigan funcionando. Si SÍ lo guardarás: en `favorite_product_entity.dart` y `app_database.dart` usa `integer` para `bool` (`active ? 1 : 0` al guardar y `(map['active'] as int) == 1` al leer), `real` para `double`, `integer` para `int`, `text` para fechas y `jsonEncode`/`jsonDecode` con columna `text` para listas y mapas; sigue el paso 5 de `genres`.

---

## !! EXTRA — Otros cambios frecuentes

**URL del backend:** `lib/features/home/infrastructure/remote/product_api.dart`, `baseUrl`, `productsPath` y `searchPath` (ver caso 9).

**Pantalla inicial:** `lib/main.dart`. Antes: `home: OnBoardingPage()`; después: `home: const MainPage()` (añade el import de `MainPage`).

**Orden de pestañas:** `lib/features/main/main_page.dart`: mueve `pages` y sus `NavigationDestination` **juntos**.

**Base SQLite existente:** cambiar `onCreate` en `lib/core/app_database.dart` no actualiza instalaciones anteriores. Para conservar datos necesitas migración `onUpgrade` y subir `version`; reinstala solo si puedes perder esos datos.
