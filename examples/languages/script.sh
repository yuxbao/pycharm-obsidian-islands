#!/usr/bin/env bash
set -euo pipefail

name="Lagoon Reverie"
printf 'Hello, %s\n' "$name"

if [[ -d .git ]]; then
  echo "Repository detected"
fi

for file in *.icls; do
  echo "$file"
done
