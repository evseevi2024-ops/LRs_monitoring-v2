#!/bin/bash
# ЛР7 1.a: SNMP-интерфейсы (SNMPv3 authPriv) на хостах Zabbix.
#
# Шаблон "Linux by SNMP" сознательно НЕ привязывается: его LLD-правило
# net.if.discovery конфликтует с "Linux by Zabbix agent active", а ключ LLD
# переименовать нельзя без разрыва цепочки прототипов. Мониторинг OID
# реализован явными item'ами — см. lab7-snmp-items.sh.
set -uo pipefail
source "$(dirname "$0")/lib/zbx.sh"
zbx_login

U=$(python3 -c "import yaml;print(yaml.safe_load(open('inventory/group_vars/all/vars.yml'))['snmpv3_user'])")
eval "$(ansible-vault view inventory/group_vars/all/vault.yml | python3 -c '
import sys,yaml,shlex
d=yaml.safe_load(sys.stdin)
for k in ("vault_snmpv3_auth_pass","vault_snmpv3_priv_pass"):
    print(f"{k.upper()}={shlex.quote(str(d[k]))}")')"

for pair in master:192.10.1.1 slave01:192.10.1.10 slave02:192.10.1.11 slave03:192.10.1.12; do
  N=${pair%%:*}; IP=${pair##*:}
  H=$(host_id "$N"); [ -n "$H" ] || { echo "хост $N не зарегистрирован" >&2; exit 1; }
  EX=$(iface_id "$H" 2)
  if [ -n "$EX" ]; then echo "$N: SNMP interface exists ($EX)"; continue; fi
  jq -n --arg h "$H" --arg ip "$IP" --arg u "$U" \
        --arg a "$VAULT_SNMPV3_AUTH_PASS" --arg p "$VAULT_SNMPV3_PRIV_PASS" \
    '{jsonrpc:"2.0",method:"hostinterface.create",params:{hostid:$h,type:2,main:1,useip:1,ip:$ip,dns:"",port:"161",
      details:{version:3,bulk:1,securityname:$u,securitylevel:2,authprotocol:3,authpassphrase:$a,privprotocol:1,privpassphrase:$p}},id:1}' \
    | api | jq -c --arg n "$N" '{host:$n,r:(.result // .error)}'
done
