#!/bin/bash
set -uo pipefail
ZBX=http://192.168.10.2:30080/api_jsonrpc.php
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)
mk(){ # host key name valuetype units
  local n=$(jq -n --arg h "$1" --arg k "$2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result|length')
  [ "$n" != "0" ] && { echo "exists: $2"; return; }
  jq -n --arg h "$1" --arg k "$2" --arg n "$3" --argjson v "$4" --arg u "$5" \
    '{jsonrpc:"2.0",method:"item.create",params:{hostid:$h,key_:$k,name:$n,type:2,value_type:$v,units:$u,history:"7d"},id:1}' | api | jq -c '.result // .error'
}
mk 10682 custom.nginx.code        "Plugin: nginx HTTP code"      3 ""
mk 10682 custom.nginx.time        "Plugin: nginx response time"   0 "ms"
mk 10680 custom.centrallogs.bytes "Plugin: central logs size"     3 "B"
mk 10682 custom.nodelogs.bytes "Plugin: node logs size" 3 "B"
