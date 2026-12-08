#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

REQUIRED_FILES=(
  "index.html"
  "server.js"
  "package.json"
  "metadata.json"
  "README.md"
  "LICENSE"
  ".gitignore"
  ".env.example"
)

echo "Checking required repository files..."
for file in "${REQUIRED_FILES[@]}"; do
  if [ ! -f "$file" ]; then
    echo "Missing required file: $file" >&2
    exit 1
  fi
done

echo "Running lint & build checks..."
npm run lint
npm run build

echo "All repository checks passed."
