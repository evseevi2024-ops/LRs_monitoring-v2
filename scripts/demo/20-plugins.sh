#!/bin/bash
# ЛР4: HTTP-проверки, кастомный плагин в контейнере, изоляция containerd.
source "$(dirname "$0")/lib.sh"; zbx
say "HTTP agent: код ответа nginx"
H=$(host_id slave02)
run "jq -n --arg h '$H' '{jsonrpc:\"2.0\",method:\"item.get\",params:{hostids:[\$h],filter:{key_:[\"nginx.health.code\"]},output:[\"name\",\"lastvalue\",\"units\"]},id:1}' | api | jq -r '.result[]|\"\(.name) = \(.lastvalue)\"'"
say "Кастомный Python-плагин в Kubernetes CronJob"
run "kubectl -n monitoring get cronjob lab4-probe"
J="demo-probe-$(date +%s)"
kubectl -n monitoring create job --from=cronjob/lab4-probe "$J" >/dev/null
kubectl -n monitoring wait --for=condition=complete "job/$J" --timeout=150s >/dev/null
run "kubectl -n monitoring logs job/$J"
kubectl -n monitoring delete job "$J" >/dev/null
say "ЛР4 1.d (звёздочка): тот же плагин через containerd вне Kubernetes"
run "ssh slave02 'ctr namespaces ls'"
note "namespace lab изолирован от k8s.io"
run "ssh slave02 'echo lab: \$(ctr -n lab images ls -q | wc -l) образов, k8s.io: \$(ctr -n k8s.io images ls -q | wc -l)'"
run "ssh slave02 'ctr -n lab run --rm --net-host --mount type=bind,src=/opt/lab4,dst=/app,options=rbind:ro --mount type=bind,src=/var/log,dst=/logs,options=rbind:ro --env TARGET_URL=http://192.10.1.11:30088/health --env ZBX_SERVER=192.10.1.1 --env ZBX_PORT=30051 --env LOG_DIR=/logs --env WEB_HOST=slave02 --env LOG_HOST=slave02 --env LOG_KEY=custom.nodelogs.bytes docker.io/library/python:3.12-alpine demo-ctr python /app/lab4_probe.py'"
