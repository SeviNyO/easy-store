# Guía rápida de modificaciones

> **Abre solo el caso que necesitas.** Los ejemplos se aplican en este mismo proyecto: no tienes que crear ni copiar otro. Esta guía es válida para **Easy Store** (`easy_store`, «Easy Store») y **Easy Ghibli** (`easy_shop`, «Easy Shop»). Cuando un ejemplo diga `easy_store`, usa `easy_shop` si estás en Ghibli.
>
> Las líneas indicadas corresponden a las versiones actuales de ambos repositorios. Después de editar se mueven: usa **Cmd+F** para buscar el texto de «Antes». Los `...` indican código que se conserva, **no texto que se escribe**. Para probar, pulsa **Run** en VS Code; si cambiaste una imagen o configuración, haz **Restart** en vez de solo Hot Reload.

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

### Paso 1 · `lib/features/onboarding/onboarding_page.dart` (import y línea 54)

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

### Paso 2 · `lib/core/service_locator.dart` (líneas 106–115)

**Antes:** registros `AuthApi`, `AuthRepository`, `LoginUseCase`, `LoginViewModel`.

**Después:** quita **solo** esos registros y los imports de `features/auth/`.

### Paso 3 · Limpiar (opcional)

Si ya no hay referencias, puedes borrar `lib/features/auth/`. Si tampoco quieres onboarding, en `lib/main.dart` cambia `home: OnBoardingPage()` por `home: const MainPage()` y cambia el import correspondiente.

> No elimines autenticación si el nuevo backend exige token.

---

## !! CASO 5 — Quitar carrito

