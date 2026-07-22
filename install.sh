#!/usr/bin/env bash
set -euo pipefail

echo "=== Opal — Install ==="

# Bootstrap Hex and Rebar (non-interactive)
mix local.hex --force
mix local.rebar --force

# Install dependencies
echo "--- Installing dependencies ---"
mix deps.get

# Compile
echo "--- Compiling ---"
mix compile

# Setup database
echo "--- Setting up database ---"
mix ecto.create 2>/dev/null || true
mix ecto.migrate

# Seed demo data
echo "--- Seeding demo data ---"
mix run priv/repo/seeds.exs

# Download Google Fonts for self-hosted use
echo "--- Downloading fonts ---"
FONTS_DIR="priv/static/fonts"
mkdir -p "$FONTS_DIR"

FONT_URL="https://fonts.googleapis.com/css2?family=Caveat:wght@400;700&family=Karla:ital,wght@0,400;0,500;0,700;1,400&display=swap"
UA="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

set +e
FONTS_CSS=$(curl -sL --connect-timeout 10 --max-time 30 "$FONT_URL" -H "User-Agent: $UA" 2>/dev/null)
CURL_OK=$?
set -e

if [ $CURL_OK -eq 0 ] && [ -n "$FONTS_CSS" ]; then
  # Extract woff2 URLs and download each
  echo "$FONTS_CSS" | grep -o 'url(https://[^)]*\.woff2)' | sed 's/url(//;s/)$//' | while read -r url; do
    fname=$(basename "$url" | cut -d'?' -f1)
    echo "  Downloading $fname ..."
    curl -sL --connect-timeout 10 --max-time 30 "$url" -o "$FONTS_DIR/$fname" 2>/dev/null || true
  done

  # Rewrite the Google Fonts CSS for local paths
  echo "$FONTS_CSS" | sed 's|https://fonts.gstatic.com/s/[a-z0-9_]*/|/fonts/|g' > "$FONTS_DIR/fonts.css" 2>/dev/null || true
fi

FONT_COUNT=$(ls -1 "$FONTS_DIR"/*.woff2 2>/dev/null | wc -l || echo 0)
echo "  Downloaded $FONT_COUNT font files."

echo ""
echo "=== Install complete ==="
echo "Run: mix phx.server"
