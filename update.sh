#!/bin/bash

PROJECT="$HOME/Downloads/qromble-app2"
ZIP="$1"

if [ -z "$ZIP" ]; then
  echo ""
  echo "Uso:"
  echo "./update.sh ~/Downloads/Sprint_001.zip"
  exit 1
fi

echo ""
echo "==============================="
echo "   QROMBLE UPDATE"
echo "==============================="

cd "$PROJECT" || exit

echo ""
echo "Eliminando www..."
rm -rf www

echo ""
echo "Descomprimiendo..."
unzip "$ZIP" -d www

echo ""
echo "Sincronizando Capacitor..."
npx cap sync ios

echo ""
echo "Abriendo Xcode..."
npx cap open ios

echo ""
echo "✅ Update terminado."
