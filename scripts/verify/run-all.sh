#!/bin/bash
set -uo pipefail
cd "$(dirname "$0")"
FILTER="${1:-}"; SKIP_SLOW="${SKIP_SLOW:-0}"
P=0; F=0; S=0; FAILED=()
for t in t*.sh; do
  [ -n "$FILTER" ] && [[ "$t" != *"$FILTER"* ]] && continue
  if [ "$SKIP_SLOW" = 1 ] && grep -q '^# SLOW' "$t"; then
    printf 'SKIP %s (slow)\n' "$t"; S=$((S+1)); continue; fi
  echo "--- $t"; ./"$t"; rc=$?
  case $rc in 0) P=$((P+1));; 77) S=$((S+1));; *) F=$((F+1)); FAILED+=("$t");; esac
done
printf '\n=== %d passed, %d failed, %d skipped ===\n' "$P" "$F" "$S"
[ "$F" -gt 0 ] && { printf 'провалились: %s\n' "${FAILED[*]}"; exit 1; }
exit 0
