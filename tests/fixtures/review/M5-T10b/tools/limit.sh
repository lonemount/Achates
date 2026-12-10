#!/usr/bin/env bash
# F4 (the port to main, 2026-10-11): the table at an abnormal end must hold a `cli loaded` set that ended and was not yet reported.
# M5-cpubudget-f1 (main) renders the tier's table in the supervisor (scripts/GateSupervisor.java). At a wall-clock limit or with no
# verdict, a step that has a START record and a .result but no row (it ended while bash was on a later step: tier_gate reports the
# plain sets at review_end) gets its row from those records. For a step with a cap the row is judged against it: `number(cap)`.
# This branch queues every `cli loaded` set with BG_CPU_CAP_MS=runs (each of its run.sh invocations is judged inside the set), and
# bg_begin records that word as the step's cap. Property (docs/testing.md, the gate's table; M5-cpubudget-f1): every abnormal end
# still prints the table, a row for each finished step and its total line, whatever kind of review set the queue held.
#   tools/limit.sh <repo root>     prints one line per check; exit 1 when a check fails
# A planted repository (tools/plant.sh) with two sets that print the install's `version`: LOADED (`cli loaded`) and PLAIN (`cli`, the
# control: an ordinary set with the review cap). The root's GateSupervisor.java, compiled, in a copy whose `--supervisor-test` limit is
# 40 s instead of 2 (the only line changed), supervises tools/tier5.sh, which runs the planted scripts/gate.sh's own review_begin,
# q_run and bg_wait, then ends:
#   limit      the limit comes while bash sleeps: the table's total line says `wall-clock limit`
#   noverdict  bash exits on an unset variable before the limit: the total line says `no verdict`
#   normal     (the control of both) bash reports the sets at review_end, as tier_gate does: the total line says `ok`
# Wanted for the two abnormal ends: the supervisor exits non-zero, prints no exception, its table has one `ok` row for each set and the
# total line. For the normal end the same, but the supervisor exits 0. At every end (the repair's review, d631ef03) the LOADED row has
# no cap columns (it has no cap of its own) and the PLAIN row has the review cap's three (factor, judged, throttled).
# A run whose bash did not reach its end state (both sets ended) before the limit shows nothing and is repeated, at most three times.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
fails=0
ok() { echo "   ok: $*"; }
bad() { echo "   FAIL $*"; fails=$((fails + 1)); }
jdk=/opt/java/openjdk/bin
[ -x "$jdk/java" ] || jdk="$(dirname "$(command -v java)")"
L=40
. "$here/plant.sh"
plant_repo "$root" "$work" > "$work/plant.log" 2>&1 || { cat "$work/plant.log"; echo "   FAIL planting"; exit 1; }
( cd "$work/repo" && plant_set LOADED 'cli loaded' 'bin/achates version' && plant_set PLAIN 'cli' 'bin/achates version' ) \
  || { echo "   FAIL planting the sets"; exit 1; }
mkdir -p "$work/long" "$work/sup"
sed 's/case "--supervisor-test" -> 2;/case "--supervisor-test" -> '"$L"';/' "$root/scripts/GateSupervisor.java" > "$work/long/GateSupervisor.java"
if [ "$(diff "$root/scripts/GateSupervisor.java" "$work/long/GateSupervisor.java" | grep -c '^[<>]')" != 2 ]; then
  echo "   FAIL the supervisor's --supervisor-test limit is not the line this check changes (case \"--supervisor-test\" -> 2;)"; exit 1
fi
"$jdk/javac" -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --enable-preview --release 21 -Xlint:-preview -nowarn -d "$work/sup" \
  "$work/long/GateSupervisor.java" > "$work/javac.txt" 2>&1 || { cat "$work/javac.txt"; echo "   FAIL the supervisor does not compile"; exit 1; }

