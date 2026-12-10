# Review set M6-S1-f2

The request is `docs/reviews/M6-S1-f2.md`, and the verdict and its rounds are recorded there too. The task is
`plan/M6-tasks.md`, M6-S1-f2. The rules it applies are Ξ1 to Ξ3 of the eighteenth note in `plan/M5-tasks.md`, together with
that note's rows and its sweep's member 3.

**Property.** Every case of the gate's self-test that needs a timer, a cancellation or an overlap meets these rules:
- It gets either an activity that cannot end on its own (Ξ2) or an order that it forces itself (Ξ1).
- A required observation is made at an order the case forces. Where the case cannot force the order, the observation is
  not required (Ξ1).
- If its timer never fires, or its overlap never comes, the case stalls and is red at its limit. It never passes (Ξ2). The
  Ξ1 row's plant for this is "a one-thread pool: red at its limit".

`run.sh [--deep] [<repo root>]` exits 0 when every check passes. Its gate part took about 5 s of wall and 8 CPU s on lane T
at round 1. Since the repair of F1 it takes about 28 s of wall and 22 CPU s on lane L2: check 2's hold now lasts its 10 s
bound, and check 2b runs the case a third time. After F3's repair it took 25 s of wall and 25 CPU s alone on lane S1
(cores 12-15) at host load 56. With check 5 (round 2) it took 33 s of wall and 26 CPU s alone on lane T; a repair of F5
that makes the set wait for the sampler's reading adds about 8 s of wall (2 s per held reading). The `--deep` part takes
up to 125 s of wall, because each planted case runs under `timeout 120`; at round 2 it took 62 s of wall and 41 CPU s in
all on lane T. At round 3 (cpuset 16-19, whose cores take about 1.4 times lane T's CPU for the same loop) the gate part took
59 s of wall and 63 CPU s alone, of which check 6 is 12.5 CPU s; the builder's lane-T gate measured checks 1 to 5 at 27.9 CPU s,
so the set is about 37 CPU s there. With `--deep` it took 104 s of wall and 93 CPU s. At round 4 (cpuset 16-19, load 4 to 15)
the gate part took 62 s of wall and 60 CPU s alone; the builder's lane-T gate measured the whole set at 36.5 CPU s (W60.8 s,
f1.04). Check 7 (`--deep` only) adds 20 s of wall and about 16 CPU s here; with `--deep` the set took 128 s of wall and 111 CPU s.

| Check | What it runs | Expected |
|---|---|---|
| 1 | `orphan_budget_self_test` (in `scripts/gate-budget-test.sh`), mode `reading`, as the root has it | The case ends, and no check fails on the daemon row |
| 2 (F1) | The same case with `tools/hold.py`, which stops the GateSupervisor JVM from the tier's start until the adopted daemon worker is a zombie (about 1.0 s on lane T at round 1), or for at most 10 s | No check of the case fails on the daemon |
| 2b (F3) | The same case with `tools/order.py`: check 2's hold, and each direct child of the tier held at its first fork until what it forked has ended (or for 0.3 s) | No check of the case fails on the daemon |
| 5 (F5) | The probe's CPU-cap block of the self-test (`burn`: from "the probe is a fake" to "a probe that fails fails the tier"), free, and with `tools/sampler.py`, which holds each of the sampler's readings at its exec until its sampler has ended (at most 2 s) | Free: every check ok. Held: at least one reading held, and no check of the block fails |
| 6 (F6, round 3) | The CPU cap's first case (`cap`: `st_cap_over`, "a step over its CPU cap fails with OVER CAP and the row shows its CPU", with the block's fake probe), free, and with `tools/sampler.py ... cap 10`, which holds the sampler's reading at its exec until its sampler has ended (at most 10 s) | Free: the check ok. Held: at least one reading held, and the check does not fail |
| 3 (`--deep`) | Controls: `bg-two`, `bg-pool`, `bg-cancel`, `over`, `budget-reading` and `table-legacy` (see `tools/case.sh`), each on an unplanted copy of the root's `scripts/`, one at a time (since round 3) | Every check line of the case is ok |
| 4 (`--deep`, F2, F4) | Plants of the gate's machinery, never of a case (`tools/plant.py`): `serial` on `bg-two`, `pool-one` on `bg-pool`, `no-cancel` on `bg-cancel`, `no-timer` on `over`, `no-limit` on `budget-reading` (F2), `no-limit` on `table-legacy` (F4, round 2) | The planted case ends within 120 s with a `self-test FAIL:` line: not a stall, and not a pass |
| 7 (`--deep`, F7, round 4) | `capmemo` (`st_cap_over` and its next check, "a step that passed over its CPU cap is not memoized"), after the plants, one at a time: on an unplanted copy (control), then with the plant `memo-over` (`bg_end`'s OVER CAP branch records the slot's memo entry, as the ok branch does). Each run prints its memo key | Control: both checks ok. Plant: the first check ok, and `self-test FAIL: a step that passed over its CPU cap is not memoized` |

