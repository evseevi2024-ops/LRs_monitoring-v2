#!/bin/bash
# ЛР1/6: четыре ноды Ready.
source "$(dirname "$0")/lib.sh"; need kubectl
eq "число нод" 4 "$(kubectl get nodes --no-headers | wc -l)"
for n in master slave01 slave02 slave03; do
  eq "$n Ready" True "$(kubectl get node "$n" -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}')"
done
finish
