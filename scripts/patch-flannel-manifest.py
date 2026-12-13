#!/usr/bin/env python3
# Идемпотентно вшивает привязку flannel к нодовой сети в сам манифест,
# чтобы kubectl apply не откатывал её на каждом прогоне.
import sys, yaml
p = sys.argv[1]
docs = list(yaml.safe_load_all(open(p)))
changed = False
for d in docs:
    if not d or d.get('kind') != 'DaemonSet': continue
    if d['metadata']['name'] != 'kube-flannel-ds': continue
    c = d['spec']['template']['spec']['containers'][0]
    env = c.setdefault('env', [])
    if not any(e.get('name') == 'NODE_IP' for e in env):
        env.append({'name': 'NODE_IP',
                    'valueFrom': {'fieldRef': {'fieldPath': 'status.hostIP'}}}); changed = True
    args = c.setdefault('args', [])
    if '--iface=$(NODE_IP)' not in args:
        args.append('--iface=$(NODE_IP)'); changed = True
if changed:
    yaml.safe_dump_all(docs, open(p, 'w'), sort_keys=False,
                       default_flow_style=False, width=10000)
    print('patched')
else:
    print('unchanged')
