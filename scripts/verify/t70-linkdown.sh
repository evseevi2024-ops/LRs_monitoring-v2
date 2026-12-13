#!/bin/bash
# SLOW
# ЛР7 1.c / ЛР9 1.c: сбой сети на выделенном линке, гарантированный откат.
source "$(dirname "$0")/lib.sh"; need jq; zbx
D="LR7: link down labdummy0 on slave02 (SNMP)"
nonempty "триггер существует" "$(trigger_id "$D")"
trap 'ssh slave02 "ip link set labdummy0 up" >/dev/null 2>&1' EXIT
ssh slave02 'ip -br link show labdummy0' >/dev/null 2>&1 || skip "labdummy0 отсутствует"
if [ "$(trig_value "$D")" = 1 ]; then wait_trig "$D" 0 200 || skip "исходное состояние не OK"; fi
echo "  ..   гасим labdummy0"
ssh slave02 'ip link set labdummy0 down'
if wait_trig "$D" 1 200; then pass "link-down зафиксирован"; else bad "триггер не сработал"; fi
echo "  ..   поднимаем labdummy0"
ssh slave02 'ip link set labdummy0 up'
if wait_trig "$D" 0 200; then pass "линк восстановлен, алерт погашен"; else bad "алерт не погас"; fi
finish