## Findings (round 1)

**F1: the orphan daemon's row depends on an order that only a sleep gives (Ξ1).** The check is
`a daemon ending mid-tier retains its final own CPU in the daemon row`. It needs the supervisor's 200 ms sampler to read the
daemon worker while the worker is alive. `GateSupervisor.daemonReading` recognises a daemon by its live `cmdline`, and a
zombie of a single-threaded process has none. Only `/usr/bin/sleep .4` gives this order ("The daemon also stays alive over
two samples to be identified before exit"). If the JVM does not run during the daemon's life, the unchanged build fails the
case. That happened in every run, on both main and the branch: `daemon final-us=0`, while the other two checks of the case
pass. The builder's note lists "orphan observation intervals" among the measurements, so it counts a member of the class as
a non-member.

**F2: the self-test's stalls have no limit.** These are the Ξ1 and Ξ2 rows' own plants:
- a pool that runs one step at a time (`serial`, `pool-one`);
- the timer or the cancellation removed (`no-timer`, `no-cancel`, `no-limit`).

On main, each planted case is red within 4 to 33 s and names its check:

| Plant | Red on main after |
|---|---|
| `serial` | 4 s |
| `pool-one` | 6 s |
| `no-cancel` | 33 s |
| `no-timer` | 31 s |
| `no-limit` | 31 s |

On the branch, each one waits for something that never comes. Nothing ends the wait, because:
- the handshakes of `st_bg_two` and `st_bg_pool` have no bound;
- tiers of budget 0 run background steps with no timeout;
- `sleep infinity` stays alive until the very timer that the plant removed;
- `gate.sh --self-test` runs inside no tier.

So the case never ends and prints no line. With `timeout 120`, every one of the five ends with rc 124 and nothing red.

## Finding before round 2

**F3: a sentinel's /proc entry can go without any supervisor pass, so the repair of F1 does not force the order (Ξ1).**
The repair (`3434e73eb`) replaces the case's `sleep .4` with two orphan sentinels, one after the other. The tier starts each
with `/usr/bin/bash -c '/usr/bin/bash -c '\''printf … > "$1"'\'' sentinel "$1" >/dev/null 2>&1 &' sentinel <file>`, waits
until the sentinel's `/proc/<pid>/stat` is gone, and releases the daemon after the second. That proves a supervisor pass
only if the sentinel was the supervisor's child when it ended. It is that only if its launcher exited first, and nothing
forces it: the launcher exits right after its fork, and the sentinel needs an exec of bash and a `printf`. When the
sentinel ends first, the launcher (bash, which reaps its children on SIGCHLD) reaps it before it exits. `tools/race.py`
runs the root's launcher line under a child subreaper that never reaps. On lane L2 (cores 9,11) the launcher reaped the
sentinel in 0 of 300 runs at rest, and in 24 to 46 of 300 beside 4 busy loops and 19 to 33 of 300 beside 8, over three
measurements. A first probe with the same command line measured 3, 69 and 128 of 300. With the supervisor JVM not running
while the daemon lives (check 2's order) and both launchers outliving their sentinels (`tools/order.py`), the repaired
case releases the daemon although no supervisor pass ran, and fails as at round 1: `daemon final-us=0`, while its other
two checks pass. With `tools/order.py` as filed, check 2b's case failed in 7 of 7 runs on the branch: 4 at host loads 8 to
33, and 3 more beside 4 busy loops on the lane. Earlier forms of the tool continued the JVM 4 s after the daemon started;
in two runs the daemon was still burning then, and those runs passed. That is why the bound is 10 s, with the early
release only when the case waits. A repair that waits for the sentinel's adoption (a reviewer's sketch: the sentinel ends
only after a file that the tier writes once its launcher has returned) passed check 2b in 4 of 4 runs, 2 of them beside 4
busy loops, in 9 to 10 s.

**Repaired before round 2** (`c78f2f689`). Each sentinel ends only after `<file>.go`, which the tier writes when the
sentinel's launcher has returned, so the sentinel is the supervisor's child when it ends. It spins on `:` instead of the
sketch's `sleep .02`; the case's CPU did not move measurably (lane S1, 3 A/B pairs of 2 runs: 10.4 to 10.8 CPU s either
way). Check 2b passes: `order:` shows each sentinel's launcher held its 0.3 s with its sentinel still running, and
`tools/race.py` exits 3 on the repaired line (the sentinel does not end on its own).

## Findings (round 2)

At round 2 F1, F2 (its five plants) and F3 are closed: checks 1, 2, 2b and the five F2 plants pass on the branch
(`76f93599a`). The two findings below are older than the branch (main gives the same results), but the branch reads both
cases by Ξ1 to Ξ3 and does not meet them.

**F4: the table test's legacy mode passes when its timer never fires (Ξ2; F2's class).**
- The check is `M5-T4 legacy TERM renderer loses its table during nested row substitution` (`scripts/gate-table-test.sh`).
  It is the mode's only check, and it asks only that the run failed (`rc != 0`) and that `legacy-render-complete` was not
  printed.
