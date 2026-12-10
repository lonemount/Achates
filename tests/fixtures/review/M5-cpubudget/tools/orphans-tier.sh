#!/usr/bin/bash
# A helper of tools/orphans.sh (not a fixture): the tier the real supervisor runs (`orphans-tier.sh --supervised <control> gate`).
# gate.sh's own prelude (span, processes check, probe), then run_tier gate with a step that leaves M5CB_ORPHANS short-lived orphans
# (tools/orphans.py) and then the end of tier_gate, `review_begin timed; review_end timed`, on the sets named in M5CB_SETS, whatever
# their kind (or, for M5CB_SETS `sleep:<seconds>`, one step that sleeps: a stand-in stage, M5-cpubudget-f3). The memo store is M5CB_CACHE (empty), so every set runs. A census of /proc goes to M5CB_OUT: before, after the orphans,
# after the sets (each: the processes, the zombies, the zombies whose parent is the supervisor, the supervisor's CPU in ticks).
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
control="$2"; tier="$3"; m5cb_sets="$M5CB_SETS"
set --
cd "$M5CB_ROOT" || exit 1
. scripts/gate.sh
span_start "$control" "$tier"
trap tier_term TERM
INIT_FAILURE=""
processes_check || { INIT_FAILURE=processes; printf '%s\0' 5 ROW processes FAILED - - >> "$CONTROL/records"; }
GATE_COSTS_FILE=scripts/gate-costs.tsv
probe_check && probe_reading "$PROBE_LOG" boundary || { INIT_FAILURE=probe; printf '%s\0' 5 ROW probe FAILED - - >> "$CONTROL/records"; }
export ACHATES_CACHE="$M5CB_CACHE"
review_runs() { local s; for s in $m5cb_sets; do echo "tests/fixtures/review/$s/run.sh"; done; }
review_kind() { echo timed; }
census() {
  local f s t=0 z=0 zs=0 c
  for f in /proc/[0-9]*/stat; do
    { read -r s < "$f"; } 2> /dev/null || continue
    t=$((t + 1)); s="${s##*) }"
    [[ "$s" == Z* ]] || continue
    z=$((z + 1)); s="${s#Z }"; [[ "${s%% *}" == "$PPID" ]] && zs=$((zs + 1))
  done
  read -r s < "/proc/$PPID/stat"; s="${s##*) }"; read -r -a f <<< "$s"; c=$(( f[11] + f[12] ))
  printf '%-9s processes %5d  zombies %5d  of the supervisor %5d  supervisor CPU ticks %6d\n' "$1" "$t" "$z" "$zs" "$c" >> "$M5CB_OUT"
}
orphaned_timed() {
  census before
  /usr/bin/python3 -I -S "$M5CB_ROOT/tests/fixtures/review/M5-cpubudget/tools/orphans.py" "$M5CB_ORPHANS"
  census orphaned
  if [[ "$m5cb_sets" == sleep:* ]]; then
    step "stand-in stage" /usr/bin/sleep "${m5cb_sets#sleep:}"
  else
    memo_prepare
    BG_MAX="$(gate_jobs)"
    review_begin timed
    review_end timed
  fi
  census after
}
GATE_PUBLISH=0; short_jvm; run_tier gate 600 orphaned_timed
