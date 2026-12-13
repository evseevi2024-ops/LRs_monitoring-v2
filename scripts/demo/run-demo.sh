#!/bin/bash
# Полный сценарий демонстрации. Отдельный скрипт можно запустить независимо.
set -uo pipefail
cd "$(dirname "$0")"
for s in 00-overview.sh 10-secure-logs.sh 20-plugins.sh 30-snmp-distributed.sh 40-failure-sim.sh; do
  [ -n "${1:-}" ] && [[ "$s" != *"$1"* ]] && continue
  printf '\n\033[1;33m########## %s ##########\033[0m\n' "$s"
  ./"$s"
done
