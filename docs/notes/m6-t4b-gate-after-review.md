# M6-T4b — lane-T gate after the reviewer compatibility step

2026-10-19, builder-trusted, on `4fc94e29`, continuing `7b0f6257` and
`m6-t4b-lane-t.md`. The reviewer compatibility step is committed; its
record, F1 and F2 and their pins remain unchanged for round 1.

## Resources and commands

The first command checked `nproc` (4) and `cpuset.cpus.effective`
(`0,2,4,6`), both as required. `cpu.max` is `400000 100000` and
`memory.max` is `7516192768` (7 GiB). No other timed command ran beside
the gate in this session. No source, fixture, golden, input count, budget,
CPU share, wall limit or hook changed.

The one foreground `make gate` started at `2026-10-19T18:08:42Z` with
load `6.06 4.78 4.87`. Read-only progress samples were `7.45 5.58 5.15`
at 18:10:46Z and `12.00 7.57 5.89` at 18:12:05Z; the post-gate sample
was `9.86 8.12 6.26`. The gate finished and returned **exit 2**:
W290.4/600 s (limit 1800), C907.5, f1.02, judged882.7/2400 CPU s,
Q4/1. This is a real failed row, not a budget-only result or a limit end.
There was no rerun.

The earlier module tests (1,618 regular tests, no failures/errors/skips)
and R6 planting command (all eight paths) remain the passing acceptance
records in `m6-t4b-lane-t.md`; they were not repeated. This gate passed
the Gradle build, generated-code build, quick conformance and quick
differential. The previously red `review/M2-T1e` now passed, as did
`review/M2-T1d`, `review/M2-T3b`, `review/M3-D2spike` and this task's
`review/M6-T4b` set.

## New blocker: a mutation patch's context

The sole failed row is `review fixtures: M5-F3b`, exit 1, W32.0 s,
C23.1 s. Check 2 reports:

```text
FAIL own-statics-array-write-local-alias-missed: the patch does not apply: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:784
FAIL tools/Plant6.java
M5-F3b review set: 1 FAIL
```

Read-only inspection of `review/M5-F3b/tools/Plant6.java` shows that it
copies the named source files into scratch, then uses `git apply` on
`mutation/patches/own-statics-array-write-local-alias-missed.patch` before
compilation. That patch's third hunk includes the context line
`flow(types.get(x), types.get(y.name()), line);`. The checked narrowing
implementation necessarily made that line
`if (!narrow) flow(types.get(x), types.get(y.name()), line);` in
`assignLoad`. The context therefore no longer matches. The patch has
five hunks, and its intended local-copy change still has to preserve the
checked narrowing rule; changing trusted code back to suit the patch is
not an acceptance repair.

The mutation patch is outside builder-trusted's allowlist; the reviewer's
fixtures and their changed-line/plant pins also belong to another role.
Next is a compatibility step by their owners to port the plant without
changing its declared fault or weakening its assertions, and check the
dependent set. No mutation patch or reviewer fixture was edited here.

The gate cancelled `review/M3-T6`, `review/M6-P1-f1` and determinism;
later queued checks did not run. It did not complete the milestone gate.
No new MutationNativeTraceTest failure was observed.

M6-T4b stays in Tasks in progress with this blocker. There is no Done
transition or round-1 request. Both reviewer-step records, F1 and F2
remain for round 1. No affected deep ran here: its affected deep is a
stack's (M6-W<n>), under decision M6-runs item 1(a).

