#!/bin/bash
# Резолв идентификаторов Zabbix по именам вместо зашитых ID из БД.
# Подключать: source "$(dirname "$0")/lib/zbx.sh"
ZBX="${ZBX:-http://192.168.10.2:30080/api_jsonrpc.php}"

zbx_login() {
  TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
    | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)
  if [ -z "$TOKEN" ] || [ "$TOKEN" = null ]; then echo "Zabbix login failed" >&2; return 1; fi
  return 0
}
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }

hostgroup_id(){ jq -n --arg n "$1" '{jsonrpc:"2.0",method:"hostgroup.get",params:{filter:{name:[$n]},output:["groupid"]},id:1}' | api | jq -r '.result[0].groupid // empty'; }
host_id()     { jq -n --arg n "$1" '{jsonrpc:"2.0",method:"host.get",params:{filter:{host:[$n]},output:["hostid"]},id:1}' | api | jq -r '.result[0].hostid // empty'; }
template_id() { jq -n --arg n "$1" '{jsonrpc:"2.0",method:"template.get",params:{filter:{host:[$n]},output:["templateid"]},id:1}' | api | jq -r '.result[0].templateid // empty'; }
proxy_id()    { jq -n --arg n "$1" '{jsonrpc:"2.0",method:"proxy.get",params:{filter:{name:[$n]},output:["proxyid"]},id:1}' | api | jq -r '.result[0].proxyid // empty'; }
item_id()     { jq -n --arg h "$1" --arg k "$2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result[0].itemid // empty'; }
trigger_id()  { jq -n --arg d "$1" '{jsonrpc:"2.0",method:"trigger.get",params:{filter:{description:[$d]},output:["triggerid"]},id:1}' | api | jq -r '.result[0].triggerid // empty'; }
iface_id()    { jq -n --arg h "$1" --argjson t "$2" '{jsonrpc:"2.0",method:"hostinterface.get",params:{hostids:[$h],output:["interfaceid","type"]},id:1}' | api | jq -r --argjson t "$2" '[.result[]|select(.type==($t|tostring))][0].interfaceid // empty'; }
cache_reload(){ kubectl -n monitoring exec deploy/zabbix-zabbix-server -- zabbix_server -R config_cache_reload >/dev/null; }