# run5 <mode>: one supervised tier. Sets out (its output), rc (the supervisor's exit) and reached (bash's end state came before the limit).
run5() {
  local c o t0="" at=""
  c="$(mktemp -d "$work/control.XXXX")"; o="$(mktemp -d "$work/out.XXXX")"
  printf 'export T5_REPO=%q T5_OUT=%q T5_MODE=%q PATH=%q HOME=%q\n' "$work/repo" "$o" "$1" "$jdk:/usr/bin:/bin" "$work" > "$c/environment"
  out="$(cd "$work/repo" && /usr/bin/timeout -s KILL $((L + 120)) /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C "$jdk/java" --enable-preview \
    --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$work/sup" GateSupervisor "$c" \
    "$here/tier5.sh" --supervisor-test 2>&1)"; rc=$?
  reached=0
  [ ! -f "$o/t0" ] || read -r t0 < "$o/t0"
  [ ! -f "$o/reached" ] || read -r _ at < "$o/reached"
  if [ -n "$t0" ] && [ -n "$at" ] && awk -v a="$at" -v t="$t0" -v l="$L" 'BEGIN { exit !(a - t < l - 1) }'; then reached=1; fi
}
# row_of <name>: the columns after the name of each row of the table that is the step's
row_of() {
  awk -v n="$1" '/^(Q sources|probe readings|total )/ { f = 0 }
    f && substr($0, 1, length(n)) == n && substr($0, length(n) + 1, 1) == " " { r = substr($0, length(n) + 1); sub(/^ +/, "", r); print r }
    /^tier .*: step +result/ { f = 1 }' <<< "$out"
}
for mode in normal limit noverdict; do
  for attempt in 1 2 3; do
    run5 "$mode"
    [ "$reached" = 1 ] && break
    echo "   ($mode: bash did not reach its end state before the limit, run $attempt of 3; load $(cut -d' ' -f1 /proc/loadavg))"
  done
  if [ "$reached" != 1 ]; then bad "($mode) in three runs, bash did not reach its end state before the limit (load $(cut -d' ' -f1-3 /proc/loadavg))"; continue; fi
  case "$mode" in normal) end="ok" ;; limit) end="FAILED, wall-clock limit" ;; *) end="FAILED, no verdict" ;; esac
  exc="$(grep -m1 -E 'Exception|^[[:space:]]+at GateSupervisor' <<< "$out")"
  loaded="$(row_of "review fixtures: LOADED")"; plain="$(row_of "review fixtures: PLAIN")"
  problems=()
  if [ "$mode" = normal ]; then [ "$rc" = 0 ] || problems+=("the supervisor exited $rc"); else [ "$rc" != 0 ] || problems+=("the supervisor exited 0"); fi
  [ -z "$exc" ] || problems+=("the supervisor threw: $exc")
  grep -qE "^total $end wall=" <<< "$out" || problems+=("no total line 'total $end'")
  [[ "$(grep -c . <<< "$loaded")" == 1 && "$loaded" =~ ^ok\  ]] || problems+=("the LOADED row reads '$(tr '\n' '|' <<< "$loaded")'")
  [[ "$(grep -c . <<< "$plain")" == 1 && "$plain" =~ ^ok\  ]] || problems+=("the PLAIN row (the control) reads '$(tr '\n' '|' <<< "$plain")'")
  # The repair (d631ef03): one record of a step, read alike by bash's bg_end (normal) and the supervisor (the two others). LOADED has
  # no cap of its own (each run.sh invocation is judged inside it): result, seconds, limit and cpu, no factor/judged/throttled column
  # at any end. PLAIN keeps the review cap's three columns at every end. A repair that gives `runs` a number, or drops every cap, fails.
  num='[0-9]+\.[0-9]'
  [[ "$loaded" =~ ^ok\ +$num\ +($num|none)\ +$num$ ]] || problems+=("the LOADED row is not 'ok seconds limit cpu' (no cap columns): '$loaded'")
  [[ "$plain" =~ ^ok\ +$num\ +($num|none)\ +$num\ +(none|[0-9]+\.[0-9][0-9])\ +$num\ +[^\ ]+$ ]] \
    || problems+=("the PLAIN row (the control) is not 'ok seconds limit cpu factor judged throttled': '$plain'")
  if [ "${#problems[@]}" = 0 ]; then
    if [ "$mode" = normal ]; then ok "($mode) the table at 'total $end' holds the cli loaded set reported at review_end (ok), the control and the total line"
    else ok "($mode) the table at 'total $end' holds the cli loaded set that ended unreported (ok), the control and the total line"; fi
  else
    bad "($mode) $(IFS=';'; echo "${problems[*]}")"
    grep -E '^(tier |review fixtures|total |Exception)' <<< "$out" | head -6 | sed 's/^/      | /'
  fi
done
[ "$fails" = 0 ]
