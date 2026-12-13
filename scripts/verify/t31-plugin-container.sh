#!/bin/bash
# ЛР4 1.b/1.c: плагин в контейнере собирает и доставляет метрики.
source "$(dirname "$0")/lib.sh"; need kubectl; zbx
JOB="verify-probe-$(date +%s)"
trap 'kubectl -n monitoring delete job "$JOB" --ignore-not-found >/dev/null 2>&1' EXIT
check "job создан" kubectl -n monitoring create job --from=cronjob/lab4-probe "$JOB"
check "job завершился" kubectl -n monitoring wait --for=condition=complete "job/$JOB" --timeout=150s
L=$(kubectl -n monitoring logs "job/$JOB" 2>&1)
grep_ok "collected присутствуют" 'collected:' echo "$L"
grep_ok "доставка без потерь" 'processed: 3; failed: 0' echo "$L"
H=$(host_id slave02)
C=$(jq -n --arg h "$H" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:["custom.nginx.code"]},output:["lastclock"]},id:1}' | api | jq -r '.result[0].lastclock // 0')
fresh "trapper-item обновлён" "$C" 240
finish
