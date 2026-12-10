#!/usr/bin/env bash
# Reviewer checks for M6-S1-f2 (docs/reviews/M6-S1-f2.md; plan/M6-tasks.md, M6-S1-f2; plan/M5-tasks.md, the eighteenth note,
# Ξ1 to Ξ3). Usage:  tests/fixtures/review/M6-S1-f2/run.sh [--deep] [<repo root>]   (default: the current directory)
# Exit 0 when all pass. The property: each case of the gate's self-test that needs a timer, a cancellation or an overlap gets an
# activity that cannot end on its own (Ξ2) or an order it forces (Ξ1); a required observation is made at an order the case
# forces, or is not required (Ξ1); and a case whose timer never fires, or whose overlap never comes, stalls and is red at its
# limit, never a pass (Ξ2, and the Ξ1 row's plant "a one-thread pool: red at its limit").
#   1. control: orphan_budget_self_test (scripts/gate-budget-test.sh, mode reading), as the root has it, keeps its daemon row.
#   2. F1: the same case at an order a busy host can give (tools/hold.py: the supervisor JVM does not run while the adopted daemon
#      worker lives, about 1 s on lane T; at most 10 s): no check of the case fails on the daemon. At round 1 the case required
#      that the supervisor see the daemon alive, an order that only its sleep .4 gave (Ξ1).
#   2b. F3 (before round 2): the same, with each launcher of the tier held at its first fork until what it started has ended
#      (tools/order.py, ptrace): no check of the case fails on the daemon. The repair of F1 releases the daemon once two orphan
#      sentinels' /proc entries are gone, but a sentinel whose launcher outlives it is reaped by the launcher, not by a supervisor
#      pass (on lane L2 in 0 to 15 % of unforced runs, by load; tools/race.py).
#   5. F5 (round 2): the probe's CPU-cap block (st_burn in scripts/gate.sh, its four tiers without BG_PROBE_AFTER), free (control)
#      and with each of the sampler's readings held at its exec until its sampler has ended, at most 2 s (tools/sampler.py,
#      ptrace): no check of the block fails. A set is judged by the sampler's readings that overlap its run, and only the set's
#      `sleep 0.4` puts the sampler's first reading inside it (Ξ1).
#   6. F6 (round 3): the CPU cap's first case (st_cap_over in scripts/gate.sh: "a step over its CPU cap fails with OVER CAP and
#      the row shows its CPU"), free (control) and with the sampler's reading held at its exec until its sampler has ended, at
#      most 10 s (tools/sampler.py ... cap 10): the case's check does not fail. Its row needs the factor 1.00 of a reading in
#      the sampler's log when bg_end reads it, and only the set's loop of 3,000,000 iterations (3.9 s on lane S2) gives that
#      order (Ξ1): F5's class in the case that F5's repair left as it was.
#   --deep (each case on its own copy of the root's scripts, each under `timeout 120`):
#   3. controls: bg-two, bg-pool, bg-cancel, over, budget-reading and table-legacy (tools/case.sh) pass on an unplanted copy,
#      one at a time (since round 3: side by side, bg-two's elapsed bound of 2.8 s, a Ξ3 limit, met the load of the other
#      controls' javac and JVMs).
#   4. F2: plants of the gate's machinery (tools/plant.py), never of a case: serial (bg-two), pool-one (bg-pool), no-cancel
#      (bg-cancel), no-timer (over), no-limit (budget-reading). Each planted case must end within 120 s with a red check line.
#      On main each does, in 4 to 32 s; a case that waits for nothing at all with no limit of its own never ends.
#      F4 (round 2): no-limit on table-legacy (gate-table-test.sh's legacy mode), the same rule. Its one check asks only that
#      the run failed and printed no legacy-render-complete, which the case limit's kill gives with no supervisor timer (Ξ2).
#   7. F7 (round 4): the CPU cap's first case and its next check, "a step that passed over its CPU cap is not memoized"
#      (tools/case.sh capmemo), on an unplanted copy (control: both checks ok), then with the plant memo-over (tools/plant.py:
#      bg_end records an over-cap pass in the memo as it records a pass): the second check must be red. Its second run can
#      find the first run's entry only when both runs' steps have one memo key, which bg_begin takes from the step's name and
#      arguments; F6's repair passed "$CONTROL/pool", a fresh mktemp -d in each run_tier, as an argument, so the keys differ
#      and the check passes whatever bg_end memoizes (no assertion relaxed, PLAN 11.6). Each run prints its key.
set -uo pipefail
deep=0 root=.
for arg in "$@"; do case "$arg" in --deep) deep=1;; *) root="$arg";; esac; done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "$root" && pwd -P)" || exit 2
tmp="$(mktemp -d)"; tmp="$(cd "$tmp" && pwd -P)"
trap 'rm -rf "$tmp"' EXIT
fail=0
judge() { if [[ "$2" == 0 ]]; then printf 'ok   %s\n' "$1"; else printf 'FAIL %s\n' "$1"; fail=1; return 1; fi; }
show() { sed 's/^/     | /' "$1"; }

