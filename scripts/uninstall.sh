#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
. ./scripts/common.sh
preflight
for path in "$dir" "$receipt" "$filter"; do
 [ ! -L "$path" ] && [ "$(stat -f %Su "$path" 2>/dev/null)" = root ] || fail 'No trusted project installation. Nothing removed.'
done
[ "$(stat -f %Lp "$dir")" = 755 ] && [ "$(stat -f %Lp "$receipt")" = 644 ] || fail 'Changed ownership or mode.'
{ read -r digest; read -r model; read -r identity; } < "$receipt"
[ "$(hash "$filter")" = "$digest" ] || fail 'Filter changed. Nothing removed.'
if lpstat -p "$queue" >/dev/null 2>&1; then
 [ "$identity" != pending ] && [ -n "$identity" ] && [ "$(uuid)" = "$identity" ] && [ "$(hash "$ppd")" = "$model" ] || fail 'Queue identity or definition changed. Nothing removed.'
 jobs=$(lpstat -o "$queue") || fail 'Cannot confirm queue status.'
 [ -z "$jobs" ] || fail 'Let queued jobs finish first.'
else
 ! exists "$ppd" || fail 'Unrecognized PPD remains.'
fi
for other in /etc/cups/ppd/*.ppd; do
 [ "$other" != "$ppd" ] && [ -f "$other" ] || continue
 if grep -Fq "$filter" "$other"; then fail 'Another queue uses this filter.'; else [ "$?" = 1 ] || fail 'Cannot inspect other queue.'; fi
done
printf 'Remove this project’s HP_M1136 queue and filter? Type REMOVE to continue: '
read -r reply
[ "$reply" = REMOVE ] || fail 'Cancelled.'
echo 'Administrator access is needed to remove the project-owned files.'
sudo -v
if lpstat -p "$queue" >/dev/null 2>&1; then
 [ "$identity" = "$(uuid)" ] || fail 'Queue changed.'
 jobs=$(lpstat -o "$queue")
 [ -z "$jobs" ] || fail 'Queue in use.'
 lpadmin -x "$queue"
fi
sudo /bin/rm "$filter" "$receipt"
sudo /bin/rmdir "$dir" || echo 'Other files left in place.'
