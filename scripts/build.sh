#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
command -v clang >/dev/null || { echo 'Install Apple Command Line Tools first.' >&2; exit 1; }
mkdir -p build
cd build
clang -O2 -arch arm64 -mmacosx-version-min=27.2 ../filter.c ../src/jbig.c ../src/jbig_ar.c -lcups -o rastertoxqx
codesign --verify rastertoxqx
shasum -a 256 rastertoxqx
