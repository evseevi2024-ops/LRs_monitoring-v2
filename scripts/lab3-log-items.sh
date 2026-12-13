#!/bin/bash
# ЛР3 1.c: мониторинг центральных логов в Zabbix — logrt[] + триггеры на ошибки.
# Все item'ы живут на хосте master: агент читает /var/log/central/<источник>/.
set -uo pipefail
source "$(dirname "$0")/lib/zbx.sh"
zbx_login
H=$(host_id master); [ -n "$H" ] || { echo "хост master не зарегистрирован" >&2; exit 1; }

for SRC in master slave01 slave02 slave03 control; do
  KEY="logrt[/hostfs/root/var/log/central/${SRC}/.*\\.log,ERROR|CRITICAL,,,skip]"
  IID=$(item_id "$H" "$KEY")
  if [ -z "$IID" ]; then
    IID=$(jq -n --arg h "$H" --arg k "$KEY" --arg n "Central log errors: $SRC" \
      '{jsonrpc:"2.0",method:"item.create",params:{name:$n,key_:$k,hostid:$h,type:7,value_type:2,delay:"10s",history:"7d"},id:1}' \
      | api | jq -r '.result.itemids[0] // empty')
    echo "$SRC: item создан $IID"
  else echo "$SRC: item exists ($IID)"; fi

  D="Central log error from $SRC (LR3 1.c)"
  if [ -n "$(trigger_id "$D")" ]; then echo "  trigger exists"; continue; fi
  jq -n --arg d "$D" --arg e "length(last(/master/${KEY}))>0" \
    '{jsonrpc:"2.0",method:"trigger.create",params:{description:$d,expression:$e,priority:3},id:1}' \
    | api | jq -c '.result // .error'
done
cache_reload
