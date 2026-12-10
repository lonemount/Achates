# M6-S1-f2: round 4's F7 repair for round 5

Builder, 2026-10-22, lane L2, cores 9 and 11, quota two CPUs. No gate ran on
this lane.

The person allowed the fifth round after round 4's rejection: to the operator,
2026-10-21 about 17:22 -0700, "5th round" (PLAN 11.8). This round is limited to
round 4's F7.

## F7 and its repair

Round 3's repair sketch passed `"$CONTROL/pool"` to `st_cap_over`'s set as
`$1`. `bg_begin` keys a step's memo entry by its tree, its name and its
arguments, and `run_tier` gives each tier a fresh `CONTROL=$(mktemp -d)`. So the
two runs of the CPU cap's first case had two keys, and the next check, "a step
that passed over its CPU cap is not memoized", could not fail: a second run could
never hit the first run's entry, whatever `bg_end` recorded.

The repair is the one the review states. The pool goes through the environment:

```
CAP_POOL="$CONTROL/pool" BG_CPU_CAP_MS=300 bg_begin "cap over" bash -c '...
    until [[ -s "$CAP_POOL/probe.log" || -s "$CAP_POOL/probe.fail" ]]; do ...' "$bgp/cap"
```

The step's name and arguments (`"$bgp/cap"` alone, as on `main`) are the same in
both runs, so its memo key is. The loop, the wait, its 20-second deadline, the
cap, the factor expression and every assertion are unchanged. `st_burn` is not
changed (the review: none of its checks reads the memo, and each of its tiers
has a name of its own). The reviewer set, `docs/testing.md` and the census
sentence are unchanged; none names the argument.

## Validation

All commands ran in the foreground, one at a time. Effective cpuset `9,11`,
`nproc` 2. Logs: `docs/notes/m6-s1-f2-round5-data/`.

- `bash -n scripts/gate.sh` and `git diff --check`: pass.
- The reviewer's set alone with `--deep`,
  `bash tests/fixtures/review/M6-S1-f2/run.sh --deep "$PWD"`: **exit 0, all 25
  checks ok, none edited**; W110.6/U59.9/S5.6 seconds
  (`run-deep.log`). Check 7's control (`capmemo`, unplanted) is ok and prints one
  memo key for both runs (`9f2173d4...`); its plant `memo-over` is red as the
  control expects (`self-test FAIL: a step that passed over its CPU cap is not
  memoized`). Checks 1, 2, 2b, 5 and 6, the six controls and the plants of F2
  and F4 are ok.
- `bash scripts/gate.sh --self-test < /dev/null`: exit 1, W85.4/U45.1/S7.8
  seconds (`self-test.log`). 348 checks ok. The CPU cap's three checks are ok,
  including "a step that passed over its CPU cap is not memoized". The only two
  red checks are the unchanged one-CPU-mask checks (`the probe JVM flags stay
  equal under a one-CPU mask`, `the caller CPU mask cannot raise Q`): both use
  `taskset -c 0`, outside this lane's cpuset `9,11`, as at round 4. Recorded as
  red, not called green, not rerun.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` before the
  first commit: exit 0.

No timeout, assertion, comparison, cap, budget, input count or reviewer fixture
changed. The lane-T gate is next, then reviewer round 5.

## Gate before round 5 (builder, 2026-10-22, lane T)

Preconditions: the repair `ba1ffe242` and the request `aefd82098` committed, the
tree clean; `nproc` 4, `cpuset.cpus.effective` `0,2,4,6`; nothing else timed.

1. `git merge-tree --write-tree --name-only HEAD main`: no conflict. `git merge
   main` (`df64c54c3`, Merge M6-F3) gave `c5eba35bb`.
2. Rule 5: `git diff main -- STATUS.md` had 345 insertions and no deletion, all
   this branch's own records; the 4 distinct lines `main` removed since the base
   `de463bcd1` (the M6-G1 and M6-G6 task lines and the hand-off's item 6 text
   with its "Owner" line, C1-S4-f1's) are not in the file. Nothing to remove.
3. Item 11 (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`):
   exit 0, 175.7 s, once, after the STATUS edit, quiet; no M6-flake3 stop.
4. The rule-5 commit `50b9a5e6e`: the hook's T0 passed on its first try (W14.8
   s, C10.5, f1.00, judged10.5/240, Q4/1). The round-4 stale `build/fixtures`
   did not recur (why was not examined; item 11's Gradle test run came first).
5. The one `make gate` ran on `50b9a5e6e` and passed: `docs/runs/M6.md`,
   "M6-S1-f2: lane-T gate before round 5". It was started detached (`setsid`,
   stdin `/dev/null`) and waited on in the foreground by polling, because one
   shell call is capped at 600 s and the gate ran 738 s. Load samples:
   `docs/notes/m6-s1-f2-round5-data/gate-loadavg.txt` (the gate table is
   `gate-table.txt` there). The judged CPU, 2333.3 of 2400 s, is within its
   share with a margin of 66.7 s; round 4's was 2318.4 and round 3's 1973.8.
   This branch's own set ran 33.8 judged CPU s against 35.1 at round 4, so the
   gate's growth did not come from it; the table has three more review sets
   (124 against 121) than round 4's, which `main` brought. The margin is
   recorded for whoever owns the share; no budget was touched here.

No repair, rerun, budget, limit, assertion or reviewer fixture changed in this
session. Round 5, limited to round 4's F7, follows through `ops/finish`.
