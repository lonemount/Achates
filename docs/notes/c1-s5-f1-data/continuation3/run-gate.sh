#!/usr/bin/env bash
set -uo pipefail
record=docs/notes/c1-s5-f1-data/continuation3
cat /proc/loadavg > "$record/gate.load-before"
date -u +%FT%TZ > "$record/gate.started"
make gate 2>&1 | tee "$record/gate.log"
result=${PIPESTATUS[0]}
printf '%s\n' "$result" > "$record/gate.exit"
date -u +%FT%TZ > "$record/gate.finished"
cat /proc/loadavg > "$record/gate.load-after"
exit "$result"
