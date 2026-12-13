#!/bin/bash
# ЛР4 1.a: мониторинг PostgreSQL через agent2-плагин (идемпотентно)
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
HID=$H_SLAVE01   # slave01 — там живёт zabbix-postgresql-0
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

TID=$(jq -n '{jsonrpc:"2.0",method:"template.get",params:{filter:{host:["PostgreSQL by Zabbix agent 2"]},output:["templateid"]},id:1}' | api | jq -r '.result[0].templateid // empty')
if [ -z "$TID" ]; then
  echo "точное имя не найдено, кандидаты:"
  jq -n '{jsonrpc:"2.0",method:"template.get",params:{search:{name:"PostgreSQL"},output:["templateid","name"]},id:1}' | api | jq -r '.result[]|"\(.templateid) \(.name)"'
  exit 1
fi
echo "templateid=$TID"

echo "--- макросы шаблона (проверка имён, не угадываем) ---"
jq -n --arg t "$TID" '{jsonrpc:"2.0",method:"usermacro.get",params:{hostids:[$t],output:["macro","value"]},id:1}' | api | jq -r '.result[]|"\(.macro) = \(.value)"'

# привязка шаблона к slave01 (сохраняем уже привязанный Linux-шаблон)
CUR=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"host.get",params:{hostids:[$h],selectParentTemplates:["templateid"]},id:1}' | api | jq -c '[.result[0].parentTemplates[].templateid]')
NEW=$(echo "$CUR" | jq -c --arg t "$TID" '. + [$t] | unique | map({templateid:.})')
jq -n --arg h "$HID" --argjson t "$NEW" '{jsonrpc:"2.0",method:"host.update",params:{hostid:$h,templates:$t},id:1}' | api | jq -c '.result // .error'

# значения макросов на уровне хоста — только для тех, что реально есть в шаблоне
PGPASS=$(python3 -c "import yaml;print(yaml.safe_load(open('/root/.zabbix-db-values.yaml'))['postgresAccess']['password'])")
setmacro(){
  local m="$1" v="$2"
  local ex=$(jq -n --arg t "$TID" --arg m "$m" '{jsonrpc:"2.0",method:"usermacro.get",params:{hostids:[$t],filter:{macro:[$m]},output:["macroid"]},id:1}' | api | jq -r '.result|length')
  [ "$ex" = "0" ] && { echo "skip (нет в шаблоне): $m"; return; }
  local hid=$(jq -n --arg h "$HID" --arg m "$m" '{jsonrpc:"2.0",method:"usermacro.get",params:{hostids:[$h],filter:{macro:[$m]},output:["hostmacroid"]},id:1}' | api | jq -r '.result[0].hostmacroid // empty')
  if [ -n "$hid" ]; then
    jq -n --arg i "$hid" --arg v "$v" '{jsonrpc:"2.0",method:"usermacro.update",params:{hostmacroid:$i,value:$v},id:1}' | api | jq -c '.result // .error'
  else
    jq -n --arg h "$HID" --arg m "$m" --arg v "$v" '{jsonrpc:"2.0",method:"usermacro.create",params:{hostid:$h,macro:$m,value:$v},id:1}' | api | jq -c '.result // .error'
  fi
}
setmacro '{$PG.CONNSTRING.AGENT2}'      'tcp://zabbix-postgresql.monitoring.svc:5432'
setmacro '{$PG.USER}'     'zabbix'
setmacro '{$PG.PASSWORD}' "$PGPASS"
setmacro '{$PG.DATABASE}' 'zabbix'
