#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
for f in scripts/*.sh tests/*.sh; do /bin/sh -n "$f"; done
./scripts/build.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
ppdc -d "$tmp" ppd/model.drv
cmp "$tmp/m1136.ppd" ppd/m1136.ppd
cupstestppd -W filters ppd/m1136.ppd
printf 'M1136 page one\n\fM1136 page two\n' > "$tmp/pages.txt"
cupsfilter -m application/pdf "$tmp/pages.txt" > "$tmp/pages.pdf" 2>"$tmp/pdf.log"
for size in A4 Letter; do
 cupsfilter -p ppd/m1136.ppd -m application/vnd.cups-raster -o media="$size" "$tmp/pages.pdf" > "$tmp/pages.ras" 2>"$tmp/raster.log"
 for bin in driver/rastertoxqx build/rastertoxqx; do
  [ -x "$bin" ]
  file "$bin" | grep -q arm64
  codesign --verify "$bin"
  for quality in Normal Dark Draft; do
   "$bin" 1 test pages 1 "M1136Quality=$quality" < "$tmp/pages.ras" > "$tmp/data" 2>"$tmp/report"
   [ "$(grep -c '^PAGE:' "$tmp/report")" = 2 ]
   grep -aq ',XQX' "$tmp/data"
   density=3; economy=OFF
   if [ "$quality" = Dark ]; then density=5; fi
   if [ "$quality" = Draft ]; then economy=ON; fi
   grep -aq "SET DENSITY=$density" "$tmp/data"
   grep -aq "SET ECONOMODE=$economy" "$tmp/data"
   printf '%s %s %s passed\n' "$bin" "$size" "$quality"
  done
 done
done
if build/rastertoxqx 1 test bad 1 '' </dev/null >/dev/null; then exit 1; fi
