#!/bin/bash
# ЛР10 1.c/1.d: репозиторий полон, секретов открытым видом нет.
source "$(dirname "$0")/lib.sh"; cd "$REPO"
grep_ok "vault зашифрован" 'ANSIBLE_VAULT' head -c 20 inventory/group_vars/all/vault.yml
if git ls-files | grep -qE '\.(key|pem)$'; then bad "ключи в git"; else pass "ключей в git нет"; fi
grep_ok "PKI-генератор в git" 'scripts/pki/generate-pki.sh' git ls-files
grep_ok "site.yml в git" 'site.yml' git ls-files
for p in $(grep -oE 'playbooks/[0-9a-z-]+\.yml' site.yml); do check "$p существует" test -f "$p"; done
UNTRACKED=$(git ls-files --others --exclude-standard | grep -vE '^(docs/report/|.*\.log$)' || true)
if [ -n "$UNTRACKED" ]; then
  bad "неотслеживаемые: $(echo "$UNTRACKED" | tr '\n' ' ')"
else pass "неотслеживаемых файлов нет"; fi

# содержательные проверки автоматизации (а не только наличие файлов)
grep_ok "site.yml вызывает 55-pki" '55-pki' cat site.yml
grep_ok "31: вендоренный flannel" 'Copy vendored' cat playbooks/31-cni-flannel.yml
grep_ok "41: вендоренный local-path" 'Copy vendored' cat playbooks/41-storage.yml
grep_ok "31: дедупликация env" 'Deduplicate flannel env' cat playbooks/31-cni-flannel.yml
grep_ok "10-os-prepare: node NAT" 'Node NAT' cat playbooks/10-os-prepare.yml
grep_ok "postgres запинен" "tag: '16.16'" cat helm/zabbix-values.yaml
if grep -q '/root/monitoring2' playbooks/80-apps.yml; then
  bad "80-apps: жёсткий путь /root/monitoring2"
else pass "80-apps: пути относительные"; fi
if grep -q 'get_url' playbooks/31-cni-flannel.yml playbooks/41-storage.yml; then
  bad "31/41: осталась загрузка из сети"
else pass "31/41: без сетевых загрузок"; fi

finish
