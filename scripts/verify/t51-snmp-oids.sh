#!/bin/bash
# ЛР7 1.b: семь OID собираются.
source "$(dirname "$0")/lib.sh"; need jq; zbx
K='snmp.sysUpTime snmp.sysName snmp.hrSystemUptime snmp.ifOperStatus[enp0s3] snmp.ifSpeed[enp0s3] snmp.ifInOctets[enp0s3] snmp.ifOutOctets[enp0s3]'
for n in master slave01 slave02 slave03; do
  H=$(host_id "$n"); [ -z "$H" ] && { bad "$n не зарегистрирован"; continue; }
  for k in $K; do
    R=$(jq -n --arg h "$H" --arg k "$k" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["lastclock","state"]},id:1}' | api)
    eq "$n $k state" 0 "$(echo "$R" | jq -r '.result[0].state // "нет"')"
    fresh "$n $k" "$(echo "$R" | jq -r '.result[0].lastclock // 0')" 300
  done
done
finish