Full output: `m6-t4b-lane-t/gate-after-review.log.gz`. The complete table
follows. Before the STATUS record commit, the required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W2.542 s. Log: `m6-t4b-lane-t/root-after-review.log`.
The normal pre-commit hook's `make t0` decides the record commit.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  1.6   1797.3      1.7
achates fixtures lint                        ok                  0.3   1794.6      0.4
achates fixtures build                       ok                  0.9   1794.2      1.8
achates fixtures list                        ok                  0.4   1793.3      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1792.8      0.0
mutation runner self-test                    ok                 28.2   1792.7     51.8
deep verdict judge self-test                 ok                  0.5   1764.4      1.1
make check-promise                           ok                  0.0   1763.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
review fixtures: M5-F3b                      FAILED (1)         32.0   1548.0     23.1
gradle build                                 ok                185.5   1794.6      3.6
review fixtures: C1-codecache-f1             ok                 35.5   1660.3     25.3     1.15     21.9       68/33ms
review fixtures: M1-S1                       ok                 12.5   1624.6     11.0     1.09     10.1         5/1ms
review fixtures: M1-T1a                      ok                 13.1   1673.6     12.3     none     12.3        16/5ms
review fixtures: M1-T1d                      ok                 12.9   1628.8     15.0
review fixtures: M1-T2                       ok                  7.8   1560.3     10.9     none     10.9         2/1ms
review fixtures: M1-T6                       ok                 21.8   1589.1     20.9     1.25     16.6        12/6ms
review fixtures: M2-T1a                      ok                 42.9   1603.4     41.1
review fixtures: M2-T1c                      ok                  6.9   1567.2      7.1     none      7.1         2/1ms
review fixtures: M2-T1d                      ok                 35.8   1677.7     38.5
review fixtures: M2-T1e                      ok                 27.4   1701.1     35.5
review fixtures: M2-T2a                      ok                 10.9   1587.0     11.9     none     11.9        11/6ms
review fixtures: M2-T2b                      ok                 19.6   1608.9     22.7     1.11     20.3        13/4ms
review fixtures: M2-T3b                      ok                 19.5   1701.1     21.2     1.05     20.1         7/1ms
review fixtures: M3-D2spike                  ok                 26.6   1548.6     24.4     1.13     21.5         5/1ms
review fixtures: M3-T12                      ok                 43.6   1581.7     13.0     1.25     10.3        10/5ms
review fixtures: M3-T13a                     ok                 38.0   1641.6     26.8     1.09     24.5       28/13ms
review fixtures: M3-T4a                      ok                 27.7   1576.0     24.9     1.25     19.8         6/3ms
review fixtures: M3-T6                       cancelled             -        -        -
review fixtures: M5-T1-f1                    ok                 28.5   1615.8     24.4     1.09     22.3        13/4ms
review fixtures: M5-T2c                      ok                 30.0   1611.9     26.4     1.11     23.6        20/9ms
review fixtures: M6-P1-f1                    cancelled             -        -        -
review fixtures: M6-T4b                      ok                 11.4   1560.3     10.5     1.40      7.5         3/1ms
build of generated code                      ok                 30.8   1701.1     39.2
conformance --profile quick                  ok                  3.7   1681.6      3.9
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 41.1   1670.1     83.2
coverage rule (achates coverage)             ok                  1.1   1792.8      0.9
licenses of the public fixtures (achates licenses check) ok                  3.0   1792.8      2.3
gradle daemons                               accounting            -        -    103.6
the gate's own shell                         accounting            -        -    164.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.02
  at     98.8  took   0.8  cpu   0.8  factor 1.05
  at    119.6  took   1.3  cpu   0.9  factor 1.13
  at    141.0  took   1.4  cpu   0.9  factor 1.15
  at    162.5  took   1.7  cpu   1.0  factor 1.28
  at    184.3  took   0.9  cpu   0.9  factor 1.09
  at    205.3  took   1.1  cpu   0.9  factor 1.11
  at    226.5  took   1.3  cpu   1.0  factor 1.25
  at    247.8  took   1.5  cpu   1.1  factor 1.40
  at    269.3  took   1.3  cpu   0.9  factor 1.13
total FAILED wall=290.4 budget=600 limit=1800.0 C=907.5 f=1.02 judged=882.7 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1

real	4m51.094s
user	13m16.769s
sys	1m58.724s
```
