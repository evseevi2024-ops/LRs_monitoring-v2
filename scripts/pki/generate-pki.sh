#!/bin/bash
# Лабораторный CA + сертификаты для rsyslog mTLS (ЛР3 1.b)
set -euo pipefail
cd "$(dirname "$0")/../.."
D=pki; mkdir -p "$D"; cd "$D"

if [ ! -f ca.crt ]; then
  openssl genrsa -out ca.key 4096
  openssl req -x509 -new -nodes -key ca.key -sha256 -days 825 \
    -subj "/CN=Monitoring-Lab-CA/O=Lab" -out ca.crt
  echo "CA created"
fi

# Серверный сертификат коллектора: SAN покрывает все адреса доступа
if [ ! -f server.crt ]; then
  cat > server.ext <<'EXT'
basicConstraints=CA:FALSE
keyUsage=digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth
subjectAltName=@san
[san]
DNS.1=logcollector.monitoring.svc.cluster.local
DNS.2=logcollector.monitoring.svc
DNS.3=logcollector
IP.1=192.10.1.1
IP.2=192.168.10.2
IP.3=192.10.1.11
EXT
  openssl genrsa -out server.key 2048
  openssl req -new -key server.key -subj "/CN=logcollector" -out server.csr
  openssl x509 -req -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial \
    -days 825 -sha256 -extfile server.ext -out server.crt
  echo "server cert created"
fi

# Клиентский сертификат на каждый хост: CN используется в PermittedPeer
for h in master slave01 slave02 slave03 control; do
  [ -f "$h.crt" ] && continue
  openssl genrsa -out "$h.key" 2048
  openssl req -new -key "$h.key" -subj "/CN=$h" -out "$h.csr"
  printf 'basicConstraints=CA:FALSE\nkeyUsage=digitalSignature\nextendedKeyUsage=clientAuth\n' > "$h.ext"
  openssl x509 -req -in "$h.csr" -CA ca.crt -CAkey ca.key -CAcreateserial \
    -days 825 -sha256 -extfile "$h.ext" -out "$h.crt"
  echo "client cert: $h"
done

chmod 600 *.key
echo "--- verify ---"
openssl verify -CAfile ca.crt server.crt master.crt slave01.crt slave02.crt slave03.crt control.crt
openssl x509 -in server.crt -noout -text | grep -A2 'Subject Alternative Name'