- Its stand-in, `fmt_row`, is now `sleep infinity`, so the renderer cannot finish, and the round-1 repair put the mode
  under a 17 s case limit. A run ended by that limit therefore meets both conditions. So does a run where the supervisor
  never sends its TERM and KILL, which is what the check is about.
- With the supervisor's limit removed (`no-limit`, the plant check 4 already uses), the branch's case stalls. The case
  limit ends it at 17 s with rc 137 and no table, and the check prints `self-test ok`. On main the same plant also passes,
  after 30 s, with `total FAILED, no verdict`.
- The other seven modes are red under the same plant, because each requires the supervisor's `total` line.
- A sketch that also requires `total FAILED, wall-clock limit` in the output (scratch copy, not filed) is ok unplanted and
  red under the plant.

**F5: the CPU-cap checks need the probe sampler's first reading to overlap the set's run, and only the set's `sleep 0.4`
gives that order (Ξ1).**
- The block's four tiers without `BG_PROBE_AFTER` (`st_burn`) judge a capped set by the readings in the sampler's log
  whose times overlap the set's run.
- `probe_ensure` starts the sampler right after the set. The set is the calibrated burn and then `sleep 0.4`, about
  0.8 s in all on lane T. The sampler's fake probe is `sleep 0.05`.
- Each check requires a reading from that overlap:
  - the factor `1.00` in the `OVER CAP` row (st-burn1, st-burnlow), not `none`;
  - the factor `4.00` that lets st-burn4 pass;
  - the probe's failure (st-burnfail).
- Nothing forces the overlap. If the sampler's first reading has not reached the log when the set ends, a correct build
  gives `none`, and all four checks fail.
- `tools/sampler.py` holds each reading at its exec until its sampler has ended. On the branch and on main, all four
  checks fail (`5 F5`). Free, all eight checks of the block pass.
- The builder's census calls "probe sample delays" measurements.
- A sketch whose set waits, under a 20 s deadline, until the sampler's log has a line or the probe has failed (scratch
  copy, not filed) passes both free and held (11.3 s held).

## Findings (round 3)

F4 and F5 are closed on `9444b81d1`. F4: the legacy check also needs `total FAILED, wall-clock limit`; the `no-limit` plant is
red at 19 s and its control is ok in 8 to 9 s. F5: `st_burn`'s set waits until `$CONTROL/pool/probe.log` or `probe.fail` is
non-empty (20 s deadline); check 5 holds each reading its 2 s and every check of the block passes.

