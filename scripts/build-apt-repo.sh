#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEB_DIR="$ROOT/debs"
mkdir -p "$DEB_DIR"

if ! compgen -G "$DEB_DIR/*.deb" > /dev/null; then
  echo "No .deb package found in $DEB_DIR; refusing to publish an empty APT repository." >&2
  exit 1
fi

command -v dpkg-scanpackages >/dev/null || {
  echo "dpkg-scanpackages is required (install dpkg-dev)." >&2
  exit 1
}
command -v bzip2 >/dev/null || {
  echo "bzip2 is required." >&2
  exit 1
}

cd "$ROOT"
dpkg-scanpackages --multiversion debs /dev/null > Packages
bzip2 -9 -kf Packages

ARCH="iphoneos-arm64"
DATE="$(date -Ru)"
PKG_SIZE="$(wc -c < Packages | tr -d ' ')"
PKG_BZ2_SIZE="$(wc -c < Packages.bz2 | tr -d ' ')"
PKG_MD5="$(md5sum Packages | awk '{print $1}')"
PKG_BZ2_MD5="$(md5sum Packages.bz2 | awk '{print $1}')"
PKG_SHA="$(sha256sum Packages | awk '{print $1}')"
PKG_BZ2_SHA="$(sha256sum Packages.bz2 | awk '{print $1}')"

cat > Release <<EOF
Origin: DualPane
Label: DualPane
Suite: stable
Version: 1.0
Codename: ios
Date: $DATE
Architectures: $ARCH
Components: main
Description: DualPane CarPlay split-screen tweak repository
MD5Sum:
 $PKG_MD5 $PKG_SIZE Packages
 $PKG_BZ2_MD5 $PKG_BZ2_SIZE Packages.bz2
SHA256:
 $PKG_SHA $PKG_SIZE Packages
 $PKG_BZ2_SHA $PKG_BZ2_SIZE Packages.bz2
EOF

echo "APT indexes generated."
