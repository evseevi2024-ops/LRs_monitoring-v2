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
finish
