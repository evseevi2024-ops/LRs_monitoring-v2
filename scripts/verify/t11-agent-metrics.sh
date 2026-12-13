#!/bin/bash
# ЛР2 1.c: CPU/память/диск свежие на всех хостах.
source "$(dirname "$0")/lib.sh"; need jq; zbx
for n in master slave01 slave02 slave03; do
  H=$(host_id "$n"); [ -z "$H" ] && { bad "$n не зарегистрирован"; continue; }
  for k in 'system.cpu.util' 'vm.memory.utilization' 'vfs.fs.dependent.size[/hostfs/root,pused]'; do
    C=$(jq -n --arg h "$H" --arg k "$k" '{jsonrpc:"2.0",method:"item.get",params:{hostids:[$h],filter:{key_:[$k]},output:["lastclock"]},id:1}' | api | jq -r '.result[0].lastclock // 0')
    fresh "$n $k" "$C" 300
  done
done
finish
