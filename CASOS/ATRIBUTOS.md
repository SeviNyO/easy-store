# CASO 11 — Atributos: objetos y listas

> La plantilla usa **DummyJSON**. Estos ejemplos son para adaptarla a otra API; no cambian su configuración inicial. Rutas de código desde la raíz del proyecto. **Elige una opción.** Si un campo ya existe, sustituye su línea: no lo declares dos veces. Mantén los demás campos obligatorios de `ProductDto`.

## A · Objeto JSON: usar solo un atributo (un archivo)

**`lib/features/home/infrastructure/remote/product_dto.dart` → `ProductDto.fromJson`.** Elige una asignación según el tipo del campo **existente**:
```dart
// {"image":{"medium":"foto.jpg"}} → thumbnail es String.
thumbnail: (json['image'] as Map<String, dynamic>?)?['medium'] as String? ?? '',
```
```dart
// {"rating":{"average":8.2}} → rating es double.
rating: ((json['rating'] as Map<String, dynamic>?)?['average'] as num?)
    ?.toDouble() ?? 0.0,
```
```dart
// {"availability":{"remaining":5}} → stock es int.
stock: ((json['availability'] as Map<String, dynamic>?)?['remaining'] as num?)
    ?.toInt() ?? 0,
```
`??` da un valor si el objeto o su atributo viene `null`. **Si el campo mantiene su tipo actual:** `product.dart`, repositorios, Favoritos y tabla no cambian.

**Lista de textos → un campo `String` existente:** si recibes `{"genres":["Drama","Comedy"]}`, en el mismo DTO:
```dart
category: List<String>.from((json['genres'] as List?) ?? []).join(', '),
```
Si también puede haber textos `null` dentro de la lista:
```dart
category: ((json['genres'] as List?) ?? [])
    .map((item) => item as String? ?? '')
    .join(', '),
```
**Elige solo una** línea `category:`. Tampoco necesitas cambiar otros archivos.

## B · Lista de objetos: guardar UN atributo de cada objeto

Ejemplo:
```json
{
  "genres": [
    {
      "name": "Drama"
    },
    {
      "name": null
    }
  ]
}
```
Resultado: `List<String>` con `"Drama"` y `""`. Si necesitas todos los atributos de cada objeto, usa la opción C.

**1 · `lib/features/home/infrastructure/remote/product_dto.dart`:** campo, argumento en `const new({` y asignación en `ProductDto.fromJson`:
```dart
final List<String> genres;
required this.genres,
genres: ((json['genres'] as List?) ?? [])
    .map((item) => (item as Map?)?['name'] as String? ?? '')
    .toList(),
```
`?? []` cubre una lista nula; `?? ''` cubre un objeto o `name` nulo.

**2 · `lib/features/home/domain/product.dart`:** campo y argumento en `const new({`:
```dart
final List<String> genres;
this.genres = const [],
```

**3 · `lib/features/home/infrastructure/product_repository_impl.dart` → `_toProduct` → `Product(`:**
```dart
genres: dto.genres,
```

**4 · `lib/features/home/presentation/product_detail_page.dart` → `children: [`:**
```dart
Text(product.genres.join(', ')),
```

**Si no vas a guardar la lista en Favoritos, termina en el paso 4.** Para guardarla, haz los pasos 5–7:

**5 · `lib/features/favorites/infrastructure/local/favorite_product_entity.dart`:** importa `dart:convert`; campo, argumento del constructor, `fromMap` y `toMap`:
```dart
final List<String> genres;
required this.genres,
genres: List<String>.from(
  jsonDecode((map['genres'] as String?) ?? '[]') as List,
),
'genres': jsonEncode(genres),
```

**6 · `lib/features/favorites/infrastructure/favorite_repository_impl.dart`:** al crear `Product(` en `getFavorites` y `FavoriteProductEntity(` en `addFavorite`:
```dart
// En getFavorites:
genres: entity.genres,
// En addFavorite:
genres: product.genres,
```

**7 · `lib/core/app_database.dart` → `create table favorites`:** añade antes de `thumbnail text`:
```sql
genres text not null default '[]',
```
**Base ya instalada:** cambiar solo `onCreate` no agrega la columna. Si puedes perder favoritos, desinstala y reinstala la app. Si necesitas conservarlos, cambia `version: 1` a `version: 2` y añade en `openDatabase`:
```dart
onUpgrade: (db, oldVersion, newVersion) async {
  if (oldVersion < 2) {
    await db.execute(
      "alter table favorites add column genres text not null default '[]'",
    );
  }
},
```
Si ya cambiaste la versión o existe la columna, no repitas esta migración. **`favorite_dao.dart`: sin cambios.**

**Si el atributo es numérico**, usa `List<int>` o `List<double>` **en los campos de los pasos 1, 2 y 5**. Sustituye solo la asignación `genres:` del DTO y `fromMap` de Favoritos:
```dart
// DTO → List<int>:
genres: ((json['genres'] as List?) ?? [])
    .map((item) => ((item as Map?)?['votes'] as num?)?.toInt() ?? 0)
    .toList(),
// Entidad → fromMap, List<int>:
genres: List<int>.from(
  jsonDecode((map['genres'] as String?) ?? '[]') as List,
),
```
```dart
// DTO → List<double>:
genres: ((json['genres'] as List?) ?? [])
    .map((item) => ((item as Map?)?['score'] as num?)?.toDouble() ?? 0.0)
    .toList(),
// Entidad → fromMap, List<double>:
genres: (jsonDecode((map['genres'] as String?) ?? '[]') as List)
    .map((value) => (value as num).toDouble())
    .toList(),
```
**Pasos 3, 4, 6 y 7:** sin cambios. La entidad sigue usando `'genres': jsonEncode(genres),`.

