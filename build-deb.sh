#!/usr/bin/env bash
set -euo pipefail

PKG_NAME="scrun"
VERSION="1.0.0"
BUILD_DIR="${PKG_NAME}_${VERSION}_all"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/DEBIAN" "$BUILD_DIR/usr/bin" "$BUILD_DIR/usr/share/man/man1"

cp scrun "$BUILD_DIR/usr/bin/scrun"
chmod 755 "$BUILD_DIR/usr/bin/scrun"

gzip -9n -c scrun.1 > "$BUILD_DIR/usr/share/man/man1/scrun.1.gz"
chmod 644 "$BUILD_DIR/usr/share/man/man1/scrun.1.gz"

cat > "$BUILD_DIR/DEBIAN/control" <<CONTROL_END
Package: $PKG_NAME
Version: $VERSION
Section: utils
Priority: optional
Architecture: all
Depends: bash
Recommends: fzf
Suggests: adb, scrcpy
Maintainer: Your Name <you@example.com>
Description: Run Android apps on a scrcpy virtual display
 Lists apps on a connected Android device and opens the chosen one
 on a scrcpy virtual display.
CONTROL_END

dpkg-deb --root-owner-group --build "$BUILD_DIR"
echo "Built ${BUILD_DIR}.deb"
