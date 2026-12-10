# M6-T4b — lane-T gate after the catalog compatibility sweep

2026-10-19, builder-trusted, on `b6656b3d`, main `53511791`.
This continues `m6-t4b-gate-reader-patch.md` after the builder's
context port and full catalog sweep (`m6-t4b-patch-compatibility.md`).
Both reviewer-step records, F1/F2 and their pins remain for round 1.

## Resources and result

The first checks passed: `nproc` 4, `cpuset.cpus.effective` `0,2,4,6`.
`cpu.max` was `400000 100000`; `memory.max` was `7516192768` (7 GiB).
No other timed command ran beside the gate in this session.

One foreground `make gate` started at `2026-10-19T19:22:47Z` and
returned **exit 2** at `19:28:20Z`: W332.0/600 s, limit1800 s,
C1056.0, f1.00, judged1056.0/2400 CPU s, Q4/1. This is a real
failed check, not a budget-only result or a wall-limit end. No rerun.
Start load: `2.61 3.71 5.57`; a read-only sample at `19:27:46Z` was
`10.92 7.86 6.78`; end load: `10.42 8.12 6.91`.
The full output, initial resources and final load are retained in
`m6-t4b-lane-t/gate-leaf-plants.log.gz`; the gate's complete table follows.

All three earlier blocked rows passed: `review/M2-T1e`,
`review/M5-F3b`, and `review/M5-F3a`. Gradle build, generated-code
build, Lean runtime/proof/conformance build, quick conformance,
quick differential, determinism and evidence passed. Evidence judged
12,312 methods, all pass, 0 pending/fail, with 9,968 differential results
read. Of the 36 reported review rows, 34 passed, one failed and one
(`review/M2-S1`) was cancelled. Later queued sets did not run; this
run does not claim this task's set or the whole milestone gate passed.
No new MutationNativeTraceTest failure was observed.

The earlier module tests (1,618 regular tests, zero failures/errors/skips)
and R6 planting (all eight paths) remain the passing acceptance records
in `m6-t4b-lane-t.md`; neither was repeated.

## Blocker: two embedded reviewer plants still name the old trigger

The sole failed row is `review/M4-T16d`, row exit 1, W11.4 s,
C9.5 s. Its script reports two failures:

```text
FAIL plant leafNotPropagated: its text occurs 0 times in CallGraph.java
FAIL plant noLeafTrigger: its text occurs 0 times in CallGraph.java
M4-T16d review fixtures: FAILED (2)
```

Read-only inspection of
`tests/fixtures/review/M4-T16d/tools/plants16d.py` shows that both
plants locate this exact source text before compiling their scratch copy:

```java
if (entry.getValue().cha || entry.getValue().namesLeaf()) {
```

`CallGraph.closedWorld` now seeds the approved closed-tree trigger too:

```java
if (entry.getValue().cha || entry.getValue().closedTree || entry.getValue().namesLeaf()) {
```

`leafNotPropagated` is in the set's gate list; `noLeafTrigger` is built
separately by check 4 to test the heap judge's power. Both fail before
their planted checker can be tested. These are embedded reviewer plants,
not the catalog patch files covered by the builder's 242-entry sweep.
The other three gate plants passed their independent expectations.

The next reviewer compatibility step must port both searches to the new
trigger while preserving each leaf defect and the `closedTree` trigger:
`noLeafTrigger` suppresses the leaf seed; `leafNotPropagated` keeps it
only for the method itself, without propagating it to callers. No pin or
assertion should be weakened. Run the affected set alone after its port,
then continue builder-trusted acceptance on lane T. Reviewer fixtures are
outside builder-trusted's allowlist; none was edited. No trusted source,
catalog patch, golden, budget, count, CPU share, limit or hook changed.

