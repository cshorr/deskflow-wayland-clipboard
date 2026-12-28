#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PREFIX="$ROOT/local"

cd "$ROOT"

# Download upstream source code
if [[ ! -d libportal/.git ]]; then
    git clone --branch 0.11.0 --depth 1 \
        https://github.com/flatpak/libportal.git
fi

if [[ ! -d deskflow/.git ]]; then
    git clone --branch v1.27.0 --depth 1 \
        https://github.com/deskflow/deskflow.git
fi

# Build and install private libportal
meson setup "$ROOT/libportal/build" "$ROOT/libportal" \
    --prefix="$PREFIX" \
    --libdir=lib \
    -Dvapi=false \
    -Ddocs=false \
    -Dintrospection=false \
    -Dbackend-gtk3=disabled \
    -Dbackend-gtk4=disabled \
    -Dbackend-qt5=disabled \
    -Dbackend-qt6=disabled \
    -Dtests=false

meson compile -C "$ROOT/libportal/build"
meson install -C "$ROOT/libportal/build"

# Use private libportal for Deskflow
export PKG_CONFIG_PATH="$PREFIX/lib/pkgconfig"

cmake -S "$ROOT/deskflow" -B "$ROOT/deskflow/build" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_PREFIX_PATH="$PREFIX" \
    -DCMAKE_INSTALL_PREFIX="$PREFIX" \
    -DCMAKE_INSTALL_RPATH="$PREFIX/lib"

cmake --build "$ROOT/deskflow/build" --parallel 4

echo "Build completed."
echo "Executable: $ROOT/deskflow/build/bin/deskflow"
