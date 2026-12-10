#!/usr/bin/env bash
set -uo pipefail
root=$1
label=$2
count=$3
records=$4
mkdir -p "$records/$label"
for ((i=1;i<=count;i++)); do
  record="$records/$label/$i"
  printf '%s start %s load %s\n' "$i" "$(date -u +%FT%TZ)" "$(cat /proc/loadavg)" | tee -a "$records/$label/summary.log"
  (cd "$root" && time ./gradlew -q -Pachates.t0=true :frontend:cli:test --rerun --tests achates.cli.MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate) > "$record.log" 2>&1
  rc=$?
  cp "$root/frontend/cli/build/test-results/test/TEST-achates.cli.MutateCommandTest.xml" "$record.xml" 2>/dev/null || true
  printf '%s end %s exit %s load %s\n' "$i" "$(date -u +%FT%TZ)" "$rc" "$(cat /proc/loadavg)" | tee -a "$records/$label/summary.log"
  tail -1 "$record.log"
done