**F6: the CPU cap's first case needs the probe sampler's reading in the log before `bg_end` reads it, and only its set's
loop gives that order (Ξ1; F5's class).**
- The check is `a step over its CPU cap fails with OVER CAP and the row shows its CPU` (`scripts/gate.sh`, after "the CPU
  cap (M2-T13)"). Its regular expression needs the factor `1.00` in the `cap over` row.
- The case runs after "the probe is a fake", with `FAKE_PROBE_MS=4000`. `BG_CPU_CAP_MS=300` starts the sampler, whose
  reading is `sleep 0.05`. The set is `for ((i = 0; i < 3000000; i++)); do :; done; echo x >> "$0"`: 3.9 s here, about
  2.7 s on lane T. `bg_end` judges it by `probe_factor_milli` over the log when the set has ended. With no line there yet,
  a correct build prints `none`, and the check fails.
- Nothing orders the two. With the reading held at its exec until its sampler has ended (4.0 s, after the tier's cleanup),
  the case is red on the branch and on main alike: `cap over  OVER CAP  3.9  none  3.9  none  3.9  0/0ms`. Free, it is ok.
- The branch counts the case as handled. `docs/notes/m6-s1-f2.md` says "the sampler's required overlap is Ξ1, forced by
  waiting for its reading or failure to be published", and `docs/testing.md` says "CPU-cap stand-ins wait for a sampler
  reading or failure before ending". `st_cap_over` does neither.
- A sketch (scratch copy of the branch's scripts, not filed): after its loop and `echo`, the set waits as `st_burn`'s does,
  until `$1/probe.log` or `$1/probe.fail` is non-empty, under a 20 s deadline (`exit 124`), with `"$CONTROL/pool"` as `$1`.
  It passes free (3.9 s) and held (the reading let go at 10 s; the row shows `1.00`), and the whole gate part is ok on it.
- Round 2 missed it: that sweep read the finite sleeps and timeouts, and this window is a CPU loop.

## Findings (round 4)

F6 is closed on `3e445f9de` (repair `bc843f3e1`): check 6 holds the reading its full 10 s and the row still reads `1.00`
(`cap over  OVER CAP  10.0  none  4.2  1.00  4.2  0/0ms`). F1 to F5 stay closed (checks 1 to 6 and 3, 4 ok).

**F7: F6's repair passes `"$CONTROL/pool"` as an argument of the step, so the next check, "a step that passed over its CPU
cap is not memoized", can no longer fail (an assertion relaxed; PLAN item 11, `docs/testing.md` section 7).**
- `bg_begin` keys a step's memo entry by the tree, the step's name and its command's arguments (`memo_key ... "$name" "$@"`).
  `run_tier` gives each tier a fresh `CONTROL="$(mktemp -d)"` (`SPAN_ACTIVE` is 0 in the self-test). The check runs
  `st_cap_over` twice and asks for two lines in `$bgp/cap`: if the first run's over-cap pass had been memoized, the second
  run would be a hit and would not append. That needs one key for both runs.
- On the branch the two runs have two keys (`case.sh: key: 1 bff01af7...`, `key: 2 330d89c0...`); on main, one. With the
  plant `memo-over` (an over-cap pass memoized), main is red (`self-test FAIL: ... is not memoized`, one key, the second run
  a hit) and the branch prints `self-test ok`. Check 7 is red on the branch.
- It came from round 3's own stated repair ("with `"$CONTROL/pool"` passed as `$1`"), which the builder followed to the letter.
  My round-3 sketch was judged by check 6 and the gate part only, and no check there reads the memo.
- `st_burn`'s argument `"$CONTROL/pool"` (F5's repair) has the same effect on its keys, but none of the block's checks reads
  the memo: each of its tiers has its own name. Not a finding.
- Repair (sketch, run as `run.sh --deep` on a scratch copy: all 25 checks ok, one key for both runs, the plant red, check 6's
  held row `1.00`): give the set its pool by the environment, not by an argument, e.g.
  `CAP_POOL="$CONTROL/pool" BG_CPU_CAP_MS=300 bg_begin "cap over" bash -c '...; until [[ -s "$CAP_POOL/probe.log" || -s "$CAP_POOL/probe.fail" ]]; ...' "$bgp/cap"`.
  A temporary assignment before a function call is exported to what the function runs. The loop, the wait, its deadline and
  every expression stay.

## Round 5

F7 is closed on `250d7101b` (repair `ba1ffe242`): the set gets its pool through the environment
(`CAP_POOL="$CONTROL/pool" BG_CPU_CAP_MS=300 bg_begin "cap over" bash -c '... "$CAP_POOL/probe.log" ...' "$bgp/cap"`).
Its name and arguments are the same in both runs.
- Check 7's control prints one key for both runs (`ba6ade7c...`), and the plant `memo-over` is red (`self-test FAIL: a step
  that passed over its CPU cap is not memoized`).
- `run.sh --deep`: exit 0, all 25 checks ok, W123.3 s, U98.8/S9.0 CPU s on cpuset 16-19.
- At the lane-T gate on `50b9a5e6e`, the set (gate part) took W62.4/C36.4 s.
- No new finding and no new check.
- Not filed: with the pool stripped from the step's environment (`env -u CAP_POOL` in `bg_begin`), `case.sh cap` is red at
  the set's own 20 s deadline (`FAILED (124)`), not a pass.

## Files

| File | Role |
|---|---|
| `run.sh` | The checks above. It needs only bash, python3, git and the JDK. |
| `reads` | The declaration: the scripts that `case.sh` sources, reads and compiles (`scripts/gate-table-test.sh` since round 2). |
| `tools/case.sh` | `case.sh <root> <case> [held\|traced]` runs one case of the self-test from `<root>`'s scripts and prints its own check lines. It finds each case by its first and last lines and changes nothing in it, except the mode list of a parameterized case (and, for `table-legacy`, the loaded cases that `table_self_test` calls last). For `cap` it also evaluates the block's fake probe and sets the `FAKE_PROBE_MS` that the root's text last assigns before `st_cap_over`, as the self-test holds them there. `capmemo` (round 4) does the same up to "a step that passed over its CPU cap is not memoized", and wraps `bg_end` to print the memo key of each run's step (the slot's `.entry`, read before `run_tier` removes the pool). Exit 2 means the case's text is gone, which is a loud failure and not a pass. |
| `tools/plant.py` | `plant.py <root> <dst> <plant>` copies `scripts/` and makes one exact replacement. It exits 3 when the anchor text is not found the expected number of times. Round 4 adds `memo-over` (F7). |
| `tools/order.py` | Applies check 2b's order. It runs `case.sh <root> orphan traced` as its child, so that it may trace (Yama ptrace_scope 1). It traces the tier with `PTRACE_O_TRACEFORK` from its start until the daemon worker ends: each direct child of the tier is traced from its birth and held at its first fork event until the forked process ends, or for 0.3 s. Every other process is let go at its first stop, and signals are passed on. It stops the JVM as hold.py does, and continues it when the daemon worker ends, when the case waits for it (no hold and no burn of the daemon worker for 3 s), or 10 s after the daemon worker started. `ORDER_TRACE=1` adds timed lines. |
| `tools/race.py` | Not run by `run.sh`. `race.py <root> <runs> <busy loops> <scratch>` counts how often the root's sentinel launcher reaps its own sentinel (F3). It exits 3 when the sentinel does not end on its own. |
| `tools/sampler.py` | Applies check 5's order (F5) and check 6's (F6). `sampler.py <case.sh> <root> [<case> <bound>]` (default `burn`, 2 s; check 6: `cap`, 10 s) starts a stub that waits for one line, seizes it (PTRACE_SEIZE with TRACEFORK, VFORK, CLONE and EXEC), and lets it exec `case.sh <root> <case> traced`, so every process of the case is traced from its birth. Each exec of the fake probe's `sleep 0.05` is held at its exec event until the sampler that started it (its grandparent) has ended, or for at most the bound. Every other stop is continued at once, signals are passed on, and a group stop lets its process go stopped. A set process (a `bash -c` with st_burn's or st_cap_over's loop) that ends while a reading is held is printed; no line judges it. |
| `tools/hold.py` | Applies check 2's order. It stops the tier, stops the tier's parent (the JVM), checks that the daemon has not started, continues the tier, then continues the JVM when the daemon has ended (or after 10 s). If the daemon had already started, it prints `late`, and check 2 fails. |

## Notes for re-pinning

`case.sh` anchors each case on its definition or run line and on the check message it ends with. If a repair renames
these, case.sh exits 2 and the set fails: port the anchor in this directory, not in the repaired script.
`tests/fixtures/review/M6-flake2-f1` pins the worker, the tier and the reading-mode assertions of `orphan_budget_self_test`.
A repair of F1 that changes them needs that set's pins ported by a reviewer. They were not ported on `3434e73eb`, because
that repair does not force the order (F3). After F3's repair (`c78f2f689`) they were ported to the branch's text: the
worker, the tier and the worker without the daemon's block; the assertions were unchanged.
`tools/order.py` holds every direct child of the tier at its first fork, whatever its form. If a repair starts its
sentinels another way (a subshell of the tier, say), check that `order:` lines still show each sentinel's launcher held.
`tools/sampler.py` recognises a reading only as an exec of `sleep 0.05` (the fake probe's argv) under the case. If a
repair changes the fake probe's sleep, port the match, and keep check 5's "readings held" line, which fails when no
reading was held. The same holds for check 6. Check 6's bound (10 s) must stay above the case's loop (3.9 s on cpuset
16-19) and below a repaired set's own wait for the reading (20 s, as `st_burn`'s).
`case.sh` clears the gate's step settings before it reads the root's `scripts/gate.sh` (M12-S3a, 2026-11-11): `review_begin`
writes `BG_PROBE_AFTER=1 BG_CPU_CAP_MS=... BG_TREE=...` before a timed set's `bg_begin`, bash exports them to the set, and the
root's `bg_begin` reads them with a default, so as a timed set (`TIMED_REVIEW_SETS`, `e981ce528`) the stand-ins of checks 5 and 6
got no sampler and ended at their 20 s deadline (`FAILED (124)`, `0 readings held`). If `gate.sh` gains another setting that a
step function reads with a default (`grep -o '\${\(BG\|Q\|STEP\)_[A-Z_]*:-' scripts/gate.sh`), add its name to that `unset`.
