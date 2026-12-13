#!/bin/bash
# ЛР4 1.a: HTTP-проверки nginx (аналог check_http) — идемпотентно
set -uo pipefail

# --- резолв ID по именам (ЛР10 1.c) ---
source "$(dirname "$0")/lib/zbx.sh"
zbx_login
H_MASTER=$(host_id master);   H_SLAVE01=$(host_id slave01)
H_SLAVE02=$(host_id slave02); H_SLAVE03=$(host_id slave03)
T_SNMP=$(template_id "Linux by SNMP")
for v in H_MASTER H_SLAVE01 H_SLAVE02 H_SLAVE03; do
  [ -n "${!v}" ] || { echo "хост $v не зарегистрирован — сначала scripts/register-hosts.sh" >&2; exit 1; }
done
# --- конец пролога ---

ZBX=http://192.168.10.2:30080/api_jsonrpc.php
HID=$H_SLAVE02          # slave02
HNAME=slave02
TARGET=192.10.1.11:30088

api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

IF=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"hostinterface.get",params:{hostids:[$h],output:["interfaceid"]},id:1}' | api | jq -r '.result[0].interfaceid')
iid(){ jq -n --arg h "$HID" --arg k "$1" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result[0].itemid // empty'; }
tid(){ jq -n --arg d "$1" '{jsonrpc:"2.0",method:"trigger.get",params:{filter:{description:[$d]},output:["triggerid"]},id:1}' | api | jq -r '.result[0].triggerid // empty'; }
mktr(){ [ -n "$(tid "$1")" ] && { echo "trigger exists: $1"; return; }
  jq -n --arg d "$1" --arg e "$2" --argjson p "$3" '{jsonrpc:"2.0",method:"trigger.create",params:{description:$d,expression:$e,priority:$p},id:1}' | api | jq -c '.result // .error'; }

echo "interfaceid=$IF"

# A. Simple check: доступность HTTP-порта (0/1)
K1="net.tcp.service[http,${TARGET%%:*},${TARGET##*:}]"
if [ -z "$(iid "$K1")" ]; then
  jq -n --arg h "$HID" --arg i "$IF" --arg k "$K1" \
    '{jsonrpc:"2.0",method:"item.create",params:{name:"nginx HTTP port availability",key_:$k,hostid:$h,interfaceid:$i,type:3,value_type:3,delay:"30s",history:"7d"},id:1}' \
    | api | jq -c '.result // .error'
else echo "exists: $K1"; fi

# B. HTTP agent: сырые заголовки ответа (аналог check_http)
K2='nginx.health.headers'
MID=$(iid "$K2")
if [ -z "$MID" ]; then
  MID=$(jq -n --arg h "$HID" --arg k "$K2" --arg u "http://$TARGET/health" \
    '{jsonrpc:"2.0",method:"item.create",params:{name:"nginx /health raw headers",key_:$k,hostid:$h,type:19,value_type:4,delay:"30s",history:"1d",url:$u,retrieve_mode:1,output_format:0,follow_redirects:1,status_codes:"200-599",timeout:"5s"},id:1}' \
    | api | jq -r '.result.itemids[0] // empty')
  echo "master itemid=$MID"
else echo "exists: $K2 ($MID)"; fi

# C. Зависимый item: числовой код ответа из заголовков
K3='nginx.health.code'
if [ -z "$(iid "$K3")" ] && [ -n "$MID" ]; then
  jq -n --arg h "$HID" --arg k "$K3" --arg m "$MID" \
    '{jsonrpc:"2.0",method:"item.create",params:{name:"nginx /health HTTP code",key_:$k,hostid:$h,type:18,value_type:3,master_itemid:$m,history:"7d",preprocessing:[{type:5,params:"HTTP/[0-9.]+ ([0-9]{3})\n\\1",error_handler:0}]},id:1}' \
    | api | jq -c '.result // .error'
else echo "exists: $K3"; fi

mktr "nginx unavailable on slave02 (LR4 1.a)"      "last(/$HNAME/$K1)=0"        4
mktr "nginx /health code != 200 (LR4 1.a)"         "last(/$HNAME/$K3)<>200"     3
