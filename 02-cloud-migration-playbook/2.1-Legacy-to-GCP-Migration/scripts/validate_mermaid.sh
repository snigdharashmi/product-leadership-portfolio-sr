#!/usr/bin/env bash
set -euo pipefail
command -v mmdc >/dev/null || { echo 'Install Mermaid CLI first' >&2; exit 1; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
while IFS= read -r -d '' file; do
  mmdc -i "$file" -o "$tmp/check.svg"
done < <(find "$(dirname "$0")/../.." -name '*.mmd' -print0)
