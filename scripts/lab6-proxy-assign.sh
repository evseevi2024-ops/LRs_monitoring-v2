#!/bin/bash
# ЛР6 1.b: назначаем slave03 под прокси (идемпотентно)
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
PROXYID=$(proxy_id proxy-slave03)
HID=$H_SLAVE03  # slave03
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

CUR=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"host.get",params:{hostids:[$h],output:["hostid","monitored_by","proxyid"]},id:1}' | api | jq -r '.result[0].proxyid')
if [ "$CUR" = "$PROXYID" ]; then
  echo "already assigned to proxy $PROXYID"; exit 0
fi

jq -n --arg h "$HID" --arg p "$PROXYID" \
  '{jsonrpc:"2.0",method:"host.update",params:{hostid:$h,monitored_by:1,proxyid:$p},id:1}' | api | jq -c '.result // .error'
