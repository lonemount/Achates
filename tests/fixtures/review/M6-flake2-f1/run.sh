#!/usr/bin/env bash
# Reviewer checks for M6-flake2-f1 (docs/reviews/M6-flake2-f1.md; the triage record docs/runs/M6.md, "M6-flake2"). Usage:
#   tests/fixtures/review/M6-flake2-f1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The property: the gate self-test's stand-in Gradle daemon (scripts/gate-budget-test.sh, the worker of
# orphan_budget_self_test started with the daemon marker) reports its own /proc utime+stime only once it is at least two ticks,
# so the case's assertion 'a daemon ending mid-tier retains its final own CPU in the daemon row' (daemon > 0 and final >= daemon)
# no longer fails on its premise; the burn always ends; the assertion, the tier and the 200 plain workers are what they were;
# and the assertion still fails a supervisor that loses the daemon's final CPU.
#   1. pins (the root's scripts/gate-budget-test.sh, read by tools/extract.awk): (a) the worker is expected/worker.txt, the
#      reviewed text; (b) the tier is expected/tier.txt and (c) the reading-mode assertions are expected/assertions.txt, both the
#      base's text unchanged; (d) the worker without the daemon's block is the base's worker (expected/worker-base.txt), so the
#      plain workers run exactly what they ran. Since M6-S1-f2 (pins ported by its reviewer, docs/reviews/M6-S1-f2.md, "Before
#      round 2"), the worker and the tier are that branch's reviewed text: the release wait and the end wait have a 20 s
#      deadline, and two orphan sentinels, each released only after its launcher returns, replace the tier's 0.4 s sleep before
#      the release; the assertions are unchanged.
#   M12-S4: the judgements that moved with the host's load are made on scripted readings: check 3's three deep plants of the
#      worker (tools/premise.py --scripted) and check 5's plants of the supervisor (tools/Row.java, also the control of 4); the
#      counts on the real reading and on the case are still printed for the deep plants and no longer judged.
#   2. the premise, outside the supervisor (tools/premise.py): the root's worker started as the daemon reports at least 2 ticks
#      and its zombie holds them, in every run (8; --deep 40), each under RLIMIT_CPU 1 s.
#   3. power of check 2, plants of the worker: the burn on the children's fields (cutime+cstime, which never move after the
#      release) never ends and is cut by SIGXCPU. --deep adds three plants whose escape depends on the host's speed (a host whose
#      pre-burn CPU reaches 20 ms holds the premise without a burn): the threshold 1 tick, the burn after the report, and the
#      burn keyed on the second argument; each must fail check 2 in at least one of 8 runs.
#   4. control: the case itself on the root's GateSupervisor.java passes its daemon assertion (--deep: 3 runs).
#   5. power of the assertion, plants of the supervisor (each one sed of the root's GateSupervisor.java, refused when it does not
#      apply): the daemon row keeps only its first reading (first), the row is written as 0 (zero): the case's daemon assertion
#      fails. --deep adds: the zombie's reading dropped (nozombie, the defect a final reading guards), at least 4 of 5 runs fail;
#      the daemon's own fields dropped from the row (ownless), at least 2 of 3 fail. These two can pass legitimately: a live
#      sample after the last tick already holds the final CPU at tick resolution, and the row's children's ticks grow with the
#      wait before the release (README, O1).
set -uo pipefail
deep=0 root=.
for arg in "$@"; do case "$arg" in --deep) deep=1;; *) root="$arg";; esac; done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "$root" && pwd -P)" || exit 2
tmp="$(mktemp -d)"; tmp="$(cd "$tmp" && pwd -P)"
trap 'rm -rf "$tmp"' EXIT
fail=0
judge() { if [[ "$2" == 0 ]]; then printf 'ok   %s\n' "$1"; else printf 'FAIL %s\n' "$1"; fail=1; fi; }
test_script="$root/scripts/gate-budget-test.sh"
supervisor="$root/scripts/GateSupervisor.java"
marker='if [[ "${3:-}" == org.gradle.launcher.daemon.bootstrap.GradleDaemon ]]; then'

# 1. pins
for part in worker tier assertions; do
  awk -v what="$part" -f "$here/tools/extract.awk" "$test_script" > "$tmp/$part.txt"
  cmp -s "$tmp/$part.txt" "$here/expected/$part.txt"
  judge "1 pin: the case's $part text is expected/$part.txt" "$?"
done
awk -v marker="$marker" 'cut == 0 && $0 == marker { cut = 1; next } cut == 1 { if ($0 == "fi") cut = 2; next } { print }' \
  "$tmp/worker.txt" | cmp -s - "$here/expected/worker-base.txt"
judge "1 the worker without the daemon's block is expected/worker-base.txt: the plain workers run the pinned text" "$?"