### Paso 1 · `lib/features/main/main_page.dart` (líneas 19–30 y `NavigationBar`)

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
pages = [
  HomePage(viewModel: viewModel),
  FavoritesPage(viewModel: viewModel),
];
```

Quita también el destino `Cart`, el campo/inicialización `cartViewModel` y los imports de `CartPage`/`CartViewModel`. `pages` y `destinations` deben quedar en el mismo orden: **Home, Favorites**.

### Paso 2 · `lib/features/home/presentation/home_page.dart` y `lib/features/favorites/presentation/favorites_page.dart`

**Antes:** campo `CartViewModel cartViewModel`, parámetro `required this.cartViewModel`, argumento `cartViewModel:` al abrir `ProductDetailPage`. En Home aparece como `widget.cartViewModel`.

**Después:** quita esos fragmentos y el import de `cart_view_model.dart` **en ambos archivos**.

### Paso 3 · `lib/features/home/presentation/product_detail_page.dart`

**Antes:** campo/parámetro `CartViewModel` y `SizedBox` con el botón `FilledButton.icon` «Add to cart» (aprox. línea 89).

**Después:** quita el campo, parámetro, import y **todo** ese `SizedBox`. Conserva el botón de favoritos.

### Paso 4 · `lib/core/service_locator.dart` (bloques desde línea 51; `CartViewModel` en 97)

**Antes:** registros `CartDao`, `CartRepository`, los cuatro casos de uso `Cart...UseCase` y `CartViewModel`.

**Después:** quita esos registros y sus imports; **conserva** `AppDatabase` y `FavoriteDao`.

### Paso 5 · Limpiar (opcional)

Sin referencias al carrito, puedes borrar `lib/features/cart/`. **Deja** la tabla `cart_items` en `lib/core/app_database.dart`: no estorba y evitas migrar bases instaladas. No borres `sqflite`: favoritos lo usa.

---

## !! CASO 6 — Quitar `Dismissible` de Favoritos

### Paso 1 · `lib/features/favorites/presentation/favorites_page.dart`

Busca `return Dismissible(`: línea **44 Ghibli** / **40 Store**.

**Antes**
```dart
return Dismissible(
  key: ValueKey(product.id),
  direction: DismissDirection.endToStart,
  background: Container(...),
  onDismissed: (direction) {
    viewModel.removeFavoriteProduct(product.id);
  },
  child: GestureDetector(...),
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

**Antes** (controller línea 19; `Padding` del buscador al inicio del `Column`):
```dart
final TextEditingController searchController = TextEditingController();
// Padding con TextField + botón Search
searchController.clear();    // dentro del dropdown
searchController.dispose();  // dentro de dispose()
```
**Después:** quita el controller, **todo** el `Padding` del buscador, el `clear()` y el `dispose()`; si `dispose()` queda vacío, elimina el método. Deja el `DropdownButton` si conservarás categorías.

### Paso 2 · `lib/features/home/presentation/home_view_model.dart` (método línea 57)

**Antes:** `SearchProductsUseCase searchProducts`, su `required this.searchProducts` y `Future<void> search(String query)`.

**Después:** quita los tres fragmentos y su import. **Conserva** `_loadProducts` si mantienes el filtro por categorías.

### Paso 3 · `lib/core/service_locator.dart` (líneas 77–78 y 89)

**Antes:** registro `SearchProductsUseCase`, su import y argumento `searchProducts:` al crear `HomeViewModel`.

**Después:** quita esos tres fragmentos.

### Paso 4 · Capa de productos

**Archivos:** `lib/features/home/domain/product_repository.dart`, `lib/features/home/infrastructure/product_repository_impl.dart` y `lib/features/home/infrastructure/remote/product_api.dart`.

**Antes:** método `searchProducts(String query)` en cada archivo.

**Después:** quita los tres métodos y los imports sobrantes. Puedes borrar `lib/features/home/application/search_products_use_case.dart`.

---

## !! CASO 8 — Quitar filtro de categorías

### Paso 1 · `lib/features/home/presentation/home_page.dart`

**Antes:** `Padding` que contiene `DropdownButton<String>` (línea **59 Ghibli / 57 Store**).

**Después:** elimina **todo ese Padding**. Conserva el buscador si lo necesitas.

### Paso 2 · `lib/features/home/presentation/home_view_model.dart` (método desde línea 62)

**Antes:** campos `getCategories`, `getProductsByCategory`, `categories`, `selectedCategory`; sus parámetros `required this...`; línea `categories = await getCategories.execute()` en `loadInitialData()`; método `filterByCategory`.

**Después:** quita **solo** esos campos, parámetros, línea y método, además de sus imports. Si conservas `search()`, quita también `selectedCategory = null` de ese método. Mantén `_loadProducts` mientras haya búsqueda.

### Paso 3 · `lib/core/service_locator.dart` (líneas 80–84 y 90–91)

**Antes:** registros/imports `GetCategoriesUseCase`, `GetProductsByCategoryUseCase` y argumentos `getCategories:`/`getProductsByCategory:`.

**Después:** quítalos.

### Paso 4 · Capa de productos

**Archivos:** `lib/features/home/domain/product_repository.dart`, `lib/features/home/infrastructure/product_repository_impl.dart` y `lib/features/home/infrastructure/remote/product_api.dart`.

**Antes:** métodos `getCategories` y `getProductsByCategory`.

**Después:** quítalos de los tres archivos, junto con imports sobrantes. Sin otras referencias, puedes borrar `get_categories_use_case.dart`, `get_products_by_category_use_case.dart`, `category.dart` y `category_dto.dart` en sus carpetas `lib/features/home/...`.

> **Conserva `Product.category` y `ProductDto.category`:** quitar el *filtro* no significa quitar la categoría que muestran las tarjetas. Si eliminaste tanto búsqueda como filtro, `_loadProducts` ya no se usa y puedes quitarlo.

---

## !! CASO 9 — Backend: lista sola, envoltorio o contador

### Paso 1 · Ver el JSON real

En `lib/features/home/infrastructure/remote/product_api.dart`, método `_getProducts` (línea **48 Ghibli / 46 Store**), la plantilla espera `{"products":[...],"total":100}`. Usa la lista e **ignora** `total`. No adivines el formato de otro backend.

**Antes (DummyJSON)**
```dart
final Map<String, dynamic> json = jsonDecode(response.body);
final List jsons = json['products'];
return jsons.map((json) => ProductDto.fromJson(json)).toList();
```

### Paso 2 · Elige **solo uno** de estos «Después»

**Si viene `{"data":[...],"count":100}`:** cambia `json['products']` por `json['data']`. No necesitas `count` si no lo mostrarás.

**Si viene `{"results":[...],"total":100}`:** cambia `json['products']` por `json['results']`.

**Si viene `{"data":{"items":[...],"total":100}}`:** cambia la línea de la lista por:
```dart
final List jsons = (json['data'] as Map<String, dynamic>)['items'] as List;
```

**Si viene una lista directa `[{...},{...}]`:** sustituye **las tres líneas de «Antes»** por:
```dart
final List<dynamic> jsons = jsonDecode(response.body) as List<dynamic>;
return jsons
    .map((item) => ProductDto.fromJson(item as Map<String, dynamic>))
    .toList();
```

### Paso 3 · ¿Te piden mostrar el total?

Si **no**, ya terminaste. Si **sí**, `List<ProductDto>` no lleva `total`: crea un resultado con `items` y `total` y pásalo por `ProductApi` → `ProductRepositoryImpl` → `ProductRepository` → `GetProductsUseCase` → `HomeViewModel` → `HomePage`. `products.length` es solo lo **cargado**, no el total remoto cuando hay paginación.

El parámetro `limit=0` es de DummyJSON: cambia rutas y paginación según tu API. Si cambian campos de cada producto, edita `ProductDto.fromJson` en `lib/features/home/infrastructure/remote/product_dto.dart`.

---

## !! EXTRA — Otros cambios frecuentes

**URL del backend:** `lib/features/home/infrastructure/remote/product_api.dart`, `baseUrl` y rutas (`/products`, `/products/search`, etc.).

**Pantalla inicial:** `lib/main.dart`. Antes: `home: OnBoardingPage()`; después: `home: const MainPage()` (añade el import de `MainPage`).

**Orden de pestañas:** `lib/features/main/main_page.dart`: mueve `pages` y sus `NavigationDestination` **juntos**.

**Base SQLite existente:** cambiar `onCreate` en `lib/core/app_database.dart` no actualiza instalaciones anteriores. Para conservar datos necesitas migración `onUpgrade` y subir `version`; reinstala solo si puedes perder esos datos.
