#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CACHE_DIR="$SCRIPT_DIR/aur-cache/x86_64"

mkdir -p "$CACHE_DIR"

if ls "$CACHE_DIR"/calamares-*.pkg.tar.zst 1>/dev/null 2>&1; then
    echo "✓ Calamares already cached"
    exit 0
fi

echo "==> Setting up calamares package cache..."
cd "$CACHE_DIR"

# Use pacman to download calamares as binary 
echo "==> Downloading pre-built calamares from repo..."
pacman -Sw --noconfirm calamares 2>/dev/null && \
  cp /var/cache/pacman/pkg/calamares-*.pkg.tar.zst "$CACHE_DIR/" 2>/dev/null

if ! ls "$CACHE_DIR"/calamares-*.pkg.tar.zst 1>/dev/null 2>&1; then
    echo "✗ Failed to cache calamares"
    exit 1
fi

echo "✓ Calamares cached successfully"
ls -lh "$CACHE_DIR"/calamares-*.pkg.tar.zst
