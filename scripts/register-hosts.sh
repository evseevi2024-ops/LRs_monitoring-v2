#!/bin/bash
# ЛР2 1.b/1.c: регистрация хостов Zabbix + агентный шаблон (CPU/память/диски).
set -uo pipefail
source "$(dirname "$0")/lib/zbx.sh"
zbx_login

TID=$(template_id "Linux by Zabbix agent active")
[ -n "$TID" ] || { echo "шаблон 'Linux by Zabbix agent active' не найден" >&2; exit 1; }
GID=$(hostgroup_id "Linux servers")
[ -n "$GID" ] || { echo "группа 'Linux servers' не найдена" >&2; exit 1; }
echo "template=$TID group=$GID"

for NODE in master slave01 slave02 slave03; do
  if [ -n "$(host_id "$NODE")" ]; then echo "$NODE: exists (idempotent)"; continue; fi
  IP=$(kubectl get node "$NODE" -o json | jq -r '.status.addresses[]|select(.type=="InternalIP")|.address')
  [ -n "$IP" ] || { echo "$NODE: нет InternalIP" >&2; exit 1; }
  jq -n --arg n "$NODE" --arg ip "$IP" --arg g "$GID" --arg t "$TID" \
    '{jsonrpc:"2.0",method:"host.create",params:{host:$n,
      interfaces:[{type:1,main:1,useip:1,ip:$ip,dns:"",port:"10050"}],
      groups:[{groupid:$g}],templates:[{templateid:$t}]},id:1}' \
    | api | jq -c --arg n "$NODE" '{host:$n,r:(.result // .error)}'
done
exit 0
