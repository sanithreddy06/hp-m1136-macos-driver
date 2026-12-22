# Source from the project root.
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C
unset CUPS_SERVER IPP_PORT CUPS_ENCRYPTION
export CUPS_SERVER=localhost
queue=HP_M1136
dir=/Library/Printers/M1136
filter=$dir/rastertoxqx
ppd=/etc/cups/ppd/$queue.ppd
receipt=$dir/community-v1
fail() { echo "$*" >&2; exit 1; }
hash() { shasum -a 256 "$1" | awk '{print $1}'; }
exists() { [ -e "$1" ] || [ -L "$1" ]; }
uuid() {
 ipptool -tv "ipp://localhost/printers/$queue" get-printer-attributes.test |
 awk '$1=="printer-uuid" && $4 ~ /^urn:uuid:/ {print $4;exit}'
}
preflight() {
 [ "$(uname -s)" = Darwin ] || fail "macOS required."
 for tool in lpstat lpadmin lpoptions ipptool shasum sudo; do
  command -v "$tool" >/dev/null || fail "Missing $tool."
 done
 [ -r /usr/share/cups/ipptool/get-printer-attributes.test ] || fail 'Missing CUPS IPP test.'
 lpstat -r | grep -q 'scheduler is running' || fail 'Local CUPS is unavailable.'
}
