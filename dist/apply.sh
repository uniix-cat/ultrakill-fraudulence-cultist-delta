#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
base="${1:-Waffle.Fraudulence.dll}"
out="${2:-Waffle.Fraudulence.patched.dll}"
patch="$here/Waffle.Fraudulence-v1.0.0-beta.1.xdelta"

if ! command -v xdelta3 >/dev/null 2>&1; then
    echo "xdelta3 not found. Install the xdelta3 package." >&2
    exit 1
fi

if [[ ! -f "$base" ]]; then
    echo "Base DLL not found: $base" >&2
    exit 1
fi

if [[ ! -f "$patch" ]]; then
    echo "Patch not found: $patch" >&2
    exit 1
fi

xdelta3 -d -f -s "$base" "$patch" "$out"
echo "Patched DLL: $out"
sha256sum "$out"
