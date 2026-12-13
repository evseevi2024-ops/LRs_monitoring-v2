#!/bin/bash
# Вендоринг образов: повторы на ноде, запасной путь через skopeo на control.
set -uo pipefail
cd "$(dirname "$0")/.."
mkdir -p images docs/vendor
IMAGES="${*:-docker.io/library/nginx:1.27-alpine docker.io/library/python:3.12-alpine}"
SRC_NODE="${SRC_NODE:-slave02}"

cat > /tmp/pull-retry.sh <<'EOS'
#!/bin/bash
IMG="$1"; N="${2:-25}"
for i in $(seq 1 "$N"); do
  ctr -n k8s.io images ls -q | grep -qx "$IMG" && { echo "cached: $IMG"; exit 0; }
  echo "attempt $i: $IMG"
  ctr -n k8s.io images pull --max-concurrent-downloads 1 "$IMG" >/tmp/pull.log 2>&1 && { echo "pulled: $IMG"; exit 0; }
  sleep 4
done
echo "FAIL: $IMG"; tail -3 /tmp/pull.log; exit 1
EOS

for IMG in $IMAGES; do
  REF_PATH="${IMG#docker.io/}"; TAR="images/$(echo "$REF_PATH" | tr '/:' '__').tar"
  if [ ! -s "$TAR" ]; then
    scp -q /tmp/pull-retry.sh "$SRC_NODE:/tmp/"; ssh "$SRC_NODE" 'chmod +x /tmp/pull-retry.sh'
    if ssh "$SRC_NODE" "/tmp/pull-retry.sh $IMG"; then
      ssh "$SRC_NODE" "ctr -n k8s.io images export --platform linux/amd64 /tmp/img.tar $IMG"
      scp -q "$SRC_NODE:/tmp/img.tar" "$TAR"
    else
      echo ">>> реестр недоступен, качаем на control через skopeo"
      command -v skopeo >/dev/null || { echo "нет skopeo: apt-get install -y skopeo"; exit 1; }
      skopeo copy --retry-times 5 --override-os linux --override-arch amd64 \
        "docker://$IMG" "docker-archive:$TAR:$IMG" || exit 1
    fi
  fi
  for n in master slave01 slave02 slave03; do
    ssh "$n" "ctr -n k8s.io images ls -q | grep -qx '$IMG'" && { echo "$n: есть"; continue; }
    scp -q "$TAR" "$n:/tmp/img.tar"
    printf '%-8s ' "$n"; ssh "$n" 'ctr -n k8s.io images import --platform linux/amd64 /tmp/img.tar' | tail -1
  done
done
sha256sum images/*.tar > docs/vendor/images.sha256
