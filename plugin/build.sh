#!/usr/bin/env bash
set -euo pipefail

# Builds the JetBrains Marketplace distribution for the Lagoon Reverie plugin.
# Requirements: a JDK (jar) and zip. Tested with JDK 21.

cd "$(dirname "$0")/.."
ROOT="$(pwd)"
PLUGIN_DIR="$ROOT/plugin"
BUILD_DIR="$PLUGIN_DIR/build"
DIST_DIR="$PLUGIN_DIR/dist"
STAGE="$BUILD_DIR/lagoon-reverie"
VERSION="$(/usr/bin/sed -n 's:.*<version>\(.*\)</version>.*:\1:p' "$PLUGIN_DIR/src/main/resources/META-INF/plugin.xml" | head -1)"

rm -rf "$STAGE"
mkdir -p "$STAGE/META-INF" "$STAGE/themes" "$DIST_DIR"
rm -f "$DIST_DIR"/lagoon-reverie-*.zip

cp "$PLUGIN_DIR/src/main/resources/META-INF/plugin.xml" "$STAGE/META-INF/"
cp "$PLUGIN_DIR/src/main/resources/META-INF/pluginIcon.svg" "$STAGE/META-INF/"
cp "$PLUGIN_DIR/src/main/resources/META-INF/pluginIcon_dark.svg" "$STAGE/META-INF/"
# bundledColorScheme resolves the path to a .xml resource (the .icls files are
# XML and the same format used by JetBrains' own bundled color scheme plugins).
cp "$ROOT/themes/Lagoon Reverie Light.icls" "$STAGE/themes/Lagoon Reverie Light.xml"
cp "$ROOT/themes/Lagoon Reverie Dark.icls" "$STAGE/themes/Lagoon Reverie Dark.xml"

rm -f "$BUILD_DIR/lagoon-reverie.jar"
(
  cd "$STAGE"
  jar --create --file "$BUILD_DIR/lagoon-reverie.jar" .
)

rm -rf "$BUILD_DIR/lagoon-reverie"
mkdir -p "$BUILD_DIR/lagoon-reverie/lib"
cp "$BUILD_DIR/lagoon-reverie.jar" "$BUILD_DIR/lagoon-reverie/lib/"
(
  cd "$BUILD_DIR"
  rm -f "$DIST_DIR/lagoon-reverie-$VERSION.zip"
  zip -qr "$DIST_DIR/lagoon-reverie-$VERSION.zip" lagoon-reverie
)

echo "Built: $DIST_DIR/lagoon-reverie-$VERSION.zip"
