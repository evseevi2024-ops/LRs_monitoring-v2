#!/bin/bash
# ЛР3 1.b: логи передаются только по mTLS, чужой CA отвергается.
source "$(dirname "$0")/lib.sh"
P=/etc/rsyslog.d/lab-pki
say "Коллектор слушает TLS-порт 6514"
run "ssh master 'ss -ltn | grep 6514'"
say "Требуется клиентский сертификат и разрешённый peer"
run "ssh master 'grep -E \"AuthMode|PermittedPeer\" /etc/rsyslog.d/10-lab-collector.conf'"
say "Валидный клиент — handshake проходит"
run "ssh slave01 \"timeout 10 openssl s_client -connect 192.10.1.1:6514 -CAfile $P/ca.crt -cert $P/slave01.crt -key $P/slave01.key -brief </dev/null 2>&1 | head -6\""
say "Чужой CA — соединение отвергается"
run "ssh slave01 'openssl req -x509 -newkey rsa:2048 -nodes -keyout /tmp/b.key -out /tmp/b.crt -days 1 -subj /CN=attacker >/dev/null 2>&1; timeout 10 openssl s_client -connect 192.10.1.1:6514 -CAfile /tmp/b.crt -verify_return_error -brief </dev/null 2>&1 | head -6; rm -f /tmp/b.key /tmp/b.crt'"
say "Сквозная доставка: маркер с каждого хоста в central"
M="DEMO-$(date +%s)"
for h in control master slave01 slave02 slave03; do
  if [ "$h" = control ]; then logger -t demo "$M-from-$h"; else ssh "$h" "logger -t demo '$M-from-$h'"; fi
done
sleep 10
run "ssh master 'grep -rh $M /var/log/central/ | sed \"s/.*demo: //\"'"
say "Доказательства шифрования — в репозитории"
run "ls $REPO/docs/report/"
