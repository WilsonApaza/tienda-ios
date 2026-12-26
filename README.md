# Mi Tienda (Flutter, iOS)

Marketplace con login/registro, menú lateral e inferior, carrusel, búsqueda y
categorías, detalle, favoritos, carrito, publicar producto, dashboard y perfil.
Funciona con datos de prueba, sin backend.

## Requisitos (obligatorio una Mac)
Apple solo permite compilar apps de iPhone en macOS.

1. **Xcode** (App Store). Ábrelo una vez y acepta la licencia. Luego:
   ```
   sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   xcodebuild -downloadPlatform iOS
   ```
2. **Flutter** (versión estable reciente): https://docs.flutter.dev/get-started/install
3. Revisa con `flutter doctor`. Las secciones de Flutter y Xcode deben estar en
   verde (Android no hace falta).

## Levantar en el simulador
Descomprime el ZIP, abre Terminal dentro de la carpeta `tienda_app` y ejecuta:
```
bash configurar_ios.sh
open -a Simulator
flutter run
```
El script crea la carpeta `ios/` (no viene en el ZIP). Solo se ejecuta la
primera vez. La primera compilación tarda varios minutos.

Para entrar usa cualquier correo válido y una contraseña de 6 caracteres o más.

## Instalar en tu iPhone
1. Conecta el iPhone por cable y toca "Confiar en este ordenador".
2. En el iPhone: Ajustes → Privacidad y seguridad → **Modo de desarrollador**,
   actívalo y reinicia.
3. Ejecuta `open ios/Runner.xcworkspace`.
4. En Xcode: Runner → **Signing & Capabilities** → marca "Automatically manage
   signing", elige tu Apple ID en **Team** y cambia el **Bundle Identifier** por
   uno único (ej. `com.tunombre.mitienda`).
5. Ejecuta `flutter run --release` y elige tu iPhone.
6. Si el iPhone no deja abrirla: Ajustes → General → VPN y gestión de
   dispositivos → confía en tu certificado.

Con un Apple ID gratuito la app vence a los 7 días (se vuelve a instalar).
Para publicarla en la App Store necesitas el Apple Developer Program (de pago).

## Comandos útiles
| Comando | Para qué |
|---|---|
| `r` / `R` (dentro de flutter run) | Recarga en caliente / reinicio |
| `flutter devices` | Ver simuladores y teléfonos |
| `flutter test` | Ejecutar la prueba del login |
| `flutter clean && flutter pub get` | Arreglar compilaciones raras |

## Estructura
```
lib/
  main.dart            arranque
  theme.dart           colores y estilos
  models/modelos.dart  Usuario, Producto, Pedido
  data/repositorio.dart  contrato del backend + datos de prueba
  state/app_state.dart   sesión, carrito, favoritos
  screens/             pantallas
  widgets/             carrusel y tarjetas
```

## Siguiente paso: backend
Crea una clase que implemente `Repositorio` (con HTTP o Firebase) y cámbiala en
`main.dart`. Habrá que agregar además:

- Autenticación real: **hoy el login acepta cualquier correo y contraseña**.
- Guardar la sesión en el teléfono (hoy todo se borra al cerrar la app).
- Subida de fotos (`Producto.imagenUrl` ya está previsto).
- Ventas reales en el dashboard (hoy son de ejemplo) y pagos.
