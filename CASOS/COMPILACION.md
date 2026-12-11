# CASO 13 — Error de Gradle al iniciar Android

**Desde la raíz del proyecto**, ejecuta:
```bash
flutter doctor -v
flutter pub get
flutter run
```
Si falla, busca `* What went wrong:`. **La primera advertencia no siempre es el error.**

## A · `Android Gradle Plugin version 9.1.0 is lower than Flutter's minimum ... 9.1.1`

**Archivo:** `android/settings.gradle.kts` → bloque `plugins`.

**Solo en la PC donde aparezca ese error**, reemplaza esta línea:
```kotlin
id("com.android.application") version "9.1.0" apply false
```
por:
```kotlin
id("com.android.application") version "9.1.1" apply false
```
Después ejecuta `flutter pub get` y `flutter run`. **No edites `android/app/build.gradle.kts`** aunque el error mencione su línea 1: la versión está en `settings.gradle.kts`.

Si el mensaje pide **otro mínimo**, usa el número indicado por **el Flutter de esa PC**. Antes de cambiar nada en el laboratorio, comprueba `flutter --version`.

## B · `Gradle 9.3.1 will soon be dropped`

**Es una advertencia, no el fallo de arriba.** No cambies nada por este aviso.

**Solo si Flutter dice que Gradle ya es inferior al mínimo obligatorio**, abre `android/gradle/wrapper/gradle-wrapper.properties` y cambia **el número** en `distributionUrl` por la versión mínima que pida ese mensaje. No cambies Gradle para resolver el error A.

**No uses** `--android-skip-build-dependency-validation` como arreglo permanente. Si `flutter doctor -v` señala Java o Android SDK faltantes, instala/configura esos componentes en esa PC; no son cambios del proyecto.

**La plantilla del repositorio mantiene sus versiones originales.** Estas instrucciones se aplican únicamente cuando una instalación de Flutter muestra ese error.
