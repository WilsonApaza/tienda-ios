#!/bin/bash
# Genera el proyecto iOS (Xcode) con la versión de Flutter de tu Mac.
# No modifica lib/ ni pubspec.yaml.
set -e
cd "$(dirname "$0")"

if [ "$(uname)" != "Darwin" ]; then
  echo "Para compilar en iPhone necesitas una Mac con Xcode."
  exit 1
fi
command -v flutter >/dev/null || { echo "Primero instala Flutter (ver README)."; exit 1; }

flutter create . --platforms=ios --org com.mitienda --project-name tienda_app
/usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName Mi Tienda" ios/Runner/Info.plist
flutter pub get

echo
echo "Listo. Abre el simulador con:  open -a Simulator"
echo "Y ejecuta la app con:          flutter run"
