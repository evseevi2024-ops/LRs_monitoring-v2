#!/bin/bash
# ЛР4 1.a: HTTP agent и simple check.
source "$(dirname "$0")/lib.sh"; need jq; zbx
H=$(host_id slave02); nonempty "slave02 зарегистрирован" "$H"
v(){ jq -n --arg h "$H" --arg k "$1" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["lastvalue","lastclock"]},id:1}' | api | jq -r ".result[0].$2 // empty"; }
eq "nginx.health.code" 200 "$(v nginx.health.code lastvalue)"
eq "simple check порта" 1 "$(v 'net.tcp.service[http,192.10.1.11,30088]' lastvalue)"
fresh "код свежий" "$(v nginx.health.code lastclock)" 180
for p in / /health; do grep_ok "nginx $p -> 200" 200 curl -sS -o /dev/null -w '%{http_code}' "http://192.168.10.2:30088$p"; done
grep_ok "nginx /error -> 500" 500 curl -sS -o /dev/null -w '%{http_code}' http://192.168.10.2:30088/error
finish
