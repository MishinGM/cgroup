#!/bin/bash

GROUP="dz2_cgroup"

if [ "$(id -u)" -ne 0 ]; then
  echo "run as root"
  exit 1
fi

cgcreate -g memory,cpu:$GROUP

LIMIT=$((50 * 1024 * 1024))

cgset -r memory.limit_in_bytes=$LIMIT $GROUP
cgset -r memory.memsw.limit_in_bytes=$LIMIT $GROUP
cgset -r cpu.shares=256 $GROUP

if [ $# -eq 0 ]; then
  cgexec -g memory,cpu:$GROUP stress --vm 1 --vm-bytes 200M --vm-keep
else
  cgexec -g memory,cpu:$GROUP "$@"
fi
