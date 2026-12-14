#!/usr/bin/env bash
# Removes turing (the tool way replaces): its git hooks in every repo under dir, its agent hooks and OTel settings,
# ~/.waydev/turing*, and the @waydev/turing npm package. way's own files and hooks are left alone.
# Usage: ./uninstall-turing.sh [dir]   (dir defaults to the current folder)
set -euo pipefail

dir="${1:-$PWD}"
turing="$HOME/.waydev/turing.js"

if [ -f "$turing" ]; then
  command -v node >/dev/null 2>&1 || { echo "node is required but not on PATH" >&2; exit 1; }
  echo "Removing turing's git hooks from repos under $dir:"
  node "$turing" disable "$dir"
  echo "Removing turing's agent hooks and OTel settings:"
  node "$turing" teardown
  rm -rf "$HOME/.waydev/turing" "$turing"
else
  echo "turing is not installed in ~/.waydev."
fi

if command -v npm >/dev/null 2>&1 && npm ls -g --depth=0 @waydev/turing >/dev/null 2>&1; then
  npm uninstall -g @waydev/turing
fi

echo "Done. Install way with: npx @waydev/way install \"$dir\""
