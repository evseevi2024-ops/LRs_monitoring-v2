#!/bin/bash
# ЛР1 1.a/1.b: пять VM доступны через Ansible.
source "$(dirname "$0")/lib.sh"; need ansible; cd "$REPO"
for h in control master slave01 slave02 slave03; do
  grep_ok "$h отвечает" 'SUCCESS' ansible "$h" -m ping -o
done
finish
