#!/bin/bash
# ЛР6 1.b: назначаем slave03 под прокси (идемпотентно)
set -uo pipefail
ZBX=http://192.168.10.2:30080/api_jsonrpc.php
PROXYID=1
HID=10683  # slave03
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

CUR=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"host.get",params:{hostids:[$h],output:["hostid","monitored_by","proxyid"]},id:1}' | api | jq -r '.result[0].proxyid')
if [ "$CUR" = "$PROXYID" ]; then
  echo "already assigned to proxy $PROXYID"; exit 0
fi

jq -n --arg h "$HID" --arg p "$PROXYID" \
  '{jsonrpc:"2.0",method:"host.update",params:{hostid:$h,monitored_by:1,proxyid:$p},id:1}' | api | jq -c '.result // .error'
