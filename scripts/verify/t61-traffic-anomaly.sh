#!/bin/bash
# SLOW
# ЛР8 1.c: нагрузка вызывает алерт, после снятия — восстановление.
source "$(dirname "$0")/lib.sh"; need jq; zbx
D="LR8: anomalous traffic on master enp0s9 (>1 Mbps, 2m avg)"
nonempty "триггер существует" "$(trigger_id "$D")"
if [ "$(trig_value "$D")" = 1 ]; then
  echo "  ..   алерт уже активен, ждём восстановления перед началом"
  wait_trig "$D" 0 300 || skip "исходное состояние не OK"
fi
echo "  ..   нагрузка 60 с через нодовую сеть"
timeout 60 bash -c 'while :; do ssh slave02 "dd if=/dev/zero bs=1M count=200 status=none" >/dev/null; done' || true
if wait_trig "$D" 1 200; then pass "алерт сработал на пике"; else bad "алерт не сработал"; fi
if wait_trig "$D" 0 300; then pass "алерт восстановился"; else bad "алерт не восстановился за 300 с"; fi
finish
