#!/bin/bash
# ЛР3 1.b: mTLS работает, чужой CA отвергается, режим аутентификации задан.
source "$(dirname "$0")/lib.sh"
P=/etc/rsyslog.d/lab-pki
grep_ok "handshake с валидным клиентским сертификатом" 'Verification: OK' ssh slave01 \
  "timeout 10 openssl s_client -connect 192.10.1.1:6514 -CAfile $P/ca.crt -cert $P/slave01.crt -key $P/slave01.key -brief </dev/null 2>&1"
ssh slave01 "openssl req -x509 -newkey rsa:2048 -nodes -keyout /tmp/bogus.key -out /tmp/bogus.crt -days 1 -subj /CN=bogus >/dev/null 2>&1"
if ssh slave01 "timeout 10 openssl s_client -connect 192.10.1.1:6514 -CAfile /tmp/bogus.crt -verify_return_error -brief </dev/null 2>&1" | grep -q 'Verification: OK'; then
  bad "чужой CA принят — проверка сертификата не работает"
else pass "чужой CA отвергнут"; fi
ssh slave01 'rm -f /tmp/bogus.key /tmp/bogus.crt'
grep_ok "коллектор требует x509/name" 'x509/name' ssh master "grep -rh AuthMode /etc/rsyslog.d/ /etc/rsyslog.conf"
grep_ok "ограничение по PermittedPeer" 'PermittedPeer' ssh master "grep -rh PermittedPeer /etc/rsyslog.d/ /etc/rsyslog.conf"
finish
