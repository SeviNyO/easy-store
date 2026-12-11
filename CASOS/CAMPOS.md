## CASO 10 — Mostrar un atributo de un objeto

> Rutas de código desde la raíz del proyecto.

Ejemplo: `{"image":{"medium":"https://ejemplo.com/foto.jpg"}}`.

**Archivo: `lib/features/home/infrastructure/remote/product_dto.dart` → `ProductDto.fromJson`.** Sustituye solo la asignación de `thumbnail:`:

```dart
thumbnail: (json['image'] as Map<String, dynamic>?)?['medium'] as String? ?? '',
```

**Archivo: `lib/features/home/presentation/product_card.dart` o `product_detail_page.dart`:** usa `product.thumbnail`, que ya es `String`. **Product, repositorios y Favoritos:** sin cambios.

Para un `int`, `double` o una lista de objetos, abre [ATRIBUTOS.md](ATRIBUTOS.md).
