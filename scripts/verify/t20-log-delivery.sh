#!/bin/bash
# ЛР3 1.a/1.d: логи с каждого хоста доходят до central.
source "$(dirname "$0")/lib.sh"
M="LABTEST-$(date +%s)-$$"
emit(){ if [ "$1" = control ]; then logger -t labtest "$2"; else ssh "$1" "logger -t labtest '$2'"; fi; }
for h in control master slave01 slave02 slave03; do emit "$h" "$M-from-$h"; done
sleep 12
for h in control master slave01 slave02 slave03; do
  grep_ok "$h: маркер в central" "$M-from-$h" ssh master "grep -rh '$M-from-$h' /var/log/central/$h/ 2>/dev/null"
done
grep_ok "коллектор слушает 6514" ':6514' ssh master 'ss -ltn'
finish
