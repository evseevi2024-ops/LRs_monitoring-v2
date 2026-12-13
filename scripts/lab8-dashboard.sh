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
iid(){ jq -n --arg h "$1" --arg k "$2" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result[0].itemid // empty'; }

D="Network overview (LR8/LR9)"
EX=$(jq -n --arg n "$D" '{jsonrpc:"2.0",method:"dashboard.get",params:{filter:{name:[$n]},output:["dashboardid"]},id:1}' | api | jq -r '.result|length')
[ "$EX" != "0" ] && { echo "dashboard exists"; exit 0; }

MI=$(iid $H_MASTER 'snmp.ifInOctets[enp0s9]');  MO=$(iid $H_MASTER 'snmp.ifOutOctets[enp0s9]')
FI=$(iid $H_MASTER 'snmp.ifInOctets[flannel.1]'); FO=$(iid $H_MASTER 'snmp.ifOutOctets[flannel.1]')
S1=$(iid $H_SLAVE01 'snmp.ifInOctets[enp0s3]'); S2=$(iid $H_SLAVE02 'snmp.ifInOctets[enp0s3]'); S3=$(iid $H_SLAVE03 'snmp.ifInOctets[enp0s3]')

jq -n --arg n "$D" --arg mi "$MI" --arg mo "$MO" --arg fi "$FI" --arg fo "$FO" \
      --arg s1 "$S1" --arg s2 "$S2" --arg s3 "$S3" '
def g(ref;x;y;items):
  {type:"svggraph",name:"",x:x,y:y,width:36,height:5,view_mode:0,
   fields:([{type:0,name:"ds.0.dataset_type",value:0},
            {type:0,name:"legend_statistic",value:1},
            {type:0,name:"show_problems",value:1},
            {type:1,name:"reference",value:ref}]
           + [items|to_entries[]|[{type:4,name:"ds.0.itemids.\(.key)",value:.value.id},
                                  {type:1,name:"ds.0.color.\(.key)",value:.value.c}]]|flatten)};
{jsonrpc:"2.0",method:"dashboard.create",id:1,params:{
  name:$n,private:0,display_period:30,auto_start:1,
  pages:[{name:"Traffic",widgets:[
    g("AAAAA";0;0;[{id:$mi,c:"00AA00"},{id:$mo,c:"0000AA"}]),
    g("BBBBB";36;0;[{id:$fi,c:"FF8800"},{id:$fo,c:"AA00AA"}]),
    g("CCCCC";0;5;[{id:$s1,c:"00AA00"},{id:$s2,c:"0088FF"},{id:$s3,c:"FF465C"}]),
    {type:"problems",name:"Problems",x:36,y:5,width:36,height:5,view_mode:0,
     fields:[{type:1,name:"reference",value:"DDDDD"}]}
  ]}]}}' | api | jq -c '.result // .error'
