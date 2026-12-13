#!/bin/bash
# SLOW
# ЛР8 1.c: нагрузка вызывает алерт, после снятия — восстановление.
source "$(dirname "$0")/lib.sh"; need jq; zbx
D="LR8: anomalous traffic on master enp0s9 (>1 Mbps, 2m avg)"
nonempty "триггер существует" "$(trigger_id "$D")"
HM=$(host_id master); IID=$(item_id "$HM" 'snmp.ifInOctets[enp0s9]')
hist(){ local n=$(date +%s)
  jq -n --arg i "$IID" --argjson f "$((n-420))" --argjson t "$n" \
    '{jsonrpc:"2.0",method:"history.get",params:{itemids:[$i],history:0,time_from:$f,time_till:$t,output:"extend",sortfield:"clock",sortorder:"DESC",limit:7},id:1}' \
  | api | jq -r '.result[]|"       \(.clock|tonumber|strftime("%H:%M:%S"))  \((.value|tonumber)/1000000*100|round/100) Mbps"'; }
if [ "$(trig_value "$D")" = 1 ]; then
  echo "  ..   алерт активен, ждём восстановления"
  wait_trig "$D" 0 330 || skip "исходное состояние не OK"
fi
echo "  ..   нагрузка 120 с ~200 Мбит/с (без насыщения линка и переполнения Counter32)"
timeout 120 bash -c 'while :; do ssh slave02 "dd if=/dev/zero bs=1M count=50 status=none" >/dev/null; sleep 1; done' || true
echo "  ..   история ifInOctets сразу после нагрузки:"; hist
if wait_trig "$D" 1 240; then pass "алерт сработал на пике"
else bad "алерт не сработал"; echo "  ..   история после ожидания:"; hist; fi
if wait_trig "$D" 0 330; then pass "алерт восстановился"; else bad "не восстановился за 330 с"; fi
finish
