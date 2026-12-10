#!/usr/bin/env bash
# Measurement only: one foreground run of each declaration containing `cli`.
# Usage: bash docs/notes/m5-t10-trace-sets.sh <output directory>
set -euo pipefail
root="$PWD"
out="$(realpath -m "$1")"
mkdir -p "$out"
git rev-parse HEAD > "$out/revision"
git diff --binary > "$out/working.diff"
. scripts/gradle-env.sh
achates_gradle_env "$root"
TIMEFORMAT=$'%R\t%U\t%S'
printf 'set\texit\twall\tuser\tsystem\n' > "$out/runs.tsv"
for reads in tests/fixtures/review/*/reads; do
  if ! awk '{sub(/#.*/, ""); if ($1 == "cli" && NF == 1) found=1} END {exit !found}' "$reads"; then continue; fi
  set_name="${reads%/reads}"; set_name="${set_name##*/}"
  mkdir -p "$out/$set_name"
  rc=0
  { time JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Xlog:class+load=info:file=$out/$set_name/classes-%p.log" \
    ACHATES_NO_REBUILD=1 nice -n 10 bash "${reads%/reads}/run.sh" "$root" > "$out/$set_name/output" 2>&1; } \
    2> "$out/$set_name/time.tsv" || rc=$?
  printf '%s\t%s\t%s\n' "$set_name" "$rc" "$(cat "$out/$set_name/time.tsv" | tail -1)" >> "$out/runs.tsv"
  printf '%s exit=%s %s\n' "$set_name" "$rc" "$(tail -1 "$out/$set_name/time.tsv")"
done
