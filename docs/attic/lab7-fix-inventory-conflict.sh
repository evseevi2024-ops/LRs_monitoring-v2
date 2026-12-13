#!/bin/bash
# Снимаем inventory_link у item'ов SNMP-шаблона, конфликтующих с уже привязанными шаблонами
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
SNMP_TID=$T_SNMP
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

LINKED=$(jq -n '{jsonrpc:"2.0",method:"host.get",params:{hostids:["'"$H_MASTER"'","'"$H_SLAVE01"'","'"$H_SLAVE02"'","'"$H_SLAVE03"'"],selectParentTemplates:["templateid"]},id:1}' \
  | api | jq -c '[.result[].parentTemplates[].templateid]|unique')
echo "уже привязанные шаблоны: $LINKED"

USED=$(jq -n --argjson t "$LINKED" '{jsonrpc:"2.0",method:"item.get",params:{hostids:$t,output:["inventory_link"]},id:1}' \
  | api | jq -c '[.result[].inventory_link|select(.!="0")]|unique')
echo "занятые поля инвентаря: $USED"

jq -n --arg t "$SNMP_TID" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$t],output:["itemid","key_","inventory_link"]},id:1}' \
 | api | jq -c --argjson used "$USED" '.result[] | select(.inventory_link as $l | $used | index($l))' \
 | while read -r row; do
     IID=$(echo "$row" | jq -r .itemid); KEY=$(echo "$row" | jq -r .key_)
     jq -n --arg i "$IID" '{jsonrpc:"2.0",method:"item.update",params:{itemid:$i,inventory_link:0},id:1}' \
       | api | jq -c --arg k "$KEY" '{key:$k, result:(.result // .error)}'
   done
