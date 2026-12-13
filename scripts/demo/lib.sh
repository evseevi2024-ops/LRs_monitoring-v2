#!/bin/bash
# Каркас демо: narrация + паузы. DEMO_PAUSE=0 — без пауз.
set -uo pipefail
DDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$DDIR/../.." && pwd)"
DEMO_PAUSE="${DEMO_PAUSE:-2}"
say(){ printf '\n\033[1m=== %s ===\033[0m\n' "$1"; sleep "$DEMO_PAUSE"; }
note(){ printf '    %s\n' "$1"; }
run(){ printf '\n\033[36m$ %s\033[0m\n' "$*"; bash -c "$*"; sleep "$DEMO_PAUSE"; }
zbx(){ source "$REPO/scripts/lib/zbx.sh"; zbx_login; }
problems(){ jq -n '{jsonrpc:"2.0",method:"problem.get",params:{output:["name","severity","clock"],sortfield:["eventid"],sortorder:"DESC",limit:8},id:1}' \
  | api | jq -r '.result[]|"[\(.clock|tonumber|strftime("%H:%M:%S"))] sev=\(.severity) \(.name)"'; }
