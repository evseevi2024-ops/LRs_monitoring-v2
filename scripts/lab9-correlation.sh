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
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)


LOGKEY='logrt[/hostfs/root/var/log/central/slave02/nginx.*\.log," 500 ",,,skip]'
if [ -z "$(item_id "$H_MASTER" "$LOGKEY")" ]; then
  jq -n --arg h "$H_MASTER" --arg k "$LOGKEY" \
    '{jsonrpc:"2.0",method:"item.create",params:{hostid:$h,name:"nginx HTTP 500 (central syslog)",key_:$k,type:7,value_type:2,delay:"10s",history:"7d"},id:1}' \
    | api | jq -c '.result // .error'
else echo "nginx 500 item exists"; fi
TRAFFIC='snmp.ifInOctets[enp0s9]'

mktrig(){ # desc expr
  local ex=$(jq -n --arg d "$1" '{jsonrpc:"2.0",method:"trigger.get",params:{filter:{description:[$d]},output:["triggerid"]},id:1}' | api | jq -r '.result|length')
  [ "$ex" != "0" ] && { echo "trigger exists: $1"; return 0; }
  jq -n --arg d "$1" --arg e "$2" '{jsonrpc:"2.0",method:"trigger.create",params:{description:$d,expression:$e,priority:4},id:1}' | api | jq -c '.result // .error'
}

D="LR9: HTTP 500 correlates with traffic peak on master (5m window)"
E="count(/master/${LOGKEY},5m)>0 and avg(/master/${TRAFFIC},5m)>1000000"
R=$(mktrig "$D" "$E"); echo "$R"

# если парсер не принял кавычки в ключе — вариант без кавычек: маркер = запросы к /error
if echo "$R" | grep -q '"error"'; then
  echo ">>> quoted key rejected, creating quote-free marker item"
  K2='logrt[/hostfs/root/var/log/central/slave02/nginx.*,/error,,,skip]'
  EX=$(jq -n --arg k "$K2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:["'"$H_MASTER"'"],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result|length')
  [ "$EX" = "0" ] && jq -n --arg k "$K2" '{jsonrpc:"2.0",method:"item.create",params:{hostid:"'"$H_MASTER"'",name:"nginx error endpoint hits (central syslog)",key_:$k,type:7,value_type:2,delay:"10s",history:"7d"},id:1}' | api | jq -c '.result // .error'
  LOGKEY="$K2"
  mktrig "$D" "count(/master/${LOGKEY},5m)>0 and avg(/master/${TRAFFIC},5m)>1000000"
fi

# производная метрика: число 500-х за 5 минут — чтобы наложить на график трафика
CK='nginx.err500.count5m'
EX=$(jq -n --arg k "$CK" '{jsonrpc:"2.0",method:"item.get",params:{hostids:["'"$H_MASTER"'"],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result|length')
if [ "$EX" = "0" ]; then
  jq -n --arg k "$CK" --arg f "count(/master/${LOGKEY},5m)" \
    '{jsonrpc:"2.0",method:"item.create",params:{hostid:"'"$H_MASTER"'",name:"HTTP 500 count (5m)",key_:$k,type:15,value_type:3,params:$f,delay:"30s",history:"7d"},id:1}' \
    | api | jq -c '.result // .error'
else echo "calculated item exists"; fi
echo "$LOGKEY" > /tmp/lab9-logkey
