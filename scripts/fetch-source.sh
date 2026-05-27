#!/usr/bin/env bash
# Fetch the official English text of Magnifica Humanitas from the Vatican.
# Output is written to sources/magnifica-humanitas.md, which is gitignored.
# This keeps the skill grounded in the source without redistributing
# copyrighted text from a public repo.
#
# Requires: firecrawl CLI (https://github.com/firecrawl/firecrawl) OR curl.
set -euo pipefail

URL="https://www.vatican.va/content/leo-xiv/en/encyclicals/documents/20260515-magnifica-humanitas.html"
OUT_DIR="$(cd "$(dirname "$0")/.." && pwd)/sources"
OUT_FILE="$OUT_DIR/magnifica-humanitas.md"

mkdir -p "$OUT_DIR"

if command -v firecrawl >/dev/null 2>&1; then
  firecrawl scrape "$URL" --only-main-content -o "$OUT_FILE"
elif command -v pandoc >/dev/null 2>&1; then
  curl -sL "$URL" | pandoc -f html -t markdown -o "$OUT_FILE"
else
  echo "Need either 'firecrawl' or 'pandoc' on PATH." >&2
  echo "Install firecrawl: https://github.com/firecrawl/firecrawl" >&2
  echo "Or: brew install pandoc" >&2
  exit 1
fi

echo "Wrote: $OUT_FILE"
echo "Lines: $(wc -l < "$OUT_FILE")"
