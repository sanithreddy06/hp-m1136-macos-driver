#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec /bin/sh ./scripts/uninstall.sh
