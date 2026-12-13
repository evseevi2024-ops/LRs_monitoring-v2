#!/bin/bash
# ЛР6 1.b: прокси на связи, slave03 через него.
source "$(dirname "$0")/lib.sh"; need jq; zbx
P=$(proxy_id proxy-slave03); nonempty "прокси зарегистрирован" "$P"; [ -z "$P" ] && finish
R=$(jq -n --arg p "$P" '{jsonrpc:"2.0",method:"proxy.get",params:{proxyids:[$p],output:["lastaccess","version"]},id:1}' | api)
fresh "прокси на связи" "$(echo "$R" | jq -r '.result[0].lastaccess')" 300
nonempty "версия известна" "$(echo "$R" | jq -r '.result[0].version | select(. != "0")')"
H=$(host_id slave03)
eq "monitored_by" 1 "$(jq -n --arg h "$H" '{jsonrpc:"2.0",method:"host.get",params:{hostids:[$h],output:["monitored_by"]},id:1}' | api | jq -r '.result[0].monitored_by')"
C=$(jq -n --arg h "$H" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:["snmp.sysName"]},output:["lastclock"]},id:1}' | api | jq -r '.result[0].lastclock // 0')
fresh "SNMP через прокси" "$C" 300
finish
