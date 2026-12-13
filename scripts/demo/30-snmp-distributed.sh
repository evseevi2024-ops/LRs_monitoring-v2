#!/bin/bash
# ЛР6 1.b + ЛР7 1.a/1.b: распределённый сбор и SNMPv3 authPriv.
source "$(dirname "$0")/lib.sh"; zbx
say "Распределённый мониторинг: slave03 через прокси"
P=$(proxy_id proxy-slave03)
run "jq -n --arg p '$P' '{jsonrpc:\"2.0\",method:\"proxy.get\",params:{proxyids:[\$p],output:[\"name\",\"operating_mode\",\"lastaccess\",\"version\"]},id:1}' | api | jq -r '.result[]|\"\(.name) mode=\(.operating_mode) lastaccess=\(.lastaccess|tonumber|strftime(\"%H:%M:%S\")) version=\(.version)\"'"
H=$(host_id slave03)
run "jq -n --arg h '$H' '{jsonrpc:\"2.0\",method:\"host.get\",params:{hostids:[\$h],output:[\"host\",\"monitored_by\",\"proxyid\"]},id:1}' | api | jq -r '.result[]|\"\(.host): monitored_by=\(.monitored_by) proxyid=\(.proxyid)\"'"
say "SNMPv3 authPriv: SHA-256 + AES"
run "ssh master 'grep -E \"rouser|agentaddress\" /etc/snmp/snmpd.conf'"
note "ни одной rocommunity — v1/v2c закрыты"
say "Ослабленные режимы отвергаются"
run "$REPO/scripts/verify/t50-snmp-authpriv.sh"
say "Собираемые OID и трафик"
HM=$(host_id master)
run "jq -n --arg h '$HM' '{jsonrpc:\"2.0\",method:\"item.get\",params:{hostids:[\$h],search:{key_:\"snmp.\"},output:[\"key_\",\"lastvalue\",\"units\"],limit:12},id:1}' | api | jq -r '.result[]|\"\(.key_) = \(.lastvalue[0:18]) \(.units)\"'"
say "Графики пропускной способности — в UI"
note "Monitoring -> Hosts -> master -> Graphs -> Traffic: enp0s9"
note "Дашборд: Network overview (LR8/LR9)"
