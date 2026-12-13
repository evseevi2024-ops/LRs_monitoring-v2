#!/bin/bash
# ЛР7 1.b/1.c: явные SNMP-item'ы на существующих хостах (без конфликта шаблонов)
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

eval "$(ansible-vault view inventory/group_vars/all/vault.yml | python3 -c '
import sys,yaml,shlex
d=yaml.safe_load(sys.stdin)
for k in ("vault_snmpv3_auth_pass","vault_snmpv3_priv_pass"):
    print(f"{k.upper()}={shlex.quote(str(d[k]))}")')"
U=$(python3 -c "import yaml;print(yaml.safe_load(open('inventory/group_vars/all/vars.yml'))['snmpv3_user'])")
QA=$(printf '%q' "$VAULT_SNMPV3_AUTH_PASS"); QP=$(printf '%q' "$VAULT_SNMPV3_PRIV_PASS")

PP_RATE='[{"type":10,"params":"","error_handler":1},{"type":1,"params":"8","error_handler":0}]'
PP_TICKS='[{"type":1,"params":"0.01","error_handler":0}]'

mkitem(){ # key name oid vtype units preproc
  local k="$1" n="$2" o="$3" v="$4" u="$5" pp="${6:-[]}"
  local r=$(jq -n --arg h "$HID" --arg k "$k" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid","snmp_oid"]},id:1}' | api)
  local id=$(echo "$r" | jq -r '.result[0].itemid // empty')
  if [ -z "$id" ]; then
    jq -n --arg h "$HID" --arg i "$IFID" --arg k "$k" --arg n "$n" --arg o "$o" --argjson v "$v" --arg u "$u" --argjson pp "$pp" \
      '{jsonrpc:"2.0",method:"item.create",params:{hostid:$h,interfaceid:$i,key_:$k,name:$n,type:20,snmp_oid:$o,value_type:$v,units:$u,delay:"1m",history:"7d",preprocessing:$pp},id:1}' \
      | api | jq -c --arg k "$k" '{key:$k,r:(.result // .error)}'
  elif [ "$(echo "$r" | jq -r '.result[0].snmp_oid')" != "$o" ]; then
    jq -n --arg i "$id" --arg o "$o" '{jsonrpc:"2.0",method:"item.update",params:{itemid:$i,snmp_oid:$o},id:1}' | api | jq -c --arg k "$k" '{key:$k,oid_updated:(.result // .error)}'
  else echo "ok: $k"; fi
}

for pair in master:$H_MASTER:192.10.1.1 slave01:$H_SLAVE01:192.10.1.10 slave02:$H_SLAVE02:192.10.1.11 slave03:$H_SLAVE03:192.10.1.12; do
  NAME=${pair%%:*}; rest=${pair#*:}; HID=${rest%%:*}; IP=${rest##*:}
  IFID=$(jq -n --arg h "$HID" '{jsonrpc:"2.0",method:"hostinterface.get",params:{hostids:[$h],output:["interfaceid","type"]},id:1}' \
    | api | jq -r '[.result[]|select(.type=="2")][0].interfaceid')
  echo "=== $NAME (host=$HID snmp_iface=$IFID) ==="

  MAP=$(ssh master "U=$U A=$QA P=$QP bash -s $IP" <<'EOS'
snmpwalk -v3 -l authPriv -u "$U" -a SHA-256 -A "$A" -x AES -X "$P" -Oqn "$1" 1.3.6.1.2.1.2.2.1.2 \
 | awk -v p=".1.3.6.1.2.1.2.2.1.2." 'index($1,p)==1{n=$2; gsub(/"/,"",n); print n, substr($1,length(p)+1)}'
EOS
)
  echo "$MAP" | sed 's/^/  if: /'

  mkitem snmp.sysUpTime      "SNMP: system uptime"      .1.3.6.1.2.1.1.3.0     0 uptime "$PP_TICKS"
  mkitem snmp.sysName        "SNMP: system name"        .1.3.6.1.2.1.1.5.0     1 ""
  mkitem snmp.hrSystemUptime "SNMP: host uptime"        .1.3.6.1.2.1.25.1.1.0  0 uptime "$PP_TICKS"

  for IF in $(echo "$MAP" | awk '$1!="lo" && $1 !~ /^veth/ {print $1}'); do
    IDX=$(echo "$MAP" | awk -v n="$IF" '$1==n{print $2}')
    [ -z "$IDX" ] && { echo "  skip $IF (not present)"; continue; }
    mkitem "snmp.ifOperStatus[$IF]"  "SNMP: $IF operational status" ".1.3.6.1.2.1.2.2.1.8.$IDX"  3 ""
    mkitem "snmp.ifSpeed[$IF]"       "SNMP: $IF speed"              ".1.3.6.1.2.1.2.2.1.5.$IDX"  3 bps
    mkitem "snmp.ifInOctets[$IF]"    "SNMP: $IF inbound"            ".1.3.6.1.2.1.2.2.1.10.$IDX" 0 bps "$PP_RATE"
    mkitem "snmp.ifOutOctets[$IF]"   "SNMP: $IF outbound"           ".1.3.6.1.2.1.2.2.1.16.$IDX" 0 bps "$PP_RATE"

    D="LR7: link down $IF on $NAME (SNMP)"
    E=$(jq -n --arg d "$D" '{jsonrpc:"2.0",method:"trigger.get",params:{filter:{description:[$d]},output:["triggerid"]},id:1}' | api | jq -r '.result|length')
    if [ "$E" = "0" ]; then
      jq -n --arg d "$D" --arg e "last(/$NAME/snmp.ifOperStatus[$IF])<>1" \
        '{jsonrpc:"2.0",method:"trigger.create",params:{description:$d,expression:$e,priority:3},id:1}' | api | jq -c '.result // .error'
    else echo "  trigger exists: $IF"; fi
  done
done

exit 0
