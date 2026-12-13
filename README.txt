# Стенд системы мониторинга

Учебный проект по курсу лабораторных работ 1–11: полноценная система мониторинга
на пяти виртуальных машинах — метрики, защищённая передача логов, кастомные плагины,
распределённый сбор через прокси, SNMPv3 и корреляция событий.

Всё развёртывание выполняется одной командой Ansible и не требует доступа к
внешним реестрам образов.

---

## 1. Архитектура

| VM | Роль | Что размещено |
|---|---|---|
| `control` | управляющая | Ansible, kubectl, helm, skopeo. Не входит в кластер |
| `master` | k8s control-plane | центральный rsyslog-коллектор (mTLS), агент мониторинга |
| `slave01` | сервер мониторинга | Zabbix server, Zabbix web, PostgreSQL |
| `slave02` | прикладной хост | nginx-demo, кастомный плагин, containerd-песочница |
| `slave03` | наблюдаемый хост | Zabbix proxy (активный режим), агент |

Kubernetes на четырёх нодах (`master`, `slave01`–`slave03`), CNI — Flannel (VXLAN),
pod-сеть `10.244.0.0/16`, хранилище — local-path-provisioner.
Агенты Zabbix развёрнуты DaemonSet на всех четырёх нодах.

### Сеть

| Сегмент | Адресация |
|---|---|
| `control` ↔ `master` | `192.168.10.0/24`, master = `192.168.10.2` |
| `master` ↔ `slave01/02/03` | `192.10.1.0/24`: master `.1`, slave01 `.10`, slave02 `.11`, slave03 `.12` |
| Выход в интернет | отдельные NAT-интерфейсы у `control` и `master` |

У `master` три интерфейса: NAT, связь с control (`enp0s8`), нодовая сеть (`enp0s9`).
У slave-нод нодовая сеть на `enp0s3`.

### Точки доступа

| Сервис | Адрес |
|---|---|
| Zabbix UI | `http://192.168.10.2:30080` (Admin / zabbix) |
| Zabbix trapper | `192.168.10.2:30051` |
| nginx-demo | `http://192.168.10.2:30088` — `/` → 200, `/health` → 200, `/error` → 500 |

---

## 2. Карта покрытия заданий

| ЛР | Пункт | Реализация | Где смотреть |
|---|---|---|---|
| 1 | 1.a, 1.b | 5 VM Debian 12, связность ping/SSH | `playbooks/10-os-prepare.yml` |
| 2 | 1.a | Zabbix 7.0 через Helm (активные проверки, LLD, прокси, SNMP из коробки) | `playbooks/50-zabbix.yml`, `helm/` |
| 2 | 1.b, 1.c | агенты DaemonSet, шаблон `Linux by Zabbix agent active` — CPU/память/диски | `scripts/register-hosts.sh` |
| 3 | 1.a | rsyslog на всех хостах, центральный коллектор на master | `playbooks/60-*`, `61-*` |
| 3 | 1.b | TLS 6514 с двусторонней аутентификацией, `permittedPeer` | `scripts/pki/`, `docs/report/proof1..6` |
| 3 | 1.c, 1.d | `logrt[]` по каталогам источников + триггеры на ошибки | `scripts/lab3-log-items.sh` |
| 4 | 1.a | HTTP agent (`check_http`-аналог), simple check, шаблон PostgreSQL | `scripts/lab4-http-checks.sh`, `lab4-pg-template.sh` |
| 4 | 1.b | кастомный Python-плагин: доступность страницы + размер логов | `plugins/lab4_probe.py` |
| 4 | 1.c | плагин в контейнере, CronJob `lab4-probe` | `manifests/lab4-probe.yaml` |
| 4 | **1.d ★** | containerd, отдельный namespace `lab`, запуск вне Kubernetes | `scripts/lab4-trapper-items.sh`, раздел 8 |
| 5 | 1.a–1.d | **выполняется вручную через UI Zabbix**, вне автоматизации | раздел 9 |
| 6 | 1.a, 1.c | 5 VM, агрегация логов со всех хостов | `playbooks/61-rsyslog-clients.yml` |
| 6 | 1.b | активный Zabbix proxy на slave03, slave03 наблюдается через него | `scripts/lab6-proxy-*.sh` |
| 7 | 1.a | SNMPv3 **authPriv** SHA-256/AES, v1/v2c закрыты | `playbooks/70-snmpv3.yml` |
| 7 | 1.b | 7 OID: sysUpTime, sysName, hrSystemUptime, ifOperStatus, ifSpeed, ifInOctets, ifOutOctets | `scripts/lab7-snmp-items.sh` |
| 7 | 1.c | триггеры link-down по каждому интерфейсу | там же |
| 8 | 1.a–1.c | счётчики трафика в бит/с, графики по интерфейсам, триггер аномалии | `scripts/lab8-traffic-graphs.sh` |
| 9 | 1.a | комбинированный триггер «ошибки 500 + пик трафика в окне 5 минут» | `scripts/lab9-correlation.sh` |
| 9 | 1.b, 1.c | дашборды с временной шкалой, безопасная симуляция сбоя сети | `scripts/lab9-dashboard.sh`, `labdummy0.service` |
| 10 | 1.a, 1.c | `site.yml`, резолв ID по именам, идемпотентность | `site.yml`, `scripts/lib/zbx.sh` |

