#!/bin/bash
# ЛР2 1.b/1.c: хосты зарегистрированы, агентный шаблон привязан.
source "$(dirname "$0")/lib.sh"; need jq; zbx
T=$(template_id "Linux by Zabbix agent active"); nonempty "шаблон найден" "$T"
for n in master slave01 slave02 slave03; do
  H=$(host_id "$n"); nonempty "$n зарегистрирован" "$H"; [ -z "$H" ] && continue
  R=$(jq -n --arg h "$H" '{jsonrpc:"2.0",method:"host.get",params:{hostids:[$h],selectParentTemplates:["templateid"]},id:1}' \
      | api | jq -r --arg t "$T" '[.result[0].parentTemplates[].templateid]|index($t) // "нет"')
  if [ "$R" != "нет" ]; then pass "$n: шаблон привязан"; else bad "$n: шаблон не привязан"; fi
done
finish
