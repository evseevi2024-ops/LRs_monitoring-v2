#!/bin/bash
# Каркас теста. Каждый тест — самостоятельный файл. Коды: 0 PASS, 1 FAIL, 77 SKIP.
set -uo pipefail
VDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$VDIR/../.." && pwd)"
TEST_NAME="$(basename "${BASH_SOURCE[1]:-$0}" .sh)"
FAILS=0
pass(){ printf '  ok   %s\n' "$1"; }
bad(){  printf '  FAIL %s\n' "$1"; FAILS=$((FAILS+1)); }
skip(){ printf 'SKIP %s: %s\n' "$TEST_NAME" "$1"; exit 77; }
finish(){ if [ "$FAILS" -eq 0 ]; then printf 'PASS %s\n' "$TEST_NAME"; exit 0
          else printf 'FAIL %s (%d)\n' "$TEST_NAME" "$FAILS"; exit 1; fi; }
check(){ local d="$1"; shift; if "$@" >/dev/null 2>&1; then pass "$d"; else bad "$d"; fi; }
grep_ok(){ local d="$1" p="$2"; shift 2; if "$@" 2>&1 | grep -q "$p"; then pass "$d"; else bad "$d"; fi; }
eq(){ if [ "$2" = "$3" ]; then pass "$1 ($3)"; else bad "$1: ожидалось '$2', получено '$3'"; fi; }
nonempty(){ if [ -n "$2" ]; then pass "$1"; else bad "$1: пусто"; fi; }
fresh(){ local age=$(( $(date +%s) - ${2:-0} ))
  if [ "${2:-0}" -gt 0 ] && [ "$age" -le "$3" ]; then pass "$1 (age ${age}s)"; else bad "$1: age ${age}s > $3s"; fi; }
need(){ command -v "$1" >/dev/null || skip "нет $1 в PATH"; }
zbx(){ source "$REPO/scripts/lib/zbx.sh"; zbx_login || skip "Zabbix API недоступен"; }

trig_value(){ jq -n --arg d "$1" '{jsonrpc:"2.0",method:"trigger.get",params:{filter:{description:[$d]},output:["value"]},id:1}' | api | jq -r '.result[0].value // "нет"'; }
wait_trig(){ local end=$(( $(date +%s) + $3 ))
  while [ "$(date +%s)" -lt "$end" ]; do
    [ "$(trig_value "$1")" = "$2" ] && return 0
    sleep 10
  done; return 1; }
