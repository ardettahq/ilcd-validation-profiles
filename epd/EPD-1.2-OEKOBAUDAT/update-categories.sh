#!/usr/bin/env bash
set -euo pipefail

TARGET="src/main/resources/edu/kit/iai/lca/epd/categories/OEKOBAU.DAT_Categories.xml"
URL="http://oekobaudat.de/OEKOBAU.DAT/resource/categorySystems/OEKOBAU.DAT?format=xml"

echo "Downloading OEKOBAU.DAT categories..."
curl -fsSL "$URL" -o "$TARGET"
echo "Updated: $TARGET"
