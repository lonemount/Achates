#!/usr/bin/bash
# A helper of run.sh (not a fixture). The waits of the gate's pool (bg_end, bg_begin at BG_MAX, q_run) start no process for each poll
# (M5-T10a, "No process for each poll"). Usage: tools/polls.sh <repo root> <out dir>. Exit 0 when the property holds.
# How: scripts/gate.sh is sourced and a tier of one background step (`sleep T`) is run in this shell with xtrace on around the wait,
# PS4 carrying the pid of the shell that runs each command. The forks of the wait are the distinct pids of the trace that are not this
# shell's (a subshell, a command substitution) plus the commands of this shell whose first word is a program (`type -t` says file, or a
# path). A wait that polls with a process adds forks as T grows (five a second at 0.2 s); one that polls with a builtin adds none. So the
# property is forks(T=3) == forks(T=1) for each wait, and the trace of T=3 is the longer (the wait did poll).
set -u
root="$1"; out="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
cd "$root" || exit 1
set --
. scripts/gate.sh
# The gate starts a set's run.sh from bg_begin, which the queue calls with prefix assignments (BG_CPU_CAP_MS, BG_TREE, BG_NOWAIT, ...): bash
# exports those to the step's environment, and this shell's own bg_begin would read them (a cap starts the probe, BG_NOWAIT skips the wait).
unset BG_CPU_CAP_MS BG_TREE BG_ALWAYS BG_NOWAIT BG_HITONLY BG_PROBE_AFTER STEP_TREE
w="$(mktemp -d)"; trap 'rm -rf "$w"' EXIT
# M5-cpubudget-f1: run_tier's table is printed by scripts/GateSupervisor.java (render_records) from the records in CONTROL. It is
# compiled once here and named by TABLE_CLASSES, as the gate's self-test does, not launched from source at each tier.
TABLE_CLASSES="$w/table"
/usr/bin/env -i /opt/java/openjdk/bin/javac -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -J-XX:TieredStopAtLevel=1 --release 21 \
  --enable-preview -Xlint:-preview -d "$TABLE_CLASSES" "$root/scripts/GateSupervisor.java" > /dev/null 2>&1 || TABLE_CLASSES=""
ck="$w/ck"; mkdir -p "$ck"; printf '**Milestone:** M7 (planted)\n' > "$ck/STATUS.md"; ( cd "$ck" && git init -q . )
cd "$ck" || exit 1
GATE_PUBLISH=0
main="$BASHPID"
T=1
wait_tier()  { bg_begin "slow" sleep "$T"; set -x; bg_end "slow"; set +x; }
pool_tier()  { BG_MAX=1; bg_begin "slow" sleep "$T"; set -x; bg_begin "second" true; set +x; bg_end "slow"; bg_end "second"; }
queue_tier() { BG_MAX=1; q_add "slow" - sleep "$T"; q_add "second" - true; set -x; q_run; set +x; bg_end "slow"; bg_end "second"; }
forks() {   # forks <trace>: the count, and the external commands on stderr
  local n=0 line pid rest word; local -A seen=()
  while IFS= read -r line; do
    [[ "$line" =~ ^\++\ ([0-9]+)\ (.*)$ ]] || continue
    pid="${BASH_REMATCH[1]}"; rest="${BASH_REMATCH[2]}"
    if [[ "$pid" != "$main" ]]; then [[ -v seen[$pid] ]] || { seen[$pid]=1; n=$((n + 1)); }; continue; fi
    while [[ "$rest" =~ ^[A-Za-z_][A-Za-z0-9_]*=(\'[^\']*\'|[^\ ]*)\ (.*)$ ]]; do rest="${BASH_REMATCH[2]}"; done
    word="${rest%% *}"
    [[ ! "$word" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]] || continue     # an assignment alone
    case "$(type -t "$word" 2> /dev/null)" in
      file) n=$((n + 1)); echo "   external: $rest" >&2 ;;
      '') [[ "$word" != */* ]] || { n=$((n + 1)); echo "   external: $rest" >&2; } ;;
    esac
  done < "$1"
  echo "$n"
}
fails=0
for scenario in wait pool queue; do
  for T in 1 3; do
    export ACHATES_CACHE="$w/cache-$scenario-$T"     # a store of its own: the step is never a memo hit
    exec {xfd}> "$w/$scenario-$T.trace"; BASH_XTRACEFD="$xfd"; PS4='+ $BASHPID '
    run_tier "polls-$scenario-$T" 0 "${scenario}_tier" > "$w/$scenario-$T.out" 2>&1; rc=$?
    exec {xfd}>&-
    [[ "$rc" == 0 ]] || { echo "   FAIL the tier $scenario T=$T did not pass:"; tail -5 "$w/$scenario-$T.out"; fails=$((fails + 1)); }
    cp "$w/$scenario-$T.trace" "$out/polls-$scenario-$T.trace"
  done
  f1="$(forks "$w/$scenario-1.trace" 2> "$w/$scenario-1.ext")"; f3="$(forks "$w/$scenario-3.trace" 2> "$w/$scenario-3.ext")"
  l1="$(grep -c "^+* $main " "$w/$scenario-1.trace")"; l3="$(grep -c "^+* $main " "$w/$scenario-3.trace")"
  printf '   %-6s forks T=1: %s, T=3: %s; commands of the tier shell T=1: %s, T=3: %s\n' "$scenario" "$f1" "$f3" "$l1" "$l3"
  if [[ "$f3" != "$f1" ]]; then echo "   FAIL $scenario: the wait starts processes as it polls ($((f3 - f1)) more over two seconds):"; sort "$w/$scenario-3.ext" | uniq -c | sort -rn | head -5; fails=$((fails + 1)); fi
  [[ "$l3" -gt "$l1" ]] || { echo "   FAIL $scenario: the longer wait ran no more commands: the wait did not poll"; fails=$((fails + 1)); }
done
[[ "$fails" == 0 ]]