# 2 and 3: the premise and its plants
premise() { # premise <worker> <runs>: print "<held> <runs>" and keep premise.py's lines in $tmp/premise.log
  mkdir -p "$tmp/pm"
  python3 "$here/tools/premise.py" "$1" "$2" "$tmp/pm" >> "$tmp/premise.log" 2>&1
  sed -n 's/^premise holds in \([0-9]*\) of \([0-9]*\)$/\1 \2/p' "$tmp/premise.log" | tail -n 1
}
runs=8; ((deep)) && runs=40
read -r held of < <(premise "$tmp/worker.txt" "$runs")
[[ "$held" == "$runs" && "$of" == "$runs" ]]
judge "2 the daemon worker reports at least 2 ticks and its zombie holds them ($held of $runs runs)" "$?"
grep '^FAIL' "$tmp/premise.log" | head -n 5
plant_worker() { # plant_worker <name> <file>: the plant must differ from the worker
  if cmp -s "$2" "$tmp/worker.txt"; then judge "3 plant $1 applies to the worker" 1; return 1; fi
}
sed 's/^    if ((fields\[11\] + fields\[12\] >= 2)); then break; fi$/    if ((fields[13] + fields[14] >= 2)); then break; fi/' \
  "$tmp/worker.txt" > "$tmp/w-children.sh"
if plant_worker children "$tmp/w-children.sh"; then
  : > "$tmp/premise.log"
  read -r held of < <(premise "$tmp/w-children.sh" 1)
  [[ "$held" == 0 ]] && grep -q 'ended by signal 24' "$tmp/premise.log"
  judge "3 plant children: a burn that cannot end is cut by SIGXCPU and fails check 2" "$?"
fi
if ((deep)); then
  sed 's/^    if ((fields\[11\] + fields\[12\] >= 2)); then break; fi$/    if ((fields[11] + fields[12] >= 1)); then break; fi/' \
    "$tmp/worker.txt" > "$tmp/w-one.sh"
  awk -v marker="$marker" 'cut == 0 && $0 == marker { cut = 1 } cut == 1 { block = block $0 "\n"; if ($0 == "fi") cut = 2; next }
    { print } END { printf "%s", block }' "$tmp/worker.txt" > "$tmp/w-after.sh"
  sed 's/^if \[\[ "\${3:-}" == org/if [[ "${2:-}" == org/' "$tmp/worker.txt" > "$tmp/w-second.sh"
  # M12-S4: on the real reading these three escape whenever the worker's CPU before the burn reaches 2 ticks (here about 25 ms:
  # they held in 8 of 8 runs alone and were caught only under load), so "at least one of 8" was the host's verdict, not the
  # plant's. They are judged on a scripted reading (tools/premise.py --scripted: the worker reads 1 tick from the release until
  # its own CPU has reached 40 real ticks, then 2): the root's worker holds in every run, each plant in none. The count on the
  # real reading is printed beside it and not judged.
  premise_scripted() { # premise_scripted <worker> <runs>: print "<held> <runs>"
    mkdir -p "$tmp/pm"
    python3 "$here/tools/premise.py" --scripted "$1" "$2" "$tmp/pm" >> "$tmp/premise.log" 2>&1
    sed -n 's/^premise holds in \([0-9]*\) of \([0-9]*\)$/\1 \2/p' "$tmp/premise.log" | tail -n 1
  }
  : > "$tmp/premise.log"
  read -r held of < <(premise_scripted "$tmp/worker.txt" 8)
  [[ "$held" == 8 && "$of" == 8 ]]
  judge "3 control: on the scripted reading the daemon worker burns to 2 ticks and reports them ($held of 8 runs)" "$?"
  grep '^FAIL' "$tmp/premise.log" | head -n 5
  for name in one after second; do
    plant_worker "$name" "$tmp/w-$name.sh" || continue
    : > "$tmp/premise.log"
    read -r held of < <(premise_scripted "$tmp/w-$name.sh" 8)
    [[ "$held" == 0 && "$of" == 8 ]]
    judge "3 plant $name fails check 2 on the scripted reading in every one of 8 runs (holds in $held)" "$?"
    : > "$tmp/premise.log"
    read -r held of < <(premise "$tmp/w-$name.sh" 8)
    printf '     (on the real reading plant %s holds in %s of 8 runs: not judged, it is the host that decides)\n' "$name" "$held"
  done
fi

