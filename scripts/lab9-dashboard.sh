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
iid(){ jq -n --arg k "$1" '{jsonrpc:"2.0",method:"item.get",params:{hostids:["'"$H_MASTER"'"],filter:{key_:[$k]},output:["itemid"]},id:1}' | api | jq -r '.result[0].itemid // empty'; }

D="Correlation: logs vs SNMP (LR9)"
EX=$(jq -n --arg n "$D" '{jsonrpc:"2.0",method:"dashboard.get",params:{filter:{name:[$n]},output:["dashboardid"]},id:1}' | api | jq -r '.result|length')
[ "$EX" != "0" ] && { echo "dashboard exists"; exit 0; }

TI=$(iid 'snmp.ifInOctets[enp0s9]'); TO=$(iid 'snmp.ifOutOctets[enp0s9]'); EC=$(iid 'nginx.err500.count5m')
echo "traffic_in=$TI traffic_out=$TO err_count=$EC"

jq -n --arg n "$D" --arg ti "$TI" --arg to "$TO" --arg ec "$EC" '
{jsonrpc:"2.0",method:"dashboard.create",id:1,params:{
 name:$n,private:0,display_period:30,auto_start:1,
 pages:[{name:"Correlation",widgets:[
  {type:"svggraph",name:"Traffic vs HTTP 500 (5m window)",x:0,y:0,width:72,height:6,view_mode:0,
   fields:[
    {type:0,name:"ds.0.dataset_type",value:0},
    {type:4,name:"ds.0.itemids.0",value:$ti},{type:1,name:"ds.0.color.0",value:"00AA00"},
    {type:4,name:"ds.0.itemids.1",value:$to},{type:1,name:"ds.0.color.1",value:"0000AA"},
    {type:1,name:"ds.0.data_set_label",value:"Traffic enp0s9 (bps)"},
    {type:0,name:"ds.1.dataset_type",value:0},
    {type:4,name:"ds.1.itemids.0",value:$ec},{type:1,name:"ds.1.color.0",value:"FF0000"},
    {type:0,name:"ds.1.type",value:3},
    {type:0,name:"ds.1.axisy",value:1},
    {type:1,name:"ds.1.data_set_label",value:"HTTP 500 count (5m)"},
    {type:0,name:"righty",value:1},
    {type:0,name:"legend_statistic",value:1},
    {type:0,name:"show_problems",value:1},
    {type:1,name:"reference",value:"CORR1"}]},
  {type:"problems",name:"Problem timeline",x:0,y:6,width:72,height:5,view_mode:0,
   fields:[{type:1,name:"reference",value:"CORR2"}]}
 ]}]}}' | api | jq -c '.result // .error'
