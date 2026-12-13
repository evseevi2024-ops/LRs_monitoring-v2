#!/bin/bash
# SLOW
# ЛР10 1.c: повторный прогон всех скриптов не даёт ошибок и ничего не ломает.
source "$(dirname "$0")/lib.sh"; cd "$REPO"
for s in scripts/register-hosts.sh scripts/lab3-log-items.sh scripts/lab4-http-checks.sh \
         scripts/lab4-pg-template.sh scripts/lab4-trapper-items.sh scripts/lab6-proxy-register.sh \
         scripts/lab6-proxy-assign.sh scripts/lab7-snmp-zabbix.sh scripts/lab7-snmp-items.sh \
         scripts/lab8-traffic-graphs.sh scripts/lab8-dashboard.sh scripts/lab9-correlation.sh \
         scripts/lab9-dashboard.sh; do
  O=$("./$s" 2>&1); rc=$?
  if [ "$rc" -ne 0 ]; then bad "$(basename "$s"): rc=$rc"
  elif echo "$O" | grep -qiE '"error"|Invalid params'; then bad "$(basename "$s"): ошибки API"
  else pass "$(basename "$s"): rc=0, без ошибок"; fi
done
finish
