#!/bin/bash
# Устраняем ВСЕ пересечения имён графов и описаний триггеров между SNMP-шаблоном и привязанными
set -uo pipefail
ZBX=http://192.168.10.2:30080/api_jsonrpc.php
SNMP_TID=10248
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

LINKED=$(jq -n '{jsonrpc:"2.0",method:"host.get",params:{hostids:["10680","10681","10682","10683"],selectParentTemplates:["templateid"]},id:1}' \
  | api | jq -c '[.result[].parentTemplates[].templateid]|unique')
echo "привязанные шаблоны: $LINKED"

# --- графы ---
GU=$(jq -n --argjson t "$LINKED" '{jsonrpc:"2.0",method:"graph.get",params:{hostids:$t,output:["name"]},id:1}' \
  | api | jq -c '[.result[].name]|unique')
echo "графов у привязанных шаблонов: $(echo "$GU" | jq length)"

jq -n --arg t "$SNMP_TID" '{jsonrpc:"2.0",method:"graph.get",params:{hostids:[$t],output:["graphid","name"]},id:1}' \
 | api | jq -c --argjson used "$GU" '.result[] | select(.name as $n | $used | index($n))' \
 | while read -r row; do
     GID=$(echo "$row" | jq -r .graphid); OLD=$(echo "$row" | jq -r .name)
     NEW="SNMP $OLD"
     jq -n --arg g "$GID" --arg n "$NEW" '{jsonrpc:"2.0",method:"graph.update",params:{graphid:$g,name:$n},id:1}' \
       | api | jq -c --arg o "$OLD" --arg n "$NEW" '{graph:$o, renamed:$n, r:(.result // .error)}'
   done

# --- триггеры ---
TU=$(jq -n --argjson t "$LINKED" '{jsonrpc:"2.0",method:"trigger.get",params:{hostids:$t,output:["description"]},id:1}' \
  | api | jq -c '[.result[].description]|unique')

jq -n --arg t "$SNMP_TID" '{jsonrpc:"2.0",method:"trigger.get",params:{hostids:[$t],output:["triggerid","description"]},id:1}' \
 | api | jq -c --argjson used "$TU" '.result[] | select(.description as $d | $used | index($d))' \
 | while read -r row; do
     TID=$(echo "$row" | jq -r .triggerid); OLD=$(echo "$row" | jq -r .description)
     NEW="$OLD (SNMP)"
     jq -n --arg i "$TID" --arg d "$NEW" '{jsonrpc:"2.0",method:"trigger.update",params:{triggerid:$i,description:$d},id:1}' \
       | api | jq -c --arg o "$OLD" '{trigger:$o, r:(.result // .error)}'
   done

echo "готово"
