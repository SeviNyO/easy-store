## !! CASO 12 — Otros cambios frecuentes

> Rutas de código desde la raíz del proyecto.

**URL del backend:** `lib/features/home/infrastructure/remote/product_api.dart`, `baseUrl`, `productsPath` y `searchPath` (ver caso 9).

**Pantalla inicial:** `lib/main.dart`. Antes: `home: OnBoardingPage()`; después: `home: const MainPage()` (añade el import de `MainPage`).

**Orden de pestañas:** `lib/features/main/main_page.dart`: mueve `pages` y sus `NavigationDestination` **juntos**.

**Base SQLite existente:** cambiar `onCreate` en `lib/core/app_database.dart` no actualiza instalaciones anteriores. Para conservar datos necesitas migración `onUpgrade` y subir `version`; reinstala solo si puedes perder esos datos.
