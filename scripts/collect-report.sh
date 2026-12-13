#!/bin/bash
# ЛР11 1.d: собирает фактическое состояние и конфиги стенда в docs/report/.
# Секреты не собираются: vault, приватные ключи и USM-файл snmpd исключены.
set -uo pipefail
cd "$(dirname "$0")/.."
R=docs/report; C=$R/configs
mkdir -p "$C"

say(){ printf '  %s\n' "$1"; }

# ---------- архитектура ----------
{
  echo "# Архитектура стенда"
  echo; echo "Собрано: $(date -u +%FT%TZ)"; echo
  echo "## Ноды Kubernetes"; echo '```'
  kubectl get nodes -o wide
  echo '```'; echo
  echo "## Рабочие нагрузки"; echo '```'
  kubectl -n monitoring get deploy,ds,sts,cronjob
  echo '```'; echo
  echo "## Сервисы и точки доступа"; echo '```'
  kubectl -n monitoring get svc
  echo '```'; echo
  echo "## Хранилище"; echo '```'
  kubectl -n monitoring get pvc
  kubectl get storageclass
  echo '```'; echo
  echo "## Версии"; echo '```'
  ssh master 'kubelet --version; containerd --version; rsyslogd -v | head -1; snmpd --version 2>&1 | head -2'
  helm version --short
  echo '```'; echo
  echo "## Сеть нод"; echo '```'
  for n in master slave01 slave02 slave03; do
    printf '%-8s ' "$n"; ssh "$n" "ip -4 -br addr show | grep -v ' lo '" | tr '\n' ';'; echo
  done
  echo '```'
} > "$R/architecture.md"
say "architecture.md"

# ---------- конфиги ----------
cp helm/zabbix-values.yaml            "$C/helm-zabbix-values.yaml"
cp manifests/nginx-demo.yaml          "$C/nginx-demo.yaml"
cp manifests/lab4-probe.yaml          "$C/lab4-probe-cronjob.yaml"
cp plugins/lab4_probe.py              "$C/lab4_probe.py"
cp site.yml                           "$C/site.yml"
ssh master  'cat /etc/rsyslog.d/10-lab-collector.conf' > "$C/rsyslog-collector.conf"
ssh slave01 'cat /etc/rsyslog.d/20-lab-forward.conf'   > "$C/rsyslog-client.conf"
ssh slave02 'cat /etc/rsyslog.d/15-lab-nginx.conf'     > "$C/rsyslog-imfile-nginx.conf"
ssh slave01 'cat /etc/snmp/snmpd.conf'                 > "$C/snmpd.conf"
ssh slave02 'cat /etc/systemd/system/labdummy0.service' > "$C/labdummy0.service"
ssh slave03 'cat /etc/zabbix/zabbix_proxy.conf 2>/dev/null || kubectl -n monitoring exec sts/zabbix-zabbix-proxy -- grep -vE "^#|^$" /etc/zabbix/zabbix_proxy.conf' > "$C/zabbix-proxy.conf" 2>/dev/null
say "configs/ ($(ls "$C" | wc -l) файлов)"

# ---------- объекты Zabbix ----------
source scripts/lib/zbx.sh; zbx_login
{
  echo "# Объекты мониторинга Zabbix"; echo
  echo "## Хосты и шаблоны"; echo '```'
  jq -n '{jsonrpc:"2.0",method:"host.get",params:{output:["host","status","monitored_by","proxyid"],selectParentTemplates:["name"],selectInterfaces:["type","ip","port"]},id:1}' \
   | api | jq -r '.result[]|"\(.host)  monitored_by=\(.monitored_by) proxyid=\(.proxyid)\n  шаблоны: \([.parentTemplates[].name]|join(", "))\n  интерфейсы: \([.interfaces[]|"type\(.type) \(.ip):\(.port)"]|join(", "))"'
  echo '```'; echo
  echo "## Прокси"; echo '```'
  jq -n '{jsonrpc:"2.0",method:"proxy.get",params:{output:"extend"},id:1}' | api \
   | jq -r '.result[]|"\(.name) mode=\(.operating_mode) version=\(.version) lastaccess=\(.lastaccess|tonumber|strftime("%FT%TZ"))"'
  echo '```'; echo
  echo "## Количество item по типам"; echo '```'
  for t in 0 7 3 19 20 2 15; do
    n=$(jq -n --argjson t "$t" '{jsonrpc:"2.0",method:"item.get",params:{filter:{type:$t},countOutput:true},id:1}' | api | jq -r '.result')
    printf 'type %-3s %s\n' "$t" "$n"
  done
  echo '```'; echo
  echo "## Триггеры"; echo '```'
  jq -n '{jsonrpc:"2.0",method:"trigger.get",params:{output:["description","priority","value"],filter:{flags:0},sortfield:"description"},id:1}' \
   | api | jq -r '.result[]|"sev=\(.priority) state=\(.value)  \(.description)"'
  echo '```'; echo
  echo "## Графики"; echo '```'
  jq -n '{jsonrpc:"2.0",method:"graph.get",params:{output:["name"],selectHosts:["host"]},id:1}' \
   | api | jq -r '.result[]|"\(.hosts[0].host // "-"): \(.name)"' | sort
  echo '```'; echo
  echo "## Дашборды"; echo '```'
  jq -n '{jsonrpc:"2.0",method:"dashboard.get",params:{output:["name","dashboardid"]},id:1}' | api \
   | jq -r '.result[]|"\(.dashboardid)  \(.name)"'
  echo '```'
} > "$R/zabbix-objects.md"
say "zabbix-objects.md"

