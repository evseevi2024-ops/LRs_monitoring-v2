#!/bin/bash
# ЛР4 1.d (звёздочка): изоляция namespace и запуск плагина вне k8s.
source "$(dirname "$0")/lib.sh"
grep_ok "namespace lab" 'lab' ssh slave02 'ctr namespaces ls -q'
grep_ok "образ в lab" 'python' ssh slave02 'ctr -n lab images ls -q'
L=$(ssh slave02 'ctr -n lab images ls -q | wc -l'); K=$(ssh slave02 'ctr -n k8s.io images ls -q | wc -l')
if [ "$L" -lt "$K" ]; then pass "изоляция lab=$L k8s.io=$K"; else bad "изоляция не подтверждена lab=$L k8s.io=$K"; fi
grep_ok "код плагина" 'lab4_probe.py' ssh slave02 'ls /opt/lab4/'
grep_ok "ctr run доставил метрики" 'processed: 3; failed: 0' ssh slave02 'ctr -n lab run --rm --net-host --mount type=bind,src=/opt/lab4,dst=/app,options=rbind:ro --mount type=bind,src=/var/log,dst=/logs,options=rbind:ro --env TARGET_URL=http://192.10.1.11:30088/health --env ZBX_SERVER=192.10.1.1 --env ZBX_PORT=30051 --env LOG_DIR=/logs --env WEB_HOST=slave02 --env LOG_HOST=slave02 --env LOG_KEY=custom.nodelogs.bytes docker.io/library/python:3.12-alpine verify-ctr python /app/lab4_probe.py'
finish
