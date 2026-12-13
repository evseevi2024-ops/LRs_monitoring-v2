#!/usr/bin/env python3
"""ЛР4 1.b: кастомный плагин мониторинга.
Проверяет доступность веб-страницы и суммарный размер логов.
Отправляет значения в Zabbix по протоколу sender (только stdlib).
"""
import json, os, socket, struct, time, urllib.request, urllib.error

SERVER = os.environ.get("ZBX_SERVER", "zabbix-zabbix-server.monitoring.svc")
PORT   = int(os.environ.get("ZBX_PORT", "10051"))
URL    = os.environ.get("TARGET_URL", "http://192.10.1.11:30088/health")
LOGDIR = os.environ.get("LOG_DIR", "/logs")
WEBHOST = os.environ.get("WEB_HOST", "slave02")
LOGHOST = os.environ.get("LOG_HOST", "master")
LOGKEY  = os.environ.get("LOG_KEY", "custom.centrallogs.bytes")

def check_http(url):
    t0 = time.time()
    try:
        with urllib.request.urlopen(url, timeout=5) as r:
            code = r.getcode(); r.read()
    except urllib.error.HTTPError as e:
        code = e.code
    except Exception:
        code = 0
    return code, round((time.time() - t0) * 1000, 2)

def dir_bytes(path):
    total = 0
    for root, _dirs, files in os.walk(path):
        for f in files:
            try: total += os.path.getsize(os.path.join(root, f))
            except OSError: pass
    return total

def send(data):
    payload = json.dumps({"request": "sender data", "data": data}).encode()
    pkt = b"ZBXD\x01" + struct.pack("<Q", len(payload)) + payload
    with socket.create_connection((SERVER, PORT), timeout=10) as s:
        s.sendall(pkt)
        hdr = s.recv(13)
        if hdr[:4] != b"ZBXD":
            raise RuntimeError("bad sender response header: %r" % hdr[:4])
        n = struct.unpack("<Q", hdr[5:13])[0]
        body = b""
        while len(body) < n:
            chunk = s.recv(n - len(body))
            if not chunk: break
            body += chunk
    return json.loads(body.decode())

if __name__ == "__main__":
    code, ms = check_http(URL)
    size = dir_bytes(LOGDIR)
    data = [
        {"host": WEBHOST, "key": "custom.nginx.code",        "value": str(code)},
        {"host": WEBHOST, "key": "custom.nginx.time",        "value": str(ms)},
        {"host": LOGHOST, "key": LOGKEY, "value": str(size)},
    ]
    print("collected:", json.dumps(data, ensure_ascii=False))
    print("server:", json.dumps(send(data), ensure_ascii=False))
