#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
out="$PWD/build/M1136-1.1.0-arm64.pkg"
mkdir -p build
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
mkdir "$stage/scripts" "$stage/resources"
cp installer/postinstall scripts/common.sh driver/rastertoxqx ppd/m1136.ppd "$stage/scripts/"
cp installer/resources/*.html "$stage/resources/"
cat NOTICE LICENSE > "$stage/resources/License.txt"
# Keep complete corresponding filter source alongside the binary, even offline.
COPYFILE_DISABLE=1 /usr/bin/zip -Xq "$stage/scripts/Source.zip" filter.c src/* ppd/* LICENSE NOTICE scripts/*.sh installer/postinstall installer/Distribution.xml installer/resources/*.html
COPYFILE_DISABLE=1 pkgbuild --nopayload --scripts "$stage/scripts" --identifier io.github.sanithreddy06.m1136.print --version 1.1.0 "$stage/Printer.pkg"
productbuild --distribution installer/Distribution.xml --resources "$stage/resources" --package-path "$stage" "$out"
shasum -a 256 "$out"
