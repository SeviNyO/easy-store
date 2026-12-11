## !! CASO 3 — Imagen del onboarding como fondo

> Rutas de código desde la raíz del proyecto.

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
