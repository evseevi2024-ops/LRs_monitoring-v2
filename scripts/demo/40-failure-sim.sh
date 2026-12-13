#!/bin/bash
# ЛР11 1.a: живая симуляция сбоев с показом алертов и восстановлением.
source "$(dirname "$0")/lib.sh"; zbx
COR="LR9: HTTP 500 correlates with traffic peak on master (5m window)"
LNK="LR7: link down labdummy0 on slave02 (SNMP)"
TRF="LR8: anomalous traffic on master enp0s9 (>1 Mbps, 2m avg)"
trap 'ssh slave02 "ip link set labdummy0 up" >/dev/null 2>&1' EXIT
say "Исходное состояние: активных проблем нет"
run "problems"
say "Сценарий 1: ошибки веб-сервера + пик трафика"
note "10 запросов к /error и 60 с нагрузки через нодовую сеть"
for i in $(seq 1 10); do curl -sS -o /dev/null http://192.168.10.2:30088/error; done
timeout 60 bash -c 'while :; do ssh slave02 "dd if=/dev/zero bs=1M count=200 status=none" >/dev/null; done' || true
note "ожидаем срабатывание корреляции и аномалии трафика..."
wait_trig "$COR" 1 240 && note "КОРРЕЛЯЦИЯ СРАБОТАЛА" || note "корреляция не сработала"
run "problems"
say "Сценарий 2: сбой сети на выделенном линке"
note "гасим labdummy0 — реальные интерфейсы не затрагиваются"
ssh slave02 'ip link set labdummy0 down'
wait_trig "$LNK" 1 200 && note "LINK-DOWN ЗАФИКСИРОВАН" || note "link-down не сработал"
run "problems"
say "Восстановление"
ssh slave02 'ip link set labdummy0 up'
note "ждём погашения алертов..."
wait_trig "$LNK" 0 200 && note "линк восстановлен"
wait_trig "$TRF" 0 300 && note "трафик в норме"
wait_trig "$COR" 0 330 && note "корреляция погашена"
run "problems"
say "Итог: алерты сработали и погасли, стенд в исходном состоянии"
note "Дашборд с временной шкалой: Correlation: logs vs SNMP (LR9)"