# 1 and 2: the orphan case, free and held (one JVM at a time)
timeout -k 5 120 bash "$here/tools/case.sh" "$root" orphan > "$tmp/orphan-free.out" 2>&1; rc=$?
[[ "$rc" == 0 ]] && grep -q '^self-test ok: ' "$tmp/orphan-free.out" && ! grep -q '^self-test FAIL: .*daemon' "$tmp/orphan-free.out"
judge "1 control: orphan_budget_self_test (reading) ends and keeps the daemon row" "$?" || show "$tmp/orphan-free.out"
timeout -k 5 120 bash "$here/tools/case.sh" "$root" orphan held > "$tmp/orphan-held.out" 2>&1; rc=$?
grep -q '^hold: supervisor [0-9]* stopped at tier [0-9]*$' "$tmp/orphan-held.out" && grep -q '^hold: daemon worker [0-9]* ' "$tmp/orphan-held.out"
judge "2 the hold: the supervisor stopped before the daemon worker started, continued after it" "$?"
[[ "$rc" == 0 ]] && grep -q '^case.sh: orphan ran to its end$' "$tmp/orphan-held.out" && ! grep -q '^self-test FAIL: .*daemon' "$tmp/orphan-held.out"
judge "2 F1: with the supervisor not running while the daemon lives, no check of the case fails on the daemon (Ξ1)" "$?"
grep -E '^hold: |^self-test FAIL|^daemon final' "$tmp/orphan-held.out" | sed 's/^/     | /'
timeout -k 5 120 python3 "$here/tools/order.py" "$here/tools/case.sh" "$root" > "$tmp/orphan-order.out" 2>&1; rc=$?
grep -q '^order: supervisor [0-9]* stopped at tier [0-9]*$' "$tmp/orphan-order.out" \
  && grep -q '^order: launcher [0-9]* (.*) held at its first fork ' "$tmp/orphan-order.out" \
  && grep -q '^order: tracing ended: [0-9]* launchers held$' "$tmp/orphan-order.out"
judge "2b the order: the supervisor stopped before the daemon worker started; launchers held at their first fork" "$?"
[[ "$rc" == 0 ]] && grep -q '^case.sh: orphan ran to its end$' "$tmp/orphan-order.out" && ! grep -q '^self-test FAIL: .*daemon' "$tmp/orphan-order.out"
judge "2b F3: with each launcher also outliving what it starts, no check of the case fails on the daemon (Ξ1)" "$?"
grep -E '^order: |^self-test FAIL|^daemon final' "$tmp/orphan-order.out" | sed 's/^/     | /'

# 5: the CPU cap's probe reading, free and held (F5)
timeout -k 5 120 bash "$here/tools/case.sh" "$root" burn > "$tmp/burn-free.out" 2>&1; rc=$?
[[ "$rc" == 0 ]] && grep -q '^case.sh: burn ran to its end$' "$tmp/burn-free.out" && grep -q '^self-test ok: a probe that fails fails the tier' "$tmp/burn-free.out" \
  && ! grep -q '^self-test FAIL: ' "$tmp/burn-free.out"
