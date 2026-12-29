#!/usr/bin/env sh
set -eu
status=0
while IFS= read -r line; do
  case "$line" in
    '#'*|'') continue ;;
  esac
  pool=$(printf '%s\n' "$line" | sed 's/^[+-]//')
  zpool status -x "$pool" | grep -q "is healthy" || { printf 'unhealthy: %s\n' "$pool" >&2; status=1; }
done
exit "$status"