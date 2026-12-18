#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:?Usage: ./pipeline.sh <version> [delivery|deployment]}"
MODE="${2:-delivery}"

echo "== Test"
python3 -m unittest

echo "== Build version $VERSION"
mkdir -p dist staging production
cp app.py "dist/app-$VERSION.py"

echo "== Deploy to staging"
cp "dist/app-$VERSION.py" staging/app.py
python3 staging/app.py

if [ "$MODE" = "delivery" ]; then
  read -r -p "Deploy $VERSION to production? (yes/no) " answer
  if [ "$answer" != "yes" ]; then
    echo "Stopped before production"
    exit 0
  fi
fi

echo "== Deploy to production"
cp "dist/app-$VERSION.py" production/app.py
python3 production/app.py