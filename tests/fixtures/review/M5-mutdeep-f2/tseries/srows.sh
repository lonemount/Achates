#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2): the rows S1, S4, S5, S6 and S10 (I5's table as the note of 2026-10-14 to the fourth amendment, N0,
# has them on the branch's bytes; S6 as the second note has it, runs (a), (a') and (b); every planted run with --no-build-cache, the
# ninth note's Z5). Each row: 1 first (any outcome), 2 repeat (UP-TO-DATE), 3 planted (executed), 4 restored (the planted file's
# SHA-256 the baseline's, nothing tracked left, the command again: not UP-TO-DATE). Prints each run's task lines; exit 1 on any miss.
#   bash tests/fixtures/review/M5-mutdeep-f2/tseries/srows.sh <output directory> [S1 S4 S5 S6 S10]
set -uo pipefail
CO=$(pwd -P); OUT=${1:?output directory}; shift; mkdir -p "$OUT"
[ -x "$CO/gradlew" ] || { echo "run from the worktree's root"; exit 2; }
rows=("$@"); [ ${#rows[@]} -eq 0 ] && rows=(S1 S4 S5 S6 S10)
status() { git status --short -- . ':!tests/fixtures/review/M5-mutdeep-f2'; }
INSTALL=$CO/frontend/cli/build/install/achates
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted [$2], got [$3]"; bad=$((bad + 1)); fi; }
gradle() {   # gradle <label> <task:test|gateTest> <class> [--no-build-cache]: one run, its task outcome lines
  local label=$1 task=$2 cls=$3; shift 3
  local cmd=(./gradlew ":frontend:cli:$task" --tests "$cls" --console=plain "$@")
  echo "$label: ${cmd[*]}" >> "$OUT/commands"
  "${cmd[@]}" > "$OUT/$label.log" 2>&1; local x=$?
  echo "$x" > "$OUT/$label.exit"
  grep -E '^> Task :frontend:cli:(gateTest|test|installDist|compileJava|jar|processTestResources)( |$)' "$OUT/$label.log" > "$OUT/$label.tasks"
  printf '   %s: exit %s; %s\n' "$label" "$x" "$(tr '\n' ';' < "$OUT/$label.tasks")"
  [ "$x" = 0 ] && grep -q 'BUILD SUCCESSFUL' "$OUT/$label.log" || { echo "   BAD  $label: not BUILD SUCCESSFUL"; bad=$((bad + 1)); }
}
outcome() {   # outcome <label> <task>: executed | UP-TO-DATE | FROM-CACHE | absent
  local line; line=$(grep -E "^> Task :frontend:cli:$2( |$)" "$OUT/$1.tasks" | tail -n 1)
  case "$line" in "") echo absent ;; *UP-TO-DATE*) echo UP-TO-DATE ;; *FROM-CACHE*) echo FROM-CACHE ;; *NO-SOURCE*|*SKIPPED*) echo skipped ;; *) echo executed ;; esac
}
installfiles() { ( cd "$INSTALL" && find . -type f ! -path ./.built -print0 | sort -z | xargs -0 sha256sum ); }
for row in "${rows[@]}"; do
  echo "== $row"; [ -z "$(status)" ] || { echo "   BAD  $row: the worktree is not clean"; status; bad=$((bad + 1)); continue; }
  task=test; cls=achates.cli.MutationDomainTest; file=; plant=; undo=
  case $row in
    S1) file=mutation/NativeDomain.java; plant() { printf '%s\n' '// S1 plant (I5): a comment, no behaviour' >> "$CO/$file"; }; undo() { git -C "$CO" checkout -q -- "$file"; } ;;
    S4) file=mutation/plant-S4.txt; plant() { printf 'S4 plant\n' > "$CO/$file"; }; undo() { rm -f "$CO/$file"; } ;;
    S5) task=gateTest; cls=achates.cli.MutationHitsTest; file=conformance/cases/plant-S5.txt; plant() { printf 'S5 plant\n' > "$CO/$file"; }; undo() { rm -f "$CO/$file"; } ;;
    S10) file=bin/plant-S10; plant() { printf 'S10 plant\n' > "$CO/$file"; }; undo() { rm -f "$CO/$file"; } ;;
    S6) ;;
    *) echo "unknown row $row"; bad=$((bad + 1)); continue ;;
  esac
  git rev-parse HEAD > "$OUT/$row.head"
  base=absent; [ -z "$file" ] || [ ! -e "$CO/$file" ] || base=$(sha256sum < "$CO/$file")
  gradle "$row-1" "$task" "$cls"
  gradle "$row-2" "$task" "$cls"
  for t in $task $([ "$task" = test ] && echo gateTest); do expect "$row step 2: $t" UP-TO-DATE "$(outcome "$row-2" "$t")"; done
  if [ "$row" = S6 ]; then
    installfiles > "$OUT/S6-step2.files"; marker=$([ -e "$INSTALL/.built" ] && echo present || echo absent); echo "   S6 marker at step 2: $marker"
    for run in a a2 b; do
      case $run in
        a|a2) python3 -c 'import shutil, sys; shutil.rmtree(sys.argv[1])' "$INSTALL" ;;
        b) python3 - "$INSTALL/lib/cli-0.1.0.jar" <<'EOF_PY'
import sys
p = sys.argv[1]
d = bytearray(open(p, "rb").read()); d[len(d) // 2] ^= 0x01
open(p, "r+b").write(d)
EOF_PY
        ;;
      esac
      gradle "S6-$run" test "$cls" --no-build-cache
      expect "S6 ($run): installDist" executed "$(outcome "S6-$run" installDist)"
      want=UP-TO-DATE; [ "$run" = a ] && [ "$marker" = present ] && want=executed
      for t in test gateTest; do expect "S6 ($run): $t (marker at step 2: $marker)" "$want" "$(outcome "S6-$run" "$t")"; done
      installfiles > "$OUT/S6-$run.files"
      expect "S6 ($run): installDist's files equal step 2's" same "$(cmp -s "$OUT/S6-step2.files" "$OUT/S6-$run.files" && echo same || echo differ)"
      expect "S6 ($run): the marker" absent "$([ -e "$INSTALL/.built" ] && echo present || echo absent)"
    done
    expect "S6 step 4: nothing tracked to undo" "" "$(status)"
    gradle "S6-4" test "$cls"
    for t in test gateTest; do expect "S6 step 4: $t" UP-TO-DATE "$(outcome "S6-4" "$t")"; done
    continue
  fi
  plant
  gradle "$row-3" "$task" "$cls" --no-build-cache
  for t in $task $([ "$task" = test ] && echo gateTest); do expect "$row step 3 (planted, --no-build-cache): $t" executed "$(outcome "$row-3" "$t")"; done
  undo
  after=absent; [ ! -e "$CO/$file" ] || after=$(sha256sum < "$CO/$file")
  expect "$row step 4: the planted file's SHA-256 is the baseline's" "$base" "$after"
  expect "$row step 4: nothing tracked left" "" "$(status)"
  gradle "$row-4" "$task" "$cls"
  for t in $task $([ "$task" = test ] && echo gateTest); do
    o=$(outcome "$row-4" "$t"); expect "$row step 4: $t is FROM-CACHE or executed" yes "$([ "$o" = FROM-CACHE ] || [ "$o" = executed ] && echo yes || echo "no ($o)")"; done
done
echo "S rows: $bad BAD"
exit $((bad > 0))