★ — задание со звёздочкой. Невыполненные пункты перечислены в разделе 9.

---

## 3. Предусловия

На `control` (Debian 12):

apt-get install -y ansible jq python3-yaml skopeo

- `kubectl` и `helm` в `PATH`;
- SSH-ключ `~/.ssh/id_ed25519`, беспарольный root-доступ к четырём нодам;
- сети VirtualBox созданы заранее согласно таблице адресов;
- **`/root/.vault-pass`** — пароль Ansible Vault, права `0600`.

Файл пароля находится **вне репозитория** и передаётся отдельно. Без него
`inventory/group_vars/all/vault.yml` не расшифровать и развёртывание не запустится.
Это намеренное решение: зашифрованный vault лежит в git, ключ — нет.

---

## 4. Запуск

ansible-playbook site.yml

Единая точка входа, тринадцать плейбуков в порядке зависимостей:

| Плейбук | Назначение |
|---|---|
| `10-os-prepare` | swap, модули ядра, sysctl, DNS, базовые пакеты |
| `20-runtime-k8s` | containerd, kubeadm/kubelet/kubectl, helm |
| `30-init-master` | инициализация control-plane |
| `31-cni-flannel` | сетевой плагин |
| `32-join-workers` | присоединение worker-нод |
| `40-kubeconfig-control` | доступ kubectl с control |
| `41-storage` | local-path-provisioner |
| `50-zabbix` | Helm-релиз: server, web, PostgreSQL, агенты, прокси |
| `60-rsyslog-collector` | центральный коллектор с mTLS |
| `61-rsyslog-clients` | пересылка логов со всех хостов |
| `70-snmpv3` | snmpd, SNMPv3 authPriv |
| `80-apps` | образы, манифесты, nginx imfile, labdummy0 |
| `90-zabbix-objects` | items, триггеры, графики, дашборды |

Отдельные слои можно запускать независимо:

ansible-playbook playbooks/70-snmpv3.yml
ansible-playbook playbooks/90-zabbix-objects.yml

Все плейбуки и скрипты идемпотентны: повторный прогон даёт `changed=0`.

---

## 5. Проверка стенда

kubectl -n monitoring get pods
curl -sS -o /dev/null -w 'zabbix=%{http_code}\n' http://192.168.10.2:30080/
curl -sS -o /dev/null -w 'nginx=%{http_code}\n'  http://192.168.10.2:30088/
curl -sS -o /dev/null -w 'error=%{http_code}\n'  http://192.168.10.2:30088/error
ssh master 'ls /var/log/central/'
ansible k8s_cluster -m shell -a "systemctl is-active snmpd"

Ожидаемо: все pod'ы `Running`, `zabbix=200`, `nginx=200`, `error=500`,
каталоги пяти источников в `/var/log/central/`, snmpd `active` на четырёх нодах.

---

## 6. Структура репозитория

site.yml                 точка входа
playbooks/               слои развёртывания
scripts/
  lib/zbx.sh             резолв ID Zabbix по именам (host/template/item/trigger/...)
  register-hosts.sh      регистрация хостов и агентного шаблона
  lab3-log-items.sh      мониторинг центральных логов
  lab4-.sh              HTTP-проверки, PostgreSQL, trapper-items
  lab6-proxy-.sh        регистрация прокси и назначение хоста
  lab7-snmp-.sh         SNMP-интерфейсы и OID-item'ы
  lab8-.sh              графики трафика, дашборд
  lab9-*.sh              корреляция лог+метрика, дашборд
  fetch-images.sh        загрузка и вендоринг образов
  pki/generate-pki.sh    генератор CA и сертификатов
  verify/                тесты (каждый запускается отдельно)
  demo/                  сценарии демонстрации
