#!/bin/bash
# ЛР7 1.a: authPriv работает, ослабленные режимы отвергаются.
source "$(dirname "$0")/lib.sh"
U=$(python3 -c "import yaml;print(yaml.safe_load(open('$REPO/inventory/group_vars/all/vars.yml'))['snmpv3_user'])")
eval "$(cd "$REPO" && ansible-vault view inventory/group_vars/all/vault.yml | python3 -c '
import sys,yaml,shlex
d=yaml.safe_load(sys.stdin)
for k in ("vault_snmpv3_auth_pass","vault_snmpv3_priv_pass"): print(f"{k.upper()}={shlex.quote(str(d[k]))}")')" || skip "vault недоступен"
for ip in 192.10.1.1 192.10.1.10 192.10.1.11 192.10.1.12; do
  grep_ok "$ip authPriv" '=' ssh master "snmpget -v3 -l authPriv -u $U -a SHA-256 -A '$VAULT_SNMPV3_AUTH_PASS' -x AES -X '$VAULT_SNMPV3_PRIV_PASS' $ip 1.3.6.1.2.1.1.5.0"
done
if ssh master "snmpget -v3 -l authNoPriv -u $U -a SHA-256 -A '$VAULT_SNMPV3_AUTH_PASS' 192.10.1.10 1.3.6.1.2.1.1.5.0" >/dev/null 2>&1; then
  bad "authNoPriv принят"; else pass "authNoPriv отвергнут"; fi
if ssh master "snmpget -v2c -c public 192.10.1.10 1.3.6.1.2.1.1.5.0" >/dev/null 2>&1; then
  bad "SNMPv2c принят"; else pass "SNMPv2c отвергнут"; fi
finish