judge "5 control: the probe's CPU-cap block (st_burn) passes as the root has it" "$?" || show "$tmp/burn-free.out"
timeout -k 5 120 python3 "$here/tools/sampler.py" "$here/tools/case.sh" "$root" > "$tmp/burn-held.out" 2>&1; rc=$?
grep -q '^sampler: reading [0-9]* (sleep 0.05) of sampler [0-9]* held at its exec' "$tmp/burn-held.out" \
  && grep -qE '^sampler: tracing ended: [1-9][0-9]* readings held$' "$tmp/burn-held.out"
judge "5 the hold: the sampler's readings held at their exec until their sampler ended (at most 2 s)" "$?"
[[ "$rc" == 0 ]] && grep -q '^case.sh: burn ran to its end$' "$tmp/burn-held.out" && ! grep -q '^self-test FAIL: ' "$tmp/burn-held.out"
judge "5 F5: with the sampler's first reading ending after the set it should overlap, no check of the block fails (Ξ1)" "$?"
grep -E '^sampler: |^self-test FAIL' "$tmp/burn-held.out" | sed 's/^/     | /'

# 6: the CPU cap's first case, free and held (F6)
timeout -k 5 120 bash "$here/tools/case.sh" "$root" cap > "$tmp/cap-free.out" 2>&1; rc=$?
[[ "$rc" == 0 ]] && grep -q '^case.sh: cap ran to its end$' "$tmp/cap-free.out" \
  && grep -q '^self-test ok: a step over its CPU cap fails with OVER CAP and the row shows its CPU$' "$tmp/cap-free.out" \
  && ! grep -q '^self-test FAIL: ' "$tmp/cap-free.out"
judge "6 control: the CPU cap's first case (st_cap_over) passes as the root has it" "$?" || show "$tmp/cap-free.out"
timeout -k 5 120 python3 "$here/tools/sampler.py" "$here/tools/case.sh" "$root" cap 10 > "$tmp/cap-held.out" 2>&1; rc=$?
grep -q '^sampler: reading [0-9]* (sleep 0.05) of sampler [0-9]* held at its exec' "$tmp/cap-held.out" \
  && grep -qE '^sampler: tracing ended: [1-9][0-9]* readings held$' "$tmp/cap-held.out"
judge "6 the hold: the sampler's readings held at their exec until their sampler ended (at most 10 s)" "$?"
[[ "$rc" == 0 ]] && grep -q '^case.sh: cap ran to its end$' "$tmp/cap-held.out" \
  && grep -q '^self-test ok: a step over its CPU cap fails with OVER CAP and the row shows its CPU$' "$tmp/cap-held.out" \
  && ! grep -q '^self-test FAIL: ' "$tmp/cap-held.out"
judge "6 F6: with the sampler's first reading ending after the set it should overlap, the case's check does not fail (Ξ1)" "$?"
grep -E '^sampler: |^self-test |^case.sh: row: ' "$tmp/cap-held.out" | sed 's/^/     | /'

