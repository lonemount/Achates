# M6-S1-f2: round 3's F6 repair for round 4

Builder, 2026-10-21, lane L2, cores 9 and 11, quota two CPUs. Repair
commit: `bc843f3e1`. No gate ran on this lane.

The person allowed the otherwise-default-rejected fourth round for this task
and M6-G4-r: to the operator, 2026-10-21 about 09:25 -0700, "4th round for
both". This task's round 4 is limited to round 3's F6.

## Repair

After `st_cap_over` completes its unchanged 3,000,000-iteration loop and
appends its marker, its set now waits for its pool's `probe.log` or
`probe.fail` to become nonempty. The wait has the unchanged class's 20-second
failure deadline and exits 124 if neither publication arrives. Thus a sampler
reading or failure is published before `bg_end` reads the pool, at every order;
the loop's duration no longer supplies that order.

The cap, fake probe, loop, marker, factor expression and assertions are
unchanged. The reviewer set is unchanged. `docs/notes/m6-s1-f2.md` and
`docs/testing.md` now name both `st_burn` and `st_cap_over` instead of claiming
the class was already covered by the earlier F5 repair.

This implements `plan/M6-tasks.md`, M6-S1-f2; Ξ1 of the eighteenth note in
`plan/M5-tasks.md`; PLAN sections 10.3 item 8, 11.6 and 11.8; and
`docs/testing.md` section 7.

## Validation

All commands ran sequentially in the foreground. The effective cpuset was
`9,11`, `cpu.max` was `200000 100000`, and `nproc` was 2.

- `bash -n scripts/gate.sh` and `git diff --check`: pass.
- Check 6 alone, free:
  `bash tests/fixtures/review/M6-S1-f2/tools/case.sh "$PWD" cap`: exit 0,
  W5.64/U5.72/S0.33 seconds. The unchanged check is `ok`; the row is
  `OVER CAP`, 3.8 CPU seconds, factor `1.00`.
- Check 6 alone, with the sampler's `sleep 0.05` held at its exec:
  `python3 tests/fixtures/review/M6-S1-f2/tools/sampler.py
  tests/fixtures/review/M6-S1-f2/tools/case.sh "$PWD" cap 10`: exit 0,
  W11.32/U5.90/S0.37 seconds. One reading was held for its full 10.000-second
  bound; the unchanged check is `ok`, and the row has factor `1.00`.
- Plant: a scratch copy below `build/` differed only by removal of the new
  wait and its second argument. The same held command is red in
  W3.59/U3.83/S0.13 seconds: the set ended while the reading was held, the row
  has factor `none`, and the unchanged check prints `self-test FAIL`. The
  scratch copy was then removed.
- Unchanged reviewer set alone,
  `bash tests/fixtures/review/M6-S1-f2/run.sh`: exit 0, all 11 top-level checks
  pass, W55.96/U31.57/S4.82 seconds. F6's held reading lasted its full
  10.001-second bound and the row retained factor `1.00`.
- `bash scripts/gate.sh --self-test`: exit 1,
  W84.87/U44.38/S8.88 seconds. Every changed check, including F6, passes.
  The only two red checks are the unchanged one-CPU-mask checks
  (`the probe JVM flags stay equal under a one-CPU mask` and
  `the caller CPU mask cannot raise Q`): both use `taskset -c 0`, outside this
  lane's cpuset `9,11`. This result is retained as red, not called green and
  not rerun.
- Required root command before the repair commit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0,
  W2.83/U0.65/S0.06 seconds. No `MutationNativeTraceTest` stop occurred.
- Explicit `make t0` before the repair commit: `total ok`, W15.5/180 seconds,
  C/f11.7/120 CPU seconds, f1.00, Q2/1. The repair commit's ordinary hook T0
  also passed: W6.8/180 seconds, C/f7.9/120 CPU seconds, f1.00, Q2/1.
- After the final STATUS edit, the required root command passed again: exit 0,
  W0.86/U0.79/S0.06 seconds, with no `MutationNativeTraceTest` stop. The
  records-commit `make t0` passed: `total ok`, W13.2/180 seconds,
  C/f10.5/120 CPU seconds, f1.00, Q2/1. The ordinary hook still decides the
  records commit.

The lane-T gate remains next, followed by reviewer round 4. No timeout,
assertion, comparison, cap, budget, input count or reviewer fixture changed.

## Gate before round 4 (builder, 2026-10-21, lane T)

Preconditions: the repair `bc843f3e1` and the request `3a2054b46` committed;
`nproc` 4, `cpuset.cpus.effective` `0,2,4,6`; nothing else timed.

1. `git merge-tree --write-tree --name-only HEAD main`: no conflict. `git merge
   main` (`de463bcd1`, Merge M6-T3b) gave `dc075073f`.
2. Rule 5: `git diff main -- STATUS.md` had 337 insertions and no deletion, all
   this branch's own records; the 12 distinct lines `main` removed since the
   base `068797b70` are not in the file. Nothing to remove.
3. Item 11 (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`):
   exit 0, 174 s, once, after the STATUS edit.
4. The hook's T0 first failed at `achates fixtures list` with
   `tests/fixtures/review/M4/KRejects.kt:22: object-input: review.KRPair needs
   'static KRPair gen(int seed)'`. Cause: a merge committed before the hook
   leaves nothing for `fixtures build --affected` ("since HEAD") to rebuild,
   so `build/fixtures` still held the class files built before the merge, and
   the stale `KRPair.class` has no `gen`; the merged source (main's M6-T3b)
   has one. `build/fixtures` is gitignored. The step that fixes it is the
   gate's own full `bin/achates fixtures build --out build/fixtures` (1.2 s,
   from the memo store). It touches no source; the hook was not bypassed and
   its T0 then passed. After a merge of `main` that changes fixtures, run it
   before the first commit.
5. The one `make gate` ran on `7977927dd` and passed: `docs/runs/M6.md`, "M6-S1-f2:
   lane-T gate before round 4". It was started detached (`setsid`, stdin
   `/dev/null`) and waited on in the foreground, because one shell call is
   capped at 600 s and the gate ran 723 s. Load samples:
   `docs/notes/m6-s1-f2-round4-data/gate-loadavg.txt`.