manifests/               nginx-demo, CronJob плагина
plugins/lab4_probe.py    кастомный плагин
helm/, charts/           values и вендоренный чарт Zabbix
images/                  вендоренные образы контейнеров
inventory/               hosts.ini, vars.yml, vault.yml (зашифрован)
docs/report/             доказательства шифрования логов
docs/attic/              отвергнутые подходы — материал для отчёта
docs/vendor/             контрольные суммы образов и чарта

---

## 7. Образы и работа без интернета

Образы `nginx:1.27-alpine` и `python:3.12-alpine` вендорены в `images/*.tar`
и импортируются в containerd на всех нодах плейбуком `80-apps`. Вендорены только прикладные образы. Базовые образы Kubernetes, CNI, провиженера хранилища и Zabbix загружаются из реестров при первом развёртывании — список в `docs/vendor/required-images.txt`, предварительная загрузка описана в BOOTSTRAP.txt.

Если тарболы удалены:

scripts/fetch-images.sh

Скрипт качает образ на ноде с повторами и сериализованными загрузками
(`--max-concurrent-downloads 1`), а при неудаче переключается на `skopeo`
**на control** — у control собственный NAT-интерфейс, и канал там стабильнее,
чем транзит через ноду. Контрольные суммы пишутся в `docs/vendor/images.sha256`.

---

## 8. Демонстрация ключевых сценариев

**Защищённая передача логов.** Коллектор принимает только клиентов с сертификатом
нашего CA и разрешённым `permittedPeer`. Доказательства — в `docs/report/`:
перехват трафика, handshake, отказ без клиентского сертификата, отказ при чужом CA,
сквозная доставка, проверка permittedPeer.

**Плагин в containerd вне Kubernetes** (ЛР4 1.d):

ssh slave02 'ctr namespaces ls'
ssh slave02 'ctr -n lab images ls -q'



Namespace `lab` изолирован от `k8s.io`: образы и контейнеры плагинов не смешиваются
с контейнерами Kubernetes.

**Корреляция событий** (ЛР9):

for i in $(seq 1 10); do curl -sS -o /dev/null http://192.168.10.2:30088/error; done
timeout 60 bash -c 'while :; do ssh slave02 "dd if=/dev/zero bs=1M count=200 status=none" >/dev/null; done'

Ошибки 500 попадают в центральный лог через imfile → mTLS, трафик растёт на
`enp0s9`. Триггер `LR9: HTTP 500 correlates with traffic peak` поднимается,
когда оба события укладываются в 5 минут.

**Сбой сети без риска для кластера** — гасится выделенный dummy-интерфейс:

ssh slave02 'ip link set labdummy0 down'   # SNMP link-down триггер срабатывает
ssh slave02 'ip link set labdummy0 up'

Интерфейс постоянный (`labdummy0.service`), реальные линки не затрагиваются.

---

## 9. Известные ограничения

- **ЛР5 (уведомления и авто-реагирование) выполняется вручную через UI Zabbix.**
  Media type, action и SMTP в автоматизацию не входят по решению автора;
  скриптов этого слоя в репозитории нет.
- **Шаблон `Linux by SNMP` не привязывается к хостам.** Его LLD-правило
  `net.if.discovery` конфликтует с `Linux by Zabbix agent active`, а переименование
  ключа LLD разрывает цепочку прототипов. SNMP-мониторинг реализован явными
  OID-item'ами. Попытки совмещения и их разбор — в `docs/attic/`.
- **Пароль Admin Zabbix — дефолтный `zabbix`.** В vault есть
  `vault_zabbix_admin_password`, к UI он не применён.
- **История git очищена от открытого vault.** Ранняя версия `vault.yml` была закоммичена незашифрованной; блоб удалён из всей истории через `git filter-repo`, репозиторий никогда не публиковался с этими значениями. Текущий файл зашифрован Ansible Vault, пароль — вне репозитория.
- **Невыполненные задания со звёздочкой:** ЛР1 1.c, ЛР2 1.d, ЛР3 1.e, ЛР6 1.d,
  ЛР9 1.d, ЛР10 1.e — Podman/Docker Compose и Splunk-аналог сняты по решению
  автора (Splunk требует ≥4 CPU / 8 ГБ при нодах по 2 ГБ). ЛР7 1.d и ЛР8 1.d —
  Cisco ISR/Catalyst и GNS3 недоступны в среде. **Выполнена ЛР4 1.d** (containerd).
  Сценарий корреляции из ЛР9 1.d реализован средствами Zabbix, а не Splunk.
- **`scripts/verify/` и `scripts/demo/` пока пустые** — тесты и демо-скрипты
  добавляются на этапе финализации.

