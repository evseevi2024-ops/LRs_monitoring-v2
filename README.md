# monitoring2 — распределённый мониторинг на Kubernetes (ЛР1–11)

## Топология
control 192.168.10.1 → master 192.168.10.2 / 192.10.1.1 → slave01-03 192.10.1.10-12
Доступ control→slave: SSH ProxyJump через master.

## Быстрый старт
    make bootstrap   # разложить ключи (одноразово)
    make preflight   # аудит, ничего не меняет
    make cluster     # kubeadm + CNI + helm + storage
    make apps        # Zabbix, логи, SNMP, алерты
    make verify      # e2e-проверки

## Замена Splunk
По ресурсным ограничениям используется Grafana + Loki + Prometheus
(ЛР2 1.d разрешает «Splunk или аналог»).
