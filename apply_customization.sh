#!/usr/bin/env bash
set -e

APP_NAME="JavaCraft"
SRC="amethyst/app_pojavlauncher/src/main"

# Rename visible app strings
if [ -d "$SRC/res/values" ]; then
  find "$SRC/res" -name "strings.xml" -print0 | while IFS= read -r -d '' f; do
    sed -i "s/>Amethyst</>$APP_NAME</g; s/>Amethyst Launcher</>$APP_NAME</g" "$f"
  done
fi

# Replace launcher icon if present
if [ -f "icon.png" ]; then
  find "$SRC/res" -path "*mipmap*" -name "ic_launcher*.png" -print0 | while IFS= read -r -d '' f; do
    cp icon.png "$f"
  done
fi

echo "Customization applied: $APP_NAME"