---

## 10. Диагностика

Симптомы, с которыми столкнулись при разработке, и их лечение:

| Симптом | Причина и решение |
|---|---|
| Trapper отвечает `processed: 0; failed: N` | кэш конфигурации сервера не обновлён: `kubectl -n monitoring exec deploy/zabbix-zabbix-server -- zabbix_server -R config_cache_reload` |
| Агент падает: `address ... specified more than once` | entrypoint склеивает `ServerActive` из `ZBX_SERVER_HOST` + `ZBX_ACTIVESERVERS`; в второй переменной только добавка |
| Прокси: `proxy "..." not found` | прокси не зарегистрирован либо кэш не обновлён; сообщения исчезают после регистрации |
| `host.update` вернул успех, но хост не у прокси | в Zabbix 7.0 поле `proxy_hostid` игнорируется; нужны `monitored_by: 1` и `proxyid` |
| Pod висит в `FailedMount ... configmap not found` | ConfigMap должен создаваться **до** Deployment, который его монтирует |
| `Permission denied` при чтении hostPath | hostPath не подвергается `fsGroup`; владельца каталога задавать заранее |
| Логи пода не читаются из контейнера | `/var/log/containers/*` — симлинки с абсолютной целью; монтировать весь `/var/log`, а не только подкаталог |
| Проверка SNMP-порта падает по таймауту | `wait_for` проверяет TCP, SNMP слушает UDP; использовать `ss -lun` |
| Обрыв загрузки образа на середине | `--max-concurrent-downloads 1`, при повторных неудачах — `skopeo` на control |
| Скрипт отработал, но `rc=1` | завершающая конструкция `[ cond ] && cmd` возвращает 1 при ложном условии; нужен `if/fi` и явный `exit 0` |

---

## 11. Секреты

| Секрет | Хранение |
|---|---|
| Пароли SNMPv3, БД, Grafana, Admin | `inventory/group_vars/all/vault.yml`, Ansible Vault |
| Пароль vault | `/root/.vault-pass`, вне репозитория |
| Приватные ключи PKI | `pki/`, в `.gitignore` |
| Пароль БД для Helm | генерируется плейбуком `50-zabbix` во временный файл вне репозитория |

В репозитории нет открытых секретов. Сертификаты и ключи генерируются заново
скриптом `scripts/pki/generate-pki.sh`.

## Тестирование

Каждый тест — самостоятельный исполняемый файл. Коды: `0` PASS, `1` FAIL, `77` SKIP.

./scripts/verify/t70-linkdown.sh          # один тест отдельно
SKIP_SLOW=1 ./scripts/verify/run-all.sh   # быстрый набор (~1 мин)
./scripts/verify/run-all.sh               # полный, с симуляцией сбоев (~20 мин)

| Тест | Пункт методички |
|---|---|
| t01, t02, t03 | ЛР1 1.a/1.b, ЛР2 1.a/1.b — VM, кластер, компоненты |
| t10, t11 | ЛР2 1.b/1.c — агенты, CPU/память/диски |
| t20, t21 | ЛР3 1.a/1.b/1.d — доставка логов, mTLS, отказ чужому CA |
| t30, t31, t32 | ЛР4 1.a/1.b/1.c/1.d — HTTP-проверки, плагин, containerd |
| t40 | ЛР6 1.b — прокси, slave03 через него |
| t50, t51 | ЛР7 1.a/1.b — authPriv, отказ authNoPriv и v2c, семь OID |
| t60, t61 | ЛР8 1.a/1.b/1.c — графики, аномалия трафика |
| t70, t71 | ЛР7 1.c, ЛР9 1.a/1.c — сбой линка, корреляция лог+метрика |
| t80, t81 | ЛР10 1.c/1.d — полнота репозитория, идемпотентность |

Деструктивные тесты откатывают состояние через `trap ... EXIT`; сбой сети
симулируется на выделенном `labdummy0`, реальные линки не затрагиваются.

## Демонстрация

./scripts/demo/run-demo.sh            # полный сценарий
./scripts/demo/40-failure-sim.sh      # только симуляция сбоев
DEMO_PAUSE=0 ./scripts/demo/00-overview.sh

## Отчёт

`scripts/collect-report.sh` собирает фактическое состояние и конфиги стенда в
`docs/report/` (архитектура, объекты Zabbix, карта покрытия, конфиги). Секреты
не включаются: Ansible Vault, приватные ключи и USM-файл snmpd исключены.
Пересобирайте после значимых изменений стенда.
