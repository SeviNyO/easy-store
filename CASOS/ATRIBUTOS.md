# CASO 11 — Atributos: elige un tipo según tu JSON

> Rutas de código desde la raíz del proyecto.

**Orden:** DTO → domain → repositorio → pantalla → Favoritos (solo si guardas el dato). Cada bloque es una alternativa, no un `fromJson` completo. Sustituye nombres de claves/campos según tu API; conserva los demás campos obligatorios del DTO.

## A · Objeto JSON, pero usarás UN valor: solo `product_dto.dart`

**Archivo:** `lib/features/home/infrastructure/remote/product_dto.dart`, dentro de `ProductDto.fromJson`. Sustituye **solo la asignación que corresponda**:

```dart
// {"image":{"medium":"https://ejemplo.com/a.jpg"}} → String existente.
thumbnail: (json['image'] as Map<String, dynamic>?)?['medium'] as String? ?? '',
```

```dart
// {"rating":{"average":8.2}} → double existente (si average es null, 0).
rating: ((json['rating'] as Map<String, dynamic>?)?['average'] as num?)
    ?.toDouble() ?? 0.0,
```

```dart
// {"availability":{"remaining":5}} → int existente.
stock: ((json['availability'] as Map<String, dynamic>?)?['remaining'] as num?)
    ?.toInt() ?? 0,
```

**Aquí termina el caso A.** `Product`, pantalla, DAO, entidad y base de datos conservan los tipos `String`, `double` e `int` que ya tienen.

## B · Lista de objetos: elegir un atributo o conservar cada objeto

**Si tu JSON es una lista de textos** (`{"genres":["Drama","Comedy"]}`), NO uses los ejemplos de objetos que siguen. Para un campo `String` existente en `ProductDto.fromJson`, basta una línea:
```dart
category: List<String>.from((json['genres'] as List?) ?? []).join(', '),
```
`?? []` cubre la lista `null`. Para elementos que puedan ser `null`: `((json['genres'] as List?) ?? []).map((item) => item as String? ?? '').join(', ')`. Conservando `category` como `String`, no cambian Product, Favoritos ni SQLite.

**Antes de guardar objetos completos: si solo usarás UN atributo por elemento**, ejemplo `{"genres":[{"name":"Drama"},{"name":null},{"name":"Comedy"}]}`, guarda `List<String>`:

**1 · `product_dto.dart` → campo, constructor y `fromJson`:**
```dart
final List<String> genres;
required this.genres,
genres: ((json['genres'] as List?) ?? [])
    .map((item) => (item as Map?)?['name'] as String? ?? '')
    .toList(),
```
`?? []` cubre la lista `null`; `?? ''` cubre un elemento `null` o su `name: null`.

**2 · `product.dart`:** `final List<String> genres;` y `this.genres = const [],` en el constructor. **3 · `product_repository_impl.dart` → `_toProduct`:** `genres: dto.genres,`. **4 · `product_detail_page.dart`:** `Text(product.genres.join(', ')),`.

**5 · Solo si lo guardarás en Favoritos**, `favorite_product_entity.dart`: importa `dart:convert`, añade `final List<String> genres;` y `required this.genres,`; en `fromMap`: `genres: List<String>.from(jsonDecode((map['genres'] as String?) ?? '[]') as List),`; en `toMap()`: `'genres': jsonEncode(genres),`. En `favorite_repository_impl.dart` pasa `genres: entity.genres,` al leer y `genres: product.genres,` al guardar. En `app_database.dart` añade la columna `genres text not null default '[]',` en `favorites` y, si la base ya existe, usa **la migración que aparece al final de este caso**. `favorite_dao.dart` no cambia.

**Si extraes un número en lugar de texto**, usa `List<int>` o `List<double>` en DTO, Product y entidad, con el mismo recorrido:
```dart
// List<int>: {"votes":5}, {"votes":null}
genres: ((json['genres'] as List?) ?? [])
    .map((item) => ((item as Map?)?['votes'] as num?)?.toInt() ?? 0)
    .toList(),
```
```dart
// List<double>: {"score":8.2}, {"score":null}
genres: ((json['genres'] as List?) ?? [])
    .map((item) => ((item as Map?)?['score'] as num?)?.toDouble() ?? 0.0)
    .toList(),
```
En `fromMap` de Favoritos: `List<int>.from(jsonDecode((map['genres'] as String?) ?? '[]') as List)` para enteros; `(jsonDecode((map['genres'] as String?) ?? '[]') as List).map((value) => (value as num).toDouble()).toList()` para decimales. `toMap` sigue con `jsonEncode(genres)`. **No copies también los pasos de objetos completos de abajo.**

### Si necesitas TODOS los atributos de cada objeto

Ejemplo de JSON: `"genres":[{"name":"Action","description":"Acción"},{"name":"Comedy","description":"Comedia"}]`.

**1 · `lib/features/home/infrastructure/remote/product_dto.dart`**
```dart
// Campo en class ProductDto:
final List<Map<String, dynamic>> genres;
// Argumento dentro de const new({:
required this.genres,
// Asignación dentro de return ProductDto(:
genres: ((json['genres'] as List?) ?? [])
    .map((item) => Map<String, dynamic>.from(item as Map))
    .toList(),
```

