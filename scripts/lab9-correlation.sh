#!/bin/bash
set -uo pipefail
ZBX=http://192.168.10.2:30080/api_jsonrpc.php
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

echo "--- значение log-item 51574 ---"
jq -n '{jsonrpc:"2.0",method:"item.get",params:{itemids:["51574"],output:["key_","lastvalue","lastclock","state","error"]},id:1}' \
 | api | jq -r '.result[]|"clock=\(.lastclock) state=\(.state) val=\(.lastvalue[0:70]) \(.error)"'

LOGKEY='logrt[/hostfs/root/var/log/central/slave02/nginx.*\.log," 500 ",,,skip]'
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
  EX=$(jq -n --arg k "$K2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:["10680"],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result|length')
  [ "$EX" = "0" ] && jq -n --arg k "$K2" '{jsonrpc:"2.0",method:"item.create",params:{hostid:"10680",name:"nginx error endpoint hits (central syslog)",key_:$k,type:7,value_type:2,delay:"10s",history:"7d"},id:1}' | api | jq -c '.result // .error'
  LOGKEY="$K2"
  mktrig "$D" "count(/master/${LOGKEY},5m)>0 and avg(/master/${TRAFFIC},5m)>1000000"
fi

# производная метрика: число 500-х за 5 минут — чтобы наложить на график трафика
CK='nginx.err500.count5m'
EX=$(jq -n --arg k "$CK" '{jsonrpc:"2.0",method:"item.get",params:{hostids:["10680"],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result|length')
if [ "$EX" = "0" ]; then
  jq -n --arg k "$CK" --arg f "count(/master/${LOGKEY},5m)" \
    '{jsonrpc:"2.0",method:"item.create",params:{hostid:"10680",name:"HTTP 500 count (5m)",key_:$k,type:15,value_type:3,params:$f,delay:"30s",history:"7d"},id:1}' \
    | api | jq -c '.result // .error'
else echo "calculated item exists"; fi
echo "$LOGKEY" > /tmp/lab9-logkey
