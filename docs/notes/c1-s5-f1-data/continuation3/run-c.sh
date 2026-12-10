#!/usr/bin/env bash
set -uo pipefail
record=docs/notes/c1-s5-f1-data/continuation3
cat /proc/loadavg > "$record/c.load-before"
date -u +%FT%TZ > "$record/c.started"
TIMEFORMAT='wall %R user %U sys %S'
{ time bin/achates mutate --targets lift,own,ir --tier quick --jobs 2 --only lift-drop-check-index,lift-const-d1-descriptor-ignored,lift-const-d3-multianew-sum-of-counts,ir-validator-nn1-adjacent-only,own-statics-pass-writer-allowed,own-alias-args-read-only-rejected,own-jdk-arraycopy-equal-path-rejected,own-jdk-copyof-result-shares-source,ir-reader-field-final-from-nullable,own-extracted-constants-word-not-listed,own-jdk-externals-list-direct-only --report build/c1-s5-f1-quick.md > "$record/c.stdout" 2> "$record/c.stderr"; } 2> "$record/c.time"
result=$?
printf '%s\n' "$result" > "$record/c.exit"
date -u +%FT%TZ > "$record/c.finished"
cat /proc/loadavg > "$record/c.load-after"
for report in build/c1-s5-f1-quick.md build/c1-s5-f1-quick.json; do
  if [ ! -f "$report" ]; then
    printf 'STOP: missing %s\n' "$report"
    exit 99
  fi
  cp "$report" "$record/"
done
cat "$record/c.time"
tail -20 "$record/c.stdout"
tail -12 "$record/c.stderr"
exit "$result"
