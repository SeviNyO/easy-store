## !! CASO 4 — Quitar login (manteniendo onboarding)

> Rutas de código desde la raíz del proyecto.

### Paso 1 · `lib/features/onboarding/onboarding_page.dart` (busca `// LOGIN`)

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

### Paso 2 · `lib/core/service_locator.dart` (busca `// LOGIN`)

**Antes — bloque completo al final de `setupDependencies()`**
```dart
  getIt.registerLazySingleton<AuthApi>(() => AuthApi());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(api: getIt<AuthApi>()),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<LoginViewModel>(
    () => LoginViewModel(login: getIt<LoginUseCase>()),
  );
}
```
**Después — desaparecen los cuatro registros; se conserva el `}` final**
```dart
}
```

**Antes — imports al principio del mismo archivo**
```dart
import 'package:easy_store/features/auth/application/login_use_case.dart';
import 'package:easy_store/features/auth/domain/auth_repository.dart';
import 'package:easy_store/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:easy_store/features/auth/infrastructure/remote/auth_api.dart';
import 'package:easy_store/features/auth/presentation/login_view_model.dart';
```
**Después — borra estas cinco líneas.** Los imports de `home`, `favorites` y `cart` se quedan.

### Paso 3 · Limpiar (opcional)

Si ya no hay referencias, puedes borrar `lib/features/auth/`. Si tampoco quieres onboarding, en `lib/main.dart` cambia `home: OnBoardingPage()` por `home: const MainPage()` y cambia el import correspondiente.

> No elimines autenticación si el nuevo backend exige token.

**Comprueba:** Run → Continuar debe abrir directamente las pestañas, sin pantalla de login. Si aparece un error por `LoginPage` o `LoginViewModel`, revisa imports y registros del paso 2.
