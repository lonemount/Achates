#!/usr/bin/bash
# A helper of run.sh (not a fixture). The two accounting rows of a tier's table (`gradle daemons`, `the gate's own shell`; M5-T10a) judge
# nothing: whatever the supervisor's daemon reading and the rows' CPU are, the verdict is the one of C against the share. Usage:
#   tools/rows.sh <repo root> <out dir>      exit 0 when every check passes
# How: scripts/gate.sh is sourced and run_tier runs in this shell as a supervised tier does (SPAN_ACTIVE), with the supervisor's part
# replaced: processes_end answers at once, usage_us answers a planted C, the probe log is absent (factor 1, probe CPU 0), the share is the
# budget (Q 1/1). The daemon reading is a planted CONTROL/daemon-cpu-us. The tier's step is `true`.
set -u
root="$1"; out="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
cd "$root" || exit 1
set --
. scripts/gate.sh
unset BG_CPU_CAP_MS BG_TREE BG_ALWAYS BG_NOWAIT BG_HITONLY BG_PROBE_AFTER STEP_TREE     # the queue's prefix assignments reach a set's environment (tools/polls.sh)
w="$(mktemp -d)"; trap 'rm -rf "$w"' EXIT
# M5-cpubudget-f1: run_tier's table is printed by scripts/GateSupervisor.java (render_records) from the records in CONTROL. It is
# compiled once here and named by TABLE_CLASSES, as the gate's self-test does, not launched from source at each tier.
TABLE_CLASSES="$w/table"
/usr/bin/env -i /opt/java/openjdk/bin/javac -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -J-XX:TieredStopAtLevel=1 --release 21 \
  --enable-preview -Xlint:-preview -d "$TABLE_CLASSES" "$root/scripts/GateSupervisor.java" > /dev/null 2>&1 || TABLE_CLASSES=""
ck="$w/ck"; mkdir -p "$ck"; printf '**Milestone:** M7 (planted)\n' > "$ck/STATUS.md"; ( cd "$ck" && git init -q . )
cd "$ck" || exit 1
GATE_PUBLISH=0; export ACHATES_CACHE="$w/cache"
fails=0
check() { if [[ "$2" == 0 ]]; then echo "   ok: $1"; else echo "   FAIL: $1"; fails=$((fails + 1)); fi; }