M6-T4b stays under Tasks in progress with this blocker. No Done transition
or round-1 request is made. Both reviewer steps and F1/F2 remain unchanged
for round 1. No affected deep ran here: its affected deep is a stack's
(M6-W<n>), by the person's continuation and decision M6-runs item 1(a).
The missing independent activation fixtures remain in
`m6-t4b-consumers.md`: a node root from a final-variant callee result,
mutation/read through two narrowed aliases, unreachable sibling-field write.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  1.5   1797.4      1.7
achates fixtures lint                        ok                  0.3   1794.6      0.4
achates fixtures build                       ok                  0.9   1794.3      1.8
achates fixtures list                        ok                  0.4   1793.3      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1792.9      0.0
mutation runner self-test                    ok                 23.2   1792.8     49.9
deep verdict judge self-test                 ok                  0.4   1769.6      1.1
make check-promise                           ok                  0.0   1769.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
review fixtures: M4-T16d                     FAILED (1)         11.4   1484.4      9.5
gradle build                                 ok                177.5   1794.6      3.5
review fixtures: C1-codecache-f1             ok                 24.7   1599.6     24.3     1.08     22.4         3/2ms
review fixtures: C1-S5-f1                    ok                 19.0   1555.7     19.2     1.05     18.3         4/5ms
review fixtures: M1-S1                       ok                 12.7   1589.6     11.0     1.08     10.1         0/0ms
review fixtures: M1-S2                       ok                  5.7   1536.5      8.1     1.11      7.3         7/6ms
review fixtures: M1-T1d                      ok                  0.0   1631.1      0.0
review fixtures: M1-T6                       ok                 27.1   1616.8     19.1     1.11     17.1         3/2ms
review fixtures: M2-S1                       cancelled             -        -        -
review fixtures: M2-T1a                      ok                  0.1   1617.1      0.0
review fixtures: M2-T1d                      ok                  0.1   1686.5      0.1
review fixtures: M2-T1e                      ok                  0.1   1690.0      0.0
review fixtures: M2-T3b                      ok                 16.5   1706.6     22.2     1.07     20.7         0/0ms
review fixtures: M2-T6a                      ok                 15.5   1521.5     12.3     1.15     10.6       51/44ms
review fixtures: M3-D2spike                  ok                 20.9   1576.7     20.6     1.05     19.6         7/4ms
review fixtures: M3-T11                      ok                 16.2   1528.5     10.6     1.15      9.2       29/21ms
review fixtures: M3-T12                      ok                 40.6   1614.2     12.1     1.08     11.1         3/2ms
review fixtures: M3-T13a                     ok                 44.6   1649.2     26.3     1.08     24.2       40/27ms
review fixtures: M3-T3b                      ok                 18.9   1530.5     20.8     1.15     18.0       32/23ms
review fixtures: M3-T4a                      ok                 31.1   1630.9     23.5     1.08     21.6         2/1ms
review fixtures: M3-T6                       ok                 22.8   1574.7     21.1     1.05     20.1         6/3ms
review fixtures: M4-T3a                      ok                 13.9   1555.1     12.4     none     12.4         3/3ms
review fixtures: M4-T4a                      ok                 19.2   1541.0     19.2     1.11     17.3       15/10ms
review fixtures: M4-T4b                      ok                 22.8   1551.6     20.6     1.11     18.5       12/11ms
review fixtures: M5-diffmemo                 ok                 13.9   1486.1     12.2     none     12.2         3/3ms
review fixtures: M5-F3a                      ok                 12.0   1554.0     11.7     none     11.7         3/3ms
review fixtures: M5-F3b-f2                   ok                 12.4   1485.2     17.5     none     17.5         3/3ms
review fixtures: M5-F3b-f3                   ok                 19.2   1573.4     21.3     1.05     20.3         6/3ms
review fixtures: M5-F3b                      ok                 24.9   1639.2     21.7     1.08     20.0         6/3ms
review fixtures: M5-T10b-port                ok                 18.3   1497.5     13.0     1.08     12.0       40/44ms
review fixtures: M5-T1c                      ok                 21.2   1505.9     13.4     1.08     12.4       72/75ms
review fixtures: M5-T1d-d3                   ok                 13.7   1511.5      8.3     none      8.3       59/55ms
review fixtures: M5-T1-f1                    ok                 46.8   1686.2     25.9     1.12     23.1       83/62ms
review fixtures: M5-T2c                      ok                 26.0   1604.5     26.0     1.11     23.3         2/1ms
review fixtures: M6-P1-f1-p7                 ok                 23.6   1541.8     17.4     1.11     15.7       21/13ms
review fixtures: M6-P1-f1                    ok                 23.2   1578.4     20.2     1.05     19.2         7/4ms
review fixtures: M6-T4a                      ok                 25.9   1512.1     15.4     1.08     14.2     100/101ms
build of generated code                      ok                 34.1   1706.6     42.0
conformance --profile quick                  ok                  3.1   1689.7      4.1
determinism check (extract, lean twice, cmp) ok                 57.2   1706.6     79.8
diff --profile quick, fixtures + generated   ok                 41.0   1672.3     81.5
evidence --all                               ok                 32.6   1518.0     66.1
coverage rule (achates coverage)             ok                  1.0   1792.9      0.8
licenses of the public fixtures (achates licenses check) ok                  2.9   1792.9      2.3
gradle daemons                               accounting            -        -     88.8
the gate's own shell                         accounting            -        -     92.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     93.3  took   0.8  cpu   0.9  factor 1.07
  at    114.2  took   1.0  cpu   1.0  factor 1.19
  at    135.3  took   2.2  cpu   0.9  factor 1.16
  at    157.5  took   1.8  cpu   0.9  factor 1.12
  at    179.3  took   0.9  cpu   0.9  factor 1.08
  at    200.3  took   1.7  cpu   0.9  factor 1.11
  at    222.1  took   1.1  cpu   0.9  factor 1.08
  at    243.2  took   1.2  cpu   0.8  factor 1.05
  at    264.4  took   1.1  cpu   0.9  factor 1.11
  at    285.6  took   1.9  cpu   0.9  factor 1.15
  at    307.5  took   1.8  cpu   0.9  factor 1.08
total FAILED wall=332.0 budget=600 limit=1800.0 C=1056.0 f=1.00 judged=1056.0 Q=4/1 S=2400.0
```

## Commit validation

After the final STATUS edit, the required once-only foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
passed, exit 0, W2.485 s (shell user0.764/sys0.073 s, excluding the
Gradle daemon's CPU). Log: `m6-t4b-lane-t/root-leaf-plants.log`.
No MutationNativeTraceTest failure was observed.
The ordinary pre-commit hook remains enabled and runs `make t0`;
no bypass.

Foreground `make t0` passed before committing, exit 0: W5.9/60 s,
limit180 s, C7.2/f1.00, judged7.2/240 CPU s, Q4/1, every row ok
(the Gradle row memoized; no fixture or result affected by these records).
Output: `m6-t4b-lane-t/t0-leaf-plants.log.gz`. The normal commit hook
runs `make t0` again.
