#!/usr/bin/bash
# A helper of run.sh (not a fixture): a tier's bash on the branch's own scripts/gate.sh code, for checks 5 to 7, 9 and 10. The supervisor
# under test starts it as it starts scripts/gate.sh (`cancel-tier.sh --supervised <control> <tier>`, after sourcing the environment
# file that run.sh wrote into <control>). It reads T_0 first, sources the root's scripts/gate.sh as a library, runs span_start as
# the gate (tier `gate`, so the steps have the gate's budget and window), and runs the branch's run_tier on a stand-in tier: one
# pool step that waits on a file without using CPU, started with the branch's bg_begin. Once the supervisor has written that
# step's low-CPU dump (its slot's `.diagnostic` exists), the tier ends the step in one of these ways (M6F6_MODE):
#   collected  the file appears, the step ends by itself, and bg_end collects it (the ordinary route; a guard)
#   cancelled  a second pool step fails, and bg_end cancels the waiting step, as the gate cancels the sets beside a failed one
#   cleanup    a foreground step fails, the tier function returns, and run_tier's bg_cleanup ends the waiting step
#   reopened   (round 2) the dump is in the step's log too; the file appears, the step writes one line with `> /dev/stderr` (a shell
#              idiom that opens the log again by its path, with O_TRUNC) and ends by itself, and bg_end collects it (the ordinary route)
#   overwritten (round 3) the step opened its log again by path before the dump (`exec 3> /dev/stderr`: a description of its own at
#              offset 0, without O_APPEND, while the log was still empty); the dump is in the log; the file appears, the step writes
#              one line on descriptor 3, which lands at offset 0, over the dump's first bytes (its begin marker) and not after it, and
#              ends by itself; bg_end collects it (the ordinary route). The log keeps the rest of the dump, but not line for line.
# The probe is not read (CPU accounting is off: no cgroup is named, so the budget is wall time), and nothing is memoized across
# runs: the memo store is run.sh's scratch. From the environment file: M6F6_ROOT (the root whose gate.sh runs), M6F6_OUT (a
# scratch directory run.sh reads back: `dumped` when the dump existed) and M6F6_MODE.
SPAN_CLOCK="$EPOCHREALTIME"; SPAN_CPU=""; SPAN_CGROUP=""
control="$2"; m6f6_out="$M6F6_OUT"; m6f6_mode="$M6F6_MODE"
set --
. "$M6F6_ROOT/scripts/gate.sh"
unset BG_CPU_CAP_MS BG_TREE BG_ALWAYS BG_NOWAIT BG_HITONLY BG_PROBE_AFTER STEP_TREE
export ACHATES_CACHE="$m6f6_out/cache"
GATE_PUBLISH=0
span_start "$control" gate
trap tier_term TERM
INIT_FAILURE=""
GATE_COSTS_FILE=scripts/gate-costs.tsv

stalled="review fixtures: M6F6 waiting stand-in"
failing="review fixtures: M6F6 failing stand-in"
standin_tier() {
  MEMO_TREE=standin; MEMO_FILES=standin; MEMO_VERSIONS=standin     # memo_prepare: no hash of the checkout
  local before='' after=''
  [[ "$m6f6_mode" != reopened ]] || after='; echo "M6F6-REOPENED-LINE" > /dev/stderr'
  [[ "$m6f6_mode" != overwritten ]] || { before='exec 3> /dev/stderr; '; after='; echo "M6F6-OVERWRITE-LINE" >&3'; }
  BG_TREE=standin-waiting bg_begin "$stalled" /usr/bin/bash -c "$before"'until [[ -e "$1" ]]; do /usr/bin/sleep 0.1; done'"$after" waiting "$m6f6_out/release"
  bg_slot_get "$stalled"; local slot="$BG_SLOT"
  until [[ -f "$slot.diagnostic" ]]; do bg_pause; done
  : > "$m6f6_out/dumped"
  case "$m6f6_mode" in
    collected) : > "$m6f6_out/release"; bg_end "$stalled" ;;
    reopened|overwritten)
      # the supervisor writes the slot's .diagnostic first and then appends the same dump to the step's log: release only when both hold it
      until grep -qxF '===== END ACHATES STEP STALL DIAGNOSTIC =====' "$slot.out" 2> /dev/null; do bg_pause; done
      : > "$m6f6_out/in-log"
      : > "$m6f6_out/release"; bg_end "$stalled" ;;
    cancelled)
      BG_TREE=standin-failing bg_begin "$failing" /usr/bin/false
      bg_end "$failing"; bg_end "$stalled" ;;
    cleanup) step "achates fixtures lint" /usr/bin/false ;;
  esac
}
run_tier gate 600 standin_tier
