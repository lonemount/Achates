#!/usr/bin/bash
# A helper of run.sh (not a fixture): a tier's bash that runs the branch's own scripts/gate.sh code, for checks 6 and 7 (the reviewer
# step of M5-cpubudget-f1). The supervisor under test starts it as it starts scripts/gate.sh (`limit.sh --supervised <control> <tier>`,
# after sourcing the environment file run.sh wrote into <control>). Like gate.sh, it reads T_0 and the container's CPU first. Then it
# sources the branch's scripts/gate.sh as a library (every function and global of the tier; no Gradle seed copy, since
# ACHATES_IN_CONTAINER is not set) and runs gate.sh's supervised prelude in gate.sh's words, but for two stand-ins: the probe's
# reading (probe_cpu_ms prints M5CB_PROBE_MS; probe_check passes, but for the cap modes, where it is gate.sh's own) and no
# processes_check (checks 1 to 5 hold the supervisor's
# handshake). Then the branch's run_tier, as `gate` with the gate's budget, on a stand-in of tier_gate: the gate's step names in
# tier_gate's order, through the gate's own step, memo_step, bg_begin, bg_end, q_add, q_run and skip, each command a stand-in.
# From the environment file:
#   M5CB_ROOT  a scratch root: run.sh's copy of the files gate.sh reads, whose committed quiet CPU of the probe it plants (1906 ms
#              for check 6 and 7 (a), 847 for 7 (b), 2^63 for check 10), so that no reading here depends on the host's calibration
#              that the repository commits (C1-host-probe); for a power check, a copy of other scripts/
#   M5CB_OUT   the directory run.sh reads back: t0 (SPAN_CLOCK), reached (the state was entered), the memo store, the burner's mark
#   M5CB_MODE  where the tier's bash is when the supervisor's limit comes (tier --supervisor-test, limit 2 s), after it has decided the
#              finished, memoized and skipped rows, started `gradle build` (still burning) and queued two steps:
#     foreground   a foreground step runs (make check-promise: sleep): bash waits for the step's subshell
#     subshell     bash waits for a subshell of its own
#     pipeline     bash waits for a pipeline
#     wait         bash is in the wait builtin, for a background job
#     return       bash runs a function's RETURN trap
#     substitution bash waits for a command substitution of the main shell, as at `closure_key="$(jdk_closure_tree)"` (M5-T4's kind)
#     poll         bash polls in q_run (read -t on the pool's FIFO): the queue has started its two steps, and a third waits for gradle build
#     stopped      bash is stopped in processes_end (run_tier's end) while the supervisor ends a helper that ignores TERM (M5CB_LATE)
#     unbound      bash reads an unset variable under set -u, and exits with no verdict before the limit
#     caplimit     (check 10, round 2's F3) a review set with a cap has ended and bash has not collected it (bg_wait, not bg_end;
#                  its .result is written, no row), the sampler's reading overlapping it; then the limit comes, bash in a sleep.
#                  run.sh runs it in a scratch root whose committed quiet CPU is planted, and gate.sh's own probe_check judges it
#     capunbound   the same, then bash reads an unset variable and exits with no verdict before the limit
#     normal       (check 7, tier deep: no limit) the tier ends as run_tier ends it, with a clock, CPU and probe readings that are
#                  constants, so that its whole output is a function of the code: run.sh compares it with main's, pinned
# What the table must show is in run.sh, check 6.
SPAN_CLOCK="$EPOCHREALTIME"; SPAN_CPU=""; SPAN_CGROUP=""
while IFS=: read -r _span_id _span_controllers _span_path; do
  if [[ "$_span_id" == 0 && -z "$_span_controllers" && "$_span_path" == /* && "$_span_path" != *..* ]]; then
    SPAN_CGROUP="/sys/fs/cgroup${_span_path%/}"; break
  fi
done < /proc/self/cgroup
if [[ -r "$SPAN_CGROUP/cpu.stat" ]]; then
  while read -r _span_key _span_value _span_rest; do
    if [[ "$_span_key" == usage_usec && "$_span_value" =~ ^[0-9]+$ ]]; then SPAN_CPU="$_span_value"; break; fi
  done < "$SPAN_CGROUP/cpu.stat"
fi
control="$2"; m5cb_out="$M5CB_OUT"; m5cb_mode="$M5CB_MODE"
printf '%s\n' "$SPAN_CLOCK" > "$m5cb_out/t0"
set --
. "$M5CB_ROOT/scripts/gate.sh"
unset BG_CPU_CAP_MS BG_TREE BG_ALWAYS BG_NOWAIT BG_HITONLY BG_PROBE_AFTER STEP_TREE
probe_cpu_ms() { printf '%s\n' "$M5CB_PROBE_MS"; }
[[ "$m5cb_mode" == cap* ]] || probe_check() { return 0; }
export ACHATES_CACHE="$m5cb_out/cache"
GATE_PUBLISH=0

if [[ "$m5cb_mode" == normal ]]; then
  # Constants: the tier began 700 s before a clock that stands still, the container used 30 s of CPU, each step 1.234 s, the
  # probe 2.287 s (factor 1.19 over the quiet 1.906 that run.sh plants for check 7 (a), 2.70 over the 0.847 of 7 (b)), and the
  # container's throttling does not change.
  SPAN_CLOCK=1799999300.000000; SPAN_CPU=1000000
  now_us() { printf '%s\n' 1800000000000000; }
  usage_us() { printf '%s\n' 31000000; }
  cpu_record() { printf '%s\n' 1234 > "$1"; }
  PROBE_PERIOD_S=3600     # the sampler takes one reading, whatever the host's load
  printf 'usage_usec 31000000\nnr_throttled 5\nthrottled_usec 7000\n' > "$m5cb_out/cpu.stat"; GATE_CPU_STAT="$m5cb_out/cpu.stat"
fi

# gate.sh's supervised prelude (span_start; the processes check left out; the boundary probe, with the stand-in reading).
span_start "$control" gate
if [[ "$m5cb_mode" == normal ]]; then
  CG_DIR=/nonexistent/m5cb; CPU_AVAILABLE=1; Q_NUM=4; Q_DEN=1
  Q_SOURCES='cpuset=/nonexistent/m5cb/cpuset.cpus.effective (planted); /nonexistent/m5cb/cpu.max=max 100000'
fi
trap tier_term TERM
INIT_FAILURE=""
GATE_COSTS_FILE=scripts/gate-costs.tsv
probe_check && probe_reading "$PROBE_LOG" boundary || { INIT_FAILURE=probe; printf '%s\0' 5 ROW probe FAILED - - >> "$CONTROL/records"; }

# The memo store holds two passes: a pool step (licenses) and a foreground memo step (mutation runner self-test).
memo_record "$(memo_path "$(memo_key standin "licenses of the public fixtures (achates licenses check)" /usr/bin/true)")" licenses
memo_record "$(memo_path "$(memo_key standin "mutation runner self-test" /usr/bin/true)")" mutation

# gradle build burns 0.25 CPU s, marks it, and sleeps: a started step with CPU of its own when the limit comes.
burn=(/usr/bin/python3 -I -S -c 'import sys, time
t = time.process_time()
while time.process_time() - t < 0.25: pass
open(sys.argv[1], "w").write("burnt\n")
time.sleep(60)' "$m5cb_out/burnt")
reached() { printf '%s %s\n' "$m5cb_mode" "$EPOCHREALTIME" > "$m5cb_out/reached"; }
m5cb_return() { trap 'reached; /usr/bin/sleep 30' RETURN; }

standin_gate() {
  MEMO_TREE=standin; MEMO_FILES=standin; MEMO_VERSIONS=standin     # memo_prepare: no hash of the checkout
  bg_begin "lake build AchatesExec AchatesProof conformance" /usr/bin/true
  step "install the achates command" /usr/bin/true
  if [[ "$m5cb_mode" == normal ]]; then BG_TREE=standin-gradle bg_begin "gradle build" /usr/bin/true
  else BG_TREE=standin-gradle bg_begin "gradle build" "${burn[@]}"; fi
  step "achates fixtures lint" /usr/bin/true
  step "achates fixtures build" /usr/bin/true
  step "achates fixtures list" /usr/bin/true
  bg_begin "coverage rule (achates coverage)" /usr/bin/true
  bg_begin "licenses of the public fixtures (achates licenses check)" /usr/bin/true
  step "no forbidden keyword in AchatesExec" /usr/bin/true
  memo_step "mutation runner self-test" /usr/bin/true
  if [[ "$m5cb_mode" == foreground ]]; then
    bg_wait "coverage rule (achates coverage)"; until [[ -f "$m5cb_out/burnt" ]]; do bg_pause; done
    reached; step "make check-promise" /usr/bin/sleep 30
  else step "make check-promise" /usr/bin/true; fi
  bg_end "lake build AchatesExec AchatesProof conformance"
  skip "mutation analysis" M5
  BG_MAX=3
  if [[ "$m5cb_mode" == normal ]]; then
    # A set with a cap: the sampler's first reading is in the log before the set is reported, so its factor is known.
    BG_CPU_CAP_MS=60000 q_add "review fixtures: M5-T2a" - /usr/bin/true
    q_add "build of generated code" - /usr/bin/true
    q_add "golden IR and Lean of the fixtures" - /usr/bin/true
    q_run
    until [[ -s "$BG_DIR/probe.log" ]]; do bg_pause; done
    bg_end "gradle build"; bg_end "golden IR and Lean of the fixtures"; bg_end "review fixtures: M5-T2a"; bg_end "build of generated code"
    bg_end "coverage rule (achates coverage)"; bg_end "licenses of the public fixtures (achates licenses check)"
    return 0
  fi
  # Each queued step's command leaves a mark when it runs: in poll mode run.sh reads whether q_run had started it.
  q_add "build of generated code" - /usr/bin/touch "$m5cb_out/ran-build"
  q_add "golden IR and Lean of the fixtures" - /usr/bin/touch "$m5cb_out/ran-golden"
  bg_wait "coverage rule (achates coverage)"
  until [[ -f "$m5cb_out/burnt" ]]; do bg_pause; done
  case "$m5cb_mode" in
    subshell) reached; ( /usr/bin/sleep 30 ) ;;
    pipeline) reached; /usr/bin/sleep 30 | /usr/bin/cat ;;
    wait) reached; /usr/bin/sleep 30 & wait "$!" ;;
    return) m5cb_return ;;
    substitution) reached; closure_key="$(/usr/bin/sleep 30)" ;;
    poll)
      q_add "diff --profile quick, fixtures + generated" "gradle build" /usr/bin/true
      reached; q_run ;;
    stopped)
      # A helper that ignores TERM keeps the supervisor's cleanup going for K (5 s) after processes_end asks for it; asked at
      # T_0 + M5CB_LATE s or later, the limit comes while this bash is stopped.
      /usr/bin/setsid /usr/bin/bash --noprofile --norc -c 'trap "" TERM; : > "$1"; exec /usr/bin/sleep 60' helper "$m5cb_out/ignoring" > /dev/null 2>&1 &
      until [[ -f "$m5cb_out/ignoring" ]] && (( $(now_us) - T_START >= M5CB_LATE * 1000000 )); do bg_pause; done
      reached; return 0 ;;     # run_tier: bg_cleanup ends gradle build, then processes_end stops this bash
    unbound) reached; : "$m5cb_unset_variable" ;;
    caplimit|capunbound)
      # The set waits for the first reading of the sampler that its start starts (the pool's probe.log, not the boundary reading
      # already in the control directory), so the reading overlaps its run; it ends, and bash waits for it as bg_wait does (no
      # row): the state of a pool set that ended while bash ran something else.
      BG_CPU_CAP_MS="$REVIEW_CPU_CAP_MS" bg_begin "review fixtures: M5-T2a" /usr/bin/bash -c 'until [ -s "$0" ]; do /usr/bin/sleep 0.05; done' "$BG_DIR/probe.log"
      bg_wait "review fixtures: M5-T2a"
      reached
      [[ "$m5cb_mode" == caplimit ]] || : "$m5cb_unset_variable" ;;
  esac
  /usr/bin/sleep 30
}
run_tier gate 600 standin_gate
