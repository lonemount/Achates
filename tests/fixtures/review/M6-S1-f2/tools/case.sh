#!/usr/bin/env bash
# case.sh <root> <case> [held|traced]: run one case of the gate's self-test, as <root>'s scripts have it, from <root> (a checkout or
# a planted copy of its scripts/), and print the case's own check lines. The case's text (its stand-ins, its runs and its
# checks) is read from <root>/scripts/gate.sh, gate-budget-test.sh or gate-table-test.sh by its first and last lines; nothing of it is changed but
# the mode list of a parameterized case (as a test filter selects one test). Exit 0 when the case ran to its end, 2 when its
# text is not found.
#   bg-two         st_bg_two:      "background steps run at the same time" (the pair's handshake)
#   bg-pool        st_bg_pool:     "a pool runs at most BG_MAX steps at a time, and as many" (the pairs' handshakes)
#   bg-cancel      st_bg_cancel:   "a step still running when an earlier one failed is killed and named"
#   over           st_over:        its four checks ("... killed when the budget ran out")
#   budget-reading budget_self_test's supervised tier, mode reading: "supervisor bounds reading and emits a total line"
#   orphan         orphan_budget_self_test, mode reading: its three checks ("... daemon row"); with "held", tools/hold.py
#                  stops the supervisor JVM from the tier's start until the adopted daemon worker has ended; "traced" is the
#                  form tools/order.py runs as its child (scratch from CASE_SCRATCH; order.py holds what hold.py holds, and
#                  each orphan sentinel's launcher at its fork)
#   burn           the probe's CPU-cap block (from "the probe is a fake" to the four st_burn tiers without BG_PROBE_AFTER):
#                  its checks, from "a set of 90 CPU s is over the cap" to "a probe that fails fails the tier"; "traced" is the
#                  form tools/sampler.py runs as its traced child (nothing differs here: the hold is the tracer's)
#   cap            (round 3) the CPU cap's first case, st_cap_over: "a step over its CPU cap fails with OVER CAP and the row shows
#                  its CPU", with the fake probe of the same block ("the probe is a fake", to its probe_cpu_ms) and the
#                  FAKE_PROBE_MS that the root's text last sets before st_cap_over; it prints the case's row
#                  ("case.sh: row: cap over ..."); "traced" as for burn
#   capmemo        (round 4) the same case and its next one, from st_cap_over to "a step that passed over its CPU cap is not
#                  memoized": its two checks, the rows of its two runs ("case.sh: row: ...") and the memo key of each run's
#                  step ("case.sh: key: <run> <key>", read from the slot's entry); FAKE_PROBE_MS as for cap
#   table-legacy  table_self_test (scripts/gate-table-test.sh) with its mode list cut to legacy, and without the loaded
#                  cases it calls last: "M5-T4 legacy TERM renderer loses its table during nested row substitution" and the
#                  two renderer checks that follow the loop
set -uo pipefail
root="$1" which="$2" held="${3:-}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$root" || exit 2
# M12-S3a: the gate writes a step's settings before its bg_begin (review_begin: BG_PROBE_AFTER=1 BG_CPU_CAP_MS=... BG_TREE=... for a
# timed set), and bash exports such assignments to what the function starts, so a set's environment holds them. The root's
# functions read the same names with a default (bg_begin: no sampler for a step when BG_PROBE_AFTER is 1), so a case's stand-in
# tiers would take the settings of the step that runs this set: as a timed set (TIMED_REVIEW_SETS since e981ce528) st_burn and
# st_cap_over got no sampler and ended at their 20 s deadline. A case runs as the root has it, as its self-test runs it (a step with
# none of these set): the names gate.sh reads with a default (grep -o '\${\(BG\|Q\|STEP\)_[A-Z_]*:-' scripts/gate.sh) are cleared
# (BG_DIR, the ninth, needs none: gate.sh sets it empty when it is read).
unset BG_ALWAYS BG_CPU_CAP_MS BG_HITONLY BG_NOWAIT BG_PROBE_AFTER BG_TREE Q_FINISH_STARTED STEP_TREE
set -- --library
. scripts/gate.sh
check() { if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; fi; }
# block <file> <first line, an ERE> <last line, a fixed string>: the first such block of the file
block() { awk -v s="$2" -v e="$3" 'on == 0 && $0 ~ s { on = 1 } on == 1 { print; if (index($0, e)) exit }' "$1"; }
need() { [[ -n "$1" ]] || { echo "case.sh: the text of case $which is not in $root/scripts"; exit 2; }; }
bg_setup="$(block scripts/gate.sh '^  local bgm bgc bgp$' 'git add f.txt )')"
case "$which" in
  bg-two|bg-pool|bg-cancel)
    need "$bg_setup"
    case "$which" in
      bg-two) body="$(block scripts/gate.sh '^  st_bg_two\(\) \{' 'check "background steps run at the same time"')";;
      bg-pool) body="$(block scripts/gate.sh '^  st_bg_pool\(\) \{' 'check "a pool runs at most BG_MAX steps at a time, and as many"')";;
      bg-cancel) body="$(block scripts/gate.sh '^  st_bg_cancel\(\) \{' 'check "a step still running when an earlier one failed is killed and named"')";;
    esac
    need "$body"
    run() { local out rc start bgm bgc bgp; eval "$bg_setup"; eval "$body"; }
    run;;
  burn)
    need "$bg_setup"
    body="$(block scripts/gate.sh '^  # from here the probe is a fake: ' 'check "a probe that fails fails the tier, a set under its cap or not"')"
    need "$body"
    grep -q '^  st_burn() { ' <<< "$body" || need ""
    run() { local out rc start bgm bgc bgp; eval "$bg_setup"; eval "$body"; rm -rf "$bgm" "$bgc" "$bgp"; }
    run;;
  cap)
    need "$bg_setup"
    fake="$(block scripts/gate.sh '^  # from here the probe is a fake: ' '  probe_cpu_ms() { ')"
    need "$fake"
    body="$(block scripts/gate.sh '^  st_cap_over\(\) \{ ' 'check "a step over its CPU cap fails with OVER CAP and the row shows its CPU"')"
    need "$body"
    # the value the self-test holds when it reaches st_cap_over: its last FAKE_PROBE_MS=<v> before that line
    fpm="$(awk '/^  st_cap_over\(\) \{ / { print v; exit } { s = $0; while (match(s, /FAKE_PROBE_MS=[0-9a-z]+/)) { v = substr(s, RSTART + 14, RLENGTH - 14); s = substr(s, RSTART + RLENGTH) } }' scripts/gate.sh)"
    need "$fpm"
    run() { local out rc start bgm bgc bgp FAKE_PROBE_MS="$fpm"; eval "$bg_setup"; eval "$fake"; eval "$body"; grep '^cap over ' <<< "$out" | sed 's/^/case.sh: row: /'; rm -rf "$bgm" "$bgc" "$bgp"; }
    run;;
  capmemo)
    need "$bg_setup"
    fake="$(block scripts/gate.sh '^  # from here the probe is a fake: ' '  probe_cpu_ms() { ')"
    need "$fake"
    body="$(block scripts/gate.sh '^  st_cap_over\(\) \{ ' 'check "a step that passed over its CPU cap is not memoized"')"
    need "$body"
    grep -qF 'check "a step that passed over its CPU cap is not memoized"' <<< "$body" || need ""
    fpm="$(awk '/^  st_cap_over\(\) \{ / { print v; exit } { s = $0; while (match(s, /FAKE_PROBE_MS=[0-9a-z]+/)) { v = substr(s, RSTART + 14, RLENGTH - 14); s = substr(s, RSTART + RLENGTH) } }' scripts/gate.sh)"
    need "$fpm"
    # each run's memo entry (bg_begin writes it to the slot) is kept from the tier's pool before run_tier removes it
    keys="$(mktemp)"
    eval "capmemo_$(declare -f bg_end)"
    bg_end() { if [[ -n "$BG_DIR" ]]; then bg_slot_get "$1"; [[ ! -f "$BG_SLOT.entry" ]] || printf '%s\n' "$(basename "$(<"$BG_SLOT.entry")")" >> "$keys"; fi; capmemo_bg_end "$@"; }
    run() { local out rc start bgm bgc bgp FAKE_PROBE_MS="$fpm"; eval "$bg_setup"; eval "$fake"; eval "$body"; grep '^cap over ' <<< "$out" | sed 's/^/case.sh: row: /'; rm -rf "$bgm" "$bgc" "$bgp"; }
    run
    n=0; while read -r k; do n=$((n + 1)); echo "case.sh: key: $n $k"; done < "$keys"; rm -f "$keys";;
  table-legacy)
    . scripts/gate-table-test.sh
    TABLE_CLASSES="$(mktemp -d)"
    /usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java 2>/dev/null || exit 2
    body="$(declare -f table_self_test)"
    grep -q 'for mode in legacy substitution pipeline wait return unbound subshell completed;$' <<< "$body" || need ""
    grep -q '^    loaded_table_self_test$' <<< "$body" || need ""
    eval "$(sed -e 's/for mode in legacy substitution pipeline wait return unbound subshell completed;$/for mode in legacy;/' \
                -e 's/^    loaded_table_self_test$/    :/' <<< "$body")"
    bad=0
    table_self_test
    rm -rf "$TABLE_CLASSES";;
  over)
    body="$(block scripts/gate.sh '^  out="\$\( run_tier st-over 2 st_over 2>&1 \)"; rc=\$\?$' 'check "the running step was killed when the budget ran out"')"
    need "$body"
    run() { local out rc start; start="$(now_us)"; eval "$body"; }
    run;;
  budget-reading|orphan)
    . scripts/gate-budget-test.sh
    TABLE_CLASSES="$(mktemp -d)"
    /usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java 2>/dev/null || exit 2
    scratch="${CASE_SCRATCH:-$(mktemp -d)}"
    if [[ "$which" == budget-reading ]]; then
      body="$(block scripts/gate-budget-test.sh '^  cat > "\$scratch/tier.sh" <<.EOF.$' 'kill "$baseline"; wait "$baseline"')"
      need "$body"
      grep -q '^  for mode in detached exit unbound reading detached-limit[a-z -]*; do$' <<< "$body" || need ""   # M12-S3a: the list has more modes after these five
      body="$(sed 's/^  for mode in detached exit unbound reading detached-limit[a-z -]*; do$/  for mode in reading; do/' <<< "$body")"
      run() { local out rc initial baseline pid control; eval "$body"; }
      run
    else
      body="$(declare -f orphan_budget_self_test)"
      grep -q 'for mode in reading exit;' <<< "$body" || need ""
      eval "$(sed 's/for mode in reading exit;/for mode in reading;/' <<< "$body")"
      if [[ "$held" == held ]]; then python3 "$here/hold.py" "$scratch" & hold=$!; fi
      orphan_budget_self_test "$scratch" 2>&1 | grep -E '^self-test |^orphan |^daemon final-us='
      [[ "$held" != held ]] || wait "$hold"
    fi
    rm -rf "$TABLE_CLASSES" "$scratch";;
  *) echo "case.sh: no case $which"; exit 2;;
esac
echo "case.sh: $which ran to its end"