# ---------- карта покрытия ----------
{
  echo "# Карта покрытия заданий"; echo
  echo "| ЛР | Пункт | Реализация | Проверка |"
  echo "|---|---|---|---|"
  echo "| 1 | 1.a, 1.b | 5 VM Debian 12, связность | t01 |"
  echo "| 2 | 1.a | Zabbix 7.0 через Helm | t03 |"
  echo "| 2 | 1.b, 1.c | агенты DaemonSet, CPU/память/диски | t10, t11 |"
  echo "| 3 | 1.a | rsyslog на всех хостах, коллектор на master | t20 |"
  echo "| 3 | 1.b | mTLS, x509/name, PermittedPeer | t21 + proof1..6 |"
  echo "| 3 | 1.c, 1.d | logrt[] + триггеры на ошибки | t20 |"
  echo "| 4 | 1.a | HTTP agent, simple check, PostgreSQL | t30 |"
  echo "| 4 | 1.b, 1.c | Python-плагин в CronJob | t31 |"
  echo "| 4 | **1.d ★** | containerd namespace lab | t32 |"
  echo "| 5 | 1.a–1.d | вручную через UI, вне автоматизации | — |"
  echo "| 6 | 1.a, 1.c | 5 VM, агрегация логов | t01, t20 |"
  echo "| 6 | 1.b | активный прокси, slave03 через него | t40 |"
  echo "| 7 | 1.a | SNMPv3 authPriv SHA-256/AES | t50 |"
  echo "| 7 | 1.b | семь OID | t51 |"
  echo "| 7 | 1.c | триггеры link-down | t70 |"
  echo "| 8 | 1.a, 1.b | счётчики трафика, графики, дашборд | t60 |"
  echo "| 8 | 1.c | аномалия трафика | t61 |"
  echo "| 9 | 1.a | корреляция лог+метрика | t71 |"
  echo "| 9 | 1.b, 1.c | дашборды, сбой сети | t70, t71 |"
  echo "| 10 | 1.a | site.yml, 13 плейбуков | полный прогон changed=0 |"
  echo "| 10 | 1.b | end-to-end с симуляцией сбоев | t61, t70, t71 |"
  echo "| 10 | 1.c | идемпотентность, резолв ID по именам | t81 |"
  echo "| 10 | 1.d | scripts/demo/ | run-demo.sh |"
  echo; echo "★ — задание со звёздочкой."
  echo; echo "## Невыполненные пункты"
  echo "- ЛР1 1.c, ЛР6 1.d, ЛР10 1.e (Podman/Compose) — сняты по решению автора"
  echo "- ЛР2 1.d, ЛР3 1.e, ЛР9 1.d (Splunk) — Splunk требует ≥4 CPU/8 ГБ при нодах по 2 ГБ;"
  echo "  сценарий корреляции 1.d реализован средствами Zabbix"
  echo "- ЛР7 1.d, ЛР8 1.d (Cisco ISR/Catalyst, GNS3) — оборудование недоступно"
  echo "- ЛР5 — выполняется вручную через UI"
} > "$R/coverage.md"
say "coverage.md"

# ---------- индекс ----------
{
  echo "# Сводный отчёт по проекту мониторинга"; echo
  echo "Собрано: $(date -u +%FT%TZ)"; echo
  echo "| Документ | Содержание |"
  echo "|---|---|"
  echo "| [architecture.md](architecture.md) | ноды, нагрузки, сервисы, версии, сеть |"
  echo "| [coverage.md](coverage.md) | карта покрытия заданий и невыполненные пункты |"
  echo "| [zabbix-objects.md](zabbix-objects.md) | хосты, шаблоны, прокси, item, триггеры, графики, дашборды |"
  echo "| [configs/](configs/) | фактические конфигурации компонентов |"
  echo "| [tests-full.txt](tests-full.txt) | результат полного прогона тестов |"
  echo "| proof1..6_*.txt | доказательства шифрования логов (ЛР3 1.b) |"; echo
  echo "Секреты в отчёт не включены: Ansible Vault, приватные ключи PKI,"
  echo "USM-файл snmpd и файл паролей БД исключены намеренно."
} > "$R/summary.md"
say "summary.md"

echo "Готово: $R"
