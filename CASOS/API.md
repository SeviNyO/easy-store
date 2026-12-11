## CASO 9 — Configurar la API leyendo su JSON

> Rutas de código desde la raíz del proyecto. Cambia valores existentes: no declares variables dos veces.

### 1 · Abre en la documentación una respuesta REAL

Busca **la URL de lista**, **la URL de búsqueda** (si existe) y un **JSON de respuesta** para cada una. Compara la forma del JSON con A–E.

**Archivo: `lib/features/home/infrastructure/remote/product_api.dart`:**

| Valor | Dónde verlo | Ejemplo DummyJSON |
|---|---|---|
| `baseUrl` | Dominio de la URL | `https://dummyjson.com` |
| `productsPath` | Ruta de la lista, sin `/` inicial | `products` |
| `searchPath` | Ruta para buscar, sin `/` inicial | `products/search` |
| `searchParameter` | Nombre antes de `=` en `?q=office` | `q` |
| `categoryPath` | Ruta para filtrar productos por categoría | `products/category` |
| `categoriesPath` | Ruta que devuelve las categorías | `products/categories` |

En la plantilla ya están configurados así. **Inicio** usa variables `product...`; **búsqueda** usa variables `search...`. `categoryListPath` busca la lista **de categorías**, igual que `productListPath` busca la lista de productos (DummyJSON: `const []`).

Sin búsqueda: usa [BUSCADOR.md](BUSCADOR.md). Sin categorías: usa [CATEGORIAS.md](CATEGORIAS.md). No inventes rutas.

### 2 · Mira la forma de la respuesta

- `productListPath`: claves que recorres **hasta llegar al arreglo `[...]`**. `const []` si la respuesta ya es un arreglo.
- `productItemPath`: claves que recorres **dentro de cada elemento** para llegar al producto. `const []` si cada elemento ya tiene `id`.
- `productListIsObject`: `false` si llegas a un arreglo. **`true` solo si NO hay arreglo** y los productos son los valores de un objeto con claves como `uno` y `dos`.

Para la respuesta de **búsqueda**, usa `searchListPath`, `searchItemPath` y `searchListIsObject` con las **mismas reglas**. No tienes que poner `true` solo porque el JSON empieza con `{`: en B y C hay un objeto exterior, pero **dentro sí hay una lista**, por eso es `false`.

**A · Respuesta = lista directa**
```json
[
  {
    "id": 1,
    "name": "Ana"
  },
  {
    "id": 2,
    "name": "Luis"
  }
]
```
```dart
final List<String> productListPath = const [];
final List<String> productItemPath = const [];
final bool productListIsObject = false;
```

**B · La lista está en `results`** (`count` es un número, no una lista)
```json
{
  "count": 2,
  "results": [
    {
      "id": 1,
      "name": "Ana"
    },
    {
      "id": 2,
      "name": "Luis"
    }
  ]
}
```
```dart
final List<String> productListPath = const ['results'];
final List<String> productItemPath = const [];
final bool productListIsObject = false;
```

**C · La lista está en `data` → `items`**
```json
{
  "data": {
    "items": [
      {
        "id": 1,
        "name": "Ana"
      },
      {
        "id": 2,
        "name": "Luis"
      }
    ]
  }
}
```
```dart
final List<String> productListPath = const ['data', 'items'];
final List<String> productItemPath = const [];
final bool productListIsObject = false;
```

**D · Hay lista, pero cada elemento envuelve al producto en `show`**
```json
[
  {
    "score": 0.8,
    "show": {
      "id": 1,
      "name": "Ana"
    }
  },
  {
    "score": 0.7,
    "show": {
      "id": 2,
      "name": "Luis"
    }
  }
]
```
**Si este JSON es la respuesta de BÚSQUEDA:**
```dart
final List<String> searchListPath = const [];
final List<String> searchItemPath = const ['show'];
final bool searchListIsObject = false;
```
Si aparece en la respuesta de **inicio**, escribe esos valores en `productListPath`, `productItemPath` y `productListIsObject` en vez de `search...`.

**E · No hay lista: cada producto es un valor de un objeto**
```json
{
  "count": 2,
  "uno": {
    "id": 1,
    "name": "Ana"
  },
  "dos": {
    "id": 2,
    "name": "Luis"
  }
}
```
```dart
final List<String> productListPath = const [];
final List<String> productItemPath = const [];
final bool productListIsObject = true;
```
`true` toma los **valores que son objetos** (`uno`, `dos`); ignora `count` porque es un número. Úsalo solo si **todos esos objetos son productos**. **No uses `true` si el objeto exterior contiene una lista como en B o C.** Si E es la respuesta de búsqueda, cambia las tres variables `search...` en lugar de las tres `product...`.

**Si combinas B + D en BÚSQUEDA** (la lista está en `results` y cada elemento en `show`):
```dart
final List<String> searchListPath = const ['results'];
final List<String> searchItemPath = const ['show'];
final bool searchListIsObject = false;
```

### 3 · Busca los nombres de campos dentro de UN producto

**Archivo: `lib/features/home/infrastructure/remote/product_dto.dart` → `ProductDto.fromJson`.** La documentación indica las claves de **cada producto**, no las variables `...ListPath` del API.

Ejemplo de **un elemento**:
```json
{
  "id": 1,
  "name": "Ana",
  "image": {
    "medium": "foto.jpg"
  }
}
```
```dart
// ProductDto.title es String; el JSON lo llama name.
title: json['name'] as String,
// ProductDto.thumbnail es String; image es un objeto: usa solo medium.
thumbnail: (json['image'] as Map<String, dynamic>?)?['medium'] as String? ?? '',
```
El DTO también requiere `id`, `description`, `category`, `price`, `rating`, `stock` y `brand`: verifica cada campo contra la documentación antes de ejecutar. **El API solo encuentra la lista; no adapta los atributos.** Para `null`, números, listas u objetos, abre [CAMPOS.md](CAMPOS.md) o [ATRIBUTOS.md](ATRIBUTOS.md).

**`count`/`total`:** no son productos. Este lector no descarga páginas adicionales ni muestra el total remoto.
