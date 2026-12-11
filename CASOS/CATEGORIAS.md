## !! CASO 8 — Quitar filtro de categorías

> Rutas de código desde la raíz del proyecto.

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