# 1. the rows' arithmetic, on the function alone: C 0.5 s, rows 0.125 s, daemons 0.075 s: the shell's row is 0.3 (unrounded readings)
CONTROL="$w/control"; mkdir -p "$CONTROL"
printf '75000\n' > "$CONTROL/daemon-cpu-us"; ROWS=(); ROW_CPU_US=125000; VERDICT=ok; FAILED=0; OVER=0
accounting_rows 500000 1
[[ "${#ROWS[@]}" == 2 && "${ROWS[0]}" =~ ^gradle\ daemons\ +accounting\ +-\ +-\ +0\.0$ && "${ROWS[1]}" =~ ^the\ gate\'s\ own\ shell\ +accounting\ +-\ +-\ +0\.3$ && "$VERDICT $FAILED $OVER" == "ok 0 0" ]]
check "the two rows: daemons 0.0, shell 0.3 = 0.5 - 0.125 - 0.075; verdict, FAILED and OVER untouched" "$?"
ROWS=(); accounting_rows 500000 0
[[ "${ROWS[0]}" =~ accounting\ +-\ +-\ +0\.0$ && "${ROWS[1]}" =~ accounting\ +-\ +-\ +-$ ]]; check "without C (available 0) the shell's row is -" "$?"
for planted in "" "abc" "-5" "1e3" "12 34" "99999999999999999999999"; do
  printf '%s\n' "$planted" > "$CONTROL/daemon-cpu-us"; ROWS=(); VERDICT=ok; FAILED=0; OVER=0
  accounting_rows 500000 1 2> "$w/stderr"; rc=$?
  { [[ "${ROWS[0]}" =~ accounting\ +-\ +-\ +-$ && "${ROWS[1]}" =~ accounting\ +-\ +-\ +-$ ]] || [[ "$planted" == 9* ]]; } \
    && [[ "$VERDICT $FAILED $OVER" == "ok 0 0" && ! -s "$w/stderr" ]]
  check "a daemon reading of '$planted' judges nothing and raises no error" "$?"
done
rm -f "$CONTROL/daemon-cpu-us"; ROWS=(); accounting_rows 500000 1
[[ "${ROWS[0]}" =~ accounting\ +-\ +-\ +-$ && "${ROWS[1]}" =~ accounting\ +-\ +-\ +-$ ]]; check "no reading: both rows are -" "$?"

# 2. whole tiers: the verdict follows C alone
processes_end() { :; }
usage_us() { printf '%s\n' "$FAKE_END"; }
probe_reading() { return 0; }
PROBE_LOG="$w/no-probe-log"; CPU_START=0; Q_NUM=1; Q_DEN=1; SPAN_ACTIVE=1
tier() { step "a step" true; }
run() {   # run <name> <budget s> <C us> <daemon reading or ->: prints the total line; the table goes to <out>
  local name="$1" budget="$2"
  FAKE_END="$3"; rm -f "$CONTROL/daemon-cpu-us"; [[ "$4" == - ]] || printf '%s\n' "$4" > "$CONTROL/daemon-cpu-us"
  rm -f "$CONTROL/records"     # each tier's records start empty, as each tier's control directory does (M5-cpubudget-f1)
  T_START="$(now_us)"; CPU_AVAILABLE=1; TIER_LIMIT_US=$((budget * 1000000 * LIMIT_MULTIPLIER))
  run_tier "$name" "$budget" tier > "$out/rows-$name.txt" 2>&1
  cp "$out/rows-$name.txt" "$w/last"
  grep '^total ' "$w/last"
}
t="$(run within 2 1500000 -)"; [[ "$t" == 'total ok '*'C=1.5 '* ]]; check "C 1.5 s under a budget of 2: ok ($t)" "$?"
grep -qE "^gradle daemons +accounting +- +- +-$" "$w/last" && grep -qE "^the gate's own shell +accounting +- +- +-$" "$w/last"
check "its rows: daemons - (no reading), and so the shell - (the residual needs the reading)" "$?"
t="$(run within-daemon-none 2 1500000 0)"; [[ "$t" == 'total ok '*'C=1.5 '* ]]; check "a reading of 0: ok ($t)" "$?"
grep -qE "^gradle daemons +accounting +- +- +0\.0$" "$w/last" && grep -qE "^the gate's own shell +accounting +- +- +1\.[45]$" "$w/last"
check "its rows: daemons 0.0, the shell 1.4 or 1.5 (C less the step's few ms)" "$?"
t="$(run within-daemon 2 1500000 1000000000000)"; [[ "$t" == 'total ok '*'C=1.5 '* ]]; check "the same C with a daemon reading of 10^6 s: still ok ($t)" "$?"
grep -qE "^gradle daemons +accounting +- +- +1000000\.0$" "$w/last"; check "and the daemons row shows the reading" "$?"
t="$(run within-daemon-small 2 1500000 200000)"; [[ "$t" == 'total ok '*'C=1.5 '* ]]; check "a reading of 0.2 s: ok ($t)" "$?"
grep -qE "^gradle daemons +accounting +- +- +0\.2$" "$w/last" && grep -qE "^the gate's own shell +accounting +- +- +1\.[23]$" "$w/last"
check "its rows: daemons 0.2, the shell 1.2 or 1.3" "$?"
t="$(run over 2 2500000 -)"; [[ "$t" == 'total FAILED, over budget '*'C=2.5 '* ]]; check "C 2.5 s over the budget of 2: over budget ($t)" "$?"
t="$(run over-daemon-zero 2 2500000 0)"; [[ "$t" == 'total FAILED, over budget '*'C=2.5 '* ]]; check "the same with a daemon reading of 0: still over ($t)" "$?"
t="$(run over-daemon-all 2 2500000 2500000)"; [[ "$t" == 'total FAILED, over budget '*'C=2.5 '* ]]; check "and with a reading equal to C (the shell's row 0.0 or less): still over ($t)" "$?"
t="$(run no-budget 0 2500000 2500000)"; [[ "$t" == 'total ok '*'C=2.5 '* ]]; check "no budget: ok, rows present ($t)" "$?"
grep -qE "^gradle daemons +accounting" "$w/last"; check "rows present in the table without a budget" "$?"

# 3. the text: the judgement reads neither the rows' sum nor the daemon file
! declare -f budget_verdict step_window_us cap_judged_ms | grep -qE 'ROW_CPU_US|daemon-cpu-us|accounting'
check "budget_verdict, step_window_us and cap_judged_ms name neither ROW_CPU_US nor the daemon reading" "$?"
[[ "$(declare -f run_tier | grep -nE 'budget_verdict|accounting_rows' | sed 's/:.*//' | tr '\n' ' ')" =~ ^([0-9]+)\ ([0-9]+)\ $ ]] && (( BASH_REMATCH[1] < BASH_REMATCH[2] ))
check "run_tier calls budget_verdict before accounting_rows" "$?"
[[ "$fails" == 0 ]]
