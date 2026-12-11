# CASO 14 — Favoritos y carrito después de cambiar de API

**Si ves** `no such table: cart_items` **o** `table favorites has no column named title`:

1. **Archivo: `lib/core/app_database.dart`:** la plantilla usa `ensureProductTables` al abrir SQLite.
2. **Archivo: `lib/core/product_database_schema.dart`:** crea las tablas faltantes. Si `favorites` pertenece a otra API (por ejemplo, series), conserva sus filas en una tabla `favorites_legacy_...` y crea una tabla nueva para productos.
3. Reinicia la app con **Restart**. No hace falta desinstalarla para este caso.

**Importante:** los favoritos de otra API **no se convierten en productos** ni aparecen en la lista nueva. Siguen guardados en `favorites_legacy_...`. El carrito nuevo empieza vacío si no existía.

**Si añades columnas nuevas al adaptar la API**, actualiza la tabla y la lectura/escritura de la entidad según [ATRIBUTOS.md](ATRIBUTOS.md). `favorite_dao.dart` y `cart_dao.dart` no transforman campos.

**Si ves** `type 'Null' is not a subtype of type 'String'`:
- Al cargar Home con DummyJSON actual: comprueba las claves de `product_dto.dart` contra el JSON de la API.
- Al abrir Favoritos de una instalación vieja: la entidad usa valores seguros para campos guardados como `null`; la tabla incompatible se resguarda como se indica arriba.

Estas instrucciones no cambian DummyJSON ni Gradle/AGP.
