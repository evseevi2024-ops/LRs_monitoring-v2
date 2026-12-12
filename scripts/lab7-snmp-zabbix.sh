#!/bin/bash
# ЛР7 1.b: SNMP-интерфейсы и шаблон (идемпотентно)
set -uo pipefail
ZBX=http://192.168.10.2:30080/api_jsonrpc.php
api(){ curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -H "Authorization: Bearer $TOKEN" -d @-; }
TOKEN=$(jq -n '{jsonrpc:"2.0",method:"user.login",params:{username:"Admin",password:"zabbix"},id:1}' \
  | curl -sS -X POST "$ZBX" -H 'Content-Type: application/json' -d @- | jq -r .result)

# креды берём из зашифрованного vault, не из открытого файла
eval "$(ansible-vault view inventory/group_vars/all/vault.yml | python3 -c '
import sys,yaml,shlex
d=yaml.safe_load(sys.stdin)
for k in ("vault_snmpv3_auth_pass","vault_snmpv3_priv_pass"):
    print(f"{k.upper()}={shlex.quote(str(d[k]))}")')"
USER=$(python3 -c "import yaml;print(yaml.safe_load(open('inventory/group_vars/all/vars.yml'))['snmpv3_user'])")

TID=$(jq -n '{jsonrpc:"2.0",method:"template.get",params:{filter:{host:["Linux by SNMP"]},output:["templateid","name"]},id:1}' | api | jq -r '.result[0].templateid // empty')
if [ -z "$TID" ]; then
  echo "ТОЧНОЕ ИМЯ НЕ НАЙДЕНО. Кандидаты с Linux:"
  jq -n '{jsonrpc:"2.0",method:"template.get",params:{search:{name:"Linux"},output:["templateid","name"]},id:1}' | api | jq -r '.result[]|"\(.templateid) \(.name)"'
  exit 1
fi
echo "template Linux by SNMP = $TID"
echo "--- макросы шаблона ---"
jq -n --arg t "$TID" '{jsonrpc:"2.0",method:"usermacro.get",params:{hostids:[$t],output:["macro","value"]},id:1}' | api | jq -r '.result[]|"\(.macro) = \(.value)"'

for pair in 10680:192.10.1.1 10681:192.10.1.10 10682:192.10.1.11 10683:192.10.1.12; do
  HID=${pair%%:*}; IP=${pair##*:}
  EX=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"hostinterface.get",params:{hostids:[$h],output:["interfaceid","type"]},id:1}' \
       | api | jq -r '[.result[]|select(.type=="2")]|length')
  if [ "$EX" = "0" ]; then
    jq -n --arg h "$HID" --arg ip "$IP" --arg u "$USER" --arg a "$VAULT_SNMPV3_AUTH_PASS" --arg p "$VAULT_SNMPV3_PRIV_PASS" \
      '{jsonrpc:"2.0",method:"hostinterface.create",params:{hostid:$h,type:2,main:1,useip:1,ip:$ip,dns:"",port:"161",
        details:{version:3,bulk:1,securityname:$u,securitylevel:2,authprotocol:3,authpassphrase:$a,privprotocol:1,privpassphrase:$p}},id:1}' \
      | api | jq -c --arg ip "$IP" '.result // .error'
  else echo "SNMP interface exists on $HID"; fi

  CUR=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"host.get",params:{hostids:[$h],selectParentTemplates:["templateid"]},id:1}' | api | jq -c '[.result[0].parentTemplates[].templateid]')
  NEW=$(echo "$CUR" | jq -c --arg t "$TID" '. + [$t] | unique | map({templateid:.})')
  jq -n --arg h "$HID" --argjson t "$NEW" '{jsonrpc:"2.0",method:"host.update",params:{hostid:$h,templates:$t},id:1}' | api | jq -c '.result // .error'
done
