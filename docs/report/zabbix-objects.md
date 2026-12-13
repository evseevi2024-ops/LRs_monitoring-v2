# Объекты мониторинга Zabbix

## Хосты и шаблоны
```
master  monitored_by=0 proxyid=0
  шаблоны: Linux by Zabbix agent active
  интерфейсы: type1 192.10.1.1:10050, type2 192.10.1.1:161
slave01  monitored_by=0 proxyid=0
  шаблоны: PostgreSQL by Zabbix agent 2, Linux by Zabbix agent active
  интерфейсы: type1 192.10.1.10:10050, type2 192.10.1.10:161
slave02  monitored_by=0 proxyid=0
  шаблоны: Linux by Zabbix agent active
  интерфейсы: type1 192.10.1.11:10050, type2 192.10.1.11:161
slave03  monitored_by=1 proxyid=1
  шаблоны: Linux by Zabbix agent active
  интерфейсы: type1 192.10.1.12:10050, type2 192.10.1.12:161
```

## Прокси
```
proxy-slave03 mode=0 version=70023 lastaccess=2026-12-13T16:59:35Z
```

## Количество item по типам
```
type 0   440
type 7   480
type 3   423
type 19  153
type 20  2509
type 2   4
type 15  139
```

## Триггеры
```
sev=4 state=0  Active checks are not available
sev=2 state=0  AIX: Disk I/O is overloaded
sev=2 state=0  AIX: /etc/passwd has been changed
sev=1 state=0  AIX: Host information was changed
sev=1 state=0  AIX: Hostname was changed
sev=3 state=0  AIX: Lack of available memory on server
sev=2 state=0  AIX: Processor load is too high
sev=1 state=0  AIX: Server has just been restarted
sev=2 state=0  AIX: Too many processes
sev=2 state=0  AIX: Too many processes running
sev=3 state=0  AIX: Zabbix agent is not available
sev=2 state=0  Alcatel TiMOS: High CPU utilization
sev=2 state=0  Alcatel TiMOS: High ICMP ping loss
sev=2 state=0  Alcatel TiMOS: High ICMP ping response time
sev=3 state=0  Alcatel TiMOS: High memory utilization
sev=2 state=0  Alcatel TiMOS: Host has been restarted
sev=2 state=0  Alcatel TiMOS: No SNMP data collection
sev=1 state=0  Alcatel TiMOS: Operating system description has changed
sev=1 state=0  Alcatel TiMOS: System name has changed
sev=4 state=0  Alcatel TiMOS: Unavailable by ICMP ping
sev=2 state=0  Apache Cassandra: Failed to fetch info data
sev=2 state=0  Apache Cassandra: Many pending tasks
sev=3 state=0  Apache Cassandra: There are down nodes in cluster
sev=3 state=0  Apache Cassandra: Too many pending tasks
sev=2 state=0  Apache Cassandra: Too many storage exceptions
sev=1 state=0  Apache Cassandra: Version has changed
sev=2 state=0  Apache: Failed to fetch status page
sev=3 state=0  Apache Kafka: Broker is not connected to ZooKeeper
sev=2 state=0  Apache Kafka: Failed to fetch info data
sev=1 state=0  Apache Kafka: Kafka service has been restarted
sev=3 state=0  Apache Kafka: Network processor average idle percent is too low
sev=2 state=0  Apache Kafka: One or more partitions have no leader
sev=3 state=0  Apache Kafka: Request handler average idle percent is too low
sev=2 state=0  Apache Kafka: There are offline log directories
sev=3 state=0  Apache Kafka: There are partitions under the min ISR
sev=3 state=0  Apache Kafka: There are under replicated partitions
sev=3 state=0  Apache Kafka: Unclean leader election detected
sev=1 state=0  Apache Kafka: Version has changed
sev=1 state=0  Apache: Service has been restarted
sev=1 state=0  Apache: Service has been restarted
sev=1 state=0  Apache: Service has been restarted
sev=3 state=0  Apache: Service is down
sev=2 state=0  Apache: Service response time is too high
sev=1 state=0  Apache Tomcat: Version has been changed
sev=1 state=0  Apache: Version has changed
sev=1 state=0  Apache: Version has changed
sev=1 state=0  Apache: Version has changed
sev=3 state=0  APC Smart-UPS: Battery has an internal error condition
sev=3 state=0  APC Smart-UPS: Battery has an internal error condition
sev=3 state=0  APC Smart-UPS: Battery has an internal error condition
sev=3 state=0  APC Smart-UPS: Battery has an internal error condition
sev=3 state=0  APC Smart-UPS: Battery has an internal error condition
sev=3 state=0  APC Smart-UPS: Battery has an internal error condition
sev=4 state=0  APC Smart-UPS: Battery has high temperature
sev=4 state=0  APC Smart-UPS: Battery has high temperature
sev=4 state=0  APC Smart-UPS: Battery has high temperature
sev=4 state=0  APC Smart-UPS: Battery has high temperature
sev=4 state=0  APC Smart-UPS: Battery has high temperature
sev=4 state=0  APC Smart-UPS: Battery has high temperature
sev=4 state=0  APC Smart-UPS: Battery has low capacity
sev=4 state=0  APC Smart-UPS: Battery has low capacity
sev=4 state=0  APC Smart-UPS: Battery has low capacity
sev=4 state=0  APC Smart-UPS: Battery has low capacity
sev=4 state=0  APC Smart-UPS: Battery has low capacity
sev=4 state=0  APC Smart-UPS: Battery has low capacity
sev=3 state=0  APC Smart-UPS: Battery is Low
sev=3 state=0  APC Smart-UPS: Battery is Low
sev=3 state=0  APC Smart-UPS: Battery is Low
sev=3 state=0  APC Smart-UPS: Battery is Low
sev=3 state=0  APC Smart-UPS: Battery is Low
sev=3 state=0  APC Smart-UPS: Battery is Low
sev=4 state=0  APC Smart-UPS: Battery needs replacement
sev=4 state=0  APC Smart-UPS: Battery needs replacement
sev=4 state=0  APC Smart-UPS: Battery needs replacement
sev=4 state=0  APC Smart-UPS: Battery needs replacement
sev=4 state=0  APC Smart-UPS: Battery needs replacement
sev=4 state=0  APC Smart-UPS: Battery needs replacement
sev=2 state=0  APC Smart-UPS: Host has been restarted
sev=2 state=0  APC Smart-UPS: Host has been restarted
sev=2 state=0  APC Smart-UPS: Host has been restarted
sev=2 state=0  APC Smart-UPS: Host has been restarted
sev=2 state=0  APC Smart-UPS: Host has been restarted
sev=2 state=0  APC Smart-UPS: Host has been restarted
sev=2 state=0  APC Smart-UPS: No SNMP data collection
sev=2 state=0  APC Smart-UPS: No SNMP data collection
sev=2 state=0  APC Smart-UPS: No SNMP data collection
sev=2 state=0  APC Smart-UPS: No SNMP data collection
sev=2 state=0  APC Smart-UPS: No SNMP data collection
sev=2 state=0  APC Smart-UPS: No SNMP data collection
sev=4 state=0  APC Smart-UPS: Output load is high
sev=4 state=0  APC Smart-UPS: Output load is high
sev=4 state=0  APC Smart-UPS: Output load is high
sev=4 state=0  APC Smart-UPS: Output load is high
sev=4 state=0  APC Smart-UPS: Output load is high
sev=4 state=0  APC Smart-UPS: Output load is high
sev=1 state=0  APC Smart-UPS: System name has changed
sev=1 state=0  APC Smart-UPS: System name has changed
sev=1 state=0  APC Smart-UPS: System name has changed
sev=1 state=0  APC Smart-UPS: System name has changed
sev=1 state=0  APC Smart-UPS: System name has changed
sev=1 state=0  APC Smart-UPS: System name has changed
sev=4 state=0  APC Smart-UPS: Unacceptable input frequency
sev=4 state=0  APC Smart-UPS: Unacceptable input frequency
sev=4 state=0  APC Smart-UPS: Unacceptable input frequency
sev=4 state=0  APC Smart-UPS: Unacceptable input frequency
sev=4 state=0  APC Smart-UPS: Unacceptable input frequency
sev=4 state=0  APC Smart-UPS: Unacceptable input frequency
sev=4 state=0  APC Smart-UPS: Unacceptable input voltage
sev=4 state=0  APC Smart-UPS: Unacceptable input voltage
sev=4 state=0  APC Smart-UPS: Unacceptable input voltage
sev=4 state=0  APC Smart-UPS: Unacceptable input voltage
sev=4 state=0  APC Smart-UPS: Unacceptable input voltage
sev=4 state=0  APC Smart-UPS: Unacceptable input voltage
sev=3 state=0  APC Smart-UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC Smart-UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC Smart-UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC Smart-UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC Smart-UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC Smart-UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC Smart-UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC Smart-UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC Smart-UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC Smart-UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC Smart-UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC Smart-UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC Smart-UPS: UPS is Off
sev=3 state=0  APC Smart-UPS: UPS is Off
sev=3 state=0  APC Smart-UPS: UPS is Off
sev=3 state=0  APC Smart-UPS: UPS is Off
sev=3 state=0  APC Smart-UPS: UPS is Off
sev=3 state=0  APC Smart-UPS: UPS is Off
sev=3 state=0  APC Smart-UPS: UPS is on battery
sev=3 state=0  APC Smart-UPS: UPS is on battery
sev=3 state=0  APC Smart-UPS: UPS is on battery
sev=3 state=0  APC Smart-UPS: UPS is on battery
sev=3 state=0  APC Smart-UPS: UPS is on battery
sev=3 state=0  APC Smart-UPS: UPS is on battery
sev=3 state=0  APC Smart-UPS: UPS is on Smart Boost
sev=3 state=0  APC Smart-UPS: UPS is on Smart Boost
sev=3 state=0  APC Smart-UPS: UPS is on Smart Boost
sev=3 state=0  APC Smart-UPS: UPS is on Smart Boost
sev=3 state=0  APC Smart-UPS: UPS is on Smart Boost
sev=3 state=0  APC Smart-UPS: UPS is on Smart Boost
sev=3 state=0  APC Smart-UPS: UPS is On Smart Trim
sev=3 state=0  APC Smart-UPS: UPS is On Smart Trim
sev=3 state=0  APC Smart-UPS: UPS is On Smart Trim
sev=3 state=0  APC Smart-UPS: UPS is On Smart Trim
sev=3 state=0  APC Smart-UPS: UPS is On Smart Trim
sev=3 state=0  APC Smart-UPS: UPS is On Smart Trim
sev=3 state=0  APC Smart-UPS: UPS is Rebooting
sev=3 state=0  APC Smart-UPS: UPS is Rebooting
sev=3 state=0  APC Smart-UPS: UPS is Rebooting
sev=3 state=0  APC Smart-UPS: UPS is Rebooting
sev=3 state=0  APC Smart-UPS: UPS is Rebooting
sev=3 state=0  APC Smart-UPS: UPS is Rebooting
sev=3 state=0  APC Smart-UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC Smart-UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC Smart-UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC Smart-UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC Smart-UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC Smart-UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC Smart-UPS: UPS is Software Bypass
sev=3 state=0  APC Smart-UPS: UPS is Software Bypass
sev=3 state=0  APC Smart-UPS: UPS is Software Bypass
sev=3 state=0  APC Smart-UPS: UPS is Software Bypass
sev=3 state=0  APC Smart-UPS: UPS is Software Bypass
sev=3 state=0  APC Smart-UPS: UPS is Software Bypass
sev=3 state=0  APC Smart-UPS: UPS is Switched Bypass
sev=3 state=0  APC Smart-UPS: UPS is Switched Bypass
sev=3 state=0  APC Smart-UPS: UPS is Switched Bypass
sev=3 state=0  APC Smart-UPS: UPS is Switched Bypass
sev=3 state=0  APC Smart-UPS: UPS is Switched Bypass
sev=3 state=0  APC Smart-UPS: UPS is Switched Bypass
sev=3 state=0  APC Smart-UPS: UPS is Timed Sleeping
sev=3 state=0  APC Smart-UPS: UPS is Timed Sleeping
sev=3 state=0  APC Smart-UPS: UPS is Timed Sleeping
sev=3 state=0  APC Smart-UPS: UPS is Timed Sleeping
sev=3 state=0  APC Smart-UPS: UPS is Timed Sleeping
sev=3 state=0  APC Smart-UPS: UPS is Timed Sleeping
sev=3 state=0  APC UPS: Battery has an internal error condition
sev=4 state=0  APC UPS: Battery has high temperature
sev=4 state=0  APC UPS: Battery has low capacity
sev=3 state=0  APC UPS: Battery is Low
sev=4 state=0  APC UPS: Battery needs replacement
sev=3 state=0  APC UPS Galaxy: Battery has an internal error condition
sev=4 state=0  APC UPS Galaxy: Battery has high temperature
sev=4 state=0  APC UPS Galaxy: Battery has low capacity
sev=3 state=0  APC UPS Galaxy: Battery is Low
sev=4 state=0  APC UPS Galaxy: Battery needs replacement
sev=2 state=0  APC UPS Galaxy: Host has been restarted
sev=2 state=0  APC UPS Galaxy: No SNMP data collection
sev=4 state=0  APC UPS Galaxy: Output load is high
sev=1 state=0  APC UPS Galaxy: System name has changed
sev=4 state=0  APC UPS Galaxy: Unacceptable input frequency
sev=4 state=0  APC UPS Galaxy: Unacceptable input voltage
sev=3 state=0  APC UPS Galaxy: UPS is Emergency Static Bypass
sev=3 state=0  APC UPS Galaxy: UPS is Hardware Failure Bypass
sev=3 state=0  APC UPS Galaxy: UPS is Off
sev=3 state=0  APC UPS Galaxy: UPS is on battery
sev=3 state=0  APC UPS Galaxy: UPS is on Smart Boost
sev=3 state=0  APC UPS Galaxy: UPS is On Smart Trim
sev=3 state=0  APC UPS Galaxy: UPS is Rebooting
sev=3 state=0  APC UPS Galaxy: UPS is Sleeping Until Power Return
sev=3 state=0  APC UPS Galaxy: UPS is Software Bypass
sev=3 state=0  APC UPS Galaxy: UPS is Switched Bypass
sev=3 state=0  APC UPS Galaxy: UPS is Timed Sleeping
sev=2 state=0  APC UPS: Host has been restarted
sev=2 state=0  APC UPS: No SNMP data collection
sev=4 state=0  APC UPS: Output load is high
sev=3 state=0  APC UPS Symmetra: Battery has an internal error condition
sev=3 state=0  APC UPS Symmetra: Battery has an internal error condition
sev=3 state=0  APC UPS Symmetra: Battery has an internal error condition
sev=4 state=0  APC UPS Symmetra: Battery has high temperature
sev=4 state=0  APC UPS Symmetra: Battery has high temperature
sev=4 state=0  APC UPS Symmetra: Battery has high temperature
sev=4 state=0  APC UPS Symmetra: Battery has low capacity
sev=4 state=0  APC UPS Symmetra: Battery has low capacity
sev=4 state=0  APC UPS Symmetra: Battery has low capacity
sev=3 state=0  APC UPS Symmetra: Battery is Low
sev=3 state=0  APC UPS Symmetra: Battery is Low
sev=3 state=0  APC UPS Symmetra: Battery is Low
sev=4 state=0  APC UPS Symmetra: Battery needs replacement
sev=4 state=0  APC UPS Symmetra: Battery needs replacement
sev=4 state=0  APC UPS Symmetra: Battery needs replacement
sev=2 state=0  APC UPS Symmetra: Host has been restarted
sev=2 state=0  APC UPS Symmetra: Host has been restarted
sev=2 state=0  APC UPS Symmetra: Host has been restarted
sev=2 state=0  APC UPS Symmetra: No SNMP data collection
sev=2 state=0  APC UPS Symmetra: No SNMP data collection
sev=2 state=0  APC UPS Symmetra: No SNMP data collection
sev=4 state=0  APC UPS Symmetra: Output load is high
sev=4 state=0  APC UPS Symmetra: Output load is high
sev=4 state=0  APC UPS Symmetra: Output load is high
sev=1 state=0  APC UPS Symmetra: System name has changed
sev=1 state=0  APC UPS Symmetra: System name has changed
sev=1 state=0  APC UPS Symmetra: System name has changed
sev=4 state=0  APC UPS Symmetra: Unacceptable input frequency
sev=4 state=0  APC UPS Symmetra: Unacceptable input frequency
sev=4 state=0  APC UPS Symmetra: Unacceptable input frequency
sev=4 state=0  APC UPS Symmetra: Unacceptable input voltage
sev=4 state=0  APC UPS Symmetra: Unacceptable input voltage
sev=4 state=0  APC UPS Symmetra: Unacceptable input voltage
sev=3 state=0  APC UPS Symmetra: UPS is Emergency Static Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Emergency Static Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Emergency Static Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Hardware Failure Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Hardware Failure Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Hardware Failure Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Off
sev=3 state=0  APC UPS Symmetra: UPS is Off
sev=3 state=0  APC UPS Symmetra: UPS is Off
sev=3 state=0  APC UPS Symmetra: UPS is on battery
sev=3 state=0  APC UPS Symmetra: UPS is on battery
sev=3 state=0  APC UPS Symmetra: UPS is on battery
sev=3 state=0  APC UPS Symmetra: UPS is on Smart Boost
sev=3 state=0  APC UPS Symmetra: UPS is on Smart Boost
sev=3 state=0  APC UPS Symmetra: UPS is on Smart Boost
sev=3 state=0  APC UPS Symmetra: UPS is On Smart Trim
sev=3 state=0  APC UPS Symmetra: UPS is On Smart Trim
sev=3 state=0  APC UPS Symmetra: UPS is On Smart Trim
sev=3 state=0  APC UPS Symmetra: UPS is Rebooting
sev=3 state=0  APC UPS Symmetra: UPS is Rebooting
sev=3 state=0  APC UPS Symmetra: UPS is Rebooting
sev=3 state=0  APC UPS Symmetra: UPS is Sleeping Until Power Return
sev=3 state=0  APC UPS Symmetra: UPS is Sleeping Until Power Return
sev=3 state=0  APC UPS Symmetra: UPS is Sleeping Until Power Return
sev=3 state=0  APC UPS Symmetra: UPS is Software Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Software Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Software Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Switched Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Switched Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Switched Bypass
sev=3 state=0  APC UPS Symmetra: UPS is Timed Sleeping
sev=3 state=0  APC UPS Symmetra: UPS is Timed Sleeping
sev=3 state=0  APC UPS Symmetra: UPS is Timed Sleeping
sev=1 state=0  APC UPS: System name has changed
sev=4 state=0  APC UPS: Unacceptable input frequency
sev=4 state=0  APC UPS: Unacceptable input voltage
sev=3 state=0  APC UPS: UPS is Emergency Static Bypass
sev=3 state=0  APC UPS: UPS is Hardware Failure Bypass
sev=3 state=0  APC UPS: UPS is Off
sev=3 state=0  APC UPS: UPS is on battery
sev=3 state=0  APC UPS: UPS is on Smart Boost
sev=3 state=0  APC UPS: UPS is On Smart Trim
sev=3 state=0  APC UPS: UPS is Rebooting
sev=3 state=0  APC UPS: UPS is Sleeping Until Power Return
sev=3 state=0  APC UPS: UPS is Software Bypass
sev=3 state=0  APC UPS: UPS is Switched Bypass
sev=3 state=0  APC UPS: UPS is Timed Sleeping
sev=2 state=0  Arista: High CPU utilization
sev=2 state=0  Arista: High ICMP ping loss
sev=2 state=0  Arista: High ICMP ping response time
sev=2 state=0  Arista: Host has been restarted
sev=2 state=0  Arista: No SNMP data collection
sev=1 state=0  Arista: System name has changed
sev=4 state=0  Arista: Unavailable by ICMP ping
sev=2 state=0  Aruba: High ICMP ping loss
sev=2 state=0  Aruba: High ICMP ping response time
sev=2 state=0  Aruba: Host has been restarted
sev=2 state=0  Aruba: No SNMP data collection
sev=1 state=0  Aruba: System name has changed
sev=4 state=0  Aruba: Unavailable by ICMP ping
sev=1 state=0  Asterisk: Configuration has been reloaded
sev=2 state=0  Asterisk: Failed to fetch AMI page
sev=1 state=0  Asterisk: Service has been restarted
sev=3 state=0  Asterisk: Service is down
sev=2 state=0  Asterisk: Service response time is too high
sev=2 state=0  Asterisk: Total number of active channels of IAX trunks is too high
sev=2 state=0  Asterisk: Total number of active channels of PJSIP trunks is too high
sev=2 state=0  Asterisk: Total number of active channels of SIP trunks is too high
sev=1 state=0  Asterisk: Version has changed
sev=2 state=0  AWS Backup vault: Copy job has appeared
sev=3 state=0  AWS Backup vault: Restore job has appeared
sev=2 state=0  AWS EC2: Byte Credit balance is too low
sev=2 state=0  AWS EC2: Failed to get alarms data
sev=2 state=0  AWS EC2: Failed to get metrics data
sev=2 state=0  AWS EC2: Failed to get volumes info
sev=2 state=0  AWS EC2: High CPU utilization
sev=2 state=0  AWS EC2: Instance CPU Credit balance is too low
sev=2 state=0  AWS EC2: Instance has spent too many CPU surplus credits
sev=3 state=0  AWS EC2: Instance status check failed
sev=2 state=0  AWS EC2: I/O Credit balance is too low
sev=3 state=0  AWS EC2: System status check failed
sev=2 state=0  AWS ECS Cluster: Failed to get alarms data
sev=2 state=0  AWS ECS Cluster: Failed to get metrics data
sev=2 state=0  AWS ECS Cluster: High CPU utilization
sev=2 state=0  AWS ECS Cluster: High memory utilization
sev=2 state=0  AWS ECS Serverless: Failed to get alarms data
sev=2 state=0  AWS ECS Serverless: Failed to get metrics data
sev=2 state=0  AWS ECS Serverless: High CPU utilization
sev=2 state=0  AWS ECS Serverless: High memory utilization
sev=2 state=0  AWS ELB ALB: Failed to get alarms data
sev=2 state=0  AWS ELB ALB: Failed to get metrics data
sev=2 state=0  AWS ELB ALB: Too many HTTP 4XX error codes
sev=2 state=0  AWS ELB ALB: Too many HTTP 5XX error codes
sev=2 state=0  AWS ELB NLB: Failed to get alarms data
sev=2 state=0  AWS ELB NLB: Failed to get metrics data
sev=2 state=0  AWS Lambda: Failed to get alarms data
sev=2 state=0  AWS Lambda: Failed to get metrics data
sev=2 state=0  AWS RDS: Burst balance is too low
sev=2 state=0  AWS RDS: Byte Credit balance is too low
sev=2 state=0  AWS RDS: Failed to get alarms data
sev=2 state=0  AWS RDS: Failed to get events data
sev=2 state=0  AWS RDS: Failed to get instance data
sev=2 state=0  AWS RDS: Failed to get metrics data
sev=2 state=0  AWS RDS: High CPU utilization
sev=2 state=0  AWS RDS: Instance CPU Credit balance is too low
sev=2 state=0  AWS RDS: I/O Credit balance is too low
sev=3 state=0  AWS RDS: Read replica in error state
sev=2 state=0  AWS S3: Failed to get alarms data
sev=2 state=0  AWS S3: Failed to get metrics data
sev=3 state=0  Azure backup jobs: Azure vault is degraded
sev=2 state=0  Azure backup jobs: Azure vault is in unknown state
sev=4 state=0  Azure backup jobs: Azure vault is unavailable
sev=1 state=0  Azure backup jobs: Backup configuration job has appeared
sev=2 state=0  Azure backup jobs: Backup data deletion job has appeared
sev=3 state=0  Azure backup jobs: Restore job has appeared
sev=3 state=0  Azure backup jobs: There are errors in requests to API
sev=2 state=0  Azure Cosmos DB: Cosmos DB for MongoDB account: Availability is low
sev=3 state=0  Azure Cosmos DB: There are errors in requests to API
sev=3 state=0  Azure Cost: There are errors in requests to API
sev=3 state=0  Azure Cost: There are errors in requests to API
sev=4 state=0  Azure MSSQL DTU: High CPU utilization
sev=4 state=0  Azure MSSQL DTU: High DTU utilization
sev=3 state=0  Azure MSSQL DTU: Microsoft SQL database is degraded
sev=2 state=0  Azure MSSQL DTU: Microsoft SQL database is in unknown state
sev=4 state=0  Azure MSSQL DTU: Microsoft SQL database is unavailable
sev=3 state=0  Azure MSSQL DTU: Storage space is critically low
sev=2 state=0  Azure MSSQL DTU: Storage space is low
sev=3 state=0  Azure MSSQL DTU: There are errors in requests to API
sev=4 state=0  Azure MSSQL: High CPU utilization
sev=3 state=0  Azure MSSQL: Microsoft SQL database is degraded
sev=2 state=0  Azure MSSQL: Microsoft SQL database is in unknown state
sev=4 state=0  Azure MSSQL: Microsoft SQL database is unavailable
sev=4 state=0  Azure MSSQL Serverless: High CPU utilization
sev=3 state=0  Azure MSSQL Serverless: Microsoft SQL database is degraded
sev=2 state=0  Azure MSSQL Serverless: Microsoft SQL database is in unknown state
sev=4 state=0  Azure MSSQL Serverless: Microsoft SQL database is unavailable
sev=3 state=0  Azure MSSQL Serverless: Storage space is critically low
sev=2 state=0  Azure MSSQL Serverless: Storage space is low
sev=3 state=0  Azure MSSQL Serverless: There are errors in requests to API
sev=3 state=0  Azure MSSQL: Storage space is critically low
sev=2 state=0  Azure MSSQL: Storage space is low
sev=3 state=0  Azure MSSQL: There are errors in requests to API
sev=4 state=0  Azure MySQL Flexible: High CPU utilization
sev=3 state=0  Azure MySQL Flexible: MySQL server is degraded
sev=2 state=0  Azure MySQL Flexible: MySQL server is in unknown state
sev=4 state=0  Azure MySQL Flexible: MySQL server is unavailable
sev=3 state=0  Azure MySQL Flexible: Server has aborted connections
sev=3 state=0  Azure MySQL Flexible: Storage space is critically low
sev=2 state=0  Azure MySQL Flexible: Storage space is low
sev=3 state=0  Azure MySQL Flexible: There are errors in requests to API
sev=4 state=0  Azure MySQL Single: High CPU utilization
sev=3 state=0  Azure MySQL Single: High memory utilization
sev=3 state=0  Azure MySQL Single: MySQL server is degraded
sev=2 state=0  Azure MySQL Single: MySQL server is in unknown state
sev=4 state=0  Azure MySQL Single: MySQL server is unavailable
sev=3 state=0  Azure MySQL Single: Server has failed connections
sev=3 state=0  Azure MySQL Single: Storage space is critically low
sev=2 state=0  Azure MySQL Single: Storage space is low
sev=3 state=0  Azure MySQL Single: There are errors in requests to API
sev=4 state=0  Azure PostgreSQL Flexible: High CPU utilization
sev=3 state=0  Azure PostgreSQL Flexible: High memory utilization
sev=3 state=0  Azure PostgreSQL Flexible: PostgreSQL server is degraded
sev=2 state=0  Azure PostgreSQL Flexible: PostgreSQL server is in unknown state
sev=4 state=0  Azure PostgreSQL Flexible: PostgreSQL server is unavailable
sev=3 state=0  Azure PostgreSQL Flexible: Storage space is critically low
sev=2 state=0  Azure PostgreSQL Flexible: Storage space is low
sev=3 state=0  Azure PostgreSQL Flexible: There are errors in requests to API
sev=4 state=0  Azure PostgreSQL Single: High CPU utilization
sev=3 state=0  Azure PostgreSQL Single: High memory utilization
sev=3 state=0  Azure PostgreSQL Single: PostgreSQL server is degraded
sev=2 state=0  Azure PostgreSQL Single: PostgreSQL server is in unknown state
sev=4 state=0  Azure PostgreSQL Single: PostgreSQL server is unavailable
sev=3 state=0  Azure PostgreSQL Single: Storage space is critically low
sev=2 state=0  Azure PostgreSQL Single: Storage space is low
sev=3 state=0  Azure PostgreSQL Single: There are errors in requests to API
sev=3 state=0  Azure SQL instance: Azure SQL managed instance is degraded
sev=2 state=0  Azure SQL instance: Azure SQL managed instance is in unknown state
sev=4 state=0  Azure SQL instance: Azure SQL managed instance is unavailable
sev=3 state=0  Azure SQL instance: Critically high CPU utilization
sev=2 state=0  Azure SQL instance: High CPU utilization
sev=3 state=0  Azure SQL instance: Instance collation has changed
sev=2 state=0  Azure SQL instance: Instance provisioning state has changed
sev=2 state=0  Azure SQL instance: Instance state has changed
sev=3 state=0  Azure SQL instance: Storage free space is critically low
sev=2 state=0  Azure SQL instance: Storage free space is low
sev=3 state=0  Azure SQL instance: There are errors in requests to API
sev=3 state=0  Azure: There are errors in requests to API
sev=3 state=0  Azure: There are errors in storages requests to API
sev=4 state=0  Azure VM: High CPU utilization
sev=4 state=0  Azure VM Scale: High amount of VMs in the scale set
sev=4 state=0  Azure VM Scale: High CPU utilization
sev=3 state=0  Azure VM Scale: There are errors in requests to API
sev=3 state=0  Azure VM Scale: Virtual machine scale set is degraded
sev=2 state=0  Azure VM Scale: Virtual machine scale set is in unknown state
sev=4 state=0  Azure VM Scale: Virtual machine scale set is unavailable
sev=3 state=0  Azure VM: There are errors in requests to API
sev=3 state=0  Azure VM: Virtual machine is degraded
sev=2 state=0  Azure VM: Virtual machine is in unknown state
sev=4 state=0  Azure VM: Virtual machine is unavailable
sev=1 state=0  Brocade FC: Device has been replaced
sev=1 state=0  Brocade FC: Firmware has changed
sev=2 state=0  Brocade FC: High CPU utilization
sev=2 state=0  Brocade FC: High ICMP ping loss
sev=2 state=0  Brocade FC: High ICMP ping response time
sev=3 state=0  Brocade FC: High memory utilization
sev=2 state=0  Brocade FC: Host has been restarted
sev=2 state=0  Brocade FC: No SNMP data collection
sev=1 state=0  Brocade FC: System name has changed
sev=4 state=0  Brocade FC: System status is in critical state
sev=2 state=0  Brocade FC: System status is in warning state
sev=4 state=0  Brocade FC: Unavailable by ICMP ping
sev=1 state=0  Brocade Nonstackable: Device has been replaced
sev=1 state=0  Brocade Nonstackable: Firmware has changed
sev=2 state=0  Brocade Nonstackable: High CPU utilization
sev=2 state=0  Brocade Nonstackable: High ICMP ping loss
sev=2 state=0  Brocade Nonstackable: High ICMP ping response time
sev=3 state=0  Brocade Nonstackable: High memory utilization
sev=2 state=0  Brocade Nonstackable: Host has been restarted
sev=2 state=0  Brocade Nonstackable: No SNMP data collection
sev=1 state=0  Brocade Nonstackable: System name has changed
sev=4 state=0  Brocade Nonstackable: Unavailable by ICMP ping
sev=1 state=0  Brocade Stackable: Firmware has changed
sev=2 state=0  Brocade Stackable: High CPU utilization
sev=2 state=0  Brocade Stackable: High ICMP ping loss
sev=2 state=0  Brocade Stackable: High ICMP ping response time
sev=3 state=0  Brocade Stackable: High memory utilization
sev=2 state=0  Brocade Stackable: Host has been restarted
sev=2 state=0  Brocade Stackable: No SNMP data collection
sev=1 state=0  Brocade Stackable: System name has changed
sev=4 state=0  Brocade Stackable: Unavailable by ICMP ping
sev=3 state=1  Central log error from control (LR3 1.c)
sev=3 state=1  Central log error from master (LR3 1.c)
sev=3 state=1  Central log error from slave01 (LR3 1.c)
sev=3 state=1  Central log error from slave02 (LR3 1.c)
sev=3 state=1  Central log error from slave03 (LR3 1.c)
sev=3 state=0  Ceph: Can not connect to cluster
sev=3 state=0  Ceph: Cluster in ERROR state
sev=2 state=0  Ceph: Cluster in WARNING state
sev=1 state=0  Ceph: Minimum monitor release version has changed
sev=1 state=0  Certificate: Fingerprint has changed
sev=1 state=0  Certificate: Fingerprint has changed
sev=2 state=0  Certificate: SSL certificate expires soon
sev=2 state=0  Certificate: SSL certificate expires soon
sev=4 state=0  Certificate: SSL certificate is invalid
sev=4 state=0  Certificate: SSL certificate is invalid
sev=1 state=0  Check Point: Device has been replaced
sev=1 state=0  Check Point: Device has been restarted
sev=2 state=0  Check Point: High CPU utilization
sev=2 state=0  Check Point: High ICMP ping loss
sev=2 state=0  Check Point: High ICMP ping response time
sev=3 state=0  Check Point: High memory utilization
sev=3 state=0  Check Point: Load average is too high
sev=2 state=0  Check Point: No SNMP data collection
sev=1 state=0  Check Point: System name has changed
sev=4 state=0  Check Point: Unavailable by ICMP ping
sev=2 state=0  Ciena: CPU utilization state abnormal (15m)
sev=1 state=0  Ciena: Device has been replaced
sev=2 state=0  Ciena: High CPU utilization
sev=2 state=0  Ciena: High CPU utilization (last 15m)
sev=2 state=0  Ciena: High ICMP ping loss
sev=2 state=0  Ciena: High ICMP ping response time
sev=3 state=0  Ciena: High memory utilization
sev=2 state=0  Ciena: Host has been restarted
sev=2 state=0  Ciena: No SNMP data collection
sev=1 state=0  Ciena: System name has changed
sev=4 state=0  Ciena: Unavailable by ICMP ping
sev=1 state=0  Cisco ASAv: Host has been restarted
sev=2 state=0  Cisco ASAv: No SNMP data collection
sev=1 state=0  Cisco Catalyst 3750V2-24FS: Device has been replaced
sev=2 state=0  Cisco Catalyst 3750V2-24FS: High ICMP ping loss
sev=2 state=0  Cisco Catalyst 3750V2-24FS: High ICMP ping response time
sev=2 state=0  Cisco Catalyst 3750V2-24FS: Host has been restarted
sev=2 state=0  Cisco Catalyst 3750V2-24FS: No SNMP data collection
sev=1 state=0  Cisco Catalyst 3750V2-24FS: Operating system description has changed
sev=1 state=0  Cisco Catalyst 3750V2-24FS: System name has changed
sev=4 state=0  Cisco Catalyst 3750V2-24FS: Unavailable by ICMP ping
sev=1 state=0  Cisco Catalyst 3750V2-24PS: Device has been replaced
sev=2 state=0  Cisco Catalyst 3750V2-24PS: High ICMP ping loss
sev=2 state=0  Cisco Catalyst 3750V2-24PS: High ICMP ping response time
sev=2 state=0  Cisco Catalyst 3750V2-24PS: Host has been restarted
sev=2 state=0  Cisco Catalyst 3750V2-24PS: No SNMP data collection
sev=1 state=0  Cisco Catalyst 3750V2-24PS: Operating system description has changed
sev=1 state=0  Cisco Catalyst 3750V2-24PS: System name has changed
sev=4 state=0  Cisco Catalyst 3750V2-24PS: Unavailable by ICMP ping
sev=1 state=0  Cisco Catalyst 3750V2-24TS: Device has been replaced
sev=2 state=0  Cisco Catalyst 3750V2-24TS: High ICMP ping loss
sev=2 state=0  Cisco Catalyst 3750V2-24TS: High ICMP ping response time
sev=2 state=0  Cisco Catalyst 3750V2-24TS: Host has been restarted
sev=2 state=0  Cisco Catalyst 3750V2-24TS: No SNMP data collection
sev=1 state=0  Cisco Catalyst 3750V2-24TS: Operating system description has changed
sev=1 state=0  Cisco Catalyst 3750V2-24TS: System name has changed
sev=4 state=0  Cisco Catalyst 3750V2-24TS: Unavailable by ICMP ping
sev=1 state=0  Cisco Catalyst 3750V2-48PS: Device has been replaced
sev=2 state=0  Cisco Catalyst 3750V2-48PS: High ICMP ping loss
sev=2 state=0  Cisco Catalyst 3750V2-48PS: High ICMP ping response time
sev=2 state=0  Cisco Catalyst 3750V2-48PS: Host has been restarted
sev=2 state=0  Cisco Catalyst 3750V2-48PS: No SNMP data collection
sev=1 state=0  Cisco Catalyst 3750V2-48PS: Operating system description has changed
sev=1 state=0  Cisco Catalyst 3750V2-48PS: System name has changed
sev=4 state=0  Cisco Catalyst 3750V2-48PS: Unavailable by ICMP ping
sev=1 state=0  Cisco Catalyst 3750V2-48TS: Device has been replaced
sev=2 state=0  Cisco Catalyst 3750V2-48TS: High ICMP ping loss
sev=2 state=0  Cisco Catalyst 3750V2-48TS: High ICMP ping response time
sev=2 state=0  Cisco Catalyst 3750V2-48TS: Host has been restarted
sev=2 state=0  Cisco Catalyst 3750V2-48TS: No SNMP data collection
sev=1 state=0  Cisco Catalyst 3750V2-48TS: Operating system description has changed
sev=1 state=0  Cisco Catalyst 3750V2-48TS: System name has changed
sev=4 state=0  Cisco Catalyst 3750V2-48TS: Unavailable by ICMP ping
sev=1 state=0  Cisco IOS: Device has been replaced
sev=1 state=0  Cisco IOS: Device has been replaced
sev=1 state=0  Cisco IOS: Device has been replaced
sev=2 state=0  Cisco IOS: High CPU utilization
sev=2 state=0  Cisco IOS: High ICMP ping loss
sev=2 state=0  Cisco IOS: High ICMP ping loss
sev=2 state=0  Cisco IOS: High ICMP ping loss
sev=2 state=0  Cisco IOS: High ICMP ping response time
sev=2 state=0  Cisco IOS: High ICMP ping response time
sev=2 state=0  Cisco IOS: High ICMP ping response time
sev=2 state=0  Cisco IOS: Host has been restarted
sev=2 state=0  Cisco IOS: Host has been restarted
sev=2 state=0  Cisco IOS: Host has been restarted
sev=2 state=0  Cisco IOS: No SNMP data collection
sev=2 state=0  Cisco IOS: No SNMP data collection
sev=2 state=0  Cisco IOS: No SNMP data collection
sev=1 state=0  Cisco IOS: Operating system description has changed
sev=1 state=0  Cisco IOS: Operating system description has changed
sev=1 state=0  Cisco IOS: Operating system description has changed
sev=1 state=0  Cisco IOS: System name has changed
sev=1 state=0  Cisco IOS: System name has changed
sev=1 state=0  Cisco IOS: System name has changed
sev=4 state=0  Cisco IOS: Unavailable by ICMP ping
sev=4 state=0  Cisco IOS: Unavailable by ICMP ping
sev=4 state=0  Cisco IOS: Unavailable by ICMP ping
sev=1 state=0  Cisco Nexus 9000: Device has been replaced
sev=2 state=0  Cisco Nexus 9000: Device has been restarted or reinitialized
sev=2 state=0  Cisco Nexus 9000: High ICMP ping loss
sev=2 state=0  Cisco Nexus 9000: High ICMP ping response time
sev=2 state=0  Cisco Nexus 9000: No SNMP data collection
sev=1 state=0  Cisco Nexus 9000: Operating system description has changed
sev=1 state=0  Cisco Nexus 9000: System name has changed
sev=4 state=0  Cisco Nexus 9000: Unavailable by ICMP ping
sev=3 state=0  Cisco SD-WAN: Authentication has failed
sev=2 state=0  Cisco SD-WAN: Device certificate is invalid
sev=1 state=0  Cisco SD-WAN: Device has been replaced
sev=1 state=0  Cisco SD-WAN: Device has been restarted
sev=2 state=0  Cisco SD-WAN: Device is not reachable
sev=3 state=0  Cisco SD-WAN: Device state is not green
sev=2 state=0  Cisco SD-WAN: High CPU utilization
sev=3 state=0  Cisco SD-WAN: High memory utilization
sev=3 state=0  Cisco SD-WAN: Lack of available memory
sev=3 state=0  Cisco SD-WAN: Load average is too high
sev=1 state=0  Cisco SD-WAN: Operating system description has changed
sev=1 state=0  Cisco SD-WAN: System name has changed
sev=2 state=0  Cisco SD-WAN: There are errors in the 'Get device data' metric
sev=2 state=0  Cisco SD-WAN: There are errors in the 'Get devices' metric
sev=2 state=0  Cisco SD-WAN: There are errors in the 'Get interfaces data' metric
sev=2 state=0  Cisco SD-WAN: There are errors in the 'Get routes data' metric
sev=1 state=0  Cisco Secure FTD: Device has been replaced
sev=1 state=0  Cisco Secure FTD: Device has been restarted
sev=2 state=0  Cisco Secure FTD: High CPU utilization
sev=3 state=0  Cisco Secure FTD: High memory utilization
sev=2 state=0  Cisco Secure FTD: There are errors in the 'Get device metrics' metric
sev=2 state=0  Cisco Secure FTD: There are errors in the 'Get operational metrics' metric
sev=2 state=0  Cisco UCS: High ICMP ping loss
sev=2 state=0  Cisco UCS: High ICMP ping response time
sev=2 state=0  Cisco UCS: Host has been restarted
sev=2 state=0  Cisco UCS Manager: Host has been restarted
sev=2 state=0  Cisco UCS Manager: No SNMP data collection
sev=1 state=0  Cisco UCS Manager: System name has changed
sev=2 state=0  Cisco UCS: No SNMP data collection
sev=1 state=0  Cisco UCS: System name has changed
sev=4 state=0  Cisco UCS: Unavailable by ICMP ping
sev=1 state=0  ClickHouse: Configuration has been changed
sev=2 state=0  ClickHouse: Failed to fetch info data
sev=1 state=0  ClickHouse: Host has been restarted
sev=3 state=0  ClickHouse: Port {$CLICKHOUSE.PORT} is unavailable
sev=2 state=0  ClickHouse: Replication lag is too high
sev=3 state=0  ClickHouse: Service is down
sev=3 state=0  ClickHouse: There are queries running is long
sev=2 state=0  ClickHouse: Too many distributed files to insert
sev=2 state=0  ClickHouse: Too many MergeTree parts
sev=2 state=0  ClickHouse: Too many network errors
sev=2 state=0  ClickHouse: Too many throttled insert queries
sev=2 state=0  ClickHouse: Too many ZooKeeper sessions opened
sev=1 state=0  ClickHouse: Version has changed
sev=2 state=0  Cloudflare: Cached bandwidth is too low
sev=3 state=0  Cloudflare: Ratio of non-2xx responses is too high
sev=2 state=0  CockroachDB: CA certificate expires soon
sev=2 state=0  CockroachDB: Clock offset is too high
sev=2 state=0  CockroachDB: Current number of open files is too high
sev=2 state=0  CockroachDB: Failed to fetch node data
sev=2 state=0  CockroachDB: Node certificate expires soon
sev=1 state=0  CockroachDB: Node has been restarted
sev=2 state=0  CockroachDB: Node is not executing SQL
sev=3 state=0  CockroachDB: Node is not ready
sev=3 state=0  CockroachDB: Node is unhealthy
sev=3 state=0  CockroachDB: Service is down
sev=2 state=0  CockroachDB: SQL statements errors rate is too high
sev=1 state=0  CockroachDB: Version has changed
sev=4 state=0  Control-M: Server disconnected
sev=4 state=0  Control-M: Server error
sev=4 state=0  Control-M: Server is down
sev=1 state=0  Control-M: Server version has changed
sev=2 state=0  Dell Force S-Series: High ICMP ping loss
sev=2 state=0  Dell Force S-Series: High ICMP ping response time
sev=2 state=0  Dell Force S-Series: Host has been restarted
sev=2 state=0  Dell Force S-Series: No SNMP data collection
sev=1 state=0  Dell Force S-Series: System name has changed
sev=4 state=0  Dell Force S-Series: Unavailable by ICMP ping
sev=1 state=0  Dell iDRAC: Device has been replaced
sev=1 state=0  Dell iDRAC: Firmware has changed
sev=2 state=0  Dell iDRAC: Host has been restarted
sev=3 state=0  Dell iDRAC: Memory amount has changed
sev=2 state=0  Dell iDRAC: No SNMP data collection
sev=1 state=0  Dell iDRAC: Operating system description has changed
sev=4 state=0  Dell iDRAC: System is in unrecoverable state
sev=1 state=0  Dell iDRAC: System name has changed
sev=3 state=0  Dell iDRAC: System status is in critical state
sev=2 state=0  Dell iDRAC: System status is in warning state
sev=2 state=0  Dell R660: CPU utilization is high
sev=4 state=0  Dell R660: CPU utilization is too high
sev=1 state=0  Dell R660: Device has been replaced
sev=1 state=0  Dell R660: Device has been replaced
sev=1 state=0  Dell R660: Firmware has changed
sev=1 state=0  Dell R660: Firmware has changed
sev=2 state=0  Dell R660: Host has been restarted
sev=2 state=0  Dell R660: IO utilization is high
sev=4 state=0  Dell R660: IO utilization is too high
sev=3 state=0  Dell R660: Memory amount has changed
sev=2 state=0  Dell R660: Memory utilization is high
sev=4 state=0  Dell R660: Memory utilization is too high
sev=2 state=0  Dell R660: No SNMP data collection
sev=1 state=0  Dell R660: Operating system description has changed
sev=4 state=0  Dell R660: Redfish API service is unavailable
sev=3 state=0  Dell R660: Server is in a critical state
sev=2 state=0  Dell R660: Server is in a warning state
sev=4 state=0  Dell R660: System is in unrecoverable state
sev=1 state=0  Dell R660: System name has changed
sev=3 state=0  Dell R660: System status is in critical state
sev=2 state=0  Dell R660: System status is in warning state
sev=2 state=0  Dell R660: SYS utilization is high
sev=4 state=0  Dell R660: SYS utilization is too high
sev=2 state=0  Dell R720: CPU utilization is high
sev=4 state=0  Dell R720: CPU utilization is too high
sev=1 state=0  Dell R720: Device has been replaced
sev=1 state=0  Dell R720: Device has been replaced
sev=1 state=0  Dell R720: Firmware has changed
sev=1 state=0  Dell R720: Firmware has changed
sev=2 state=0  Dell R720: Host has been restarted
sev=2 state=0  Dell R720: IO utilization is high
sev=4 state=0  Dell R720: IO utilization is too high
sev=3 state=0  Dell R720: Memory amount has changed
sev=2 state=0  Dell R720: Memory utilization is high
sev=4 state=0  Dell R720: Memory utilization is too high
sev=2 state=0  Dell R720: No SNMP data collection
sev=1 state=0  Dell R720: Operating system description has changed
sev=4 state=0  Dell R720: Redfish API service is unavailable
sev=3 state=0  Dell R720: Server is in a critical state
sev=2 state=0  Dell R720: Server is in a warning state
sev=4 state=0  Dell R720: System is in unrecoverable state
sev=1 state=0  Dell R720: System name has changed
sev=3 state=0  Dell R720: System status is in critical state
sev=2 state=0  Dell R720: System status is in warning state
sev=2 state=0  Dell R720: SYS utilization is high
sev=4 state=0  Dell R720: SYS utilization is too high
sev=2 state=0  Dell R740: CPU utilization is high
sev=4 state=0  Dell R740: CPU utilization is too high
sev=1 state=0  Dell R740: Device has been replaced
sev=1 state=0  Dell R740: Device has been replaced
sev=1 state=0  Dell R740: Firmware has changed
sev=1 state=0  Dell R740: Firmware has changed
sev=2 state=0  Dell R740: Host has been restarted
sev=2 state=0  Dell R740: IO utilization is high
sev=4 state=0  Dell R740: IO utilization is too high
sev=3 state=0  Dell R740: Memory amount has changed
sev=2 state=0  Dell R740: Memory utilization is high
sev=4 state=0  Dell R740: Memory utilization is too high
sev=2 state=0  Dell R740: No SNMP data collection
sev=1 state=0  Dell R740: Operating system description has changed
sev=4 state=0  Dell R740: Redfish API service is unavailable
sev=3 state=0  Dell R740: Server is in a critical state
sev=2 state=0  Dell R740: Server is in a warning state
sev=4 state=0  Dell R740: System is in unrecoverable state
sev=1 state=0  Dell R740: System name has changed
sev=3 state=0  Dell R740: System status is in critical state
sev=2 state=0  Dell R740: System status is in warning state
sev=2 state=0  Dell R740: SYS utilization is high
sev=4 state=0  Dell R740: SYS utilization is too high
sev=2 state=0  Dell R750: CPU utilization is high
sev=4 state=0  Dell R750: CPU utilization is too high
sev=1 state=0  Dell R750: Device has been replaced
sev=1 state=0  Dell R750: Device has been replaced
sev=1 state=0  Dell R750: Firmware has changed
sev=1 state=0  Dell R750: Firmware has changed
sev=2 state=0  Dell R750: Host has been restarted
sev=2 state=0  Dell R750: IO utilization is high
sev=4 state=0  Dell R750: IO utilization is too high
sev=3 state=0  Dell R750: Memory amount has changed
sev=2 state=0  Dell R750: Memory utilization is high
sev=4 state=0  Dell R750: Memory utilization is too high
sev=2 state=0  Dell R750: No SNMP data collection
sev=1 state=0  Dell R750: Operating system description has changed
sev=4 state=0  Dell R750: Redfish API service is unavailable
sev=3 state=0  Dell R750: Server is in a critical state
sev=2 state=0  Dell R750: Server is in a warning state
sev=4 state=0  Dell R750: System is in unrecoverable state
sev=1 state=0  Dell R750: System name has changed
sev=3 state=0  Dell R750: System status is in critical state
sev=2 state=0  Dell R750: System status is in warning state
sev=2 state=0  Dell R750: SYS utilization is high
sev=4 state=0  Dell R750: SYS utilization is too high
sev=2 state=0  Dell R820: CPU utilization is high
sev=4 state=0  Dell R820: CPU utilization is too high
sev=1 state=0  Dell R820: Device has been replaced
sev=1 state=0  Dell R820: Device has been replaced
sev=1 state=0  Dell R820: Firmware has changed
sev=1 state=0  Dell R820: Firmware has changed
sev=2 state=0  Dell R820: Host has been restarted
sev=2 state=0  Dell R820: IO utilization is high
sev=4 state=0  Dell R820: IO utilization is too high
sev=3 state=0  Dell R820: Memory amount has changed
sev=2 state=0  Dell R820: Memory utilization is high
sev=4 state=0  Dell R820: Memory utilization is too high
sev=2 state=0  Dell R820: No SNMP data collection
sev=1 state=0  Dell R820: Operating system description has changed
sev=4 state=0  Dell R820: Redfish API service is unavailable
sev=3 state=0  Dell R820: Server is in a critical state
sev=2 state=0  Dell R820: Server is in a warning state
sev=4 state=0  Dell R820: System is in unrecoverable state
sev=1 state=0  Dell R820: System name has changed
sev=3 state=0  Dell R820: System status is in critical state
sev=2 state=0  Dell R820: System status is in warning state
sev=2 state=0  Dell R820: SYS utilization is high
sev=4 state=0  Dell R820: SYS utilization is too high
sev=2 state=0  Dell R840: CPU utilization is high
sev=4 state=0  Dell R840: CPU utilization is too high
sev=1 state=0  Dell R840: Device has been replaced
sev=1 state=0  Dell R840: Device has been replaced
sev=1 state=0  Dell R840: Firmware has changed
sev=1 state=0  Dell R840: Firmware has changed
sev=2 state=0  Dell R840: Host has been restarted
sev=2 state=0  Dell R840: IO utilization is high
sev=4 state=0  Dell R840: IO utilization is too high
sev=3 state=0  Dell R840: Memory amount has changed
sev=2 state=0  Dell R840: Memory utilization is high
sev=4 state=0  Dell R840: Memory utilization is too high
sev=2 state=0  Dell R840: No SNMP data collection
sev=1 state=0  Dell R840: Operating system description has changed
sev=4 state=0  Dell R840: Redfish API service is unavailable
sev=3 state=0  Dell R840: Server is in a critical state
sev=2 state=0  Dell R840: Server is in a warning state
sev=4 state=0  Dell R840: System is in unrecoverable state
sev=1 state=0  Dell R840: System name has changed
sev=3 state=0  Dell R840: System status is in critical state
sev=2 state=0  Dell R840: System status is in warning state
sev=2 state=0  Dell R840: SYS utilization is high
sev=4 state=0  Dell R840: SYS utilization is too high
sev=1 state=0  D-Link DES 7200: Firmware has changed
sev=2 state=0  D-Link DES 7200: High CPU utilization
sev=2 state=0  D-Link DES 7200: High ICMP ping loss
sev=2 state=0  D-Link DES 7200: High ICMP ping response time
sev=2 state=0  D-Link DES 7200: Host has been restarted
sev=2 state=0  D-Link DES 7200: No SNMP data collection
sev=1 state=0  D-Link DES 7200: Operating system description has changed
sev=1 state=0  D-Link DES 7200: System name has changed
sev=4 state=0  D-Link DES 7200: Unavailable by ICMP ping
sev=1 state=0  D-Link DES_DGS Switch: Device has been replaced
sev=1 state=0  D-Link DES_DGS Switch: Firmware has changed
sev=2 state=0  D-Link DES_DGS Switch: High CPU utilization
sev=2 state=0  D-Link DES_DGS Switch: High ICMP ping loss
sev=2 state=0  D-Link DES_DGS Switch: High ICMP ping response time
sev=2 state=0  D-Link DES_DGS Switch: Host has been restarted
sev=2 state=0  D-Link DES_DGS Switch: No SNMP data collection
sev=1 state=0  D-Link DES_DGS Switch: System name has changed
sev=4 state=0  D-Link DES_DGS Switch: Unavailable by ICMP ping
sev=2 state=0  Docker: Failed to fetch info data
sev=3 state=0  Docker: Service is down
sev=1 state=0  Docker: Version has changed
sev=4 state=0  Elasticsearch: Cluster does not have enough space for resharding
sev=4 state=0  Elasticsearch: Cluster does not have enough space (single node)
sev=1 state=0  Elasticsearch: Cluster has been restarted
sev=5 state=0  Elasticsearch: Cluster has only two master nodes
sev=3 state=0  Elasticsearch: Cluster has the initializing shards
sev=3 state=0  Elasticsearch: Cluster has the unassigned shards
sev=4 state=0  Elasticsearch: Health is RED
sev=4 state=0  Elasticsearch: Health is UNKNOWN
sev=3 state=0  Elasticsearch: Health is YELLOW
sev=3 state=0  Elasticsearch: Service is down
sev=2 state=0  Elasticsearch: Service response time is too high
sev=1 state=0  Elasticsearch: The number of nodes within the cluster has decreased
sev=1 state=0  Elasticsearch: The number of nodes within the cluster has increased
sev=2 state=0  Envoy Proxy: Failed to fetch metrics data
sev=3 state=0  Envoy Proxy: Server state is not live
sev=1 state=0  Envoy Proxy: Service has been restarted
sev=2 state=0  Envoy Proxy: SSL certificate expires soon
sev=1 state=0  Etcd: Cluster version has changed
sev=2 state=0  Etcd: Current number of open files is too high
sev=2 state=0  Etcd: Failed to fetch info data
sev=1 state=0  Etcd: Host has been restarted
sev=2 state=0  Etcd: Instance has seen too many leader changes
sev=3 state=0  Etcd: Member has no leader
sev=3 state=0  Etcd: Node healthcheck failed
sev=1 state=0  Etcd: Server version has changed
sev=3 state=0  Etcd: Service is unavailable
sev=2 state=0  Etcd: Too many HTTP requests failures
sev=2 state=0  Etcd: Too many proposal failures
sev=2 state=0  Etcd: Too many proposals are queued to commit
sev=1 state=0  Extreme EXOS: Device has been replaced
sev=1 state=0  Extreme EXOS: Firmware has changed
sev=2 state=0  Extreme EXOS: High CPU utilization
sev=2 state=0  Extreme EXOS: High ICMP ping loss
sev=2 state=0  Extreme EXOS: High ICMP ping response time
sev=2 state=0  Extreme EXOS: Host has been restarted
sev=2 state=0  Extreme EXOS: No SNMP data collection
sev=1 state=0  Extreme EXOS: Operating system description has changed
sev=1 state=0  Extreme EXOS: System name has changed
sev=4 state=0  Extreme EXOS: Temperature is above critical threshold
sev=2 state=0  Extreme EXOS: Temperature is above warning threshold
sev=3 state=0  Extreme EXOS: Temperature is too low
sev=4 state=0  Extreme EXOS: Unavailable by ICMP ping
sev=2 state=0  F5 Big-IP: Changes have been made on the device not sync
sev=1 state=0  F5 Big-IP: Chassis has been replaced
sev=2 state=0  F5 Big-IP: Cluster not in sync
sev=1 state=0  F5 Big-IP: Host has been restarted
sev=2 state=0  F5 Big-IP: No SNMP data collection
sev=2 state=0  F5 Big-IP: The device is inconsistent with the device group
sev=2 state=0  FortiGate: CPU utilization is high
sev=4 state=0  FortiGate: CPU utilization is too high
sev=1 state=0  FortiGate: Device has been replaced
sev=1 state=0  FortiGate: Device has been replaced
sev=1 state=0  FortiGate: Device has been restarted
sev=1 state=0  FortiGate: Device has been restarted
sev=2 state=0  FortiGate: Free disk space is low
sev=2 state=0  FortiGate: Free disk space is low
sev=4 state=0  FortiGate: Free disk space is too low
sev=4 state=0  FortiGate: Free disk space is too low
sev=2 state=0  FortiGate: High CPU utilization
sev=2 state=0  FortiGate: High ICMP ping loss
sev=2 state=0  FortiGate: High ICMP ping response time
sev=3 state=0  FortiGate: High memory utilization
sev=3 state=0  FortiGate: Memory utilization is high
sev=4 state=0  FortiGate: Memory utilization is too high
sev=1 state=0  FortiGate: New available firmware found
sev=2 state=0  FortiGate: No SNMP data collection
sev=3 state=0  FortiGate: Port {$FGATE.API.PORT} is unavailable
sev=1 state=0  FortiGate: System name has changed
sev=1 state=0  FortiGate: System name has changed
sev=2 state=0  FortiGate: There are errors in the 'Get firewall policies data' metric
sev=2 state=0  FortiGate: There are errors in the 'Get firmware info' metric
sev=2 state=0  FortiGate: There are errors in the 'Get interfaces data' metric
sev=2 state=0  FortiGate: There are errors in the 'Get resources data' metric
sev=2 state=0  FortiGate: There are errors in the 'Get SD-WAN data' metric
sev=2 state=0  FortiGate: There are errors in the 'Get service licenses' metric
sev=2 state=0  FortiGate: There are errors in the 'Get system info' metric
sev=4 state=0  FortiGate: Unavailable by ICMP ping
sev=3 state=0  FortiGate: Unexpected response from API
sev=1 state=0  FreeBSD: Configured max number of opened files is too low on {HOST.NAME}
sev=1 state=0  FreeBSD: Configured max number of processes is too low on {HOST.NAME}
sev=2 state=0  FreeBSD: /etc/passwd has been changed on {HOST.NAME}
sev=1 state=0  FreeBSD: Host information was changed on {HOST.NAME}
sev=1 state=0  FreeBSD: {HOST.NAME} has just been restarted
sev=1 state=0  FreeBSD: Hostname was changed on {HOST.NAME}
sev=3 state=0  FreeBSD: Lack of available memory on server {HOST.NAME}
sev=2 state=0  FreeBSD: Lack of free swap space on {HOST.NAME}
sev=2 state=0  FreeBSD: Processor load is too high on {HOST.NAME}
sev=2 state=0  FreeBSD: Too many processes on {HOST.NAME}
sev=2 state=0  FreeBSD: Too many processes running on {HOST.NAME}
sev=3 state=0  FreeBSD: Zabbix agent is not available
sev=3 state=0  GCP: Authorization has failed
sev=3 state=0  GCP Compute Engine Instance: Failed to get the instance state
sev=3 state=0  GCP Compute Engine Instance: High CPU utilization
sev=3 state=0  GCP Compute Engine Instance: High memory utilization
sev=1 state=0  GCP Compute Engine Instance: Instance is in suspended state
sev=2 state=0  GCP Compute Engine Instance: The instance is in repairing state
sev=3 state=0  GCP Compute Engine Instance: The instance is in terminated state
sev=3 state=0  GCP MSSQL: Database engine is down
sev=3 state=0  GCP MSSQL: Disk space is critically low
sev=2 state=0  GCP MSSQL: Disk space is low
sev=3 state=0  GCP MSSQL: Failed to get the instance state
sev=3 state=0  GCP MSSQL: High CPU utilization
sev=4 state=0  GCP MSSQL: High memory utilization
sev=3 state=0  GCP MSSQL: Instance is in failed state
sev=1 state=0  GCP MSSQL: Instance is in maintenance
sev=2 state=0  GCP MSSQL: Instance is in suspended state
sev=3 state=0  GCP MSSQL: Instance is in unknown state
sev=1 state=0  GCP MSSQL: Instance is stopped by the owner
sev=3 state=0  GCP MySQL: Database engine is down
sev=3 state=0  GCP MySQL: Disk space is critically low
sev=2 state=0  GCP MySQL: Disk space is low
sev=3 state=0  GCP MySQL: Failed to get the instance state
sev=3 state=0  GCP MySQL: High CPU utilization
sev=4 state=0  GCP MySQL: High memory utilization
sev=3 state=0  GCP MySQL: Instance is in failed state
sev=1 state=0  GCP MySQL: Instance is in maintenance
sev=2 state=0  GCP MySQL: Instance is in suspended state
sev=3 state=0  GCP MySQL: Instance is in unknown state
sev=1 state=0  GCP MySQL: Instance is stopped by the owner
sev=3 state=0  GCP PostgreSQL: Database engine is down
sev=3 state=0  GCP PostgreSQL: Disk space is critically low
sev=2 state=0  GCP PostgreSQL: Disk space is low
sev=3 state=0  GCP PostgreSQL: Failed to get the instance state
sev=3 state=0  GCP PostgreSQL: High CPU utilization
sev=4 state=0  GCP PostgreSQL: High memory utilization
sev=3 state=0  GCP PostgreSQL: Instance is in failed state
sev=1 state=0  GCP PostgreSQL: Instance is in maintenance
sev=2 state=0  GCP PostgreSQL: Instance is in suspended state
sev=3 state=0  GCP PostgreSQL: Instance is in unknown state
sev=1 state=0  GCP PostgreSQL: Instance is stopped by the owner
sev=2 state=0  Generic by SNMP: High ICMP ping loss
sev=2 state=0  Generic by SNMP: High ICMP ping response time
sev=2 state=0  Generic by SNMP: Host has been restarted
sev=2 state=0  Generic by SNMP: No SNMP data collection
sev=1 state=0  Generic by SNMP: System name has changed
sev=4 state=0  Generic by SNMP: Unavailable by ICMP ping
sev=1 state=0  Generic Java JMX: Compilation: {HOST.NAME} uses suboptimal JIT compiler
sev=2 state=0  Generic Java JMX: Memory: Heap memory usage is high
sev=2 state=0  Generic Java JMX: Memory: Non-Heap memory usage is high
sev=2 state=0  Generic Java JMX: OperatingSystem: Opened file descriptor count is high
sev=3 state=0  Generic Java JMX: OperatingSystem: Process CPU Load is high
sev=1 state=0  Generic Java JMX: Runtime: {HOST.NAME} runs suboptimal VM type
sev=3 state=0  Generic Java JMX: Runtime: JVM is not reachable
sev=2 state=0  GitHub: API request limit utilization is high
sev=3 state=0  GitHub: API request limit utilization is very high
sev=3 state=0  GitHub: No access to repository self-hosted runners
sev=3 state=0  GitHub: There are errors in requests to API
sev=2 state=0  GitHub: The total number of issues has increased
sev=1 state=0  GitHub: The total number of PRs has increased
sev=2 state=0  GitLab: Current number of open files is too high
sev=2 state=0  GitLab: Failed to fetch info data
sev=4 state=0  GitLab: Gitlab instance is not able to accept traffic
sev=4 state=0  GitLab: Liveness check was failed
sev=2 state=0  GitLab: Too many HTTP requests failures
sev=2 state=0  GitLab: Too many Redis cache client exceptions
sev=2 state=0  GitLab: Too many Redis queues client exceptions
sev=2 state=0  GitLab: Too many Redis shared_state client exceptions
sev=1 state=0  GitLab: Version has changed
sev=2 state=0  Hadoop: NameNode: Cluster capacity remaining is low
sev=3 state=0  Hadoop: NameNode: Cluster has DataNodes in Dead state
sev=3 state=0  Hadoop: NameNode: Cluster has missing blocks
sev=3 state=0  Hadoop: NameNode: Cluster has volume failures
sev=2 state=0  Hadoop: NameNode: Failed to fetch NameNode API page
sev=1 state=0  Hadoop: NameNode: Service has been restarted
sev=3 state=0  Hadoop: NameNode: Service is unavailable
sev=2 state=0  Hadoop: NameNode: Service response time is too high
sev=4 state=0  Hadoop: ResourceManager: Cluster has no active NodeManagers
sev=3 state=0  Hadoop: ResourceManager: Cluster has unhealthy NodeManagers
sev=2 state=0  Hadoop: ResourceManager: Failed to fetch ResourceManager API page
sev=1 state=0  Hadoop: ResourceManager: Service has been restarted
sev=3 state=0  Hadoop: ResourceManager: Service is unavailable
sev=2 state=0  Hadoop: ResourceManager: Service response time is too high
sev=1 state=0  HAProxy: Service has been restarted
sev=1 state=0  HAProxy: Service has been restarted
sev=3 state=0  HAProxy: Service is down
sev=3 state=0  HAProxy: Service is down
sev=2 state=0  HAProxy: Service response time is too high
sev=2 state=0  HAProxy: Service response time is too high
sev=1 state=0  HAProxy: Version has changed
sev=1 state=0  HAProxy: Version has changed
sev=1 state=0  HashiCorp Consul Cluster: Leader has been changed
sev=3 state=0  HashiCorp Consul Cluster: One or more nodes in cluster in 'critical' state
sev=2 state=0  HashiCorp Consul Cluster: One or more nodes in cluster in 'warning' state
sev=2 state=0  HashiCorp Consul Node: Current number of open files is too high
sev=2 state=0  HashiCorp Consul Node: Failed to get local services
sev=3 state=0  HashiCorp Consul Node: Node's health score is critical
sev=2 state=0  HashiCorp Consul Node: Node's health score is warning
sev=1 state=0  HashiCorp Consul Node: Version has been changed
sev=3 state=0  HashiCorp Nomad Client: Allocations API connection has failed
sev=3 state=0  HashiCorp Nomad Client: High CPU utilization
sev=3 state=0  HashiCorp Nomad Client: High memory utilization
sev=3 state=0  HashiCorp Nomad Client: Monitoring API connection has failed
sev=3 state=0  HashiCorp Nomad: Client nodes API connection has failed
sev=3 state=0  HashiCorp Nomad Client: Nodes API connection has failed
sev=1 state=0  HashiCorp Nomad Client: Nomad client version has changed
sev=2 state=0  HashiCorp Nomad Client: OOM killed allocations found
sev=3 state=0  HashiCorp Nomad Client: Service [rpc] is down
sev=3 state=0  HashiCorp Nomad Client: Service [serf] is down
sev=2 state=0  HashiCorp Nomad Client: The host has been restarted
sev=3 state=0  HashiCorp Nomad Server: Autopilot is unhealthy
sev=2 state=0  HashiCorp Nomad Server: Autopilot redundancy is low
sev=1 state=0  HashiCorp Nomad Server: Cluster role has changed
sev=2 state=0  HashiCorp Nomad Server: Current number of open files is too high
sev=2 state=0  HashiCorp Nomad Server: Dead jobs found
sev=3 state=0  HashiCorp Nomad Server: Internal stats API connection has failed
sev=2 state=0  HashiCorp Nomad Server: Leader last contact timeout exceeded
sev=3 state=0  HashiCorp Nomad Server: Monitoring API connection has failed
sev=1 state=0  HashiCorp Nomad Server: Nomad server version has changed
sev=3 state=0  HashiCorp Nomad: Server-related API connection has failed
sev=3 state=0  HashiCorp Nomad Server: Service [rpc] is down
sev=3 state=0  HashiCorp Nomad Server: Service [serf] is down
sev=2 state=0  HashiCorp Vault: Current number of open files is too high
sev=2 state=0  HashiCorp Vault: Failed to get metrics
sev=3 state=0  HashiCorp Vault: High frequency of leadership losses
sev=3 state=0  HashiCorp Vault: High frequency of leadership setup failures
sev=3 state=0  HashiCorp Vault: High frequency of leadership step downs
sev=1 state=0  HashiCorp Vault: Service has been restarted
sev=4 state=0  HashiCorp Vault: Vault server is not responding
sev=3 state=0  HashiCorp Vault: Vault server is sealed
sev=1 state=0  HashiCorp Vault: Version has changed
sev=2 state=0  Hikvision: Authorisation error
sev=1 state=0  Hikvision: Camera has been replaced
sev=1 state=0  Hikvision: Camera has been restarted
sev=2 state=0  Hikvision: Error receiving data
sev=2 state=0  Hikvision: High CPU utilization
sev=3 state=0  Hikvision: High memory utilization
sev=1 state=0  Hikvision: Version has changed
sev=2 state=0  HP Comware HH3C: High ICMP ping loss
sev=2 state=0  HP Comware HH3C: High ICMP ping response time
sev=2 state=0  HP Comware HH3C: Host has been restarted
sev=2 state=0  HP Comware HH3C: No SNMP data collection
sev=1 state=0  HP Comware HH3C: System name has changed
sev=4 state=0  HP Comware HH3C: Unavailable by ICMP ping
sev=4 state=0  HPE iLO: Failed to get data from API
sev=4 state=0  HPE MSA 2040 Storage: Service is down or unavailable
sev=2 state=0  HPE MSA 2040 Storage: System health is in degraded state
sev=3 state=0  HPE MSA 2040 Storage: System health is in fault state
sev=1 state=0  HPE MSA 2040 Storage: System health is in unknown state
sev=3 state=0  HPE MSA 2040 Storage: There are errors in method requests to API
sev=4 state=0  HPE MSA 2060 Storage: Service is down or unavailable
sev=2 state=0  HPE MSA 2060 Storage: System health is in degraded state
sev=3 state=0  HPE MSA 2060 Storage: System health is in fault state
sev=1 state=0  HPE MSA 2060 Storage: System health is in unknown state
sev=3 state=0  HPE MSA 2060 Storage: There are errors in method requests to API
sev=1 state=0  HP Enterprise Switch: Device has been replaced
sev=1 state=0  HP Enterprise Switch: Firmware has changed
sev=2 state=0  HP Enterprise Switch: High CPU utilization
sev=2 state=0  HP Enterprise Switch: High ICMP ping loss
sev=2 state=0  HP Enterprise Switch: High ICMP ping response time
sev=2 state=0  HP Enterprise Switch: Host has been restarted
sev=2 state=0  HP Enterprise Switch: No SNMP data collection
sev=1 state=0  HP Enterprise Switch: System name has changed
sev=4 state=0  HP Enterprise Switch: Unavailable by ICMP ping
sev=4 state=0  HPE Primera: Service is unavailable
sev=3 state=0  HPE Primera: There are errors in requests to WSAPI
sev=1 state=0  HPE ProLiant BL460: Device has been replaced
sev=2 state=0  HPE ProLiant BL460: Host has been restarted
sev=2 state=0  HPE ProLiant BL460: No SNMP data collection
sev=1 state=0  HPE ProLiant BL460: System name has changed
sev=4 state=0  HPE ProLiant BL460: System status is in critical state
sev=2 state=0  HPE ProLiant BL460: System status is in warning state
sev=1 state=0  HPE ProLiant BL920: Device has been replaced
sev=2 state=0  HPE ProLiant BL920: Host has been restarted
sev=2 state=0  HPE ProLiant BL920: No SNMP data collection
sev=1 state=0  HPE ProLiant BL920: System name has changed
sev=4 state=0  HPE ProLiant BL920: System status is in critical state
sev=2 state=0  HPE ProLiant BL920: System status is in warning state
sev=1 state=0  HPE ProLiant DL360: Device has been replaced
sev=2 state=0  HPE ProLiant DL360: Host has been restarted
sev=2 state=0  HPE ProLiant DL360: No SNMP data collection
sev=1 state=0  HPE ProLiant DL360: System name has changed
sev=4 state=0  HPE ProLiant DL360: System status is in critical state
sev=2 state=0  HPE ProLiant DL360: System status is in warning state
sev=1 state=0  HPE ProLiant DL380: Device has been replaced
sev=2 state=0  HPE ProLiant DL380: Host has been restarted
sev=2 state=0  HPE ProLiant DL380: No SNMP data collection
sev=1 state=0  HPE ProLiant DL380: System name has changed
sev=4 state=0  HPE ProLiant DL380: System status is in critical state
sev=2 state=0  HPE ProLiant DL380: System status is in warning state
sev=4 state=0  HPE Synergy: Service is unavailable
sev=3 state=0  HPE Synergy: There are errors in requests to API
sev=1 state=0  HP iLO: Device has been replaced
sev=2 state=0  HP iLO: High ICMP ping loss
sev=2 state=0  HP iLO: High ICMP ping response time
sev=2 state=0  HP iLO: Host has been restarted
sev=2 state=0  HP iLO: No SNMP data collection
sev=1 state=0  HP iLO: System name has changed
sev=4 state=0  HP iLO: System status is in critical state
sev=2 state=0  HP iLO: System status is in warning state
sev=4 state=0  HP iLO: Unavailable by ICMP ping
sev=2 state=0  HP-UX: /etc/passwd has been changed
sev=1 state=0  HP-UX: Host information was changed
sev=1 state=0  HP-UX: Hostname was changed
sev=3 state=0  HP-UX: Lack of available memory on server
sev=2 state=0  HP-UX: Processor load is too high
sev=3 state=0  HP-UX: Zabbix agent is not available
sev=2 state=0  Huawei Dorado: High ICMP ping loss
sev=2 state=0  Huawei Dorado: High ICMP ping response time
sev=2 state=0  Huawei Dorado: Host has been restarted
sev=2 state=0  Huawei Dorado: No SNMP data collection
sev=1 state=0  Huawei Dorado: Storage version has changed
sev=1 state=0  Huawei Dorado: System name has changed
sev=4 state=0  Huawei Dorado: Unavailable by ICMP ping
sev=2 state=0  Huawei OceanStor 5300 V5: High ICMP ping loss
sev=2 state=0  Huawei OceanStor 5300 V5: High ICMP ping response time
sev=2 state=0  Huawei OceanStor 5300 V5: Host has been restarted
sev=2 state=0  Huawei OceanStor 5300 V5: No SNMP data collection
sev=1 state=0  Huawei OceanStor 5300 V5: Storage version has been changed
sev=1 state=0  Huawei OceanStor 5300 V5: System name has changed
sev=4 state=0  Huawei OceanStor 5300 V5: Unavailable by ICMP ping
sev=2 state=0  Huawei VRP: High ICMP ping loss
sev=2 state=0  Huawei VRP: High ICMP ping response time
sev=2 state=0  Huawei VRP: Host has been restarted
sev=2 state=0  Huawei VRP: No SNMP data collection
sev=1 state=0  Huawei VRP: System name has changed
sev=4 state=0  Huawei VRP: Unavailable by ICMP ping
sev=1 state=0  IBM IMM: Device has been replaced
sev=2 state=0  IBM IMM: High ICMP ping loss
sev=2 state=0  IBM IMM: High ICMP ping response time
sev=2 state=0  IBM IMM: Host has been restarted
sev=2 state=0  IBM IMM: No SNMP data collection
sev=4 state=0  IBM IMM: System is in unrecoverable state!
sev=1 state=0  IBM IMM: System name has changed
sev=4 state=0  IBM IMM: System status is in critical state
sev=2 state=0  IBM IMM: System status is in warning state
sev=4 state=0  IBM IMM: Unavailable by ICMP ping
sev=2 state=0  ICMP Ping: High ICMP ping loss
sev=2 state=0  ICMP Ping: High ICMP ping response time
sev=4 state=0  ICMP Ping: Unavailable by ICMP ping
sev=4 state=0  IIS: Active checks are not available
sev=3 state=0  IIS: Port {$IIS.PORT} is down
sev=3 state=0  IIS: Port {$IIS.PORT} is down
sev=1 state=0  IIS: Service has been restarted
sev=1 state=0  IIS: Service has been restarted
sev=4 state=0  IIS: The World Wide Web Publishing Service (W3SVC) is not running
sev=4 state=0  IIS: The World Wide Web Publishing Service (W3SVC) is not running
sev=4 state=0  IIS: Windows process Activation Service (WAS) is not running
sev=4 state=0  IIS: Windows process Activation Service (WAS) is not running
sev=4 state=0  InfluxDB: Health check was failed
sev=1 state=0  InfluxDB: Service has been restarted
sev=2 state=0  InfluxDB: Too many tasks failure runs
sev=1 state=0  InfluxDB: Version has changed
sev=1 state=0  Intel Qlogic: Firmware has changed
sev=2 state=0  Intel Qlogic: High ICMP ping loss
sev=2 state=0  Intel Qlogic: High ICMP ping response time
sev=2 state=0  Intel Qlogic: Host has been restarted
sev=2 state=0  Intel Qlogic: No SNMP data collection
sev=1 state=0  Intel Qlogic: System name has changed
sev=4 state=0  Intel Qlogic: Unavailable by ICMP ping
sev=5 state=0  Intel SR1530: BB +1.8V SM Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1530: BB +1.8V SM Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1530: BB +3.3V Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1530: BB +3.3V Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1530: BB +3.3V STBY Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1530: BB +3.3V STBY Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1530: BB +5.0V Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1530: BB +5.0V Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1530: BB Ambient Temp Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1530: BB Ambient Temp Non-Critical [{ITEM.VALUE}]
sev=2 state=0  Intel SR1530: Power
sev=5 state=0  Intel SR1630: Baseboard Temp Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: Baseboard Temp Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: BB +1.05V PCH Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: BB +1.05V PCH Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: BB +1.1V P1 Vccp Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: BB +1.1V P1 Vccp Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: BB +1.5V P1 DDR3 Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: BB +1.5V P1 DDR3 Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: BB +3.3V Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: BB +3.3V Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: BB +3.3V STBY Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: BB +3.3V STBY Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: BB +5.0V Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: BB +5.0V Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: Front Panel Temp Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: Front Panel Temp Non-Critical [{ITEM.VALUE}]
sev=2 state=0  Intel SR1630: Power
sev=5 state=0  Intel SR1630: System Fan 2 Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: System Fan 2 Non-Critical [{ITEM.VALUE}]
sev=5 state=0  Intel SR1630: System Fan 3 Critical [{ITEM.VALUE}]
sev=4 state=0  Intel SR1630: System Fan 3 Non-Critical [{ITEM.VALUE}]
sev=2 state=0  Jenkins: Current number of used files is too high
sev=2 state=0  Jenkins: Disk space is too low
sev=1 state=0  Jenkins: Host has been restarted
sev=1 state=0  Jenkins: One or more Jenkins plugins failed to start
sev=3 state=0  Jenkins: Service has no online nodes
sev=3 state=0  Jenkins: Service is down
sev=2 state=0  Jenkins: Temporary space is too low
sev=2 state=0  Jenkins: There are deadlocked threads in Jenkins master JVM
sev=1 state=0  Jenkins: Version has changed
sev=2 state=0  Jira Data Center: DB: Connection limit reached
sev=3 state=0  Jira Data Center: DB: Connection lost
sev=2 state=0  Jira Data Center: DB: Connection usage is near the limit
sev=2 state=0  Jira Data Center: DB: Pool: Out of idle connections
sev=2 state=0  Jira Data Center: HTTP: Pool: Out of idle connections
sev=2 state=0  Jira Data Center: Mail: Error queue contains one or more items
sev=2 state=0  Jira Data Center: Mail: Queue: Doesn’t empty over an extended period
sev=3 state=0  Jira Data Center: Mail: Queue job is not running
sev=1 state=0  Juniper: Device has been replaced
sev=2 state=0  Juniper: High ICMP ping loss
sev=2 state=0  Juniper: High ICMP ping response time
sev=2 state=0  Juniper: Host has been restarted
sev=1 state=0  Juniper MX: Device has been replaced
sev=2 state=0  Juniper MX: High ICMP ping loss
sev=2 state=0  Juniper MX: High ICMP ping response time
sev=2 state=0  Juniper MX: Host has been restarted
sev=2 state=0  Juniper MX: No SNMP data collection
sev=1 state=0  Juniper MX: Operating system description has changed
sev=1 state=0  Juniper MX: System name has changed
sev=4 state=0  Juniper MX: Unavailable by ICMP ping
sev=2 state=0  Juniper: No SNMP data collection
sev=1 state=0  Juniper: Operating system description has changed
sev=1 state=0  Juniper: System name has changed
sev=4 state=0  Juniper: System status is in critical state
sev=4 state=0  Juniper: Unavailable by ICMP ping
sev=2 state=0  Kubernetes API server: Too many client errors
sev=2 state=0  Kubernetes API server: Too many server errors
sev=2 state=0  Kubernetes Controller manager: Too many HTTP client errors
sev=2 state=0  Kubernetes nodes: Failed to get nodes
sev=2 state=0  Kubernetes Scheduler: Too many REST Client errors
sev=2 state=0  Kubernetes Scheduler: Too many schedule attempts with errors
sev=2 state=0  Kubernetes Scheduler: Too many unschedulable pods
sev=4 state=0  Linux: Active checks are not available
sev=4 state=0  Linux: Active checks are not available
sev=4 state=0  Linux: Active checks are not available
sev=4 state=0  Linux: Active checks are not available
sev=4 state=0  Linux: Active checks are not available
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of open filedescriptors is too low
sev=1 state=0  Linux: Configured max number of processes is too low
sev=1 state=0  Linux: Configured max number of processes is too low
sev=1 state=0  Linux: Configured max number of processes is too low
sev=1 state=0  Linux: Configured max number of processes is too low
sev=1 state=0  Linux: Configured max number of processes is too low
sev=1 state=0  Linux: Configured max number of processes is too low
sev=1 state=0  Linux: /etc/passwd has been changed
sev=1 state=0  Linux: /etc/passwd has been changed
sev=1 state=0  Linux: /etc/passwd has been changed
sev=1 state=0  Linux: /etc/passwd has been changed
sev=1 state=0  Linux: /etc/passwd has been changed
sev=1 state=0  Linux: /etc/passwd has been changed
sev=2 state=0  Linux: Getting closer to process limit
sev=2 state=0  Linux: Getting closer to process limit
sev=2 state=0  Linux: Getting closer to process limit
sev=2 state=0  Linux: Getting closer to process limit
sev=2 state=0  Linux: Getting closer to process limit
sev=2 state=0  Linux: Getting closer to process limit
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High CPU utilization
sev=2 state=0  Linux: High ICMP ping loss
sev=2 state=0  Linux: High ICMP ping response time
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization
sev=3 state=0  Linux: High memory utilization (SNMP)
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage
sev=2 state=0  Linux: High swap space usage (SNMP)
sev=2 state=0  Linux: Host has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=2 state=0  Linux: {HOST.NAME} has been restarted
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory
sev=3 state=0  Linux: Lack of available memory (SNMP)
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high
sev=3 state=0  Linux: Load average is too high (SNMP)
sev=2 state=0  Linux: node_exporter is not available
sev=2 state=0  Linux: No SNMP data collection
sev=2 state=0  Linux: Number of installed packages has been changed
sev=2 state=0  Linux: Number of installed packages has been changed
sev=2 state=0  Linux: Number of installed packages has been changed
sev=2 state=0  Linux: Number of installed packages has been changed
sev=2 state=0  Linux: Number of installed packages has been changed
sev=2 state=0  Linux: Number of installed packages has been changed
sev=1 state=0  Linux: Operating system description has changed
sev=1 state=0  Linux: Operating system description has changed
sev=1 state=0  Linux: Operating system description has changed
sev=1 state=0  Linux: Operating system description has changed
sev=1 state=0  Linux: Operating system description has changed
sev=1 state=0  Linux: Operating system description has changed
sev=1 state=0  Linux: Operating system description has changed
sev=2 state=0  Linux: Running out of file descriptors
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed
sev=1 state=0  Linux: System name has changed (SNMP)
sev=2 state=0  Linux: System time is out of sync
sev=2 state=0  Linux: System time is out of sync
sev=4 state=0  Linux: Unavailable by ICMP ping
sev=3 state=0  Linux: Zabbix agent is not available
sev=3 state=0  Linux: Zabbix agent is not available
sev=3 state=0  Linux: Zabbix agent is not available
sev=3 state=0  Linux: Zabbix agent is not available
sev=3 state=0  Linux: Zabbix agent is not available
sev=3 state=0  Linux: Zabbix agent is not available
sev=3 state=0  LR7: link down cni0 on master (SNMP)
sev=3 state=0  LR7: link down cni0 on slave01 (SNMP)
sev=3 state=0  LR7: link down cni0 on slave02 (SNMP)
sev=3 state=0  LR7: link down cni0 on slave03 (SNMP)
sev=3 state=0  LR7: link down enp0s3 on master (SNMP)
sev=3 state=0  LR7: link down enp0s3 on slave01 (SNMP)
sev=3 state=0  LR7: link down enp0s3 on slave02 (SNMP)
sev=3 state=0  LR7: link down enp0s3 on slave03 (SNMP)
sev=3 state=0  LR7: link down enp0s8 on master (SNMP)
sev=3 state=0  LR7: link down enp0s9 on master (SNMP)
sev=3 state=0  LR7: link down flannel.1 on master (SNMP)
sev=3 state=0  LR7: link down flannel.1 on slave01 (SNMP)
sev=3 state=0  LR7: link down flannel.1 on slave02 (SNMP)
sev=3 state=0  LR7: link down flannel.1 on slave03 (SNMP)
sev=3 state=0  LR7: link down labdummy0 on slave02 (SNMP)
sev=3 state=0  LR8: anomalous traffic on master enp0s9 (>1 Mbps, 2m avg)
sev=4 state=0  LR9: HTTP 500 correlates with traffic peak on master (5m window)
sev=1 state=0  macOS: Configured max number of opened files is too low
sev=1 state=0  macOS: Configured max number of processes is too low
sev=2 state=0  macOS: /etc/passwd has been changed
sev=1 state=0  macOS: Host information was changed
sev=1 state=0  macOS: Hostname was changed
sev=3 state=0  macOS: Lack of available memory on server
sev=2 state=0  macOS: Processor load is too high
sev=1 state=0  macOS: Server has just been restarted
sev=3 state=0  macOS: Zabbix agent is not available
sev=2 state=0  Mellanox: High CPU utilization
sev=2 state=0  Mellanox: High ICMP ping loss
sev=2 state=0  Mellanox: High ICMP ping response time
sev=2 state=0  Mellanox: Host has been restarted
sev=2 state=0  Mellanox: No SNMP data collection
sev=1 state=0  Mellanox: System name has changed
sev=4 state=0  Mellanox: Unavailable by ICMP ping
sev=2 state=0  Memcached: Failed to fetch info data
sev=2 state=0  Memcached: Memory usage is too high
sev=1 state=0  Memcached: Service has been restarted
sev=3 state=0  Memcached: Service is down
sev=2 state=0  Memcached: Too many queued connections
sev=2 state=0  Memcached: Too many throttled connections
sev=2 state=0  Memcached: Total number of connected clients is too high
sev=1 state=0  Memcached: Version has changed
sev=2 state=0  Meraki: Configuration has been changed
sev=2 state=0  Meraki: License expires in less than {$MERAKI.LICENSE.EXPIRE} seconds
sev=2 state=0  Meraki: License status is not OK
sev=2 state=0  Meraki: Status is not online
sev=2 state=0  Meraki: There are errors in 'Get adaptive policy' metric
sev=2 state=0  Meraki: There are errors in 'Get configuration changes' metric
sev=2 state=0  Meraki: There are errors in 'Get data' metric
sev=2 state=0  Meraki: There are errors in 'Get data' metric
sev=2 state=0  Meraki: There are errors in 'Get device data' metric
sev=2 state=0  Meraki: There are errors in 'Get inventory data' metric
sev=2 state=0  Meraki: There are errors in 'Get networks' metric
sev=2 state=0  Meraki: There are errors in 'Get status' metric
sev=2 state=0  Meraki: There are errors in 'Get VPNs' metric
sev=3 state=0  Microsoft 365: Apps: There are errors in requests to API
sev=3 state=0  Microsoft 365: OneDrive: There are errors in requests to API
sev=3 state=0  Microsoft 365: Outlook: There are errors in requests to API
sev=3 state=0  Microsoft 365: Services: There are errors in requests to API
sev=3 state=0  Microsoft 365: SharePoint: There are errors in requests to API
sev=3 state=0  Microsoft 365: Teams: There are errors in requests to API
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Device has been replaced
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=1 state=0  MikroTik: Firmware has changed
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping loss
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=2 state=0  MikroTik: High ICMP ping response time
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=3 state=0  MikroTik: High memory utilization
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: Host has been restarted
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=2 state=0  MikroTik: No SNMP data collection
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: Operating system description has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=1 state=0  MikroTik: System name has changed
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=4 state=0  MikroTik: Unavailable by ICMP ping
sev=2 state=0  MongoDB cluster: Available connections is low
sev=4 state=0  MongoDB cluster: Connection to mongos proxy is unavailable
sev=2 state=0  MongoDB cluster: Failed to fetch info data
sev=1 state=0  MongoDB cluster: Mongos server has been restarted
sev=2 state=0  MongoDB cluster: Too many cursors are timing out
sev=2 state=0  MongoDB cluster: Too many cursors opened by MongoDB for clients
sev=1 state=0  MongoDB cluster: Version has changed
sev=4 state=0  MongoDB node: Connection to MongoDB is unavailable
sev=2 state=0  MongoDB node: Failed to fetch info data
sev=1 state=0  MongoDB node: mongod process has been restarted
sev=2 state=0  MongoDB node: Too many cursors are timing out
sev=2 state=0  MongoDB node: Too many cursors opened by MongoDB for clients
sev=2 state=0  MongoDB node: Total number of open connections is too high
sev=1 state=0  MongoDB node: Version has changed
sev=4 state=0  Morningstar ProStar MPPT: Battery: Device charge in critical state
sev=2 state=0  Morningstar ProStar MPPT: Battery: Device charge in warning state
sev=4 state=0  Morningstar ProStar MPPT: Load: Device load in critical state
sev=2 state=0  Morningstar ProStar MPPT: Load: Device load in warning state
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "arrayCurrentOffset" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "arrayHvd" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "batteryHvd" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "batteryLowVoltageDisconnect" array faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "batterySenseDisconnected" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "batterySenseOutOfRange" alarm flag
sev=1 state=0  Morningstar ProStar MPPT: Status: Device has been restarted
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "controllerReset" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "currentLimit" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "currentMeasurementError" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "customSettingsEdit" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "customSettingsEdit" load faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "dipSwitchChanged" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "dipSwitchChanged" load faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "eepromAccessFailure" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "externalShortCircuit" load faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "fp10SupplyOutOfRange" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "heatsinkTempLimit" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "heatsinkTempSensorShorted" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "highTempDisconnect" load faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "hightInputVoltageLimit" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "inductorTempLimit" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "inductorTempSensorOpen" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "inductorTempSensorShorted" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "loadCurrentOffset" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "loadHvd" load faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "loadLvd" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "localTempSensorDamaged" array faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "logTimeout" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "mosfetOpen" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "mosfetShorted" load faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "mosfetSShorted" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "overcurrent" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "overcurrent" load faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "p12SupplyOutOfRange" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "p33SupplyOutOfRange" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "rtsDisconnected" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "rtsNoLongerValid" array faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "rtsShorted" alarm flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "rtsShorted" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "slaveTimeout" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "software" array faults flag
sev=4 state=0  Morningstar ProStar MPPT: Status: Device has "software" load faults flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "tb5v" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Device has "uncalibrated" alarm flag
sev=2 state=0  Morningstar ProStar MPPT: Status: Failed to fetch data
sev=4 state=0  Morningstar ProStar MPPT: Temperature: Critically high battery temperature
sev=4 state=0  Morningstar ProStar MPPT: Temperature: Critically low battery temperature
sev=2 state=0  Morningstar ProStar MPPT: Temperature: High battery temperature
sev=2 state=0  Morningstar ProStar MPPT: Temperature: Low battery temperature
sev=4 state=0  Morningstar ProStar PWM: Battery: Device charge in critical state
sev=2 state=0  Morningstar ProStar PWM: Battery: Device charge in warning state
sev=4 state=0  Morningstar ProStar PWM: Load: Device load in critical state
sev=2 state=0  Morningstar ProStar PWM: Load: Device load in warning state
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "arrayCurrentOffset" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "arrayHvd" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "batteryHvd" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "batteryLowVoltageDisconnect" array faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "batterySenseDisconnected" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "batterySenseOutOfRange" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "batteryTempOutOfRange" alarm flag
sev=1 state=0  Morningstar ProStar PWM: Status: Device has been restarted
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "controllerReset" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "currentLimit" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "currentMeasurementError" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "customSettingsEdit" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "customSettingsEdit" load faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "dipSwitchChanged" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "dipSwitchChanged" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "eepromAccessFailure" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "externalShortCircuit" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "fp10SupplyOutOfRange" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "heatsinkTempLimit" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "heatsinkTempSensorShorted" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "highTempDisconnect" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "hightInputVoltageLimit" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "loadCurrentOffset" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "loadHvd" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "loadLvd" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "localTempSensorDamaged" array faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "logTimeout" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "mosfetOpen" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "mosfetShorted" load faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "mosfetSShorted" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "overcurrent" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "overcurrent" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "p12SupplyOutOfRange" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "p33SupplyOutOfRange" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "p3Fault" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "p3Fault" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "rtsDisconnected" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "rtsNoLongerValid" array faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "rtsShorted" alarm flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "rtsShorted" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "slaveTimeout" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "software" array faults flag
sev=4 state=0  Morningstar ProStar PWM: Status: Device has "software" load faults flag
sev=2 state=0  Morningstar ProStar PWM: Status: Device has "uncalibrated" alarm flag
sev=2 state=0  Morningstar ProStar PWM: Status: Failed to fetch data
sev=4 state=0  Morningstar ProStar PWM: Temperature: Critically high battery temperature
sev=4 state=0  Morningstar ProStar PWM: Temperature: Critically low battery temperature
sev=2 state=0  Morningstar ProStar PWM: Temperature: High battery temperature
sev=2 state=0  Morningstar ProStar PWM: Temperature: Low battery temperature
sev=4 state=0  Morningstar SunSaver MPPT: Battery: Device charge in critical state
sev=2 state=0  Morningstar SunSaver MPPT: Battery: Device charge in warning state
sev=4 state=0  Morningstar SunSaver MPPT: Load: Device load in critical state
sev=2 state=0  Morningstar SunSaver MPPT: Load: Device load in warning state
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "arrayHvd" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "batteryHvd" array faults flag
sev=1 state=0  Morningstar SunSaver MPPT: Status: Device has been restarted
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "currentLimit" alarm flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "currentOffset" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "customSettingsEdit" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "customSettingsEdit" load faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "externalShortCircuit" load faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "heatsinkTempSensorShorted" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "highTempDisconnect" load faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "highVaCurrentLimit" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "loadHvd" load faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "localTempSensorDamaged" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "mosfetShorted" load faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "mosfetSOpen" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "mosfetSShorted" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "overcurrent" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "overcurrent" load faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "p12VoltageReferenceOff" alarm flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "rtsDisconnected" alarm flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "rtsMiswire" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "rtsNoLongerValid" array faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "rtsShorted" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "rtsShorted" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "softwareFault" array faults flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "software" load faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "sspptHot" alarm flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "systemMiswire" alarm flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Device has "uncalibrated" alarm flag
sev=4 state=0  Morningstar SunSaver MPPT: Status: Device has "unknownLoadFault" load faults flag
sev=2 state=0  Morningstar SunSaver MPPT: Status: Failed to fetch data
sev=4 state=0  Morningstar SunSaver MPPT: Temperature: Critically high battery temperature
sev=4 state=0  Morningstar SunSaver MPPT: Temperature: Critically low battery temperature
sev=2 state=0  Morningstar SunSaver MPPT: Temperature: High battery temperature
sev=2 state=0  Morningstar SunSaver MPPT: Temperature: Low battery temperature
sev=4 state=0  Morningstar SureSine: Load: Device load in critical state
sev=2 state=0  Morningstar SureSine: Load: Device load in warning state
sev=1 state=0  Morningstar SureSine: Status: Device has been restarted
sev=4 state=0  Morningstar SureSine: Status: Device has "customSettingsEdit" faults flag
sev=4 state=0  Morningstar SureSine: Status: Device has "dipSwitchChanged" faults flag
sev=2 state=0  Morningstar SureSine: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar SureSine: Status: Device has "heatsinkTempSensorShort" alarm flag
sev=4 state=0  Morningstar SureSine: Status: Device has "highVoltageDisconnect" faults flag
sev=4 state=0  Morningstar SureSine: Status: Device has "overcurrent" faults flag
sev=4 state=0  Morningstar SureSine: Status: Device has "reset" faults flag
sev=4 state=0  Morningstar SureSine: Status: Device has "software" faults flag
sev=2 state=0  Morningstar SureSine: Status: Device has "suresineHot" alarm flag
sev=4 state=0  Morningstar SureSine: Status: Device has "suresineHot" faults flag
sev=2 state=0  Morningstar SureSine: Status: Device has "unknownAlarm" alarm flag
sev=4 state=0  Morningstar SureSine: Status: Device has "unknownFault" faults flag
sev=2 state=0  Morningstar SureSine: Status: Failed to fetch data
sev=4 state=0  Morningstar TriStar MPPT 600V: Battery: Device charge in critical state
sev=2 state=0  Morningstar TriStar MPPT 600V: Battery: Device charge in warning state
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "alarm21Internal" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "arrayCurrentOffset" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "arrayHvd" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "batteryHvd" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "batteryLvd" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "batterySense" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "batterySenseDisconnected" alarm flag
sev=1 state=0  Morningstar TriStar MPPT 600V: Status: Device has been restarted
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "blockbusBoot" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "chargeSlaveControlTimeout" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "controllerWasReset" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "controllerWasReset" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "currentLimit" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "currentOffset" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "currentSensorReferenceOutOfRange" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "customSettingsEdit" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "derateLimit" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "dipSwitchChange" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "ee-i2cRetryLimit" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "eepromRetryLimit" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "ethernetAlarm" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "extflashFault" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fault16Software" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fault17Software" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fault18Software" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fault19Software" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fault20Software" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fault21Software" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fetShort" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fp12VoltageOutOfRange" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "fpgaVersion" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "heatsinkTempSensorShorted" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "highArrayVCurrentLimit" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "highTemperatureCurrentLimit" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "highVoltageDisconnect" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "hscomm" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "hscommMaster" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "ia-refSlaveModeTimeout" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "lvd" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "maxAdcValueReached" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "mosfetSOpen" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "overcurrent" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "p12VoltageOutOfRange" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "p3VoltageOutOfRange" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "powerboardCommunicationFault" faults flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "rs232SerialToMeterBridge" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "rtsDisconnected" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "rtsDisconnected" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "rtsMiswire" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "rtsShorted" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "rtsShorted" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "slaveControlFault" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "slave" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "software" alarm flag
sev=4 state=0  Morningstar TriStar MPPT 600V: Status: Device has "softwareFault" faults flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "systemMiswire" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Device has "uncalibrated" alarm flag
sev=2 state=0  Morningstar TriStar MPPT 600V: Status: Failed to fetch data
sev=4 state=0  Morningstar TriStar MPPT 600V: Temperature: Critically high battery temperature
sev=4 state=0  Morningstar TriStar MPPT 600V: Temperature: Critically low battery temperature
sev=2 state=0  Morningstar TriStar MPPT 600V: Temperature: High battery temperature
sev=2 state=0  Morningstar TriStar MPPT 600V: Temperature: Low battery temperature
sev=4 state=0  Morningstar TriStar MPPT: Battery: Device charge in critical state
sev=2 state=0  Morningstar TriStar MPPT: Battery: Device charge in warning state
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "arrayHvd" faults flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "batteryHvd" faults flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "batterySense" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "batterySenseDisconnected" alarm flag
sev=1 state=0  Morningstar TriStar MPPT: Status: Device has been restarted
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "controllerWasReset" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "currentLimit" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "currentOffset" alarm flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "customSettingsEdit" faults flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "dipSwitchChange" faults flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "eepromRetryLimit" faults flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "fetShort" faults flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "heatsinkTempSensorShorted" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "highArrayVCurrentLimit" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "highTemperatureCurrentLimit" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "highVoltageDisconnect" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "maxAdcValueReached" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "mosfetSOpen" alarm flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "overcurrent" faults flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "p12VoltageReferenceOff" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "rtsDisconnected" alarm flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "rtsDisconnected" faults flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "rtsMiswire" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "rtsShorted" alarm flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "rtsShorted" faults flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "slaveControlTimeout" faults flag
sev=4 state=0  Morningstar TriStar MPPT: Status: Device has "softwareFault" faults flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "systemMiswire" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Device has "uncalibrated" alarm flag
sev=2 state=0  Morningstar TriStar MPPT: Status: Failed to fetch data
sev=4 state=0  Morningstar TriStar MPPT: Temperature: Critically high battery temperature
sev=4 state=0  Morningstar TriStar MPPT: Temperature: Critically low battery temperature
sev=2 state=0  Morningstar TriStar MPPT: Temperature: High battery temperature
sev=2 state=0  Morningstar TriStar MPPT: Temperature: Low battery temperature
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "batterySense" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "batterySenseDisconnected" alarm flag
sev=1 state=0  Morningstar TriStar PWM: Status: Device has been restarted
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "currentLimit" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "currentOffset" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "customSettingsEdit" faults flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "dipSwitchChange" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "diversionLoadNearMax" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "externalShort" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "heatsinkTempSensorOpen" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "heatsinkTempSensorShorted" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "highVoltageDisconnect" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "highVoltageDisconnect" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "loadDisconnectState" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "mosfetSOpen" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "mosfetSShorted" faults flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "overcurrent" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "p12VoltageReferenceOff" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "reset" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "rtsDisconnected" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "rtsDisconnected" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "rtsMiswire" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "rtsShorted" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "rtsShorted" faults flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "softwareFault" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "systemMiswire" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "systemMiswire" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "tristarHot" alarm flag
sev=4 state=0  Morningstar TriStar PWM: Status: Device has "tristarHot" faults flag
sev=2 state=0  Morningstar TriStar PWM: Status: Device has "uncalibrated" alarm flag
sev=2 state=0  Morningstar TriStar PWM: Status: Failed to fetch data
sev=4 state=0  Morningstar TriStar PWM: Temperature: Critically high battery temperature
sev=4 state=0  Morningstar TriStar PWM: Temperature: Critically low battery temperature
sev=2 state=0  Morningstar TriStar PWM: Temperature: High battery temperature
sev=2 state=0  Morningstar TriStar PWM: Temperature: Low battery temperature
sev=4 state=0  MS Exchange 2016: Active checks are not available
sev=3 state=0  MS SharePoint: Bad health score
sev=2 state=0  MS SharePoint: Error getting directory structure.
sev=2 state=0  MS SharePoint: Server responds slowly to API request
sev=1 state=0  MSSQL: Failed to fetch info data
sev=1 state=0  MSSQL: Failed to fetch info data
sev=2 state=0  MSSQL: Number of buffers written per second by the lazy writer is high
sev=2 state=0  MSSQL: Number of buffers written per second by the lazy writer is high
sev=3 state=0  MSSQL: Number of deadlocks is high
sev=3 state=0  MSSQL: Number of deadlocks is high
sev=2 state=0  MSSQL: Number of index and table scans exceeds index searches in the last 15m
sev=2 state=0  MSSQL: Number of index and table scans exceeds index searches in the last 15m
sev=2 state=0  MSSQL: Number of physical database page reads per second is high
sev=2 state=0  MSSQL: Number of physical database page reads per second is high
sev=2 state=0  MSSQL: Number of physical database page writes per second is high
sev=2 state=0  MSSQL: Number of physical database page writes per second is high
sev=2 state=0  MSSQL: Number of rps waiting for a free page is high
sev=2 state=0  MSSQL: Number of rps waiting for a free page is high
sev=3 state=0  MSSQL: Number of work files created per second is high
sev=3 state=0  MSSQL: Number of work files created per second is high
sev=3 state=0  MSSQL: Number of work tables created per second is high
sev=3 state=0  MSSQL: Number of work tables created per second is high
sev=4 state=0  MSSQL: Page life expectancy is low
sev=4 state=0  MSSQL: Page life expectancy is low
sev=2 state=0  MSSQL: Percentage of the buffer cache efficiency is low
sev=4 state=0  MSSQL: Percentage of the buffer cache efficiency is low
sev=2 state=0  MSSQL: Percentage of the buffer cache efficiency is low
sev=4 state=0  MSSQL: Percentage of the buffer cache efficiency is low
sev=4 state=0  MSSQL: Percentage of work tables available from the work table cache is low
sev=4 state=0  MSSQL: Percentage of work tables available from the work table cache is low
sev=2 state=0  MSSQL: Percent of ad hoc queries running is high
sev=2 state=0  MSSQL: Percent of ad hoc queries running is high
sev=2 state=0  MSSQL: Percent of times statement recompiles is high
sev=2 state=0  MSSQL: Percent of times statement recompiles is high
sev=1 state=0  MSSQL: Service has been restarted
sev=1 state=0  MSSQL: Service has been restarted
sev=5 state=0  MSSQL: Service is unavailable
sev=5 state=0  MSSQL: Service is unavailable
sev=3 state=0  MSSQL: Some blocking is occurring for 5m
sev=3 state=0  MSSQL: Some blocking is occurring for 5m
sev=2 state=0  MSSQL: Too frequently using pointers
sev=2 state=0  MSSQL: Too frequently using pointers
sev=2 state=0  MSSQL: Too many physical reads occurring
sev=2 state=0  MSSQL: Too many physical reads occurring
sev=2 state=0  MSSQL: Total average wait time for locks is high
sev=2 state=0  MSSQL: Total average wait time for locks is high
sev=2 state=0  MSSQL: Total lock requests per second that timed out is high
sev=2 state=0  MSSQL: Total lock requests per second that timed out is high
sev=2 state=0  MSSQL: Total number of locks per second is high
sev=2 state=0  MSSQL: Total number of locks per second is high
sev=1 state=0  MSSQL: Version has changed
sev=1 state=0  MSSQL: Version has changed
sev=2 state=0  MySQL: Buffer pool utilization is too low
sev=2 state=0  MySQL: Buffer pool utilization is too low
sev=2 state=0  MySQL: Buffer pool utilization is too low
sev=2 state=0  MySQL: Buffer pool utilization is too low
sev=2 state=0  MySQL: Buffer pool utilization is too low
sev=1 state=0  MySQL: Failed to fetch info data
sev=1 state=0  MySQL: Failed to fetch info data
sev=1 state=0  MySQL: Failed to fetch info data
sev=1 state=0  MySQL: Failed to fetch info data
sev=1 state=0  MySQL: Failed to fetch info data
sev=2 state=0  MySQL: Number of internal temporary tables created per second is high
sev=2 state=0  MySQL: Number of internal temporary tables created per second is high
sev=2 state=0  MySQL: Number of internal temporary tables created per second is high
sev=2 state=0  MySQL: Number of internal temporary tables created per second is high
sev=2 state=0  MySQL: Number of internal temporary tables created per second is high
sev=2 state=0  MySQL: Number of on-disk temporary tables created per second is high
sev=2 state=0  MySQL: Number of on-disk temporary tables created per second is high
sev=2 state=0  MySQL: Number of on-disk temporary tables created per second is high
sev=2 state=0  MySQL: Number of on-disk temporary tables created per second is high
sev=2 state=0  MySQL: Number of on-disk temporary tables created per second is high
sev=2 state=0  MySQL: Number of temporary files created per second is high
sev=2 state=0  MySQL: Number of temporary files created per second is high
sev=2 state=0  MySQL: Number of temporary files created per second is high
sev=2 state=0  MySQL: Number of temporary files created per second is high
sev=2 state=0  MySQL: Number of temporary files created per second is high
sev=3 state=0  MySQL: Refused connections
sev=3 state=0  MySQL: Refused connections
sev=3 state=0  MySQL: Refused connections
sev=3 state=0  MySQL: Refused connections
sev=3 state=0  MySQL: Refused connections
sev=3 state=0  MySQL: Server has aborted connections
sev=3 state=0  MySQL: Server has aborted connections
sev=3 state=0  MySQL: Server has aborted connections
sev=3 state=0  MySQL: Server has aborted connections
sev=3 state=0  MySQL: Server has aborted connections
sev=2 state=0  MySQL: Server has slow queries
sev=2 state=0  MySQL: Server has slow queries
sev=2 state=0  MySQL: Server has slow queries
sev=2 state=0  MySQL: Server has slow queries
sev=2 state=0  MySQL: Server has slow queries
sev=1 state=0  MySQL: Service has been restarted
sev=1 state=0  MySQL: Service has been restarted
sev=1 state=0  MySQL: Service has been restarted
sev=1 state=0  MySQL: Service has been restarted
sev=1 state=0  MySQL: Service has been restarted
sev=4 state=0  MySQL: Service is down
sev=4 state=0  MySQL: Service is down
sev=4 state=0  MySQL: Service is down
sev=4 state=0  MySQL: Service is down
sev=4 state=0  MySQL: Service is down
sev=1 state=0  MySQL: Version has changed
sev=1 state=0  MySQL: Version has changed
sev=1 state=0  MySQL: Version has changed
sev=1 state=0  MySQL: Version has changed
sev=1 state=0  MySQL: Version has changed
sev=3 state=0  NetApp AFF A700: Cluster status is abnormal
sev=1 state=0  NetApp AFF A700: Version has changed
sev=2 state=0  NetApp FAS3220: High ICMP ping loss
sev=2 state=0  NetApp FAS3220: High ICMP ping response time
sev=2 state=0  NetApp FAS3220: Host has been restarted
sev=2 state=0  NetApp FAS3220: No SNMP data collection
sev=2 state=0  NetApp FAS3220: Number of failed disks has changed
sev=1 state=0  NetApp FAS3220: System name has changed
sev=4 state=0  NetApp FAS3220: Unavailable by ICMP ping
sev=1 state=0  Netgear Fastpath: Device has been replaced
sev=2 state=0  Netgear Fastpath: High CPU utilization
sev=2 state=0  Netgear Fastpath: High ICMP ping loss
sev=2 state=0  Netgear Fastpath: High ICMP ping response time
sev=3 state=0  Netgear Fastpath: High memory utilization
sev=2 state=0  Netgear Fastpath: Host has been restarted
sev=2 state=0  Netgear Fastpath: No SNMP data collection
sev=1 state=0  Netgear Fastpath: Operating system description has changed
sev=1 state=0  Netgear Fastpath: System name has changed
sev=4 state=0  Netgear Fastpath: Unavailable by ICMP ping
sev=2 state=0  Network Generic Device: High ICMP ping loss
sev=2 state=0  Network Generic Device: High ICMP ping response time
sev=2 state=0  Network Generic Device: Host has been restarted
sev=2 state=0  Network Generic Device: No SNMP data collection
sev=1 state=0  Network Generic Device: System name has changed
sev=4 state=0  Network Generic Device: Unavailable by ICMP ping
sev=2 state=0  Nextcloud: Application updates are available
sev=3 state=0  Nextcloud: CPU load is too high
sev=1 state=0  Nextcloud: Database version has changed
sev=3 state=0  Nextcloud: Disk space is low
sev=3 state=0  Nextcloud: High memory utilization
sev=3 state=0  Nextcloud: High PHP memory utilization
sev=3 state=0  Nextcloud: High swap utilization
sev=1 state=0  Nextcloud: Number of installed apps has been changed
sev=1 state=0  Nextcloud: PHP version has changed
sev=4 state=0  Nextcloud: Server information unavailable
sev=1 state=0  Nextcloud: Server not up to date
sev=1 state=0  Nextcloud: Version has changed
sev=2 state=0  Nginx: Failed to fetch stub status page
sev=3 state=0  nginx /health code != 200 (LR4 1.a)
sev=2 state=0  Nginx: High connections drop rate
sev=2 state=0  NGINX Plus: Failed to fetch info data
sev=2 state=0  NGINX Plus: High connections drop rate
sev=1 state=0  NGINX Plus: Host has been restarted
sev=4 state=0  NGINX Plus: Server response error
sev=1 state=0  NGINX Plus: Version has changed
sev=3 state=0  Nginx: Service is down
sev=2 state=0  Nginx: Service response time is too high
sev=4 state=0  nginx unavailable on slave02 (LR4 1.a)
sev=1 state=0  Nginx: Version has changed
sev=1 state=0  Nginx: Version has changed
sev=1 state=0  Nginx: Version has changed
sev=4 state=0  Nutanix: Failed to get alert data from the API
sev=4 state=0  Nutanix: Failed to get alert data from the API
sev=4 state=0  Nutanix: Failed to get cluster data from the API
sev=4 state=0  Nutanix: Failed to get disk data from the API
sev=4 state=0  Nutanix: Failed to get host data from the API
sev=4 state=0  Nutanix: Failed to get metric data from the API
sev=4 state=0  Nutanix: Failed to get metric data from the API
sev=4 state=0  Nutanix: Failed to get storage container data from the API
sev=4 state=0  Nutanix: Host is in degraded status
sev=4 state=0  Nutanix: Redundancy factor mismatched
sev=2 state=0  OCI Autonomous DB: Available, needs attention
sev=2 state=0  OCI Autonomous DB: Current CPU utilization is high
sev=4 state=0  OCI Autonomous DB: Current CPU utilization is too high
sev=2 state=0  OCI Autonomous DB: Current storage utilization is high
sev=4 state=0  OCI Autonomous DB: Current storage utilization is too high
sev=4 state=0  OCI Autonomous DB: Database is not available
sev=4 state=0  OCI Autonomous DB: Database is not available or accessible
sev=2 state=0  OCI Autonomous DB: Restore has failed
sev=1 state=0  OCI Autonomous DB: State has changed
sev=2 state=0  OCI Autonomous DB: State unknown
sev=2 state=0  OCI Block Volume: Block volume state unknown
sev=4 state=0  OCI Block Volume: Block volume terminated or faulty
sev=2 state=0  OCI Boot Volume: Boot volume state unknown
sev=4 state=0  OCI Boot Volume: Boot volume terminated or faulty
sev=4 state=0  OCI Compute: Compute instance is not available
sev=2 state=0  OCI Compute: Current CPU utilization is high
sev=4 state=0  OCI Compute: Current CPU utilization is too high
sev=2 state=0  OCI Compute: Current memory utilization is high
sev=4 state=0  OCI Compute: Current memory utilization is too high
sev=1 state=0  OCI Compute: State has changed
sev=1 state=0  OCI Object Storage: Object lifecycle management policy has changed
sev=4 state=0  OCI VCN: VCN state terminated
sev=2 state=0  OCI VCN: VCN state unknown
sev=1 state=0  OpenBSD: Configured max number of opened files is too low on {HOST.NAME}
sev=1 state=0  OpenBSD: Configured max number of processes is too low on {HOST.NAME}
sev=2 state=0  OpenBSD: /etc/passwd has been changed on {HOST.NAME}
sev=1 state=0  OpenBSD: Host information was changed on {HOST.NAME}
sev=1 state=0  OpenBSD: {HOST.NAME} has just been restarted
sev=1 state=0  OpenBSD: Hostname was changed on {HOST.NAME}
sev=3 state=0  OpenBSD: Lack of available memory on server {HOST.NAME}
sev=2 state=0  OpenBSD: Lack of free swap space on {HOST.NAME}
sev=2 state=0  OpenBSD: Processor load is too high on {HOST.NAME}
sev=2 state=0  OpenBSD: Too many processes on {HOST.NAME}
sev=2 state=0  OpenBSD: Too many processes running on {HOST.NAME}
sev=3 state=0  OpenBSD: Zabbix agent is not available
sev=2 state=0  OpenStack Nova: Current instances count is high
sev=4 state=0  OpenStack Nova: Current instances count is too high
sev=2 state=0  OpenStack Nova: Current RAM usage is high
sev=4 state=0  OpenStack Nova: Current RAM usage is too high
sev=2 state=0  OpenStack Nova: Current vCPU usage is high
sev=4 state=0  OpenStack Nova: Current vCPU usage is too high
sev=3 state=0  OpenWeatherMap: There are errors in requests to OpenWeatherMap API
sev=3 state=0  OPNsense: DHCP server is not running
sev=3 state=0  OPNsense: DNS server is not running
sev=2 state=0  OPNsense: No SNMP data collection
sev=4 state=0  OPNsense: Packet filter is not running
sev=2 state=0  OPNsense: Source tracking table usage is high
sev=2 state=0  OPNsense: State table usage is high
sev=3 state=0  OPNsense: Web server is not running
sev=5 state=0  Oracle: Connection to database is unavailable
sev=2 state=0  Oracle: Failed to fetch info data
sev=1 state=0  Oracle: Failed to fetch info data
sev=1 state=0  Oracle: Host has been restarted
sev=1 state=0  Oracle: Host has been restarted
sev=1 state=0  Oracle: Instance hostname has changed
sev=1 state=0  Oracle: Instance hostname has changed
sev=1 state=0  Oracle: Instance name has changed
sev=1 state=0  Oracle: Instance name has changed
sev=5 state=0  Oracle: LISTENER process is not running
sev=2 state=0  Oracle: Number of REDO logs available for switching is too low
sev=2 state=0  Oracle: Number of REDO logs available for switching is too low
sev=5 state=0  Oracle: Port {$ORACLE.PORT} is unavailable
sev=2 state=0  Oracle: Shared pool free is too low
sev=2 state=0  Oracle: Shared pool free is too low
sev=2 state=0  Oracle: Too high database concurrency
sev=2 state=0  Oracle: Too high database concurrency
sev=2 state=0  Oracle: Too many active processes
sev=2 state=0  Oracle: Too many active processes
sev=2 state=0  Oracle: Too many active sessions
sev=2 state=0  Oracle: Too many active sessions
sev=2 state=0  Oracle: Too many database files
sev=2 state=0  Oracle: Too many database files
sev=2 state=0  Oracle: Too many locked sessions
sev=2 state=0  Oracle: Too many locked sessions
sev=2 state=0  Oracle: Too many sessions locked
sev=2 state=0  Oracle: Too many sessions locked
sev=2 state=0  Oracle: Total PGA inuse is too high
sev=2 state=0  Oracle: Total PGA inuse is too high
sev=1 state=0  Oracle: Version has changed
sev=1 state=0  Oracle: Version has changed
sev=2 state=0  Oracle: Zabbix account will expire soon
sev=2 state=0  Oracle: Zabbix account will expire soon
sev=4 state=0  PA-440: Failed to get certificate data from the API
sev=4 state=0  PA-440: Failed to get device certificate data from the API
sev=4 state=0  PA-440: Failed to get environmental data from the API
sev=4 state=0  PA-440: Failed to get HA data from the API
sev=4 state=0  PA-440: Failed to get license data from the API
sev=4 state=0  PA-440: Failed to get OSPF neighbor data from the API
sev=4 state=0  PA-440: Failed to get OSPFv3 neighbor data from the API
sev=4 state=0  PA-440: Failed to get session info data from the API
sev=4 state=0  PA-440: Failed to get system info data from the API
sev=4 state=0  PA-440: Failed to get system state data from the API
sev=3 state=0  PFSense: DHCP server is not running
sev=3 state=0  PFSense: DNS server is not running
sev=2 state=0  PFSense: No SNMP data collection
sev=4 state=0  PFSense: Packet filter is not running
sev=2 state=0  PFSense: Source tracking table usage is high
sev=2 state=0  PFSense: State table usage is high
sev=3 state=0  PFSense: Web server is not running
sev=2 state=0  PHP-FPM: Detected slow requests
sev=2 state=0  PHP-FPM: Detected slow requests
sev=2 state=0  PHP-FPM: Detected slow requests
sev=1 state=0  PHP-FPM: Failed to fetch info data
sev=1 state=0  PHP-FPM: Manager changed
sev=1 state=0  PHP-FPM: Manager changed
sev=1 state=0  PHP-FPM: Manager changed
sev=1 state=0  PHP-FPM: Pool has been restarted
sev=1 state=0  PHP-FPM: Pool has been restarted
sev=1 state=0  PHP-FPM: Pool has been restarted
sev=2 state=0  PHP-FPM: Queue utilization is high
sev=2 state=0  PHP-FPM: Queue utilization is high
sev=2 state=0  PHP-FPM: Queue utilization is high
sev=4 state=0  PHP-FPM: Service is down
sev=1 state=0  PHP-FPM: Version has changed
sev=1 state=0  PHP-FPM: Version has changed
sev=1 state=0  PHP-FPM: Version has changed
sev=2 state=0  PostgreSQL: Cache hit ratio too low
sev=2 state=0  PostgreSQL: Cache hit ratio too low
sev=1 state=0  PostgreSQL: Configuration has changed
sev=1 state=0  PostgreSQL: Configuration has changed
sev=3 state=0  PostgreSQL: Dbstat: Checksum failures detected
sev=3 state=0  PostgreSQL: Dbstat: Checksum failures detected
sev=3 state=0  PostgreSQL: Dbstat: Checksum failures detected
sev=2 state=0  PostgreSQL: Failed to get items
sev=2 state=0  PostgreSQL: Failed to get items
sev=3 state=0  PostgreSQL: Oldest xid is too big
sev=3 state=0  PostgreSQL: Oldest xid is too big
sev=3 state=0  PostgreSQL: Oldest xid is too big
sev=3 state=0  PostgreSQL: Oldest xid is too big
sev=3 state=0  PostgreSQL: Replication is down
sev=3 state=0  PostgreSQL: Replication is down
sev=3 state=0  PostgreSQL: Required checkpoints occur too frequently
sev=3 state=0  PostgreSQL: Required checkpoints occur too frequently
sev=3 state=0  PostgreSQL: Response too long
sev=3 state=0  PostgreSQL: Response too long
sev=3 state=0  PostgreSQL: Service has been restarted
sev=3 state=0  PostgreSQL: Service has been restarted
sev=3 state=0  PostgreSQL: Service has been restarted
sev=3 state=0  PostgreSQL: Service has been restarted
sev=3 state=0  PostgreSQL: Service has been restarted
sev=3 state=0  PostgreSQL: Service has been restarted
sev=4 state=0  PostgreSQL: Service is down
sev=4 state=0  PostgreSQL: Service is down
sev=4 state=0  PostgreSQL: Service is down
sev=4 state=0  PostgreSQL: Service is down
sev=4 state=0  PostgreSQL: Service is down
sev=4 state=0  PostgreSQL: Service is down
sev=3 state=0  PostgreSQL: Streaming lag with master is too high
sev=3 state=0  PostgreSQL: Streaming lag with master is too high
sev=3 state=0  PostgreSQL: Total number of connections is too high
sev=3 state=0  PostgreSQL: Total number of connections is too high
sev=3 state=0  PostgreSQL: Total number of connections is too high
sev=3 state=0  PostgreSQL: Total number of connections is too high
sev=3 state=0  PostgreSQL: Total number of connections is too high
sev=3 state=0  PostgreSQL: Total number of connections is too high
sev=1 state=0  PostgreSQL: Version has changed
sev=1 state=0  PostgreSQL: Version has changed
sev=1 state=0  PostgreSQL: Version has changed
sev=1 state=0  PostgreSQL: Version has changed
sev=1 state=0  PostgreSQL: Version has changed
sev=1 state=0  PostgreSQL: Version has changed
sev=4 state=0  Proxmox VE: API service not available
sev=3 state=0  Pure Storage FlashArray: Authentication has failed
sev=3 state=0  Pure Storage FlashArray: Authentication has failed
sev=4 state=0  Pure Storage FlashArray: Critical alerts have been detected
sev=2 state=0  Pure Storage FlashArray: Phone Home has been disabled
sev=2 state=0  Pure Storage FlashArray: Phone Home has been disabled
sev=4 state=0  Pure Storage FlashArray: RemoteAssist has been enabled
sev=4 state=0  Pure Storage FlashArray: RemoteAssist has been enabled
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get alerts data' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get certificates' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get certificates' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get hardware data' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get hardware data' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get hosts' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get hosts' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get network interfaces' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get network interfaces' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get pods' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get pods' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get storage array data' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get storage array data' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get support information' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get volumes' metric
sev=2 state=0  Pure Storage FlashArray: There are errors in the 'Get volumes' metric
sev=2 state=0  Pure Storage FlashArray: Warning alerts have been detected
sev=1 state=0  QTech QSW: Device has been replaced
sev=1 state=0  QTech QSW: Firmware has changed
sev=2 state=0  QTech QSW: High CPU utilization
sev=2 state=0  QTech QSW: High ICMP ping loss
sev=2 state=0  QTech QSW: High ICMP ping response time
sev=3 state=0  QTech QSW: High memory utilization
sev=2 state=0  QTech QSW: Host has been restarted
sev=2 state=0  QTech QSW: No SNMP data collection
sev=1 state=0  QTech QSW: Operating system description has changed
sev=1 state=0  QTech QSW: System name has changed
sev=4 state=0  QTech QSW: Temperature is above critical threshold
sev=2 state=0  QTech QSW: Temperature is above warning threshold
sev=3 state=0  QTech QSW: Temperature is too low
sev=4 state=0  QTech QSW: Unavailable by ICMP ping
sev=2 state=0  RabbitMQ cluster: Failed to fetch overview data
sev=2 state=0  RabbitMQ cluster: Failed to fetch overview data
sev=2 state=0  RabbitMQ node: Failed to fetch nodes data
sev=3 state=0  RabbitMQ node: Free disk space alarm
sev=3 state=0  RabbitMQ node: Free disk space alarm
sev=1 state=0  RabbitMQ node: Host has been restarted
sev=1 state=0  RabbitMQ node: Host has been restarted
sev=3 state=0  RabbitMQ node: Memory alarm
sev=3 state=0  RabbitMQ node: Memory alarm
sev=3 state=0  RabbitMQ node: Node is not running
sev=2 state=0  RabbitMQ node: Number of network partitions is too high
sev=2 state=0  RabbitMQ node: Number of network partitions is too high
sev=3 state=0  RabbitMQ node: Service is down
sev=2 state=0  RabbitMQ node: Service response time is too high
sev=1 state=0  RabbitMQ node: Version has changed
sev=1 state=0  RabbitMQ node: Version has changed
sev=1 state=0  Redis: Configuration has changed
sev=4 state=0  Redis: Connections are rejected
sev=2 state=0  Redis: Failed to fetch info data
sev=1 state=0  Redis: Host has been restarted
sev=2 state=0  Redis: Last AOF write operation failed
sev=2 state=0  Redis: Last RDB save operation failed
sev=2 state=0  Redis: Memory fragmentation ratio is too high
sev=1 state=0  Redis: Number of slaves has changed
sev=2 state=0  Redis: Replication role has changed
sev=3 state=0  Redis: Service is down
sev=1 state=0  Redis: Too many entries in the slowlog
sev=2 state=0  Redis: Total number of connected clients is too high
sev=1 state=0  Redis: Version has changed
sev=1 state=0  Ribbon: Application has been restarted
sev=3 state=0  Ribbon: Chassis status - Card Failed
sev=2 state=0  Ribbon: DNS server 1 has been changed
sev=2 state=0  Ribbon: DNS server 2 has been changed
sev=2 state=0  Ribbon: Failed to get metric data
sev=2 state=0  Ribbon: Failed to get metric data
sev=3 state=0  Ribbon: High cpu utilization
sev=3 state=0  Ribbon: High CPU utilization
sev=3 state=0  Ribbon: High memory utilization
sev=3 state=0  Ribbon: High memory utilization
sev=3 state=0  Ribbon: High swap utilization
sev=1 state=0  Ribbon: Role has been changed
sev=1 state=0  Ribbon: Server has been restarted
sev=2 state=0  Ribbon: Synchronization status in not complete
sev=3 state=0  Ribbon: System status - Card Failed
sev=4 state=0  Ribbon: Temperature on chassis core switch is above critical threshold
sev=4 state=0  Ribbon: Temperature on the bottom of the main board is above critical threshold
sev=4 state=0  Ribbon: Temperature on the top of the main board is above critical threshold
sev=1 state=0  SNS: Device has been replaced
sev=1 state=0  SNS: Device has been restarted
sev=3 state=0  SNS: Faulty HA link
sev=3 state=0  SNS: HA synchronization error
sev=2 state=0  SNS: High ICMP ping loss
sev=2 state=0  SNS: High ICMP ping response time
sev=3 state=0  SNS: High memory utilization
sev=2 state=0  SNS: No SNMP data collection
sev=1 state=0  SNS: System name has changed
sev=4 state=0  SNS: Unavailable by ICMP ping
sev=1 state=0  Solaris: Configured max number of processes is too low
sev=2 state=0  Solaris: Disk I/O is overloaded
sev=2 state=0  Solaris: /etc/passwd has been changed
sev=1 state=0  Solaris: Host information was changed
sev=1 state=0  Solaris: Hostname was changed
sev=3 state=0  Solaris: Lack of available memory on server
sev=2 state=0  Solaris: Lack of free swap space
sev=2 state=0  Solaris: Processor load is too high
sev=1 state=0  Solaris: Server has just been restarted
sev=2 state=0  Solaris: Too many processes
sev=2 state=0  Solaris: Too many processes running
sev=3 state=0  Solaris: Zabbix agent is not available
sev=2 state=0  Squid: High sys page faults rate
sev=3 state=0  Squid: Port {$SQUID.HTTP.PORT} is down
sev=1 state=0  Squid: Squid has been restarted
sev=2 state=0  Squid: Squid is running out of file descriptors
sev=1 state=0  Squid: Squid version has been changed
sev=4 state=0  Squid: Swap usage is more than high watermark
sev=2 state=0  Squid: Swap usage is more than low watermark
sev=2 state=0  Supermicro Aten: High ICMP ping loss
sev=2 state=0  Supermicro Aten: High ICMP ping response time
sev=2 state=0  Supermicro Aten: Host has been restarted
sev=2 state=0  Supermicro Aten: No SNMP data collection
sev=1 state=0  Supermicro Aten: System name has changed
sev=4 state=0  Supermicro Aten: Unavailable by ICMP ping
sev=2 state=0  TiDB: Current number of open files is too high
sev=2 state=0  TiDB: Heap memory usage is too high
sev=1 state=0  TiDB: Instance has been restarted
sev=3 state=0  TiDB: Instance is not responding
sev=1 state=0  TiDB PD: Instance has been restarted
sev=3 state=0  TiDB PD: Instance is not responding
sev=1 state=0  TiDB PD: Version has changed
sev=3 state=0  TiDB: There are panicked TiDB threads
sev=1 state=0  TiDB TiKV: Instance has been restarted
sev=2 state=0  TiDB TiKV: Too many coprocessor request error
sev=3 state=0  TiDB TiKV: Too many pending commands
sev=3 state=0  TiDB TiKV: Too many pending tasks
sev=3 state=0  TiDB: Too few keep alive operations
sev=2 state=0  TiDB: Too many DDL waiting jobs
sev=3 state=0  TiDB: Too many region related errors
sev=3 state=0  TiDB: Too many schema lease errors
sev=3 state=0  TiDB: Too many schema lease errors
sev=2 state=0  TiDB: Too many time jump backs
sev=1 state=0  TiDB: Version has changed
sev=1 state=0  TP-LINK: Device has been replaced
sev=1 state=0  TP-LINK: Firmware has changed
sev=2 state=0  TP-LINK: High ICMP ping loss
sev=2 state=0  TP-LINK: High ICMP ping response time
sev=2 state=0  TP-LINK: Host has been restarted
sev=2 state=0  TP-LINK: No SNMP data collection
sev=1 state=0  TP-LINK: System name has changed
sev=4 state=0  TP-LINK: Unavailable by ICMP ping
sev=2 state=0  Travis CI: Failed to fetch home page
sev=4 state=0  Travis CI: Service is unavailable
sev=2 state=0  TrueNAS CORE: High ICMP ping loss
sev=2 state=0  TrueNAS CORE: High ICMP ping response time
sev=3 state=0  TrueNAS CORE: High memory utilization
sev=2 state=0  TrueNAS CORE: High swap space usage
sev=2 state=0  TrueNAS CORE: Host has been restarted
sev=3 state=0  TrueNAS CORE: Lack of available memory
sev=3 state=0  TrueNAS CORE: Load average is too high
sev=2 state=0  TrueNAS CORE: No SNMP data collection
sev=1 state=0  TrueNAS CORE: System name has changed
sev=4 state=0  TrueNAS CORE: Unavailable by ICMP ping
sev=1 state=0  Ubiquiti AirOS: Firmware has changed
sev=2 state=0  Ubiquiti AirOS: High ICMP ping loss
sev=2 state=0  Ubiquiti AirOS: High ICMP ping response time
sev=3 state=0  Ubiquiti AirOS: High memory utilization
sev=2 state=0  Ubiquiti AirOS: Host has been restarted
sev=2 state=0  Ubiquiti AirOS: No SNMP data collection
sev=1 state=0  Ubiquiti AirOS: System name has changed
sev=4 state=0  Ubiquiti AirOS: Unavailable by ICMP ping
sev=3 state=0  Veeam Backup: Failed job runs is too high
sev=3 state=0  Veeam Backup: There are errors in requests to API
sev=3 state=0  Veeam Backup: There are errors in requests to API
sev=2 state=0  Veeam Backup: Warning job runs is too high
sev=2 state=0  VeloCloud Edge: Edge has been restarted
sev=2 state=0  VeloCloud Edge: Edge is in "OFFLINE" state
sev=2 state=0  VeloCloud Edge: Failed to get metric data
sev=2 state=0  VeloCloud Edge: HA state is in "FAILED" state
sev=2 state=0  VeloCloud Edge: High CPU utilization
sev=2 state=0  VeloCloud Edge: High memory utilization
sev=3 state=0  VeloCloud: Orchestrator API version has changed
sev=1 state=0  VeloCloud: Orchestrator build has changed
sev=1 state=0  VeloCloud: Orchestrator version has changed
sev=1 state=0  VeloCloud: System properties have changed
sev=2 state=0  VeloCloud: There are errors in aggregate script item
sev=2 state=0  VeloCloud: There are errors in network gateways item
sev=2 state=0  VeloCloud: There are errors in version info item
sev=2 state=0  VMware: Failed to get Overall Health VC State
sev=2 state=0  VMware FQDN: Failed to get Overall Health VC State
sev=3 state=0  VMware FQDN: Overall Health VC State is not Green
sev=3 state=0  VMware Guest: Snapshot consolidation needed
sev=2 state=0  VMware Guest: VM has been restarted
sev=3 state=0  VMware Guest: VM is not running
sev=2 state=0  VMware Guest: VMware Tools is not running
sev=2 state=0  VMware Hypervisor: Hypervisor has been restarted
sev=3 state=0  VMware Hypervisor: Hypervisor is down
sev=4 state=0  VMware Hypervisor: The {$VMWARE.HV.UUID} health is Red
sev=3 state=0  VMware Hypervisor: The {$VMWARE.HV.UUID} health is Yellow
sev=3 state=0  VMware: Overall Health VC State is not Green
sev=2 state=0  Vyatta: High ICMP ping loss
sev=2 state=0  Vyatta: High ICMP ping response time
sev=2 state=0  Vyatta: Host has been restarted
sev=3 state=0  Vyatta: Load average is too high
sev=2 state=0  Vyatta: Memory utilization is high
sev=4 state=0  Vyatta: Memory utilization is too high
sev=2 state=0  Vyatta: No SNMP data collection
sev=4 state=0  Vyatta: Unavailable by ICMP ping
sev=4 state=0  Website by Browser: Failed to get metrics data
sev=2 state=0  Website by Browser: Website navigation load event time is too slow
sev=2 state=0  Website by Browser: Website resource load event time is too slow
sev=1 state=0  WildFly Domain: WildFly: Host has been restarted
sev=1 state=0  WildFly Domain: WildFly: Version has changed
sev=2 state=0  WildFly Server: Failed to fetch info data
sev=1 state=0  WildFly Server: Host has been restarted
sev=2 state=0  WildFly Server: Server controller is not in RUNNING state
sev=2 state=0  WildFly Server: Server needs to restart for configuration change.
sev=1 state=0  WildFly Server: Version has changed
sev=4 state=0  Windows: Active checks are not available
sev=2 state=0  Windows: CPU interrupt time is too high
sev=2 state=0  Windows: CPU interrupt time is too high
sev=2 state=0  Windows: CPU privileged time is too high
sev=2 state=0  Windows: CPU privileged time is too high
sev=2 state=0  Windows: CPU queue length is too high
sev=2 state=0  Windows: CPU queue length is too high
sev=2 state=0  Windows: High CPU utilization
sev=2 state=0  Windows: High CPU utilization
sev=2 state=0  Windows: High CPU utilization
sev=2 state=0  Windows: High ICMP ping loss
sev=2 state=0  Windows: High ICMP ping response time
sev=3 state=0  Windows: High memory utilization
sev=3 state=0  Windows: High memory utilization
sev=2 state=0  Windows: High swap space usage
sev=2 state=0  Windows: High swap space usage
sev=2 state=0  Windows: Host has been restarted
sev=2 state=0  Windows: Host has been restarted
sev=2 state=0  Windows: Host has been restarted
sev=2 state=0  Windows: No SNMP data collection
sev=2 state=0  Windows: Number of free system page table entries is too low
sev=2 state=0  Windows: Number of free system page table entries is too low
sev=1 state=0  Windows: Operating system description has changed
sev=1 state=0  Windows: Operating system description has changed
sev=1 state=0  Windows: System name has changed
sev=1 state=0  Windows: System name has changed
sev=1 state=0  Windows: System name has changed
sev=2 state=0  Windows: System time is out of sync
sev=2 state=0  Windows: The Memory Pages/sec is too high
sev=2 state=0  Windows: The Memory Pages/sec is too high
sev=4 state=0  Windows: Unavailable by ICMP ping
sev=3 state=0  Windows: Zabbix agent is not available
sev=3 state=0  Windows: Zabbix agent is not available
sev=2 state=0  YugabyteDB Cluster: Average utilization of connections is high
sev=4 state=0  YugabyteDB Cluster: Average utilization of connections is too high
sev=3 state=0  YugabyteDB Cluster: Cluster is not healthy
sev=1 state=0  YugabyteDB Cluster: Cluster software version has changed
sev=2 state=0  YugabyteDB Cluster: CPU utilization is high
sev=4 state=0  YugabyteDB Cluster: CPU utilization is too high
sev=2 state=0  YugabyteDB Cluster: Failed to fetch data
sev=2 state=0  YugabyteDB Cluster: Failed to fetch metric data
sev=2 state=0  YugabyteDB Cluster: Memory utilization is high
sev=4 state=0  YugabyteDB Cluster: Memory utilization is too high
sev=4 state=0  YugabyteDB Cluster: Storage space is critically low
sev=2 state=0  YugabyteDB Cluster: Storage space is low
sev=1 state=0  YugabyteDB Cluster: YB controller version has changed
sev=2 state=0  YugabyteDB: Failed to fetch data
sev=3 state=0  Zabbix agent is not available
sev=3 state=0  Zabbix agent is not available
sev=3 state=0  Zabbix proxy: Excessive configuration cache usage
sev=3 state=0  Zabbix proxy: Excessive configuration cache usage
sev=3 state=0  Zabbix proxy: Excessive configuration cache usage
sev=3 state=0  Zabbix proxy: Excessive configuration cache usage
sev=3 state=0  Zabbix proxy: Excessive history cache usage
sev=3 state=0  Zabbix proxy: Excessive history cache usage
sev=3 state=0  Zabbix proxy: Excessive history cache usage
sev=3 state=0  Zabbix proxy: Excessive history cache usage
sev=3 state=0  Zabbix proxy: Excessive history index cache usage
sev=3 state=0  Zabbix proxy: Excessive history index cache usage
sev=3 state=0  Zabbix proxy: Excessive history index cache usage
sev=3 state=0  Zabbix proxy: Excessive history index cache usage
sev=3 state=0  Zabbix proxy: Excessive proxy memory buffer usage
sev=3 state=0  Zabbix proxy: Excessive proxy memory buffer usage
sev=3 state=0  Zabbix proxy: Excessive proxy memory buffer usage
sev=3 state=0  Zabbix proxy: Excessive proxy memory buffer usage
sev=3 state=0  Zabbix proxy: Excessive vmware cache usage
sev=3 state=0  Zabbix proxy: Excessive vmware cache usage
sev=3 state=0  Zabbix proxy: Excessive vmware cache usage
sev=3 state=0  Zabbix proxy: Excessive vmware cache usage
sev=2 state=0  Zabbix proxy: Failed to fetch stats data
sev=2 state=0  Zabbix proxy: Failed to fetch stats data
sev=2 state=0  Zabbix proxy: Failed to fetch stats data
sev=1 state=0  Zabbix proxy: {HOST.NAME} has been restarted
sev=1 state=0  Zabbix proxy: {HOST.NAME} has been restarted
sev=1 state=0  Zabbix proxy: {HOST.NAME} has been restarted
sev=1 state=0  Zabbix proxy: {HOST.NAME} has been restarted
sev=2 state=0  Zabbix proxy: More than 100 items have been missing data for over 10 minutes
sev=2 state=0  Zabbix proxy: More than 100 items have been missing data for over 10 minutes
sev=2 state=0  Zabbix proxy: More than 100 items have been missing data for over 10 minutes
sev=2 state=0  Zabbix proxy: More than 100 items have been missing data for over 10 minutes
sev=3 state=0  Zabbix proxy: Utilization of agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of availability manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of availability manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of availability manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of availability manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of browser poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of browser poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of browser poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of browser poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of data sender processes is high
sev=3 state=0  Zabbix proxy: Utilization of data sender processes is high
sev=3 state=0  Zabbix proxy: Utilization of data sender processes is high
sev=3 state=0  Zabbix proxy: Utilization of data sender processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of history syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of history syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of history syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of history syncer processes is high
sev=3 state=0  Zabbix proxy: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix proxy: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix proxy: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix proxy: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix proxy: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of http poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix proxy: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix proxy: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix proxy: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix proxy: Utilization of internal poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of internal poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of internal poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of internal poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of java poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of java poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of java poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of java poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix proxy: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix proxy: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix proxy: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix proxy: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of task manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of task manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of task manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of task manager processes is high
sev=3 state=0  Zabbix proxy: Utilization of trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of trapper processes is high
sev=3 state=0  Zabbix proxy: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix proxy: Utilization of vmware collector processes is high
sev=3 state=0  Zabbix proxy: Utilization of vmware collector processes is high
sev=3 state=0  Zabbix proxy: Utilization of vmware collector processes is high
sev=3 state=0  Zabbix proxy: Utilization of vmware collector processes is high
sev=1 state=0  Zabbix proxy: Version has changed
sev=1 state=0  Zabbix proxy: Version has changed
sev=1 state=0  Zabbix proxy: Version has changed
sev=1 state=0  Zabbix proxy: Version has changed
sev=5 state=0  Zabbix proxy: Wrong template assigned
sev=5 state=0  Zabbix proxy: Wrong template assigned
sev=5 state=0  Zabbix proxy: Wrong template assigned
sev=5 state=0  Zabbix proxy: Wrong template assigned
sev=3 state=0  Zabbix server: Excessive configuration cache usage
sev=3 state=0  Zabbix server: Excessive configuration cache usage
sev=3 state=0  Zabbix server: Excessive configuration cache usage
sev=3 state=0  Zabbix server: Excessive configuration cache usage
sev=3 state=0  Zabbix server: Excessive history cache usage
sev=3 state=0  Zabbix server: Excessive history cache usage
sev=3 state=0  Zabbix server: Excessive history cache usage
sev=3 state=0  Zabbix server: Excessive history cache usage
sev=3 state=0  Zabbix server: Excessive history index cache usage
sev=3 state=0  Zabbix server: Excessive history index cache usage
sev=3 state=0  Zabbix server: Excessive history index cache usage
sev=3 state=0  Zabbix server: Excessive history index cache usage
sev=3 state=0  Zabbix server: Excessive trends cache usage
sev=3 state=0  Zabbix server: Excessive trends cache usage
sev=3 state=0  Zabbix server: Excessive trends cache usage
sev=3 state=0  Zabbix server: Excessive trends cache usage
sev=3 state=0  Zabbix server: Excessive value cache usage
sev=3 state=0  Zabbix server: Excessive value cache usage
sev=3 state=0  Zabbix server: Excessive value cache usage
sev=3 state=0  Zabbix server: Excessive value cache usage
sev=3 state=0  Zabbix server: Excessive vmware cache usage
sev=3 state=0  Zabbix server: Excessive vmware cache usage
sev=3 state=0  Zabbix server: Excessive vmware cache usage
sev=3 state=0  Zabbix server: Excessive vmware cache usage
sev=2 state=0  Zabbix server: Failed to fetch stats data
sev=2 state=0  Zabbix server: Failed to fetch stats data
sev=2 state=0  Zabbix server: Failed to fetch stats data
sev=2 state=0  Zabbix server: More than 100 items have been missing data for over 10 minutes
sev=2 state=0  Zabbix server: More than 100 items have been missing data for over 10 minutes
sev=2 state=0  Zabbix server: More than 100 items have been missing data for over 10 minutes
sev=2 state=0  Zabbix server: More than 100 items have been missing data for over 10 minutes
sev=3 state=0  Zabbix server: Utilization of agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of alerter processes is high
sev=3 state=0  Zabbix server: Utilization of alerter processes is high
sev=3 state=0  Zabbix server: Utilization of alerter processes is high
sev=3 state=0  Zabbix server: Utilization of alerter processes is high
sev=3 state=0  Zabbix server: Utilization of alert manager processes is high
sev=3 state=0  Zabbix server: Utilization of alert manager processes is high
sev=3 state=0  Zabbix server: Utilization of alert manager processes is high
sev=3 state=0  Zabbix server: Utilization of alert manager processes is high
sev=3 state=0  Zabbix server: Utilization of alert syncer processes is high
sev=3 state=0  Zabbix server: Utilization of alert syncer processes is high
sev=3 state=0  Zabbix server: Utilization of alert syncer processes is high
sev=3 state=0  Zabbix server: Utilization of alert syncer processes is high
sev=3 state=0  Zabbix server: Utilization of availability manager processes is high
sev=3 state=0  Zabbix server: Utilization of availability manager processes is high
sev=3 state=0  Zabbix server: Utilization of availability manager processes is high
sev=3 state=0  Zabbix server: Utilization of availability manager processes is high
sev=3 state=0  Zabbix server: Utilization of browser poller processes is high
sev=3 state=0  Zabbix server: Utilization of browser poller processes is high
sev=3 state=0  Zabbix server: Utilization of browser poller processes is high
sev=3 state=0  Zabbix server: Utilization of browser poller processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer worker processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer worker processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer worker processes is high
sev=3 state=0  Zabbix server: Utilization of configuration syncer worker processes is high
sev=3 state=0  Zabbix server: Utilization of connector manager processes is high
sev=3 state=0  Zabbix server: Utilization of connector manager processes is high
sev=3 state=0  Zabbix server: Utilization of connector manager processes is high
sev=3 state=0  Zabbix server: Utilization of connector manager processes is high
sev=3 state=0  Zabbix server: Utilization of connector worker processes is high
sev=3 state=0  Zabbix server: Utilization of connector worker processes is high
sev=3 state=0  Zabbix server: Utilization of connector worker processes is high
sev=3 state=0  Zabbix server: Utilization of connector worker processes is high
sev=3 state=0  Zabbix server: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix server: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix server: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix server: Utilization of discovery manager processes is high
sev=3 state=0  Zabbix server: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix server: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix server: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix server: Utilization of discovery worker processes is high
sev=3 state=0  Zabbix server: Utilization of escalator processes is high
sev=3 state=0  Zabbix server: Utilization of escalator processes is high
sev=3 state=0  Zabbix server: Utilization of escalator processes is high
sev=3 state=0  Zabbix server: Utilization of escalator processes is high
sev=3 state=0  Zabbix server: Utilization of history poller processes is high
sev=3 state=0  Zabbix server: Utilization of history poller processes is high
sev=3 state=0  Zabbix server: Utilization of history poller processes is high
sev=3 state=0  Zabbix server: Utilization of history poller processes is high
sev=3 state=0  Zabbix server: Utilization of history syncer processes is high
sev=3 state=0  Zabbix server: Utilization of history syncer processes is high
sev=3 state=0  Zabbix server: Utilization of history syncer processes is high
sev=3 state=0  Zabbix server: Utilization of history syncer processes is high
sev=3 state=0  Zabbix server: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of http agent poller processes is high
sev=3 state=0  Zabbix server: Utilization of http poller processes is high
sev=3 state=0  Zabbix server: Utilization of http poller processes is high
sev=3 state=0  Zabbix server: Utilization of http poller processes is high
sev=3 state=0  Zabbix server: Utilization of http poller processes is high
sev=3 state=0  Zabbix server: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix server: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix server: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix server: Utilization of icmp pinger processes is high
sev=3 state=0  Zabbix server: Utilization of internal poller processes is high
sev=3 state=0  Zabbix server: Utilization of internal poller processes is high
sev=3 state=0  Zabbix server: Utilization of internal poller processes is high
sev=3 state=0  Zabbix server: Utilization of internal poller processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi manager processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix server: Utilization of ipmi poller processes is high
sev=3 state=0  Zabbix server: Utilization of java poller processes is high
sev=3 state=0  Zabbix server: Utilization of java poller processes is high
sev=3 state=0  Zabbix server: Utilization of java poller processes is high
sev=3 state=0  Zabbix server: Utilization of java poller processes is high
sev=3 state=0  Zabbix server: Utilization of LLD manager processes is high
sev=3 state=0  Zabbix server: Utilization of LLD manager processes is high
sev=3 state=0  Zabbix server: Utilization of LLD manager processes is high
sev=3 state=0  Zabbix server: Utilization of LLD manager processes is high
sev=3 state=0  Zabbix server: Utilization of LLD worker processes is high
sev=3 state=0  Zabbix server: Utilization of LLD worker processes is high
sev=3 state=0  Zabbix server: Utilization of LLD worker processes is high
sev=3 state=0  Zabbix server: Utilization of LLD worker processes is high
sev=3 state=0  Zabbix server: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix server: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix server: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix server: Utilization of ODBC poller processes is high
sev=3 state=0  Zabbix server: Utilization of poller processes is high
sev=3 state=0  Zabbix server: Utilization of poller processes is high
sev=3 state=0  Zabbix server: Utilization of poller processes is high
sev=3 state=0  Zabbix server: Utilization of poller processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing manager processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix server: Utilization of preprocessing worker processes is high
sev=3 state=0  Zabbix server: Utilization of proxy group manager processes is high
sev=3 state=0  Zabbix server: Utilization of proxy group manager processes is high
sev=3 state=0  Zabbix server: Utilization of proxy group manager processes is high
sev=3 state=0  Zabbix server: Utilization of proxy group manager processes is high
sev=3 state=0  Zabbix server: Utilization of proxy poller processes is high
sev=3 state=0  Zabbix server: Utilization of proxy poller processes is high
sev=3 state=0  Zabbix server: Utilization of proxy poller processes is high
sev=3 state=0  Zabbix server: Utilization of proxy poller processes is high
sev=3 state=0  Zabbix server: Utilization of report manager processes is high
sev=3 state=0  Zabbix server: Utilization of report manager processes is high
sev=3 state=0  Zabbix server: Utilization of report manager processes is high
sev=3 state=0  Zabbix server: Utilization of report manager processes is high
sev=3 state=0  Zabbix server: Utilization of report writer processes is high
sev=3 state=0  Zabbix server: Utilization of report writer processes is high
sev=3 state=0  Zabbix server: Utilization of report writer processes is high
sev=3 state=0  Zabbix server: Utilization of report writer processes is high
sev=3 state=0  Zabbix server: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix server: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix server: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix server: Utilization of self-monitoring processes is high
sev=3 state=0  Zabbix server: Utilization of service manager processes is high
sev=3 state=0  Zabbix server: Utilization of service manager processes is high
sev=3 state=0  Zabbix server: Utilization of service manager processes is high
sev=3 state=0  Zabbix server: Utilization of service manager processes is high
sev=3 state=0  Zabbix server: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix server: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix server: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix server: Utilization of snmp poller processes is high
sev=3 state=0  Zabbix server: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix server: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix server: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix server: Utilization of snmp trapper processes is high
sev=3 state=0  Zabbix server: Utilization of task manager processes is high
sev=3 state=0  Zabbix server: Utilization of task manager processes is high
sev=3 state=0  Zabbix server: Utilization of task manager processes is high
sev=3 state=0  Zabbix server: Utilization of task manager processes is high
sev=3 state=0  Zabbix server: Utilization of timer processes is high
sev=3 state=0  Zabbix server: Utilization of timer processes is high
sev=3 state=0  Zabbix server: Utilization of timer processes is high
sev=3 state=0  Zabbix server: Utilization of timer processes is high
sev=3 state=0  Zabbix server: Utilization of trapper processes is high
sev=3 state=0  Zabbix server: Utilization of trapper processes is high
sev=3 state=0  Zabbix server: Utilization of trapper processes is high
sev=3 state=0  Zabbix server: Utilization of trapper processes is high
sev=3 state=0  Zabbix server: Utilization of trigger housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of trigger housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of trigger housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of trigger housekeeper processes is high
sev=3 state=0  Zabbix server: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix server: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix server: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix server: Utilization of unreachable poller processes is high
sev=3 state=0  Zabbix server: Utilization of vmware collector processes is high
sev=3 state=0  Zabbix server: Utilization of vmware collector processes is high
sev=3 state=0  Zabbix server: Utilization of vmware collector processes is high
sev=3 state=0  Zabbix server: Utilization of vmware collector processes is high
sev=1 state=0  Zabbix server: Version has changed
sev=1 state=0  Zabbix server: Version has changed
sev=1 state=0  Zabbix server: Version has changed
sev=1 state=0  Zabbix server: Version has changed
sev=5 state=0  Zabbix server: Wrong template assigned
sev=5 state=0  Zabbix server: Wrong template assigned
sev=5 state=0  Zabbix server: Wrong template assigned
sev=5 state=0  Zabbix server: Wrong template assigned
sev=4 state=0  Zabbix server: Zabbix value cache working in low-memory mode
sev=4 state=0  Zabbix server: Zabbix value cache working in low-memory mode
sev=4 state=0  Zabbix server: Zabbix value cache working in low-memory mode
sev=4 state=0  Zabbix server: Zabbix value cache working in low-memory mode
sev=2 state=0  Zookeeper: Failed to fetch info data
sev=1 state=0  Zookeeper: Server mode has changed
sev=2 state=0  Zookeeper: Too many file descriptors used
sev=3 state=0  Zookeeper: Too many queued requests
sev=1 state=0  Zookeeper: Version has changed
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Device has been replaced
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=1 state=0  ZYXEL: Firmware has changed
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=2 state=0  ZYXEL: High CPU utilization
sev=3 state=0  ZYXEL: High memory utilization
sev=3 state=0  ZYXEL: High memory utilization
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=1 state=0  ZYXEL: Host has been restarted
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=2 state=0  ZYXEL: No SNMP data collection
sev=3 state=0  ZYXEL: Port {#SNMPINDEX} alarm
sev=3 state=0  ZYXEL: Port {#SNMPINDEX} alarm
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
sev=1 state=0  ZYXEL: Template does not match hardware
```

