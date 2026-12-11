## !! CASO 7 — Quitar buscador por nombre

> Rutas de código desde la raíz del proyecto.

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
