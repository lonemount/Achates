#!/usr/bin/bash
cd /home/wenye/projects/codetrans/achates/wt/M6-flake7
D=build/m6-flake7-gate2
date -u +%FT%TZ > $D/start.txt
( while [ ! -e $D/end.txt ]; do echo "$(date -u +%FT%TZ) $(cat /proc/loadavg)" >> $D/load.txt; for i in $(seq 1 60); do [ -e $D/end.txt ] && break; sleep 10; done; done ) &
SAMPLER=$!
START=$(date +%s%N)
make gate > $D/gate.log 2>&1
echo $? > $D/exit.txt
END=$(date +%s%N)
echo $(( (END - START) / 1000000 )) > $D/wall-ms.txt
date -u +%FT%TZ > $D/end.txt
echo "$(date -u +%FT%TZ) $(cat /proc/loadavg)" >> $D/load.txt
