#!/usr/bin/env bash
# Packt ein Spiel als Release-Archive für Linux (.tar.gz), Windows (.zip), Web (.zip) und Android (.apk).
# Aufruf: tools/package_release.sh <spiel> <version>
# Beispiel: tools/package_release.sh lane_defenders v1.0.0
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:?Aufruf: package_release.sh <spiel> <version>}"
VERSION="${2:?Aufruf: package_release.sh <spiel> <version>}"

OUT_DIR="$ROOT/build/packages/$NAME"
mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR"/*

# Stelle sicher, dass die Builds existieren
if [ ! -f "$ROOT/build/$NAME/linux/$NAME.x86_64" ] || [ ! -f "$ROOT/build/$NAME/windows/$NAME.exe" ] || [ ! -f "$ROOT/build/$NAME/web/index.html" ]; then
	echo "Builds für $NAME fehlen, starte build_all.sh..."
	"$ROOT/tools/build_all.sh" "$NAME"
fi

# Linux tar.gz (erhält ausführbare Dateirechte wie +x)
echo "Packe Linux (.tar.gz)..."
chmod 755 "$ROOT/build/$NAME/linux/${NAME}.x86_64"
tar -C "$ROOT/build/$NAME/linux" -cf - "${NAME}.x86_64" | gzip -9 > "$OUT_DIR/${NAME}-${VERSION}-linux-x86_64.tar.gz"

# Windows ZIP
echo "Packe Windows..."
zip -j -9 "$OUT_DIR/${NAME}-${VERSION}-windows-x86_64.zip" "$ROOT/build/$NAME/windows/${NAME}.exe"

# Web ZIP (inkl. coi-serviceworker)
echo "Packe Web..."
(
	cd "$ROOT/build/$NAME/web"
	zip -r -9 "$OUT_DIR/${NAME}-${VERSION}-web.zip" .
)

# Android APK (falls vorhanden)
if [ -f "$ROOT/build/$NAME/android/$NAME.apk" ]; then
	echo "Kopiere signierte Android Release APK..."
	cp -f "$ROOT/build/$NAME/android/$NAME.apk" "$OUT_DIR/${NAME}-${VERSION}-android.apk"
fi

echo "Pakete erfolgreich erstellt in $OUT_DIR:"
ls -lh "$OUT_DIR"
