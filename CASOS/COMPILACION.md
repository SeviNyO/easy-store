# CASO 13 — Error al compilar Android

**Busca la línea `* What went wrong:`.** La advertencia anterior puede no ser el error.

**Si dice** `Android Gradle Plugin version 9.1.0 is lower than Flutter's minimum ... 9.1.1`:

1. **Archivo: `android/settings.gradle.kts`**, dentro de `plugins`: busca `id("com.android.application") version "9.1.0" apply false`.
2. **En tu copia local**, cambia **solo `9.1.0` por `9.1.1`** y ejecuta `flutter run`. No edites `android/app/build.gradle.kts` por el `line: 1` del error: la versión se declara en `settings.gradle.kts`.
3. **En el laboratorio**, primero ejecuta `flutter --version`: si su Flutter exige otra versión mínima, sigue **el número del mensaje de error de esa máquina**, no uno copiado de otra instalación.

**`Gradle 9.3.1 will soon be dropped` es un aviso futuro**, no la causa de este error. No actualices Gradle por ese aviso ni uses `--android-skip-build-dependency-validation` como solución.

**La plantilla del repositorio conserva sus versiones actuales.** Este caso es una instrucción para cuando tu Flutter local requiera otras.