## Графики
```
Acronis Cyber Protect Cloud MSP by HTTP: Acronis CPC: Alerts overview
AIX by Zabbix agent: AIX: CPU jumps
AIX by Zabbix agent: AIX: CPU load
AIX by Zabbix agent: AIX: CPU utilization
AIX by Zabbix agent: AIX: Memory usage
Alcatel Timetra TiMOS by SNMP: Alcatel Timetra TiMOS: CPU utilization
Alcatel Timetra TiMOS by SNMP: Alcatel Timetra TiMOS: Memory usage
Alcatel Timetra TiMOS by SNMP: Alcatel Timetra TiMOS: Memory utilization
Apache by HTTP: Apache: Requests per second
Apache by HTTP: Apache: Worker states
Apache by HTTP: Apache: Workers total
Apache by Zabbix agent active: Apache: Requests per second
Apache by Zabbix agent active: Apache: Worker states
Apache by Zabbix agent active: Apache: Workers total
Apache by Zabbix agent: Apache: Requests per second
Apache by Zabbix agent: Apache: Worker states
Apache by Zabbix agent: Apache: Workers total
Apache Cassandra by JMX: Apache Cassandra: Client connections
Apache Cassandra by JMX: Apache Cassandra: Client requests rate
Apache Cassandra by JMX: Apache Cassandra: Client requests Read\Write latency
Apache Cassandra by JMX: Apache Cassandra: Dropped Messages
Apache Cassandra by JMX: Apache Cassandra: KeyCache Hit rate
Apache Cassandra by JMX: Apache Cassandra: Nodes state
Apache Cassandra by JMX: Apache Cassandra: Tables Read\Write latency
Apache Kafka by JMX: Kafka: Broker throughput
Apache Kafka by JMX: Kafka: ISR shrinks/expands rate
Apache Kafka by JMX: Kafka: Leader election rate
Apache Kafka by JMX: Kafka: Pending deletes
Apache Kafka by JMX: Kafka: Purgatory size
Apache Kafka by JMX: Kafka: Requests failed rate
Apache Kafka by JMX: Kafka: Requests performance
Apache Kafka by JMX: Kafka: Temporary memory size
Apache Kafka by JMX: Kafka: ZooKeeper connections rate
APC Smart-UPS 2200 RM by SNMP: APC Smart-UPS 2200 RM: Capacity of the UPS batteries
APC Smart-UPS 2200 RM by SNMP: APC Smart-UPS 2200 RM: Output
APC Smart-UPS 2200 RM by SNMP: APC Smart-UPS 2200 RM: Voltage
APC Smart-UPS 3000 XLM by SNMP: APC Smart-UPS 3000 XLM: Capacity of the UPS batteries
APC Smart-UPS 3000 XLM by SNMP: APC Smart-UPS 3000 XLM: Output
APC Smart-UPS 3000 XLM by SNMP: APC Smart-UPS 3000 XLM: Voltage
APC Smart-UPS RT 1000 RM XL by SNMP: APC Smart-UPS RT 1000 RM XL: Capacity of the UPS batteries
APC Smart-UPS RT 1000 RM XL by SNMP: APC Smart-UPS RT 1000 RM XL: Output
APC Smart-UPS RT 1000 RM XL by SNMP: APC Smart-UPS RT 1000 RM XL: Voltage
APC Smart-UPS RT 1000 XL by SNMP: APC Smart-UPS RT 1000 XL: Capacity of the UPS batteries
APC Smart-UPS RT 1000 XL by SNMP: APC Smart-UPS RT 1000 XL: Output
APC Smart-UPS RT 1000 XL by SNMP: APC Smart-UPS RT 1000 XL: Voltage
APC Smart-UPS SRT 5000 by SNMP: APC Smart-UPS SRT 5000: Capacity of the UPS batteries
APC Smart-UPS SRT 5000 by SNMP: APC Smart-UPS SRT 5000: Output
APC Smart-UPS SRT 5000 by SNMP: APC Smart-UPS SRT 5000: Voltage
APC Smart-UPS SRT 8000 by SNMP: APC Smart-UPS SRT 8000: Capacity of the UPS batteries
APC Smart-UPS SRT 8000 by SNMP: APC Smart-UPS SRT 8000: Output
APC Smart-UPS SRT 8000 by SNMP: APC Smart-UPS SRT 8000: Voltage
APC UPS by SNMP: APC UPS: Capacity of the UPS batteries
APC UPS by SNMP: APC UPS: Output
APC UPS by SNMP: APC UPS: Voltage
APC UPS Galaxy 3500 by SNMP: APC UPS Galaxy 3500: Capacity of the UPS batteries
APC UPS Galaxy 3500 by SNMP: APC UPS Galaxy 3500: Output
APC UPS Galaxy 3500 by SNMP: APC UPS Galaxy 3500: Voltage
APC UPS Symmetra LX by SNMP: APC UPS Symmetra LX: Capacity of the UPS batteries
APC UPS Symmetra LX by SNMP: APC UPS Symmetra LX: Output
APC UPS Symmetra LX by SNMP: APC UPS Symmetra LX: Voltage
APC UPS Symmetra RM by SNMP: APC UPS Symmetra RM: Capacity of the UPS batteries
APC UPS Symmetra RM by SNMP: APC UPS Symmetra RM: Output
APC UPS Symmetra RM by SNMP: APC UPS Symmetra RM: Voltage
APC UPS Symmetra RX by SNMP: APC UPS Symmetra RX: Capacity of the UPS batteries
APC UPS Symmetra RX by SNMP: APC UPS Symmetra RX: Output
APC UPS Symmetra RX by SNMP: APC UPS Symmetra RX: Voltage
Arista by SNMP: Arista: CPU utilization
Asterisk by HTTP: Asterisk: Calls stats
Asterisk by HTTP: Asterisk: IAX peers
Asterisk by HTTP: Asterisk: PJSIP peers
Asterisk by HTTP: Asterisk: SIP peers
AWS EC2 by HTTP: AWS EC2: Disk read/write bytes
AWS EC2 by HTTP: AWS EC2: Disk read/write rates
AWS EC2 by HTTP: AWS EC2: Network packets
AWS EC2 by HTTP: AWS EC2: Network traffic
AWS ECS Cluster by HTTP: AWS ECS Cluster: CPU Utilization
AWS ECS Cluster by HTTP: AWS ECS Cluster: Memory Utilization
AWS ECS Cluster by HTTP: AWS ECS Cluster: Network
AWS ECS Serverless Cluster by HTTP: AWS ECS Cluster: CPU Utilization
AWS ECS Serverless Cluster by HTTP: AWS ECS Cluster: Disk Utilization
AWS ECS Serverless Cluster by HTTP: AWS ECS Cluster: Memory Utilization
AWS ECS Serverless Cluster by HTTP: AWS ECS Cluster: Network
AWS ELB Application Load Balancer by HTTP: AWS ELB ALB: Connection Count
AWS ELB Application Load Balancer by HTTP: AWS ELB ALB: Consumed LCUs and Processed Bytes
AWS ELB Application Load Balancer by HTTP: AWS ELB ALB: HTTP Code
AWS ELB Application Load Balancer by HTTP: AWS ELB ALB: Requests Count and Response Time
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Concurrent Flows Count
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Concurrent Flows Count TCP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Concurrent Flows Count TLS
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Concurrent Flows Count UDP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Consumed LCUs and Processed Bytes
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Consumed LCUs TCP and Processed Bytes TCP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Consumed LCUs TLS and Processed Bytes TLS
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Consumed LCUs UDP and Processed Bytes UDP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: New Flow Count
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Peak Packets per second
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Security Group Blocked Flow Count ICMP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Security Group Blocked Flow Count TCP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: Security Group Blocked Flow Count UDP
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: TCP Reset Count
AWS ELB Network Load Balancer by HTTP: AWS ELB NLB: TLS Negotiation Error Count
AWS Lambda by HTTP: AWS Lambda: Async dropped events
AWS Lambda by HTTP: AWS Lambda: Async event age
AWS Lambda by HTTP: AWS Lambda: Asynchronous events
AWS Lambda by HTTP: AWS Lambda: Concurrent executions
AWS Lambda by HTTP: AWS Lambda: Duration
AWS Lambda by HTTP: AWS Lambda: Errors
AWS Lambda by HTTP: AWS Lambda: Invocations
AWS Lambda by HTTP: AWS Lambda: Throttles
AWS Lambda by HTTP: AWS Lambda: Unreserved concurrent executions
AWS RDS instance by HTTP: AWS RDS: Disk read/write IOPS
AWS RDS instance by HTTP: AWS RDS: Disk read/write latency
AWS RDS instance by HTTP: AWS RDS: Disk read/write throughput
AWS RDS instance by HTTP: AWS RDS: Local storage read/write IOPS
AWS RDS instance by HTTP: AWS RDS: Local storage read/write latency
AWS RDS instance by HTTP: AWS RDS: Local storage read/write throughput
AWS RDS instance by HTTP: AWS RDS: Network traffic
Azure Cosmos DB for MongoDB by HTTP: Azure MongoDB: Latency
Azure Cosmos DB for MongoDB by HTTP: Azure MongoDB: Requests
Azure Cosmos DB for MongoDB by HTTP: Azure MongoDB: Usage
Azure Microsoft SQL Database by HTTP: Azure Microsoft SQL: Connections
Azure Microsoft SQL Database by HTTP: Azure Microsoft SQL: CPU usage
Azure Microsoft SQL Database by HTTP: Azure Microsoft SQL: Storage utilization
Azure Microsoft SQL DTU Database by HTTP: Azure Microsoft SQL: Connections
Azure Microsoft SQL DTU Database by HTTP: Azure Microsoft SQL: DTU usage
Azure Microsoft SQL DTU Database by HTTP: Azure Microsoft SQL: Storage utilization
Azure Microsoft SQL Serverless Database by HTTP: Azure Microsoft SQL: Connections
Azure Microsoft SQL Serverless Database by HTTP: Azure Microsoft SQL: CPU usage
Azure Microsoft SQL Serverless Database by HTTP: Azure Microsoft SQL: Storage utilization
Azure MySQL Flexible Server by HTTP: Azure MySQL: Connections
Azure MySQL Flexible Server by HTTP: Azure MySQL: Network traffic
Azure MySQL Flexible Server by HTTP: Azure MySQL: Storage utilization
Azure MySQL Single Server by HTTP: Azure MySQL: Connections
Azure MySQL Single Server by HTTP: Azure MySQL: Network traffic
Azure MySQL Single Server by HTTP: Azure MySQL: Server log storage utilization
Azure MySQL Single Server by HTTP: Azure MySQL: Storage utilization
Azure PostgreSQL Flexible Server by HTTP: Azure PostgreSQL: Connections
Azure PostgreSQL Flexible Server by HTTP: Azure PostgreSQL: Network traffic
Azure PostgreSQL Flexible Server by HTTP: Azure PostgreSQL: Storage utilization
Azure PostgreSQL Single Server by HTTP: Azure PostgreSQL: Connections
Azure PostgreSQL Single Server by HTTP: Azure PostgreSQL: Network traffic
Azure PostgreSQL Single Server by HTTP: Azure PostgreSQL: Server log storage utilization
Azure PostgreSQL Single Server by HTTP: Azure PostgreSQL: Storage utilization
Azure SQL Managed Instance by HTTP: Average CPU percentage
Azure SQL Managed Instance by HTTP: IO bytes read/write
Azure SQL Managed Instance by HTTP: IO request count
Azure SQL Managed Instance by HTTP: Storage space used
Azure SQL Managed Instance by HTTP: Storage space utilization
Azure SQL Managed Instance by HTTP: Virtual core count
Azure Virtual Machine by HTTP: Azure: Data disk read/write Bps
Azure Virtual Machine by HTTP: Azure: Data disk read/write IOPS
Azure Virtual Machine by HTTP: Azure: Disk read/write bytes
Azure Virtual Machine by HTTP: Azure: Disk read/write IOPS
Azure Virtual Machine by HTTP: Azure: Flows
Azure Virtual Machine by HTTP: Azure: Network traffic
Azure Virtual Machine by HTTP: Azure: OS disk read/write Bps
Azure Virtual Machine by HTTP: Azure: OS disk read/write IOPS
Azure Virtual Machine by HTTP: Azure: Percentage CPU
Azure Virtual Machine by HTTP: Azure: Premium data disk cache read
Azure Virtual Machine by HTTP: Azure: Premium OS disk cache read
Azure VM Scale Set by HTTP: CPU Utilization
Azure VM Scale Set by HTTP: Data disk IOPS read/write
Azure VM Scale Set by HTTP: Data disk read/write Bps
Azure VM Scale Set by HTTP: Disk IOPS read/write
Azure VM Scale Set by HTTP: Disk read/write bytes
Azure VM Scale Set by HTTP: Flows
Azure VM Scale Set by HTTP: Network traffic, bytes
Azure VM Scale Set by HTTP: OS disk IOPS read/write
Azure VM Scale Set by HTTP: OS disk read/write Bps
Azure VM Scale Set by HTTP: Premium data disk cache read
Azure VM Scale Set by HTTP: Premium OS disk cache read
Azure VM Scale Set by HTTP: Virtual machine count
Brocade FC by SNMP: Brocade FC: CPU utilization
Brocade FC by SNMP: Brocade FC: Memory utilization
Brocade_Foundry Nonstackable by SNMP: Brocade: CPU utilization
Brocade_Foundry Nonstackable by SNMP: Brocade: Memory utilization
Brocade_Foundry Stackable by SNMP: Brocade: CPU utilization
Brocade_Foundry Stackable by SNMP: Brocade: Memory utilization
Ceph by Zabbix agent 2: Ceph: Cluster bandwidth
Ceph by Zabbix agent 2: Ceph: Cluster I/O
Ceph by Zabbix agent 2: Ceph: Free space
Ceph by Zabbix agent 2: Ceph: Overall OSD latency
Ceph by Zabbix agent 2: Ceph: Overall OSD utilization
Check Point Next Generation Firewall by SNMP: Check Point: CPU jumps
Check Point Next Generation Firewall by SNMP: Check Point: CPU usage
Check Point Next Generation Firewall by SNMP: Check Point: CPU utilization
Check Point Next Generation Firewall by SNMP: Check Point: Memory usage
Check Point Next Generation Firewall by SNMP: Check Point: Memory utilization
Check Point Next Generation Firewall by SNMP: Check Point: System load
Check Point Next Generation Firewall by SNMP: Check Point: VPN packets processed
Ciena 3906 by SNMP: Ciena: CPU utilization
Ciena 3906 by SNMP: Ciena: Memory utilization
Cisco IOS prior to 12.0_3_T by SNMP: Cisco IOS: CPU utilization
Cisco SD-WAN device by HTTP: SD-WAN: CPU usage
Cisco SD-WAN device by HTTP: SD-WAN: CPU utilization
Cisco SD-WAN device by HTTP: SD-WAN: Memory usage
Cisco SD-WAN device by HTTP: SD-WAN: Memory utilization
Cisco SD-WAN device by HTTP: SD-WAN: Processes
Cisco SD-WAN device by HTTP: SD-WAN: System load
Cisco Secure Firewall Threat Defense by HTTP: Cisco Secure FTD: CPU Utilization
ClickHouse by HTTP: ClickHouse: Current activity
ClickHouse by HTTP: ClickHouse: Current connections
ClickHouse by HTTP: ClickHouse: Distributed
ClickHouse by HTTP: ClickHouse: Insert/Merge bytes rate
ClickHouse by HTTP: ClickHouse: Insert/Merge rows rate
ClickHouse by HTTP: ClickHouse: Memory Usage
ClickHouse by HTTP: ClickHouse: Memory Utilization
ClickHouse by HTTP: ClickHouse: Queries rate
ClickHouse by HTTP: ClickHouse: Syscalls in fly
ClickHouse by HTTP: ClickHouse: Uptime
ClickHouse by HTTP: ClickHouse: Zookeeper exceptions rate
Cloudflare by HTTP: Cloudflare: Bandwidth
Cloudflare by HTTP: Cloudflare: Caching
Cloudflare by HTTP: Cloudflare: DNS requests
Cloudflare by HTTP: Cloudflare: HTTP response codes over time
Cloudflare by HTTP: Cloudflare: HTTP responses ratio over time
Cloudflare by HTTP: Cloudflare: IPs and threats
Cloudflare by HTTP: Cloudflare: Web requests
CockroachDB by HTTP: CockroachDB: CPU Time
CockroachDB by HTTP: CockroachDB: Disk: r/w IOPS, rate
CockroachDB by HTTP: CockroachDB: Disk: r/w, rate
CockroachDB by HTTP: CockroachDB: File descriptors
CockroachDB by HTTP: CockroachDB: KV transactions
CockroachDB by HTTP: CockroachDB: Memory usage
CockroachDB by HTTP: CockroachDB: Network traffic
CockroachDB by HTTP: CockroachDB: SQL statements
CockroachDB by HTTP: CockroachDB: SQL: Traffic
CockroachDB by HTTP: CockroachDB: SQL transactions
CockroachDB by HTTP: CockroachDB: Time series
Control-M server by HTTP: Control-M: Jobs statistics
Control-M server by HTTP: Control-M: Server state
Dell iDRAC by SNMP: Dell iDRAC: Uptime
DELL PowerEdge R660 by HTTP: Dell R660: CPU utilization
DELL PowerEdge R660 by HTTP: Dell R660: IO utilization
DELL PowerEdge R660 by HTTP: Dell R660: Memory utilization
DELL PowerEdge R660 by HTTP: Dell R660: SYS utilization
DELL PowerEdge R660 by SNMP: Dell R660: Uptime
DELL PowerEdge R720 by HTTP: Dell R720: CPU utilization
DELL PowerEdge R720 by HTTP: Dell R720: IO utilization
DELL PowerEdge R720 by HTTP: Dell R720: Memory utilization
DELL PowerEdge R720 by HTTP: Dell R720: SYS utilization
DELL PowerEdge R720 by SNMP: Dell R720: Uptime
DELL PowerEdge R740 by HTTP: Dell R740: CPU utilization
DELL PowerEdge R740 by HTTP: Dell R740: IO utilization
DELL PowerEdge R740 by HTTP: Dell R740: Memory utilization
DELL PowerEdge R740 by HTTP: Dell R740: SYS utilization
DELL PowerEdge R740 by SNMP: Dell R740: Uptime
DELL PowerEdge R750 by HTTP: Dell R750: CPU utilization
DELL PowerEdge R750 by HTTP: Dell R750: IO utilization
DELL PowerEdge R750 by HTTP: Dell R750: Memory utilization
DELL PowerEdge R750 by HTTP: Dell R750: SYS utilization
DELL PowerEdge R750 by SNMP: Dell R750: Uptime
DELL PowerEdge R820 by HTTP: Dell R820: CPU utilization
DELL PowerEdge R820 by HTTP: Dell R820: IO utilization
DELL PowerEdge R820 by HTTP: Dell R820: Memory utilization
DELL PowerEdge R820 by HTTP: Dell R820: SYS utilization
DELL PowerEdge R820 by SNMP: Dell R820: Uptime
DELL PowerEdge R840 by HTTP: Dell R840: CPU utilization
DELL PowerEdge R840 by HTTP: Dell R840: IO utilization
DELL PowerEdge R840 by HTTP: Dell R840: Memory utilization
DELL PowerEdge R840 by HTTP: Dell R840: SYS utilization
DELL PowerEdge R840 by SNMP: Dell R840: Uptime
D-Link DES 7200 by SNMP: D-Link DES 7200: CPU utilization
D-Link DES_DGS Switch by SNMP: D-Link DES_DGS Switch: CPU utilization
Docker by Zabbix agent 2: Docker: Containers
Docker by Zabbix agent 2: Docker: Goroutines
Docker by Zabbix agent 2: Docker: Images
Docker by Zabbix agent 2: Docker: Memory total
Docker by Zabbix agent 2: Docker: Size
Elasticsearch Cluster by HTTP: ES: Cluster health
Envoy Proxy by HTTP: Envoy Proxy: Clusters
Envoy Proxy by HTTP: Envoy Proxy: Clusters operations
Envoy Proxy by HTTP: Envoy Proxy: Connections
Envoy Proxy by HTTP: Envoy Proxy: Filesystem operations
Envoy Proxy by HTTP: Envoy Proxy: Listener manager
Envoy Proxy by HTTP: Envoy Proxy: Listeners operations
Envoy Proxy by HTTP: Envoy Proxy: Memory usage
Etcd by HTTP: Etcd: File descriptors
Etcd by HTTP: Etcd: gRPC client traffic
Etcd by HTTP: Etcd: gRPC requests rate
Etcd by HTTP: Etcd: HTTP requests rate
Etcd by HTTP: Etcd: Memory usage
Etcd by HTTP: Etcd: Proposals rate
Etcd by HTTP: Etcd: Read/Write rate
Extreme EXOS by SNMP: Extreme EXOS: CPU utilization
F5 Big-IP by SNMP: F5 BIG-IP: TCP/UDP statistics
FortiGate by HTTP: FortiGate: CPU utilization
FortiGate by HTTP: FortiGate: Disk usage
FortiGate by HTTP: FortiGate: Disk utilization
FortiGate by HTTP: FortiGate: Memory utilization
FortiGate by SNMP: FortiGate: CPU utilization
FortiGate by SNMP: FortiGate: Disk usage
FortiGate by SNMP: FortiGate: IPS statistics
FortiGate by SNMP: FortiGate: Memory usage
FortiGate by SNMP: FortiGate: Memory utilization
FreeBSD by Zabbix agent: FreeBSD: CPU jumps
FreeBSD by Zabbix agent: FreeBSD: CPU load
FreeBSD by Zabbix agent: FreeBSD: CPU utilization
FreeBSD by Zabbix agent: FreeBSD: Memory usage
FreeBSD by Zabbix agent: FreeBSD: Swap usage
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Disk read/write operations
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Disk usage
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Memory Read/Writes
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Memory usage
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Memory workflow
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Network traffic
GCP Cloud SQL MSSQL by HTTP: GCP Cloud SQL MSSQL: Transactions
GCP Cloud SQL MSSQL Replica by HTTP: GCP Cloud SQL MSSQL: Replication data
GCP Cloud SQL MySQL by HTTP: GCP Cloud SQL MySQL: Disk read/write operations
GCP Cloud SQL MySQL by HTTP: GCP Cloud SQL MySQL: Disk usage
GCP Cloud SQL MySQL by HTTP: GCP Cloud SQL MySQL: Memory usage
GCP Cloud SQL MySQL by HTTP: GCP Cloud SQL MySQL: Network traffic
GCP Cloud SQL MySQL by HTTP: GCP Cloud SQL MySQL: pages
GCP Cloud SQL MySQL by HTTP: GCP Cloud SQL MySQL: Queries
GCP Cloud SQL MySQL Replica by HTTP: GCP Cloud SQL MySQL: Lags
GCP Cloud SQL PostgreSQL by HTTP: GCP Cloud SQL PostgreSQL: Disk read/write operations
GCP Cloud SQL PostgreSQL by HTTP: GCP Cloud SQL PostgreSQL: Disk usage
GCP Cloud SQL PostgreSQL by HTTP: GCP Cloud SQL PostgreSQL: Memory usage
GCP Cloud SQL PostgreSQL by HTTP: GCP Cloud SQL PostgreSQL: Network traffic
GCP Cloud SQL PostgreSQL by HTTP: GCP Cloud SQL PostgreSQL: Transaction age
GCP Cloud SQL PostgreSQL by HTTP: GCP Cloud SQL PostgreSQL: Transactions count
GCP Cloud SQL PostgreSQL Replica by HTTP: GCP Cloud SQL PostgreSQL: Lags
GCP Cloud SQL PostgreSQL Replica by HTTP: GCP Cloud SQL PostgreSQL: WAL archiving
GCP Compute Engine Instance by HTTP: GCP Compute Engine: CPU usage
GCP Compute Engine Instance by HTTP: GCP Compute Engine: Memory swapping
GCP Compute Engine Instance by HTTP: GCP Compute Engine: Memory usage
GCP Compute Engine Instance by HTTP: GCP Compute Engine: Network traffic
Generic Java JMX: ClassLoading: Class Loader
Generic Java JMX: OperatingSystem: File Descriptors
Generic Java JMX: Threading: Threads
GitHub repository by HTTP: Number of issues
GitHub repository by HTTP: Number of PRs
GitHub repository by HTTP: Number of releases and tags
GitHub repository by HTTP: Requests limit usage
GitHub repository by HTTP: Requests limit utilization, in %
GitLab by HTTP: GitLab: Database: Connection pool
GitLab by HTTP: GitLab: HTTP requests rate
GitLab by HTTP: GitLab: Redis requests rate
GitLab by HTTP: GitLab: Ruby: File descriptors
GitLab by HTTP: GitLab: Ruby: RSS memory
Hadoop by HTTP: NameNode: DataNodes
Hadoop by HTTP: NameNode: NMs
HashiCorp Consul Node by HTTP: Consul: Catalog operations
HashiCorp Consul Node by HTTP: Consul: File descriptors
HashiCorp Consul Node by HTTP: Consul: Memory usage
HashiCorp Consul Node by HTTP: Consul: Serf member operations
HashiCorp Nomad Client by HTTP: HashiCorp Nomad Client: CPU utilization
HashiCorp Nomad Client by HTTP: HashiCorp Nomad Client: Memory allocation
HashiCorp Nomad Client by HTTP: HashiCorp Nomad Client: Memory utilization
HashiCorp Nomad Server by HTTP: HashiCorp Nomad Server: BoltDB operations
HashiCorp Nomad Server by HTTP: HashiCorp Nomad Server: BoltDB pages
HashiCorp Nomad Server by HTTP: HashiCorp Nomad Server: BoltDB timers
HashiCorp Nomad Server by HTTP: HashiCorp Nomad Server: Raft timers
HashiCorp Vault by HTTP: Vault: Cache rate
HashiCorp Vault by HTTP: Vault: Expiring leases
HashiCorp Vault by HTTP: Vault: K/V secret engine entries
HashiCorp Vault by HTTP: Vault: Requests rate
HashiCorp Vault by HTTP: Vault: Runtime memory
HashiCorp Vault by HTTP: Vault: Token checks
HashiCorp Vault by HTTP: Vault: Token lookup
HashiCorp Vault by HTTP: Vault: Tokens count
Hikvision camera by HTTP: Hikvision camera: CPU utilization
Hikvision camera by HTTP: Hikvision camera: Memory
HP Enterprise Switch by SNMP: HP Enterprise Switch: CPU utilization
HPE Primera by HTTP: HPE Primera: Capacity
HP-UX by Zabbix agent: HP-UX: CPU load
HP-UX by Zabbix agent: HP-UX: CPU utilization
HP-UX by Zabbix agent: HP-UX: Memory usage
Huawei OceanStor 5300 V5 by SNMP: OceanStor 5300 V5: Capacity
Huawei OceanStor Dorado by SNMP: Capacity
IIS by Zabbix agent active: IIS: Cache hits percentage
IIS by Zabbix agent active: IIS: Cache misses
IIS by Zabbix agent active: IIS: Requests rate
IIS by Zabbix agent: IIS: Cache hits percentage
IIS by Zabbix agent: IIS: Cache misses
IIS by Zabbix agent: IIS: Requests rate
InfluxDB by HTTP: InfluxDB: Tasks runs
Intel SR1530 IPMI: Intel SR1530 IPMI: Fan speed and ambient temperature
Intel SR1530 IPMI: Intel SR1530 IPMI: Voltage
Intel SR1630 IPMI: Intel SR1630 IPMI: Fan speed and temperature
Intel SR1630 IPMI: Intel SR1630 IPMI: Voltage
Jenkins by HTTP: Jenkins: Executors
Jenkins by HTTP: Jenkins: Queues
Kubernetes API server by HTTP: Kubernetes API: HTTP requests rate
Kubernetes Controller manager by HTTP: Kubernetes Controller Manager: Memory usage
Kubernetes Controller manager by HTTP: Kubernetes Controller Manager: REST Client query rate
Kubernetes Scheduler by HTTP: Kubernetes Scheduler: Memory usage
Kubernetes Scheduler by HTTP: Kubernetes Scheduler: REST Client query rate
Kubernetes Scheduler by HTTP: Kubernetes Scheduler: Scheduling attempts rate
Linux by Prom: Linux: CPU jumps
Linux by Prom: Linux: CPU usage
Linux by Prom: Linux: CPU utilization
Linux by Prom: Linux: Memory usage
Linux by Prom: Linux: Memory utilization
Linux by Prom: Linux: Swap usage
Linux by Prom: Linux: System load
Linux by SNMP: SNMP Linux: CPU jumps
Linux by SNMP: SNMP Linux: Memory usage
Linux by SNMP: SNMP Linux: Memory utilization
Linux by SNMP: SNMP Linux: Swap usage
Linux by SNMP: SNMP Linux: System load
Linux by Zabbix agent active: Linux: CPU jumps
Linux by Zabbix agent active: Linux: CPU usage
Linux by Zabbix agent active: Linux: CPU utilization
Linux by Zabbix agent active: Linux: Memory usage
Linux by Zabbix agent active: Linux: Memory utilization
Linux by Zabbix agent active: Linux: Processes
Linux by Zabbix agent active: Linux: Swap usage
Linux by Zabbix agent active: Linux: System load
Linux by Zabbix agent: Linux: CPU jumps
Linux by Zabbix agent: Linux: CPU usage
Linux by Zabbix agent: Linux: CPU utilization
Linux by Zabbix agent: Linux: Memory usage
Linux by Zabbix agent: Linux: Memory utilization
Linux by Zabbix agent: Linux: Processes
Linux by Zabbix agent: Linux: Swap usage
Linux by Zabbix agent: Linux: System load
macOS by Zabbix agent: macOS: CPU load
macOS by Zabbix agent: macOS: Memory usage
macOS by Zabbix agent: macOS: Network traffic on en0
master: FS [ext4(/etc/hostname)]: Space usage graph, in % (relative to max available)
master: FS [ext4(/etc/hostname)]: Space utilization chart (relative to total)
master: FS [ext4(/etc/hosts)]: Space usage graph, in % (relative to max available)
master: FS [ext4(/etc/hosts)]: Space utilization chart (relative to total)
master: FS [ext4(/etc/resolv.conf)]: Space usage graph, in % (relative to max available)
master: FS [ext4(/etc/resolv.conf)]: Space utilization chart (relative to total)
master: FS [ext4(/hostfs/root)]: Space usage graph, in % (relative to max available)
master: FS [ext4(/hostfs/root)]: Space utilization chart (relative to total)
master: Interface cni0: Network traffic
master: Interface enp0s3: Network traffic
master: Interface enp0s8: Network traffic
master: Interface enp0s9: Network traffic
master: Interface flannel.1: Network traffic
master: Linux: CPU jumps
master: Linux: CPU usage
master: Linux: CPU utilization
master: Linux: Memory usage
master: Linux: Memory utilization
master: Linux: Processes
master: Linux: Swap usage
master: Linux: System load
master: Traffic: cni0
master: Traffic: enp0s3
master: Traffic: enp0s8
master: Traffic: enp0s9
master: Traffic: flannel.1
Mellanox by SNMP: Mellanox: CPU utilization
Memcached by Zabbix agent 2: Memcached: Commands
Memcached by Zabbix agent 2: Memcached: Connections
Memcached by Zabbix agent 2: Memcached: Connections rate
Memcached by Zabbix agent 2: Memcached: Keyspace
Memcached by Zabbix agent 2: Memcached: Network
Memcached by Zabbix agent 2: Memcached: Uptime
Microsoft 365 reports by HTTP: Apps: Office, user count
Microsoft 365 reports by HTTP: Apps: Platform, user count
Microsoft 365 reports by HTTP: Apps: Users, by app
Microsoft 365 reports by HTTP: OneDrive: Business sites, active/total
Microsoft 365 reports by HTTP: OneDrive: File count, active/total
Microsoft 365 reports by HTTP: OneDrive: Files, activity
Microsoft 365 reports by HTTP: OneDrive: Users, activity
Microsoft 365 reports by HTTP: Outlook: Activity, emails sent/receive/read
Microsoft 365 reports by HTTP: Outlook: Activity, meetings created/interacted
Microsoft 365 reports by HTTP: Outlook: Mailbox, active/total
Microsoft 365 reports by HTTP: Outlook: User count, app usage
Microsoft 365 reports by HTTP: Outlook: User count, emails sent/receive/read
Microsoft 365 reports by HTTP: Outlook: User count, meetings created/interacted
Microsoft 365 reports by HTTP: SharePoint: File count, active/total
Microsoft 365 reports by HTTP: SharePoint: Files, activity
Microsoft 365 reports by HTTP: SharePoint: Sites, active/total
Microsoft 365 reports by HTTP: SharePoint: Users, activity
Microsoft 365 reports by HTTP: Teams: Device usage (guests), by device type
Microsoft 365 reports by HTTP: Teams: Device usage (total), by device type
Microsoft 365 reports by HTTP: Teams: Device usage (users), by device type
Microsoft 365 reports by HTTP: Teams: User activity, audio/video/screen share duration
Microsoft 365 reports by HTTP: Teams: User count (total), by activity
Microsoft Exchange Server 2016 by Zabbix agent active: MS Exchange [Client Access Server]: Request rate
Microsoft Exchange Server 2016 by Zabbix agent: MS Exchange [Client Access Server]: Request rate
Mikrotik by SNMP: Mikrotik: Memory utilization
MikroTik CCR1009-7G-1C-1S by SNMP: Mikrotik: Memory utilization
MikroTik CCR1009-7G-1C-1SPC by SNMP: Mikrotik: Memory utilization
MikroTik CCR1009-7G-1C-PC by SNMP: Mikrotik: Memory utilization
MikroTik CCR1016-12G by SNMP: Mikrotik: Memory utilization
MikroTik CCR1016-12S-1S by SNMP: Mikrotik: Memory utilization
MikroTik CCR1036-12G-4S by SNMP: Mikrotik: Memory utilization
MikroTik CCR1036-12G-4S-EM by SNMP: Mikrotik: Memory utilization
MikroTik CCR1036-8G-2S by SNMP: Mikrotik: Memory utilization
MikroTik CCR1036-8G-2SEM by SNMP: Mikrotik: Memory utilization
MikroTik CCR1072-1G-8S by SNMP: Mikrotik: Memory utilization
MikroTik CCR2004-16G-2S by SNMP: Mikrotik: Memory utilization
MikroTik CCR2004-1G-12S2XS by SNMP: Mikrotik: Memory utilization
MikroTik CRS106-1C-5S by SNMP: Mikrotik: Memory utilization
MikroTik CRS109-8G-1S-2HnD-IN by SNMP: Mikrotik: Memory utilization
MikroTik CRS112-8G-4S-IN by SNMP: Mikrotik: Memory utilization
MikroTik CRS112-8P-4S-IN by SNMP: Mikrotik: Memory utilization
MikroTik CRS125-24G-1S-2HnD-IN by SNMP: Mikrotik: Memory utilization
MikroTik CRS212-1G-10S-1SIN by SNMP: Mikrotik: Memory utilization
MikroTik CRS305-1G-4SIN by SNMP: Mikrotik: Memory utilization
MikroTik CRS309-1G-8SIN by SNMP: Mikrotik: Memory utilization
MikroTik CRS312-4C8XG-RM by SNMP: Mikrotik: Memory utilization
MikroTik CRS317-1G-16SRM by SNMP: Mikrotik: Memory utilization
MikroTik CRS326-24G-2SIN by SNMP: Mikrotik: Memory utilization
MikroTik CRS326-24G-2SRM by SNMP: Mikrotik: Memory utilization
MikroTik CRS326-24S2QRM by SNMP: Mikrotik: Memory utilization
MikroTik CRS328-24P-4SRM by SNMP: Mikrotik: Memory utilization
MikroTik CRS328-4C-20S-4SRM by SNMP: Mikrotik: Memory utilization
MikroTik CRS354-48G-4S2QRM by SNMP: Mikrotik: Memory utilization
MikroTik CRS354-48P-4S2QRM by SNMP: Mikrotik: Memory utilization
MikroTik CSS326-24G-2SRM by SNMP: Mikrotik: Memory utilization
MikroTik CSS610-8G-2SIN by SNMP: Mikrotik: Memory utilization
MikroTik FiberBox by SNMP: Mikrotik: Memory utilization
MikroTik hEX by SNMP: Mikrotik: Memory utilization
MikroTik hEX lite by SNMP: Mikrotik: Memory utilization
MikroTik hEX PoE by SNMP: Mikrotik: Memory utilization
MikroTik hEX PoE lite by SNMP: Mikrotik: Memory utilization
MikroTik hEX S by SNMP: Mikrotik: Memory utilization
MikroTik netPower 15FR by SNMP: Mikrotik: Memory utilization
MikroTik netPower 16P by SNMP: Mikrotik: Memory utilization
MikroTik netPower Lite 7R by SNMP: Mikrotik: Memory utilization
MikroTik PowerBox by SNMP: Mikrotik: Memory utilization
MikroTik PowerBox Pro by SNMP: Mikrotik: Memory utilization
MikroTik RB1100AHx4 by SNMP: Mikrotik: Memory utilization
MikroTik RB1100AHx4 Dude Edition by SNMP: Mikrotik: Memory utilization
MikroTik RB2011iL-IN by SNMP: Mikrotik: Memory utilization
MikroTik RB2011iL-RM by SNMP: Mikrotik: Memory utilization
MikroTik RB2011iLS-IN by SNMP: Mikrotik: Memory utilization
MikroTik RB2011UiAS-IN by SNMP: Mikrotik: Memory utilization
MikroTik RB2011UiAS-RM by SNMP: Mikrotik: Memory utilization
MikroTik RB260GS by SNMP: Mikrotik: Memory utilization
MikroTik RB260GSP by SNMP: Mikrotik: Memory utilization
MikroTik RB3011UiAS-RM by SNMP: Mikrotik: Memory utilization
MikroTik RB4011iGSRM by SNMP: Mikrotik: Memory utilization
MikroTik RB5009UGSIN by SNMP: Mikrotik: Memory utilization
MongoDB cluster by Zabbix agent 2: MongoDB cluster: Connection pool
MongoDB cluster by Zabbix agent 2: MongoDB cluster: Connections
MongoDB cluster by Zabbix agent 2: MongoDB cluster: Cursors
MongoDB cluster by Zabbix agent 2: MongoDB cluster: Network
MongoDB cluster by Zabbix agent 2: MongoDB cluster: Operations rate
MongoDB node by Zabbix agent 2: MongoDB: Active clients
MongoDB node by Zabbix agent 2: MongoDB: Activity
MongoDB node by Zabbix agent 2: MongoDB: Connections
MongoDB node by Zabbix agent 2: MongoDB: Cursors
MongoDB node by Zabbix agent 2: MongoDB: Documents
MongoDB node by Zabbix agent 2: MongoDB: Memory usage
MongoDB node by Zabbix agent 2: MongoDB: Network
MongoDB node by Zabbix agent 2: MongoDB: Operations
MongoDB node by Zabbix agent 2: MongoDB: Queued operations
Morningstar ProStar MPPT by SNMP: Array: Voltage
Morningstar ProStar MPPT by SNMP: Current: Charge/Load
Morningstar ProStar MPPT by SNMP: Temperature: Ambient/Battery/Heatsink
Morningstar ProStar PWM by SNMP: Array: Voltage
Morningstar ProStar PWM by SNMP: Current: Charge/Load
Morningstar ProStar PWM by SNMP: Temperature: Ambient/Battery/Heatsink
Morningstar SunSaver MPPT by SNMP: Array: Voltage
Morningstar SunSaver MPPT by SNMP: Current: Charge/Load
Morningstar SunSaver MPPT by SNMP: Temperature: Ambient/Battery/Heatsink
Morningstar SureSine by SNMP: Current: A/C Load
Morningstar SureSine by SNMP: Temperature: Heatsink
Morningstar TriStar MPPT 600V by SNMP: Array: Voltage
Morningstar TriStar MPPT 600V by SNMP: Battery: Current
Morningstar TriStar MPPT 600V by SNMP: Battery: Output Power (Watts)
Morningstar TriStar MPPT 600V by SNMP: Temperature: Battery/Heatsink
Morningstar TriStar MPPT by SNMP: Array: Voltage
Morningstar TriStar MPPT by SNMP: Battery: Current
Morningstar TriStar MPPT by SNMP: Battery: Output Power (Watts)
Morningstar TriStar MPPT by SNMP: Temperature: Battery/Heatsink
Morningstar TriStar PWM by SNMP: Temperature: Battery/Heatsink
MSSQL by ODBC: MSSQL: Access methods
MSSQL by ODBC: MSSQL: Auto-params
MSSQL by ODBC: MSSQL: Cache objects
MSSQL by ODBC: MSSQL: Compilations
MSSQL by ODBC: MSSQL: Database pages
MSSQL by ODBC: MSSQL: Errors
MSSQL by ODBC: MSSQL: Locks
MSSQL by ODBC: MSSQL: Logins per second and Logouts per second
MSSQL by ODBC: MSSQL: Memory/cache load
MSSQL by ODBC: MSSQL: Memory grants outstanding and pending
MSSQL by ODBC: MSSQL: Page life expectancy
MSSQL by ODBC: MSSQL: Pages
MSSQL by ODBC: MSSQL: Processes blocked
MSSQL by ODBC: MSSQL: Server memory
MSSQL by ODBC: MSSQL: Transactions
MSSQL by ODBC: MSSQL: Waits per second
MSSQL by ODBC: MSSQL: Wait times
MSSQL by Zabbix agent 2: MSSQL: Access methods
MSSQL by Zabbix agent 2: MSSQL: Auto-params
MSSQL by Zabbix agent 2: MSSQL: Cache objects
MSSQL by Zabbix agent 2: MSSQL: Compilations
MSSQL by Zabbix agent 2: MSSQL: Database pages
MSSQL by Zabbix agent 2: MSSQL: Errors
MSSQL by Zabbix agent 2: MSSQL: Locks
MSSQL by Zabbix agent 2: MSSQL: Logins per second and Logouts per second
MSSQL by Zabbix agent 2: MSSQL: Memory/cache load
MSSQL by Zabbix agent 2: MSSQL: Memory grants outstanding and pending
MSSQL by Zabbix agent 2: MSSQL: Page life expectancy
MSSQL by Zabbix agent 2: MSSQL: Pages
MSSQL by Zabbix agent 2: MSSQL: Processes blocked
MSSQL by Zabbix agent 2: MSSQL: Server memory
MSSQL by Zabbix agent 2: MSSQL: Transactions
MSSQL by Zabbix agent 2: MSSQL: Waits per second
MSSQL by Zabbix agent 2: MSSQL: Wait times
MySQL by ODBC: MySQL: Bandwidth
MySQL by ODBC: MySQL: Connections
MySQL by ODBC: MySQL: InnoDB buffer pool
MySQL by ODBC: MySQL: Operations
MySQL by ODBC: MySQL: Queries
MySQL by ODBC: MySQL: Threads
MySQL by Zabbix agent 2 active: MySQL: Bandwidth
MySQL by Zabbix agent 2 active: MySQL: Connections
MySQL by Zabbix agent 2 active: MySQL: InnoDB buffer pool
MySQL by Zabbix agent 2 active: MySQL: Operations
MySQL by Zabbix agent 2 active: MySQL: Queries
MySQL by Zabbix agent 2 active: MySQL: Threads
MySQL by Zabbix agent 2: MySQL: Bandwidth
MySQL by Zabbix agent 2: MySQL: Connections
MySQL by Zabbix agent 2: MySQL: InnoDB buffer pool
MySQL by Zabbix agent 2: MySQL: Operations
MySQL by Zabbix agent 2: MySQL: Queries
MySQL by Zabbix agent 2: MySQL: Threads
MySQL by Zabbix agent active: MySQL: Bandwidth
MySQL by Zabbix agent active: MySQL: Connections
MySQL by Zabbix agent active: MySQL: InnoDB buffer pool
MySQL by Zabbix agent active: MySQL: Operations
MySQL by Zabbix agent active: MySQL: Queries
MySQL by Zabbix agent active: MySQL: Threads
MySQL by Zabbix agent: MySQL: Bandwidth
MySQL by Zabbix agent: MySQL: Connections
MySQL by Zabbix agent: MySQL: InnoDB buffer pool
MySQL by Zabbix agent: MySQL: Operations
MySQL by Zabbix agent: MySQL: Queries
MySQL by Zabbix agent: MySQL: Threads
NetApp AFF A700 by HTTP: NetApp AFF A700: Cluster IOPS
NetApp AFF A700 by HTTP: NetApp AFF A700: Cluster latency
NetApp AFF A700 by HTTP: NetApp AFF A700: Cluster throughput
Netgear Fastpath by SNMP: Netgear Fastpath: CPU utilization
Netgear Fastpath by SNMP: Netgear Fastpath: Memory usage
Netgear Fastpath by SNMP: Netgear Fastpath: Memory utilization
Nextcloud by HTTP: Nextcloud: Active users
Nextcloud by HTTP: Nextcloud: CPU load
Nextcloud by HTTP: Nextcloud: Database: size
Nextcloud by HTTP: Nextcloud: Memory utilization
Nginx by HTTP: Nginx: Connections by state
Nginx by HTTP: Nginx: Connections per second
Nginx by HTTP: Nginx: Requests per second
Nginx by Zabbix agent active: Nginx: Connections by state
Nginx by Zabbix agent active: Nginx: Connections per second
Nginx by Zabbix agent active: Nginx: Requests per second
Nginx by Zabbix agent: Nginx: Connections by state
Nginx by Zabbix agent: Nginx: Connections per second
Nginx by Zabbix agent: Nginx: Requests per second
NGINX Plus by HTTP: Nginx: Connections
NGINX Plus by HTTP: Nginx: Requests
NGINX Plus by HTTP: Nginx: SSL
NGINX Plus by HTTP: Nginx: Uptime
Nutanix Cluster Prism Element by HTTP: Content Cache: Hit rate, %
Nutanix Cluster Prism Element by HTTP: Content Cache: Memory, bytes
Nutanix Cluster Prism Element by HTTP: Content Cache: SSD usage, bytes
Nutanix Cluster Prism Element by HTTP: General: IO, bandwidth
Nutanix Cluster Prism Element by HTTP: General: IO, latency
Nutanix Cluster Prism Element by HTTP: General: IOPS
Nutanix Cluster Prism Element by HTTP: General: Read IO / Write IO
Nutanix Cluster Prism Element by HTTP: Hypervisor: CPU usage, %
Nutanix Cluster Prism Element by HTTP: Hypervisor: IO, bandwidth
Nutanix Cluster Prism Element by HTTP: Hypervisor: IO, latency
Nutanix Cluster Prism Element by HTTP: Hypervisor: IOPS
Nutanix Cluster Prism Element by HTTP: Hypervisor: Memory usage, %
Nutanix Cluster Prism Element by HTTP: IO overview
Nutanix Cluster Prism Element by HTTP: IOPS overview
Nutanix Cluster Prism Element by HTTP: Storage Controller: IO
Nutanix Cluster Prism Element by HTTP: Storage Controller: IO, bandwidth
Nutanix Cluster Prism Element by HTTP: Storage Controller: IOPS
Nutanix Cluster Prism Element by HTTP: Storage Controller: Read IO / Write IO
Nutanix Cluster Prism Element by HTTP: Storage Tier: Das-sata
Nutanix Cluster Prism Element by HTTP: Storage Tier: Free, bytes
Nutanix Cluster Prism Element by HTTP: Storage Tier: SSD
Nutanix Host Prism Element by HTTP: Content Cache: Hit rate, %
Nutanix Host Prism Element by HTTP: Content Cache: Memory, bytes
Nutanix Host Prism Element by HTTP: Content Cache: SSD usage, bytes
Nutanix Host Prism Element by HTTP: General: IO, bandwidth
Nutanix Host Prism Element by HTTP: General: IO, latency
Nutanix Host Prism Element by HTTP: General: IOPS
Nutanix Host Prism Element by HTTP: General: Read IO / Write IO
Nutanix Host Prism Element by HTTP: Hypervisor: CPU usage, %
Nutanix Host Prism Element by HTTP: Hypervisor: IO, bandwidth
Nutanix Host Prism Element by HTTP: Hypervisor: IO, latency
Nutanix Host Prism Element by HTTP: Hypervisor: IOPS
Nutanix Host Prism Element by HTTP: Hypervisor: Memory usage, %
Nutanix Host Prism Element by HTTP: Hypervisor: Received, bytes
Nutanix Host Prism Element by HTTP: Hypervisor: Transmitted, bytes
Nutanix Host Prism Element by HTTP: IOPS overview
Nutanix Host Prism Element by HTTP: Storage Controller: IO
Nutanix Host Prism Element by HTTP: Storage Controller: IO, bandwidth
Nutanix Host Prism Element by HTTP: Storage Controller: IOPS
Nutanix Host Prism Element by HTTP: Storage Controller: Read IO / Write IO
Nutanix Host Prism Element by HTTP: Storage Tier: Das-sata
Nutanix Host Prism Element by HTTP: Storage Tier: SSD
OpenBSD by Zabbix agent: OpenBSD: CPU jumps
OpenBSD by Zabbix agent: OpenBSD: CPU load
OpenBSD by Zabbix agent: OpenBSD: CPU utilization
OpenBSD by Zabbix agent: OpenBSD: Memory usage
OpenBSD by Zabbix agent: OpenBSD: Swap usage
OpenStack Nova by HTTP: Nova: Instances utilization
OpenStack Nova by HTTP: Nova: RAM utilization
OpenStack Nova by HTTP: Nova: vCPUs utilization
OPNsense by SNMP: OPNsense: Packet filter reason codes
Oracle by ODBC: Oracle: Cache Hit Ratios
Oracle by ODBC: Oracle: Datafiles
Oracle by ODBC: Oracle: PGA
Oracle by ODBC: Oracle: Physical Read\Write Rate
Oracle by ODBC: Oracle: Physical Read\Write Rate, Bytes
Oracle by ODBC: Oracle: Processes
Oracle by ODBC: Oracle: Sessions
Oracle by ODBC: Oracle: SGA Memory Usage
Oracle by ODBC: Oracle: Sort Operations
Oracle by Zabbix agent 2: Oracle: Cache Hit Ratios
Oracle by Zabbix agent 2: Oracle: Datafiles
Oracle by Zabbix agent 2: Oracle: PGA
Oracle by Zabbix agent 2: Oracle: Physical Read\Write Rate
Oracle by Zabbix agent 2: Oracle: Physical Read\Write Rate, Bytes
Oracle by Zabbix agent 2: Oracle: Processes
Oracle by Zabbix agent 2: Oracle: Sessions
Oracle by Zabbix agent 2: Oracle: SGA Memory Usage
Oracle by Zabbix agent 2: Oracle: Sort Operations
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Connection latency
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: CPU time
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: CPU utilization
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: DB time
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Execute count
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Parse count failures
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Parse count hard
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Parse count total
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Physical reads/writes
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Physical read/write total bytes
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Query latency
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Session logical reads
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Session stats
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: SQL*Net client bytes
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: SQL*Net DBLink bytes
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Statements
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Storage stats
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Storage utilization
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: User calls
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: User commits
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: User rollbacks
Oracle Cloud Autonomous Database by HTTP: OCI Autonomous DB: Wait time
Oracle Cloud Block Volume by HTTP: OCI Block Volume: Operations
Oracle Cloud Block Volume by HTTP: OCI Block Volume: Throughput
Oracle Cloud Block Volume by HTTP: OCI Block Volume: VPUs/GB
Oracle Cloud Boot Volume by HTTP: OCI Boot Volume: Operations
Oracle Cloud Boot Volume by HTTP: OCI Boot Volume: Throughput
Oracle Cloud Boot Volume by HTTP: OCI Boot Volume: VPUs/GB
Oracle Cloud Compute by HTTP: OCI Compute: Cpu utilization
Oracle Cloud Compute by HTTP: OCI Compute: Disk bytes read
Oracle Cloud Compute by HTTP: OCI Compute: Disk bytes read I/O
Oracle Cloud Compute by HTTP: OCI Compute: Disk bytes write I/O
Oracle Cloud Compute by HTTP: OCI Compute: Disk bytes written
Oracle Cloud Compute by HTTP: OCI Compute: Memory allocation stalls
Oracle Cloud Compute by HTTP: OCI Compute: Memory utilization
Oracle Cloud Compute by HTTP: OCI Compute: Network bytes in
Oracle Cloud Compute by HTTP: OCI Compute: Network bytes out
Oracle Cloud Object Storage by HTTP: OCI Object Storage: Bucket size
Oracle Cloud Object Storage by HTTP: OCI Object Storage: Client-side error count
Oracle Cloud Object Storage by HTTP: OCI Object Storage: First byte latency
Oracle Cloud Object Storage by HTTP: OCI Object Storage: Incomplete multipart upload size
Oracle Cloud Object Storage by HTTP: OCI Object Storage: Overall latency
Oracle Cloud Object Storage by HTTP: OCI Object Storage: Requests
PFSense by SNMP: PFSense: Packet filter reason codes
PHP-FPM by HTTP: PHP-FPM: Process
PHP-FPM by HTTP: PHP-FPM: Queue
PHP-FPM by Zabbix agent active: PHP-FPM: Process
PHP-FPM by Zabbix agent active: PHP-FPM: Queue
PHP-FPM by Zabbix agent: PHP-FPM: Process
PHP-FPM by Zabbix agent: PHP-FPM: Queue
PostgreSQL by Zabbix agent active: PostgreSQL bgwriter
PostgreSQL by Zabbix agent active: PostgreSQL checkpoints
PostgreSQL by Zabbix agent active: PostgreSQL connections
PostgreSQL by Zabbix agent active: PostgreSQL ping
PostgreSQL by Zabbix agent active: PostgreSQL replication lag
PostgreSQL by Zabbix agent active: PostgreSQL transactions
PostgreSQL by Zabbix agent active: PostgreSQL uptime
PostgreSQL by Zabbix agent active: PostgreSQL WAL
PostgreSQL by Zabbix agent: PostgreSQL bgwriter
PostgreSQL by Zabbix agent: PostgreSQL checkpoints
PostgreSQL by Zabbix agent: PostgreSQL connections
PostgreSQL by Zabbix agent: PostgreSQL ping
PostgreSQL by Zabbix agent: PostgreSQL replication lag
PostgreSQL by Zabbix agent: PostgreSQL transactions
PostgreSQL by Zabbix agent: PostgreSQL uptime
PostgreSQL by Zabbix agent: PostgreSQL WAL
Pure Storage FlashArray v1 by HTTP: Array operation latency
Pure Storage FlashArray v1 by HTTP: Array read/write throughput
Pure Storage FlashArray v1 by HTTP: Array requests per second
Pure Storage FlashArray v1 by HTTP: Array space
Pure Storage FlashArray v2 by HTTP: Array operation latency
Pure Storage FlashArray v2 by HTTP: Array read/write throughput
Pure Storage FlashArray v2 by HTTP: Array requests per second
Pure Storage FlashArray v2 by HTTP: Array space
QTech QSW by SNMP: QTech QSW: CPU utilization
QTech QSW by SNMP: QTech QSW: Memory utilization
RabbitMQ cluster by HTTP: RabbitMQ: Connections
RabbitMQ cluster by HTTP: RabbitMQ: Messages
RabbitMQ cluster by HTTP: RabbitMQ: Messages per second
RabbitMQ cluster by HTTP: RabbitMQ: Messages status
RabbitMQ cluster by HTTP: RabbitMQ: Queues
RabbitMQ cluster by Zabbix agent: RabbitMQ: Connections
RabbitMQ cluster by Zabbix agent: RabbitMQ: Messages
RabbitMQ cluster by Zabbix agent: RabbitMQ: Messages per second
RabbitMQ cluster by Zabbix agent: RabbitMQ: Messages status
RabbitMQ cluster by Zabbix agent: RabbitMQ: Queues
RabbitMQ node by HTTP: RabbitMQ: Disk free
RabbitMQ node by HTTP: RabbitMQ: File descriptors
RabbitMQ node by HTTP: RabbitMQ: Memory used
RabbitMQ node by HTTP: RabbitMQ: Node status
RabbitMQ node by HTTP: RabbitMQ: Sockets
RabbitMQ node by HTTP: RabbitMQ: Uptime
RabbitMQ node by Zabbix agent: RabbitMQ: Disk free
RabbitMQ node by Zabbix agent: RabbitMQ: File descriptors
RabbitMQ node by Zabbix agent: RabbitMQ: Memory used
RabbitMQ node by Zabbix agent: RabbitMQ: Node status
RabbitMQ node by Zabbix agent: RabbitMQ: Sockets
RabbitMQ node by Zabbix agent: RabbitMQ: Uptime
Redis by Zabbix agent 2: Redis: Clients
Redis by Zabbix agent 2: Redis: Commands
Redis by Zabbix agent 2: Redis: CPU
Redis by Zabbix agent 2: Redis: Expired keys
Redis by Zabbix agent 2: Redis: Keyspace
Redis by Zabbix agent 2: Redis: Memory
Redis by Zabbix agent 2: Redis: Memory fragmentation
Redis by Zabbix agent 2: Redis: Network
Redis by Zabbix agent 2: Redis: Persistence
Redis by Zabbix agent 2: Redis: Slaves
Redis by Zabbix agent 2: Redis: Slowlog
Redis by Zabbix agent 2: Redis: Uptime
Ribbon SBC SWe CE by HTTP: CPU utilization
Ribbon SBC SWe CE by HTTP: Memory utilization
Ribbon SBC SWe CE by HTTP: Swap utilization
Ribbon SBC SWe Core by HTTP: Call statistics
Ribbon SBC SWe Core by HTTP: Call status
Ribbon SBC SWe Core by HTTP: Emergency call status
Ribbon SBC SWe Core by HTTP: HPC queue
Ribbon SBC SWe Core by HTTP: Signalling call status
slave01: DB [postgres]: Locks
slave01: DB [postgres]: Number of bloating tables
slave01: DB [postgres]: pg_stat_database metrics
slave01: DB [postgres]: Queries
slave01: DB [postgres]: Size
slave01: DB [postgres]: Slow queries
slave01: DB [zabbix]: Locks
slave01: DB [zabbix]: Number of bloating tables
slave01: DB [zabbix]: pg_stat_database metrics
slave01: DB [zabbix]: Queries
slave01: DB [zabbix]: Size
slave01: DB [zabbix]: Slow queries
slave01: FS [ext4(/etc/hostname)]: Space usage graph, in % (relative to max available)
slave01: FS [ext4(/etc/hostname)]: Space utilization chart (relative to total)
slave01: FS [ext4(/etc/hosts)]: Space usage graph, in % (relative to max available)
slave01: FS [ext4(/etc/hosts)]: Space utilization chart (relative to total)
slave01: FS [ext4(/etc/resolv.conf)]: Space usage graph, in % (relative to max available)
slave01: FS [ext4(/etc/resolv.conf)]: Space utilization chart (relative to total)
slave01: FS [ext4(/hostfs/root)]: Space usage graph, in % (relative to max available)
slave01: FS [ext4(/hostfs/root)]: Space utilization chart (relative to total)
slave01: Interface cni0: Network traffic
slave01: Interface enp0s3: Network traffic
slave01: Interface flannel.1: Network traffic
slave01: Linux: CPU jumps
slave01: Linux: CPU usage
slave01: Linux: CPU utilization
slave01: Linux: Memory usage
slave01: Linux: Memory utilization
slave01: Linux: Processes
slave01: Linux: Swap usage
slave01: Linux: System load
slave01: Traffic: cni0
slave01: Traffic: enp0s3
slave01: Traffic: flannel.1
slave02: FS [ext4(/etc/hostname)]: Space usage graph, in % (relative to max available)
slave02: FS [ext4(/etc/hostname)]: Space utilization chart (relative to total)
slave02: FS [ext4(/etc/hosts)]: Space usage graph, in % (relative to max available)
slave02: FS [ext4(/etc/hosts)]: Space utilization chart (relative to total)
slave02: FS [ext4(/etc/resolv.conf)]: Space usage graph, in % (relative to max available)
slave02: FS [ext4(/etc/resolv.conf)]: Space utilization chart (relative to total)
slave02: FS [ext4(/hostfs/root)]: Space usage graph, in % (relative to max available)
slave02: FS [ext4(/hostfs/root)]: Space utilization chart (relative to total)
slave02: Interface cni0: Network traffic
slave02: Interface enp0s3: Network traffic
slave02: Interface flannel.1: Network traffic
slave02: Interface labdummy0: Network traffic
slave02: Linux: CPU jumps
slave02: Linux: CPU usage
slave02: Linux: CPU utilization
slave02: Linux: Memory usage
slave02: Linux: Memory utilization
slave02: Linux: Processes
slave02: Linux: Swap usage
slave02: Linux: System load
slave02: Traffic: cni0
slave02: Traffic: enp0s3
slave02: Traffic: flannel.1
slave02: Traffic: labdummy0
slave03: FS [ext4(/etc/hostname)]: Space usage graph, in % (relative to max available)
slave03: FS [ext4(/etc/hostname)]: Space utilization chart (relative to total)
slave03: FS [ext4(/etc/hosts)]: Space usage graph, in % (relative to max available)
slave03: FS [ext4(/etc/hosts)]: Space utilization chart (relative to total)
slave03: FS [ext4(/etc/resolv.conf)]: Space usage graph, in % (relative to max available)
slave03: FS [ext4(/etc/resolv.conf)]: Space utilization chart (relative to total)
slave03: FS [ext4(/hostfs/root)]: Space usage graph, in % (relative to max available)
slave03: FS [ext4(/hostfs/root)]: Space utilization chart (relative to total)
slave03: Interface cni0: Network traffic
slave03: Interface enp0s3: Network traffic
slave03: Interface flannel.1: Network traffic
slave03: Linux: CPU jumps
slave03: Linux: CPU usage
slave03: Linux: CPU utilization
slave03: Linux: Memory usage
slave03: Linux: Memory utilization
slave03: Linux: Processes
slave03: Linux: Swap usage
slave03: Linux: System load
slave03: Traffic: cni0
slave03: Traffic: enp0s3
slave03: Traffic: flannel.1
Solaris by Zabbix agent: CPU jumps
Solaris by Zabbix agent: CPU load
Solaris by Zabbix agent: CPU utilization
Solaris by Zabbix agent: Memory usage
Solaris by Zabbix agent: Swap usage
Squid by SNMP: Squid: DNS lookup statistics
Squid by SNMP: Squid: Domain name (FQDN) cache statistics
Squid by SNMP: Squid: File descriptor usage
Squid by SNMP: Squid: HTTP Traffic
Squid by SNMP: Squid: IP address cache statistics
Squid by SNMP: Squid: Memory
Squid by SNMP: Squid: Objects cache statistics
Squid by SNMP: Squid: Service timing statistics
Stormshield SNS by SNMP: SNS: Memory usage
Stormshield SNS by SNMP: SNS: Memory utilization
TiDB by HTTP: TiDB: File descriptors
TiDB by HTTP: TiDB: Memory usage
TiDB by HTTP: TiDB: Server query rate
TiDB TiKV by HTTP: TiKV: Scheduler priority commands rate
TiDB TiKV by HTTP: TiKV: Snapshot state count
TrueNAS CORE by SNMP: TrueNAS CORE: ARC hit ratio
TrueNAS CORE by SNMP: TrueNAS CORE: CPU jumps
TrueNAS CORE by SNMP: TrueNAS CORE: Memory usage
TrueNAS CORE by SNMP: TrueNAS CORE: Memory utilization
TrueNAS CORE by SNMP: TrueNAS CORE: Swap usage
TrueNAS CORE by SNMP: TrueNAS CORE: System load
Ubiquiti AirOS by SNMP: Ubiquiti AirOS: Load average
Ubiquiti AirOS by SNMP: Ubiquiti AirOS: Memory utilization
Vyatta Virtual Router by SNMP: CPU usage
Vyatta Virtual Router by SNMP: Memory utilization
Vyatta Virtual Router by SNMP: System load
Website by Browser: Performance Navigation Timing
Website by Browser: Performance Resource Timing
WildFly Server by JMX: WildFly: Transactions
Windows by SNMP: Windows: CPU utilization
Windows by Zabbix agent active: Windows: CPU jumps
Windows by Zabbix agent active: Windows: CPU usage
Windows by Zabbix agent active: Windows: CPU utilization
Windows by Zabbix agent active: Windows: Memory utilization
Windows by Zabbix agent active: Windows: Swap usage
Windows by Zabbix agent: Windows: CPU jumps
Windows by Zabbix agent: Windows: CPU usage
Windows by Zabbix agent: Windows: CPU utilization
Windows by Zabbix agent: Windows: Memory utilization
Windows by Zabbix agent: Windows: Swap usage
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Average latency
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Connections
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Connections utilization
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: CPU usage
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Disc space usage
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Disc space utilization
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Disk operations number
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Disk usage rate
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Memory usage
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Memory utilization
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Network error
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: Network rate
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: YCQL latency
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: YCQL operations
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: YSQL latency
YugabyteDB Cluster by HTTP: YugabyteDB Cluster: YSQL operations
Zookeeper by HTTP: Zookeeper: File descriptors usage
Zookeeper by HTTP: Zookeeper: Latency
Zookeeper by HTTP: Zookeeper: Nodes
Zookeeper by HTTP: Zookeeper: Packets
ZYXEL ES3500-8PD by SNMP: ZYXEL ES3500-8PD: CPU utilization
ZYXEL GS-4012F by SNMP: ZYXEL GS-4012F: CPU utilization
ZYXEL MES3500-10 by SNMP: ZYXEL MES3500-10: CPU utilization
ZYXEL MES3500-24 by SNMP: ZYXEL MES3500-24: CPU utilization
ZYXEL MES3500-24S by SNMP: ZYXEL MES3500-24S: CPU utilization
ZYXEL MES-3528 by SNMP: ZYXEL MES-3528: CPU utilization
ZYXEL MGS3520-28x by SNMP: ZYXEL MGS3520-28x: CPU utilization
ZYXEL MGS-3712 by SNMP: ZYXEL MGS-3712: CPU utilization
ZYXEL MGS-3712F by SNMP: ZYXEL MGS-3712F: CPU utilization
ZYXEL XGS-4728F by SNMP: ZYXEL XGS-4728F: CPU utilization
```

## Дашборды
```
1  Global view
2  Zabbix server health
57  Zabbix server
399  Network overview (LR8/LR9)
400  Correlation: logs vs SNMP (LR9)
```
