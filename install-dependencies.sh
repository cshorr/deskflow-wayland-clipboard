#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt install -y \
    git \
    build-essential \
    cmake \
    pkgconf \
    meson \
    ninja-build \
    gobject-introspection \
    libgirepository-2.0-dev \
    libglib2.0-dev \
    qt6-base-dev \
    qt6-tools-dev \
    qt6-tools-dev-tools \
    libxtst-dev \
    libxrandr-dev \
    libxinerama-dev \
    libxi-dev \
    libxext-dev \
    libsm-dev \
    libice-dev \
    libxkbcommon-dev \
    libxkbregistry-dev \
    libssl-dev \
    libei-dev \
    libxkbfile-dev
