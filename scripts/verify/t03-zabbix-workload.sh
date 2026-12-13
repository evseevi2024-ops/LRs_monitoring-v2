#!/bin/bash
# ЛР2 1.a/1.b: компоненты работоспособны.
source "$(dirname "$0")/lib.sh"; need kubectl
for d in zabbix-zabbix-server zabbix-zabbix-web nginx-demo; do
  eq "$d available" 1 "$(kubectl -n monitoring get deploy "$d" -o jsonpath='{.status.availableReplicas}')"
done
eq "postgresql ready" 1 "$(kubectl -n monitoring get sts zabbix-postgresql -o jsonpath='{.status.readyReplicas}')"
eq "агентов ready" 4 "$(kubectl -n monitoring get ds zabbix-zabbix-agent -o jsonpath='{.status.numberReady}')"
eq "proxy ready" 1 "$(kubectl -n monitoring get sts zabbix-zabbix-proxy -o jsonpath='{.status.readyReplicas}')"
finish