## C · Lista de objetos: conservar CADA objeto completo

Ejemplo:
```json
{
  "genres": [
    {
      "name": "Action",
      "description": "Acción"
    },
    {
      "name": "Comedy",
      "description": "Comedia"
    }
  ]
}
```

**1 · `product_dto.dart` → campo, argumento en `const new({` y `fromJson`:**
```dart
final List<Map<String, dynamic>> genres;
required this.genres,
genres: ((json['genres'] as List?) ?? [])
    .whereType<Map>()
    .map((item) => Map<String, dynamic>.from(item))
    .toList(),
```

**2 · `product.dart` → campo y argumento en `const new({`:**
```dart
final List<Map<String, dynamic>> genres;
this.genres = const [],
```

**3 · `product_repository_impl.dart` → `_toProduct` → `Product(`:**
```dart
genres: dto.genres,
```

**4 · `product_detail_page.dart` → `children: [`:**
```dart
...product.genres.map(
  (item) => Text('${item['name']}: ${item['description']}'),
),
```
Los `...` aquí **sí se escriben**: insertan un widget por objeto.

**Si no vas a guardar la lista en Favoritos, termina en el paso 4.** Para guardarla, haz los pasos 5–7:

**5 · `favorite_product_entity.dart`:** importa `dart:convert`; campo, argumento del constructor, `fromMap` y `toMap`:
```dart
final List<Map<String, dynamic>> genres;
required this.genres,
genres: (jsonDecode((map['genres'] as String?) ?? '[]') as List)
    .whereType<Map>()
    .map((item) => Map<String, dynamic>.from(item))
    .toList(),
'genres': jsonEncode(genres),
```

**6 · `favorite_repository_impl.dart`:** en `getFavorites` → `Product(` y en `addFavorite` → `FavoriteProductEntity(`:
```dart
genres: entity.genres,
genres: product.genres,
```
Son **dos constructores distintos**: una línea en cada uno.

**7 · `app_database.dart` → `create table favorites`:** añade antes de `thumbnail text`:
```sql
genres text not null default '[]',
```
Para una base ya instalada, usa la migración completa del paso B. Si puedes perder los favoritos, desinstala y reinstala. **`favorite_dao.dart`: sin cambios.**

## D · Conservar un objeto completo (`ratingInfo`)

Ejemplo: `{"rating":{"average":8.2,"votes":42}}`. En esta plantilla `rating` **ya es un `double` requerido**. Lee también su `average`; no elimines el campo original.

**1 · `product_dto.dart` → campo, argumento en `const new({` y dos asignaciones en `fromJson`:**
```dart
final Map<String, dynamic> ratingInfo;
required this.ratingInfo,
rating: ((json['rating'] as Map<String, dynamic>?)?['average'] as num?)
    ?.toDouble() ?? 0.0,
ratingInfo: Map<String, dynamic>.from((json['rating'] as Map?) ?? {}),
```

**2 · `product.dart` → campo y argumento en `const new({`:**
```dart
final Map<String, dynamic> ratingInfo;
this.ratingInfo = const {},
```

**3 · `product_repository_impl.dart` → `_toProduct` → `Product(`:**
```dart
ratingInfo: dto.ratingInfo,
```

**4 · `product_detail_page.dart` → `children: [`:**
```dart
Text('${product.ratingInfo['average'] ?? 'Sin puntaje'}'),
```

**5 · `favorite_product_entity.dart`:** importa `dart:convert`; campo, argumento del constructor, `fromMap` y `toMap`:
```dart
final Map<String, dynamic> ratingInfo;
required this.ratingInfo,
ratingInfo: Map<String, dynamic>.from(
  jsonDecode((map['ratingInfo'] as String?) ?? '{}') as Map,
),
'ratingInfo': jsonEncode(ratingInfo),
```

**6 · `favorite_repository_impl.dart`:** en `getFavorites` → `Product(` y en `addFavorite` → `FavoriteProductEntity(`:
```dart
ratingInfo: entity.ratingInfo,
ratingInfo: product.ratingInfo,
```
Son **dos constructores distintos**: una línea en cada uno.

**7 · `app_database.dart` → `create table favorites`:** añade antes de `thumbnail text`:
```sql
ratingInfo text not null default '{}',
```
**Base ya instalada:** si puedes perder favoritos, desinstala y reinstala. Si necesitas conservarlos, cambia `version: 1` a `version: 2` y añade en `openDatabase`:
```dart
onUpgrade: (db, oldVersion, newVersion) async {
  if (oldVersion < 2) {
    await db.execute(
      "alter table favorites add column ratingInfo text not null default '{}'",
    );
  }
},
```
Si ya existe esa columna o cambiaste la versión, no repitas la migración. **`favorite_dao.dart`: sin cambios.**
