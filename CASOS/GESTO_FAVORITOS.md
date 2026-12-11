## !! CASO 6 — Quitar `Dismissible` de Favoritos

> Rutas de código desde la raíz del proyecto.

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