**2 · `lib/features/home/domain/product.dart`**
```dart
// Campo en class Product:
final List<Map<String, dynamic>> genres;
// Argumento dentro de const new({:
this.genres = const [],
```

**3 · `lib/features/home/infrastructure/product_repository_impl.dart`**, dentro de `_toProduct` → `return Product(`:
```dart
genres: dto.genres,
```

**4 · `lib/features/home/presentation/product_detail_page.dart`**, dentro de `children: [`. Elige el tipo del atributo de **cada objeto**:
```dart
// String:
...product.genres.map((item) => Text(item['name'] as String? ?? '')),
```
```dart
// int:
...product.genres.map((item) => Text('${(item['votes'] as num?)?.toInt() ?? 0}')),
```
```dart
// double:
...product.genres.map((item) => Text('${(item['score'] as num?)?.toDouble() ?? 0.0}')),
```
Los `...` de Dart **sí se escriben**: crean un `Text` por elemento. Puedes mostrar varios atributos en un mismo `Text`. **Si no guardarás la lista en Favoritos, termina aquí**; los favoritos recuperados tendrán la lista vacía (valor por defecto de `Product`).

**5 · Solo si guardarás la lista en Favoritos:**

`lib/features/favorites/infrastructure/local/favorite_product_entity.dart`:
```dart
import 'dart:convert'; // al inicio del archivo
// Campo y argumento del constructor:
final List<Map<String, dynamic>> genres;
required this.genres,
// Dentro de FavoriteProductEntity.fromMap → return FavoriteProductEntity(:
genres: (jsonDecode((map['genres'] as String?) ?? '[]') as List)
    .map((item) => Map<String, dynamic>.from(item as Map))
    .toList(),
// Dentro de toMap() → return {:
'genres': jsonEncode(genres),
```
`lib/features/favorites/infrastructure/favorite_repository_impl.dart`: en `getFavorites()` → `Product(` usa `genres: entity.genres,`; en `addFavorite()` → `FavoriteProductEntity(` usa `genres: product.genres,`.

`lib/core/app_database.dart`: en `create table favorites`, antes de `thumbnail text`, añade:
```sql
genres text not null default '[]',
```
**Base YA instalada:** `onCreate` no se repite. Si necesitas conservar favoritos, cambia `version: 1` a `version: 2` y añade a `openDatabase`:
```dart
onUpgrade: (db, oldVersion, newVersion) async {
  if (oldVersion < 2) {
    await db.execute(
      "alter table favorites add column genres text not null default '[]'",
    );
  }
},
```
Si ya existe esa columna/versión, no repitas la migración. `favorite_dao.dart` **no cambia**.

**Si tu API entrega una lista de textos**, no copies el caso B: usa `List<String>`, en el DTO `List<String>.from((json['genres'] as List?) ?? [])` y en la entidad `List<String>.from(jsonDecode(map['genres'] as String) as List)`. Conserva el resto del recorrido solo si realmente quieres añadir esa lista al modelo y a Favoritos.

## C · Objeto completo (no solo un atributo)

Si necesitas `{"rating":{"average":8.2,"votes":42}}` **completo**, usa el mismo orden del caso B, pero un campo nuevo `ratingInfo`:

| Archivo | Línea en el mismo lugar que `genres` del caso B |
|---|---|
| `product_dto.dart`: campo / constructor / `fromJson` | `final Map<String, dynamic> ratingInfo;` / `required this.ratingInfo,` / `ratingInfo: Map<String, dynamic>.from((json['rating'] as Map?) ?? {}),` |
| `product.dart`: campo / constructor | `final Map<String, dynamic> ratingInfo;` / `this.ratingInfo = const {},` |
| `product_repository_impl.dart` → `_toProduct` | `ratingInfo: dto.ratingInfo,` |
| `product_detail_page.dart` → `children: [` | `Text('${product.ratingInfo['average'] ?? 'Sin puntaje'}'),` |
| `favorite_product_entity.dart`: campo / constructor | `final Map<String, dynamic> ratingInfo;` / `required this.ratingInfo,` |
| `favorite_product_entity.dart`: `fromMap` / `toMap` | `ratingInfo: Map<String, dynamic>.from(jsonDecode((map['ratingInfo'] as String?) ?? '{}') as Map),` / `'ratingInfo': jsonEncode(ratingInfo),` |
| `favorite_repository_impl.dart`: leer / guardar | `ratingInfo: entity.ratingInfo,` / `ratingInfo: product.ratingInfo,` |
| `app_database.dart` → tabla `favorites` | `ratingInfo text not null default '{}',` + migración si la base ya existe |

Para migrar `ratingInfo`, usa el `onUpgrade` del caso B sustituyendo `genres` → `ratingInfo` y `'[]'` → `'{}'`; ajusta la versión si ya hiciste otra migración. Importa `dart:convert` en la entidad si usas `jsonEncode`/`jsonDecode`. **Si el viejo `ProductDto.rating` sigue siendo obligatorio**, lee también su `average` con el `double` del caso A. No necesitas añadir una clase. Si solo usarás `average`, **elige A**: un archivo.

**Texto o fecha que puede ser `null`** en `ProductDto.fromJson`: `campo: json['campo'] as String? ?? '',`. Para una fecha que solo se muestra/guarda, `String` basta.
