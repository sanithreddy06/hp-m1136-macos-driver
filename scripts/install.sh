#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
. ./scripts/common.sh
preflight
for tool in lpinfo codesign file cupstestppd; do
 command -v "$tool" >/dev/null || fail "Missing $tool."
done
[ "$(sysctl -n hw.optional.arm64 2>/dev/null || true)" = 1 ] || fail 'Apple Silicon required.'
version=$(sw_vers -productVersion)
case "$version" in
 27.0|27.0.*|27.1|27.1.*) fail 'Requires macOS 27.2 or newer within 27.x.' ;;
 27.*) [ "$version" = 27.2.1 ] || echo "Untested macOS $version. Only 27.2.1 was physically tested." ;;
 *) fail "Unsupported macOS $version. This installer targets macOS 27.2 through 27.x." ;;
esac
[ -x /usr/libexec/cups/backend/usb ] && [ -x /usr/libexec/cups/filter/cgpdftoraster ] || fail 'Missing Apple USB or raster support.'
if exists "$dir" || exists "$ppd" || lpstat -p "$queue" >/dev/null 2>&1; then
 fail "Existing driver directory, PPD or queue detected. Nothing changed. See docs/recovery.md."
fi
case "${1:-}" in
 '') bin=driver/rastertoxqx; expected=8407353cf668f2a8d427763f662a8ead0ebe7a4369daa278ab5df5f5a3c0e8bd ;;
 --source) ./scripts/build.sh; bin=build/rastertoxqx; expected=$(hash "$bin") ;;
 *) fail "Use install.sh or install.sh --source." ;;
esac
model=ppd/m1136.ppd
modelhash=13609e79d10fab13fb1fda79f0cd3324b30aa82a1e01b2a84a9b3d0679f06af4
[ "$(hash "$model")" = "$modelhash" ] && [ "$(hash "$bin")" = "$expected" ] || fail 'Integrity check failed.'
codesign --verify "$bin"
file "$bin" | grep -q arm64 || fail 'Wrong filter architecture.'
cupstestppd -W filters "$model"
echo 'Looking for one connected HP LaserJet Professional M1136 MFP…'
devices=$(lpinfo -v) || fail 'USB discovery failed.'
uri=$(printf '%s\n' "$devices" | awk '$1=="direct" && tolower($2) ~ /^usb:\/\/(hewlett-packard|hp)\/hp%20laserjet%20(professional|pro)%20m1136%20mfp(\?|$)/ {print $2}')
[ "$(printf '%s\n' "$uri" | grep -c '^usb://')" = 1 ] || fail 'Connect exactly one M1136 via USB, power it on and retry.'
echo 'Administrator access creates a new root-owned CUPS filter and its removal receipt in /Library/Printers/M1136.'
sudo -v
# Pass bytes through stdin so privileged processes need no access to Documents.
sudo /bin/sh -eu -c '
 PATH=/usr/bin:/bin:/usr/sbin:/sbin
 cd /Library/Printers
 umask 077
 mkdir -m 755 M1136
 cd M1136
 cat > rastertoxqx
 [ "$(shasum -a 256 rastertoxqx | cut -d" " -f1)" = "$1" ] || { rm rastertoxqx; exit 1; }
 chown root:wheel rastertoxqx
 chmod 755 rastertoxqx
 printf "%s\n%s\n%s\n" "$1" "$2" pending > community-v1
 chmod 644 community-v1
' sh "$expected" "$modelhash" < "$bin"
trap 'echo "Setup incomplete. See docs/recovery.md before retrying." >&2' EXIT
cupstestppd "$model"
if lpstat -p "$queue" >/dev/null 2>&1 || exists "$ppd"; then fail "Queue collision. Stopped."; fi
lpadmin -p "$queue" -E -v "$uri" -D 'HP LaserJet Pro M1136 MFP' -P "$model" -o printer-is-shared=false
id=$(uuid)
[ -n "$id" ] && [ "$(hash "$ppd")" = "$modelhash" ] || fail 'Queue identity or PPD mismatch.'
sudo /bin/sh -eu -c 'printf "%s\n%s\n%s\n" "$1" "$2" "$3" > /Library/Printers/M1136/community-v1' sh "$expected" "$modelhash" "$id"
lpstat -p "$queue"
lpstat -a "$queue" | grep -q '^HP_M1136 accepting'
lpoptions -p "$queue" -l | grep 'M1136Quality'
[ "$(stat -f '%Su:%Sg:%Lp' "$filter")" = root:wheel:755 ] || fail 'Unexpected permissions.'
trap - EXIT
echo 'Ready. Open a PDF and select HP LaserJet Pro M1136 MFP in the print dialog.'
