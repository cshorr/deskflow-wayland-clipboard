#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PREFIX="$ROOT/local"
CORE="$ROOT/deskflow/build/bin/deskflow-core"

echo "Checking libportal version..."
VERSION="$(PKG_CONFIG_PATH="$PREFIX/lib/pkgconfig" \
    pkg-config --modversion libportal)"
echo "$VERSION"
test "$VERSION" = "0.11.0"

echo "Checking private library linkage..."
ldd "$CORE" | grep -F "$PREFIX/lib/libportal.so"

echo "Checking clipboard support..."
nm -D "$CORE" | grep 'xdp_session_request_clipboard'

echo "Running Deskflow tests..."
ctest --test-dir "$ROOT/deskflow/build/src/unittests" --output-on-failure --no-tests=error

echo "All automated verification checks passed."
