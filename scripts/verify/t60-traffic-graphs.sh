#!/bin/bash
# ЛР8 1.a/1.b: счётчики трафика, графики по интерфейсам, дашборд.
source "$(dirname "$0")/lib.sh"; need jq; zbx
for n in master slave01 slave02 slave03; do
  H=$(host_id "$n"); [ -z "$H" ] && { bad "$n не зарегистрирован"; continue; }
  G=$(jq -n --arg h "$H" '{jsonrpc:"2.0",method:"graph.get",params:{hostids:[$h],search:{name:"Traffic:"},output:["name"]},id:1}' | api | jq -r '.result|length')
  if [ "$G" -ge 3 ]; then pass "$n: графиков трафика $G"; else bad "$n: графиков $G < 3"; fi
done
D=$(jq -n '{jsonrpc:"2.0",method:"dashboard.get",params:{filter:{name:["Network overview (LR8/LR9)"]},output:["dashboardid"]},id:1}' | api | jq -r '.result|length')
eq "дашборд обзора сети" 1 "$D"
T=$(trigger_id "LR8: anomalous traffic on master enp0s9 (>1 Mbps, 2m avg)")
nonempty "триггер аномалии создан" "$T"
finish