# 4 and 5: the case on the root's supervisor and on plants of it
compile() { # compile <name> <source>: classes in $tmp/cls-<name>
  mkdir -p "$tmp/cls-$1"
  /usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$tmp/cls-$1" "$2" > "$tmp/javac-$1.log" 2>&1 \
    || { cat "$tmp/javac-$1.log"; return 1; }
}
case_runs() { # case_runs <name> <runs>: print the number of runs whose daemon assertion failed; keep the lines
  mkdir -p "$tmp/case-$1"
  bash "$here/tools/case.sh" "$root" "$tmp/cls-$1" "$2" "$tmp/case-$1" > "$tmp/case-$1.log" 2>&1 || { echo error; return; }
  grep -c '^case run=[0-9]* daemon=FAIL ' "$tmp/case-$1.log"
}
show() { sed 's/^/     /' "$tmp/case-$1.log"; }
# M12-S4: the daemon row on scripted readings (tools/Row.java, compiled beside the supervisor's classes): the row's own verdict,
# which does not move with the host's load as the case's does for a supervisor that loses a reading (README, O1 and O2)
hz="$(/usr/bin/getconf CLK_TCK)"
row() { # row <name>: 0 when every scripted scenario gives the row the text wants; the lines in $tmp/row-<name>.log
  /usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -cp "$tmp/cls-$1" -d "$tmp/cls-$1" "$here/tools/Row.java" \
    > "$tmp/javac-row-$1.log" 2>&1 || { cat "$tmp/javac-row-$1.log"; echo "Row.java does not compile against $1" > "$tmp/row-$1.log"; return 2; }
  /usr/bin/env -i /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:+UseSerialGC \
    -cp "$tmp/cls-$1" Row "$tmp/row-$1" "$hz" > "$tmp/row-$1.log" 2>&1
}
show_row() { sed 's/^/     /' "$tmp/row-$1.log"; }
if compile root "$supervisor"; then
  n=1; ((deep)) && n=3
  failed="$(case_runs root "$n")"
  [[ "$failed" == 0 ]]; judge "4 the case's daemon assertion passes on the root's supervisor ($n runs)" "$?"; show root
  row root; judge "4 the root's supervisor gives the daemon row the scripted readings' final, four-field, largest value" "$?"; show_row root
else
  judge "4 the root's GateSupervisor.java compiles" 1
fi
plant_supervisor() { # plant_supervisor <name> <sed expression>: exactly one line of the root's supervisor changes
  mkdir -p "$tmp/p-$1"
  sed "$2" "$supervisor" > "$tmp/p-$1/GateSupervisor.java"
  local changed; changed="$(diff "$supervisor" "$tmp/p-$1/GateSupervisor.java" | grep -c '^>')"
  if [[ "$changed" != 1 ]]; then judge "5 plant $1 applies to one line of scripts/GateSupervisor.java" 1; return 1; fi
  compile "$1" "$tmp/p-$1/GateSupervisor.java" || { judge "5 plant $1 compiles" 1; return 1; }
}
expect_caught() { # expect_caught <name> <runs> <at least>
  local failed; failed="$(case_runs "$1" "$2")"
  [[ "$failed" =~ ^[0-9]+$ && "$failed" -ge "$3" ]]
  judge "5 plant $1: the case's daemon assertion fails in $failed of $2 runs (at least $3)" "$?"; show "$1"
  expect_row "$1"
}
expect_row() { # expect_row <name>: the plant's row fails a scripted scenario (exit 1, a FAIL line)
  row "$1"; local rc=$?
  [[ "$rc" == 1 ]] && grep -q '^FAIL ' "$tmp/row-$1.log"
  judge "5 plant $1: the daemon row fails the scripted readings ($(grep -c '^FAIL ' "$tmp/row-$1.log") of 4 scenarios)" "$?"; show_row "$1"
}
told() { # told <name> <runs>: the case's count for a plant whose catch there is the host's (README, O1 and O2): printed, not judged
  local failed; failed="$(case_runs "$1" "$2")"
  printf '     (the case'"'"'s daemon assertion fails in %s of %s runs for plant %s: not judged, the samples and the children'"'"'s ticks decide it)\n' "$failed" "$2" "$1"
}
plant_supervisor first '/Long.parseLong(fields\[13\]) + Long.parseLong(fields\[14\]), Math::max);$/s/Math::max/(kept, later) -> kept/' \
  && expect_caught first 1 1
plant_supervisor zero 's/"" + ticks \* 1_000_000L \/ hz + "\\n"/"0\\n"/' && expect_caught zero 1 1
if ((deep)); then
  # M12-S4: both are judged on the scripted readings, where the catch is the row's (10 of 10 alone); on the case they failed
  # in 0 or 1 of 5 runs alone and in most under load (4 of 5 and 2 of 3 were asked). ownless's line is the product's since
  # e473f96b9 (M6: the sum stands on the merge's line).
  plant_supervisor nozombie 's/^            if (Long.parseLong(fields\[1\]) != SELF.pid()) return;$/            if (Long.parseLong(fields[1]) != SELF.pid() || fields[0].equals("Z")) return;/' \
    && { expect_row nozombie; told nozombie 5; }
  plant_supervisor ownless 's/^                DAEMON_TICKS.merge(identity, Long.parseLong(fields\[11\]) + Long.parseLong(fields\[12\])$/                DAEMON_TICKS.merge(identity, 0L + 0L/' \
    && { expect_row ownless; told ownless 3; }
fi
if ((fail)); then echo "review M6-flake2-f1: FAILED"; exit 1; fi
echo "review M6-flake2-f1: all ok"