if ((deep)); then
  cases=(bg-two bg-pool bg-cancel over budget-reading table-legacy)
  plants=(serial pool-one no-cancel no-timer no-limit no-limit)
  finds=(F2 F2 F2 F2 F2 F4)
  # the controls first, one at a time; then the plants, side by side (a planted case never runs beside its control)
  for c in "${cases[@]}"; do
    mkdir -p "$tmp/c-$c"; cp -r "$root/scripts" "$tmp/c-$c/"
    s=$(date +%s); timeout -k 5 120 bash "$here/tools/case.sh" "$tmp/c-$c" "$c" > "$tmp/c-$c.out" 2>&1; echo "$? $(( $(date +%s) - s ))" > "$tmp/c-$c.rc"
  done
  pids=()
  for i in "${!cases[@]}"; do
    c="${cases[$i]}" p="${plants[$i]}" d="$tmp/p-$i-${plants[$i]}"
    if python3 "$here/tools/plant.py" "$root" "$d" "$p" > "$d.plant" 2>&1; then
      ( s=$(date +%s); timeout -k 5 120 bash "$here/tools/case.sh" "$d" "$c" > "$d.out" 2>&1; echo "$? $(( $(date +%s) - s ))" > "$d.rc" ) &
      pids+=($!)
    fi
  done
  wait "${pids[@]}"
  for i in "${!cases[@]}"; do
    c="${cases[$i]}" p="${plants[$i]}" d="$tmp/p-$i-${plants[$i]}"
    read -r rc secs < "$tmp/c-$c.rc"
    [[ "$rc" == 0 ]] && grep -q '^self-test ok: ' "$tmp/c-$c.out" && ! grep -q '^self-test FAIL: ' "$tmp/c-$c.out"
    judge "3 control: $c passes on the root's scripts (${secs} s)" "$?" || show "$tmp/c-$c.out"
    if [[ ! -f "$d.rc" ]]; then judge "4 plant $p applies to the root's scripts" 1; show "$d.plant"; continue; fi
    read -r rc secs < "$d.rc"
    [[ "$rc" == 0 ]] && grep -q '^self-test FAIL: ' "$d.out"
    judge "4 ${finds[$i]}: plant $p: $c is red within 120 s, not a stall and not a pass (rc $rc, ${secs} s)" "$?"
    grep '^self-test \|^case.sh' "$d.out" | sed 's/^/     | /'
  done
  # 7 (round 4): the over-cap memo check, unplanted, then with an over-cap pass memoized (F7); one at a time, after the plants
  mkdir -p "$tmp/c-capmemo"; cp -r "$root/scripts" "$tmp/c-capmemo/"
  s=$(date +%s); timeout -k 5 120 bash "$here/tools/case.sh" "$tmp/c-capmemo" capmemo > "$tmp/c-capmemo.out" 2>&1; rc=$?; secs=$(( $(date +%s) - s ))
  [[ "$rc" == 0 ]] && grep -q '^case.sh: capmemo ran to its end$' "$tmp/c-capmemo.out" \
    && grep -q '^self-test ok: a step over its CPU cap fails with OVER CAP and the row shows its CPU$' "$tmp/c-capmemo.out" \
    && grep -q '^self-test ok: a step that passed over its CPU cap is not memoized$' "$tmp/c-capmemo.out" \
    && ! grep -q '^self-test FAIL: ' "$tmp/c-capmemo.out"
  judge "7 control: capmemo passes on the root's scripts (${secs} s)" "$?" || show "$tmp/c-capmemo.out"
  grep '^case.sh: key: ' "$tmp/c-capmemo.out" | sed 's/^/     | /'
  d="$tmp/p-memo-over"
  if python3 "$here/tools/plant.py" "$root" "$d" memo-over > "$d.plant" 2>&1; then
    s=$(date +%s); timeout -k 5 120 bash "$here/tools/case.sh" "$d" capmemo > "$d.out" 2>&1; rc=$?; secs=$(( $(date +%s) - s ))
    [[ "$rc" == 0 ]] && grep -q '^case.sh: capmemo ran to its end$' "$d.out" \
      && grep -q '^self-test ok: a step over its CPU cap fails with OVER CAP and the row shows its CPU$' "$d.out" \
      && grep -q '^self-test FAIL: a step that passed over its CPU cap is not memoized$' "$d.out"
    judge "7 F7: plant memo-over: an over-cap pass memoized makes \"a step that passed over its CPU cap is not memoized\" red (rc $rc, ${secs} s)" "$?"
    grep '^self-test \|^case.sh' "$d.out" | sed 's/^/     | /'
  else judge "7 plant memo-over applies to the root's scripts" 1; show "$d.plant"; fi
fi
exit "$fail"
