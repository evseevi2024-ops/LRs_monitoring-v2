#!/bin/bash
# SLOW
# ЛР9 1.a/1.d: ошибки 500 и пик трафика в одном 5-минутном окне.
source "$(dirname "$0")/lib.sh"; need jq; zbx
D="LR9: HTTP 500 correlates with traffic peak on master (5m window)"
nonempty "триггер корреляции существует" "$(trigger_id "$D")"
H=$(host_id master)
K='logrt[/hostfs/root/var/log/central/slave02/nginx.*\.log," 500 ",,,skip]'
nonempty "log-item 500-х существует" "$(item_id "$H" "$K")"
if [ "$(trig_value "$D")" = 1 ]; then wait_trig "$D" 0 330 || skip "исходное состояние не OK"; fi
echo "  ..   10 ошибок 500 + нагрузка 60 с"
for i in $(seq 1 10); do curl -sS -o /dev/null http://192.168.10.2:30088/error; done
timeout 60 bash -c 'while :; do ssh slave02 "dd if=/dev/zero bs=1M count=200 status=none" >/dev/null; done' || true
if wait_trig "$D" 1 240; then pass "корреляция сработала"; else bad "корреляция не сработала"; fi
C=$(item_id "$H" 'nginx.err500.count5m')
V=$(jq -n --arg i "$C" '{jsonrpc:"2.0",method:"item.get",params:{itemids:[$i],output:["lastvalue"]},id:1}' | api | jq -r '.result[0].lastvalue // 0')
if [ "${V:-0}" -ge 1 ]; then pass "счётчик 500-х = $V"; else bad "счётчик 500-х = $V"; fi
finish
