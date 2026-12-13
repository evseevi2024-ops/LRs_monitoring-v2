#!/bin/bash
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
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)
mk(){ # host key name valuetype units
  local n=$(jq -n --arg h "$1" --arg k "$2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result|length')
  [ "$n" != "0" ] && { echo "exists: $2"; return; }
  jq -n --arg h "$1" --arg k "$2" --arg n "$3" --argjson v "$4" --arg u "$5" \
    '{jsonrpc:"2.0",method:"item.create",params:{hostid:$h,key_:$k,name:$n,type:2,value_type:$v,units:$u,history:"7d"},id:1}' | api | jq -c '.result // .error'
}
mk $H_SLAVE02 custom.nginx.code        "Plugin: nginx HTTP code"      3 ""
mk $H_SLAVE02 custom.nginx.time        "Plugin: nginx response time"   0 "ms"
mk $H_MASTER custom.centrallogs.bytes "Plugin: central logs size"     3 "B"
mk $H_SLAVE02 custom.nodelogs.bytes "Plugin: node logs size" 3 "B"
