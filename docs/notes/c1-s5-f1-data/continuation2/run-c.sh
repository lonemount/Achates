#!/usr/bin/env bash
set -uo pipefail
task_record=docs/notes/c1-s5-f1-data/continuation2
cat /proc/loadavg > "$task_record/c.load-before"
date -u +%FT%TZ > "$task_record/c.started"
TIMEFORMAT='wall %R user %U sys %S'
{ time bin/achates mutate --targets lift,own,ir --tier quick --jobs 2 --only lift-drop-check-index,lift-const-d1-descriptor-ignored,lift-const-d3-multianew-sum-of-counts,ir-validator-nn1-adjacent-only,own-statics-pass-writer-allowed,own-alias-args-read-only-rejected,own-jdk-arraycopy-equal-path-rejected,own-jdk-copyof-result-shares-source,ir-reader-field-final-from-nullable,own-extracted-constants-word-not-listed,own-jdk-externals-list-direct-only --report build/c1-s5-f1-quick.md > "$task_record/c.stdout" 2> "$task_record/c.stderr"; } 2> "$task_record/c.time"
task_exit=$?
cat /proc/loadavg > "$task_record/c.load-after"
date -u +%FT%TZ > "$task_record/c.ended"
printf '%s\n' "$task_exit" > "$task_record/c.exit"
