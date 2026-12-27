#!/usr/bin/env bash
set -euo pipefail

if command -v paru >/dev/null 2>&1; then
    exit 0
fi

sudo pacman -S --needed --noconfirm base-devel git
tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT
git clone https://aur.archlinux.org/paru-bin.git "$tmpdir/paru-bin"
(cd "$tmpdir/paru-bin" && makepkg -si --noconfirm)
