#!/bin/sh
# The one local check for this repository: run it before every push and release.
# Shared Obsidian plugin checks first (build, lint), then the type check.
set -eu
cd "$(dirname "$0")/.."
sh scripts/check-obsidian.sh "$@"
echo "==> Type check"
npm run typecheck
echo "All checks passed."
