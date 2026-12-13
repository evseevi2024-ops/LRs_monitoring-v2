# Архитектура стенда

Собрано: 2026-12-13T16:59:30Z

## Ноды Kubernetes
```
NAME      STATUS   ROLES           AGE   VERSION    INTERNAL-IP   EXTERNAL-IP   OS-IMAGE                         KERNEL-VERSION   CONTAINER-RUNTIME
master    Ready    control-plane   10d   v1.31.14   192.10.1.1    <none>        Debian GNU/Linux 12 (bookworm)   6.1.0-57-amd64   containerd://1.6.20
slave01   Ready    <none>          10d   v1.31.14   192.10.1.10   <none>        Debian GNU/Linux 12 (bookworm)   6.1.0-57-amd64   containerd://1.6.20
slave02   Ready    <none>          10d   v1.31.14   192.10.1.11   <none>        Debian GNU/Linux 12 (bookworm)   6.1.0-57-amd64   containerd://1.6.20
slave03   Ready    <none>          10d   v1.31.14   192.10.1.12   <none>        Debian GNU/Linux 12 (bookworm)   6.1.0-57-amd64   containerd://1.6.20
```

## Рабочие нагрузки
```
NAME                                   READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/nginx-demo             1/1     1            1           28h
deployment.apps/zabbix-zabbix-server   1/1     1            1           10d
deployment.apps/zabbix-zabbix-web      1/1     1            1           10d

NAME                                 DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR   AGE
daemonset.apps/zabbix-zabbix-agent   4         4         4       4            4           <none>          2d2h

NAME                                   READY   AGE
statefulset.apps/zabbix-postgresql     1/1     10d
statefulset.apps/zabbix-zabbix-proxy   1/1     28h

NAME                       SCHEDULE      TIMEZONE   SUSPEND   ACTIVE   LAST SCHEDULE   AGE
cronjob.batch/lab4-probe   */1 * * * *   <none>     False     0        30s             28h
```

## Сервисы и точки доступа
```
NAME                   TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)                           AGE
nginx-demo             NodePort    10.108.160.91    <none>        80:30088/TCP                      28h
zabbix-postgresql      ClusterIP   10.100.232.21    <none>        5432/TCP                          10d
zabbix-zabbix-agent    ClusterIP   10.101.68.116    <none>        10050/TCP                         2d2h
zabbix-zabbix-proxy    ClusterIP   10.101.170.198   <none>        10051/TCP                         28h
zabbix-zabbix-server   NodePort    10.107.215.88    <none>        10051:30051/TCP,10052:31770/TCP   10d
zabbix-zabbix-web      NodePort    10.108.79.189    <none>        80:30080/TCP                      10d
```

## Хранилище
```
NAME                                  STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS   VOLUMEATTRIBUTESCLASS   AGE
postgresql-data-zabbix-postgresql-0   Bound    pvc-5d342311-8322-4af7-ba8e-1db77555a623   5Gi        RWO            local-path     <unset>                 10d
NAME                   PROVISIONER             RECLAIMPOLICY   VOLUMEBINDINGMODE      ALLOWVOLUMEEXPANSION   AGE
local-path (default)   rancher.io/local-path   Delete          WaitForFirstConsumer   false                  10d
```

## Версии
```
Kubernetes v1.31.14
containerd github.com/containerd/containerd 1.6.20~ds1 1.6.20~ds1-1+deb12u3
rsyslogd  8.2302.0 (aka 2023.02) compiled with:

NET-SNMP version:  5.9.3
v3.22.1+gd6c1a0e
```

## Сеть нод
```
master   lo               UNKNOWN        127.0.0.1/8 ;enp0s3           UP             10.0.2.15/24 ;enp0s8           UP             192.168.10.2/24 ;enp0s9           UP             192.10.1.1/24 ;flannel.1        UNKNOWN        10.244.0.0/32 ;cni0             UP             10.244.0.1/24 ;
slave01  lo               UNKNOWN        127.0.0.1/8 ;enp0s3           UP             192.10.1.10/24 ;flannel.1        UNKNOWN        10.244.1.0/32 ;cni0             UP             10.244.1.1/24 ;
slave02  lo               UNKNOWN        127.0.0.1/8 ;enp0s3           UP             192.10.1.11/24 ;flannel.1        UNKNOWN        10.244.2.0/32 ;cni0             UP             10.244.2.1/24 ;
slave03  lo               UNKNOWN        127.0.0.1/8 ;enp0s3           UP             192.10.1.12/24 ;flannel.1        UNKNOWN        10.244.3.0/32 ;cni0             UP             10.244.3.1/24 ;
```
