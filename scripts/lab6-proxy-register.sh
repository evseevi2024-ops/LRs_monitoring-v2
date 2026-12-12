#!/bin/bash
set -uo pipefail
ZBX=http://192.168.10.2:30080/api_jsonrpc.php
NAME=proxy-slave03
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

PID=$(jq -n --arg n "$NAME" '{jsonrpc:"2.0",method:"proxy.get",params:{filter:{name:[$n]},output:["proxyid"]},id:1}' | api | jq -r '.result[0].proxyid // empty')
if [ -z "$PID" ]; then
  R=$(jq -n --arg n "$NAME" '{jsonrpc:"2.0",method:"proxy.create",params:{name:$n,operating_mode:0},id:1}' | api)
  echo "$R" | jq -c '.result // .error'
  PID=$(echo "$R" | jq -r '.result.proxyids[0] // empty')
fi
echo "proxyid=$PID"
[ -z "$PID" ] && exit 1

# фактическая схема объекта — чтобы не гадать имена полей дальше
jq -n --arg p "$PID" '{jsonrpc:"2.0",method:"proxy.get",params:{proxyids:[$p],output:"extend"},id:1}' | api | jq '.result[0]'
