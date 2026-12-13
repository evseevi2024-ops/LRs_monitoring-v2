#!/bin/bash
# ЛР8: графики in/out по каждому интерфейсу + триггер аномального трафика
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

iid(){ jq -n --arg h "$1" --arg k "$2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result[0].itemid // empty'; }

for pair in master:$H_MASTER slave01:$H_SLAVE01 slave02:$H_SLAVE02 slave03:$H_SLAVE03; do
  N=${pair%%:*}; H=${pair##*:}
  for IF in $(jq -n --arg h "$H" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],search:{key_:"snmp.ifOperStatus"},output:["key_"]},id:1}' \
              | api | jq -r '.result[].key_' | sed 's/.*\[\(.*\)\]/\1/'); do
    IN=$(iid "$H" "snmp.ifInOctets[$IF]"); OUT=$(iid "$H" "snmp.ifOutOctets[$IF]")
    [ -z "$IN" ] || [ -z "$OUT" ] && continue
    GN="Traffic: $IF"
    EX=$(jq -n --arg h "$H" --arg n "$GN" '{jsonrpc:"2.0",method:"graph.get",params:{hostids:[$h],filter:{name:[$n]},output:["graphid"]},id:1}' | api | jq -r '.result|length')
    if [ "$EX" != "0" ]; then echo "graph exists: $N $IF"; continue; fi
    jq -n --arg n "$GN" --arg i "$IN" --arg o "$OUT" \
      '{jsonrpc:"2.0",method:"graph.create",params:{name:$n,width:900,height:200,graphtype:0,
        ymin_type:1,yaxismin:0,ymax_type:0,show_legend:1,show_triggers:1,
        gitems:[{itemid:$i,color:"00AA00",drawtype:5,calc_fnc:2,sortorder:0},
                {itemid:$o,color:"0000AA",drawtype:2,calc_fnc:2,sortorder:1}]},id:1}' \
      | api | jq -c --arg n "$N $IF" '{graph:$n,r:(.result // .error)}'
  done
done

# аномалия трафика на нодовой сети master (базлайн ~20-40 кбит/с, порог 1 Мбит/с)
D="LR8: anomalous traffic on master enp0s9 (>1 Mbps, 2m avg)"
E=$(jq -n --arg d "$D" '{jsonrpc:"2.0",method:"trigger.get",params:{filter:{description:[$d]},output:["triggerid"]},id:1}' | api | jq -r '.result|length')
if [ "$E" = "0" ]; then
  jq -n --arg d "$D" --arg e "avg(/master/snmp.ifInOctets[enp0s9],2m)>1000000 or avg(/master/snmp.ifOutOctets[enp0s9],2m)>1000000" \
    '{jsonrpc:"2.0",method:"trigger.create",params:{description:$d,expression:$e,priority:3},id:1}' | api | jq -c '.result // .error'
else echo "trigger exists"; fi
