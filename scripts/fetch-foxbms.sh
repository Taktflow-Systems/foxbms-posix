#!/bin/bash
# Fetch the foxBMS 2 v1.10.0 sources that the POSIX patches are written for.
# Usage: scripts/fetch-foxbms.sh
set -euo pipefail

URL="https://github.com/foxBMS/foxbms-2.git"
TAG="v1.10.0"
COMMIT="d3be3f9253824a1cc0ce01a6662c07f3f026e6cb"
DEST="$(cd "$(dirname "$0")/.." && pwd)/foxbms-2"

if [ -f "$DEST/src/app/main/main.c" ]; then
    echo "foxBMS 2 sources already present."
    exit 0
fi

git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$TAG" "$URL" "$DEST"

actual="$(git -C "$DEST" rev-parse HEAD)"
if [ "$actual" != "$COMMIT" ]; then
    echo "ERROR: $TAG is $actual, expected $COMMIT." >&2
    exit 1
fi
echo "foxBMS 2 $TAG fetched."
