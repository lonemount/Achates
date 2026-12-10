#!/usr/bin/bash
# A helper of tools/limit.sh (not a fixture): the bash of a supervised tier on the planted repository's scripts/gate.sh (a copy of the
# root's scripts/). The supervisor under test starts it as it starts scripts/gate.sh (`tier5.sh --supervised <control> <tier>`, after
# sourcing <control>/environment: T5_REPO the planted repository, T5_OUT the directory limit.sh reads back, T5_MODE limit|noverdict,
# PATH and HOME). Like gate.sh it reads T_0 and the container's CPU first. Then it sources the planted scripts/gate.sh as a library and
# runs gate.sh's supervised prelude, the probe's reading a constant (as review/M5-cpubudget's tools/limit.sh does), and the branch's
# run_tier on a stand-in of tier_gate's review part, in the gate's own words: its first pool step, then `review_begin plain` and
# `q_run`, which queue and start the planted sets as tier_gate does (the `cli loaded` set through scripts/review-loaded-run.sh, its
# world whole then cut; the `cli` set with the review cap). bg_wait waits for each set to end without reporting it: no row, its
# .result written, as in a gate whose bash is on a later step when the sets end (tier_gate reports them at review_end). Then the end:
#   limit      bash sleeps; the supervisor's limit comes
#   noverdict  bash reads an unset variable under set -u and exits with no verdict
#   normal     (the control of the two) bash reports the sets at review_end, as tier_gate does, and run_tier ends the tier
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
control="$2"; t5_out="$T5_OUT"; t5_mode="$T5_MODE"
printf '%s\n' "$SPAN_CLOCK" > "$t5_out/t0"
set --
. "$T5_REPO/scripts/gate.sh"
unset BG_CPU_CAP_MS BG_TREE BG_ALWAYS BG_NOWAIT BG_HITONLY BG_PROBE_AFTER STEP_TREE GATE_FRESH
unset JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
probe_cpu_ms() { printf '%s\n' 2287; }
probe_check() { return 0; }
export ACHATES_CACHE="$t5_out/cache" ACHATES_NO_REBUILD=1
GATE_PUBLISH=0

span_start "$control" gate
trap tier_term TERM
INIT_FAILURE=""
GATE_COSTS_FILE=scripts/gate-costs.tsv
probe_check && probe_reading "$PROBE_LOG" boundary || { INIT_FAILURE=probe; printf '%s\0' 5 ROW probe FAILED - - >> "$CONTROL/records"; }

t5() {
  short_jvm
  bg_begin "lake build AchatesExec AchatesProof conformance" /usr/bin/true     # the gate's first pool step (the pool's directory)
  bg_end "lake build AchatesExec AchatesProof conformance"
  BG_MAX=2
  review_begin plain
  q_run
  bg_wait "review fixtures: LOADED"; bg_wait "review fixtures: PLAIN"
  printf '%s %s\n' "$t5_mode" "$EPOCHREALTIME" > "$t5_out/reached"
  case "$t5_mode" in
    normal) review_end plain ;;
    limit) /usr/bin/sleep 120 ;;
    noverdict) : "$t5_unset_variable" ;;
  esac
}
run_tier gate 600 t5
