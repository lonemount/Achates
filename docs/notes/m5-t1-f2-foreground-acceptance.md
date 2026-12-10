# M5-T1-f2 — foreground deep acceptance and scale scope stop

Builder-trusted, 2026-10-09. Continuation from `7e48dd17`; trusted implementation `6e86250b`, round 1 approval `8476224f`, base `e48f4c31`. The person explicitly authorized one new whole foreground invocation after the earlier 590-second launch/wait interruption. The reviewer file was preserved byte for byte from `7e48dd17`.

## One foreground invocation

Started 2026-10-09 10:34:09 UTC; completed 12:15:03 UTC. Command-runner exit 2; tier total **FAILED, 6,034.1 s**. Full output: `/tmp/m5-t1-f2-foreground-4Pcp3x/deep.log`.

```sh
set -o pipefail
AFFECTED=1 make deep 2>&1 | tee /tmp/m5-t1-f2-foreground-4Pcp3x/deep.log
```

One command was launched in one tool call. The same command session remained open until its final exit and table. Tool session polls read that command's output; no separate wait shell, `nohup`, outer background job, intermediate shell timeout, whole-tier retry or targeted test retry was used. Read-only process/report diagnostics did not replace or end the owning foreground shell.

Resources: `cpu.max = 400000 100000` (4 CPUs), `cpu.weight = 532` (priority), `memory.max = 10737418240` (10 GiB). The 1-minute host load read 14.17 before launch and 7.30 at 11:40:53. No limit, budget, profile, seed override, comparison or input count changed.

## Passing checks

Every completed check before the scale row passed. The gate portion returned without a failure or cap overrun. Goldens remained byte identical: 1,664 IR documents, 1,664 manifests and 8,320 Lean modules. Quick differential: 11,414 of 11,414 methods pass, 2,346,688 rows, zero mismatches/errors, all comparisons memoized. Evidence: 10,773 of 10,773 methods pass; all 1,664 evidence files equal. JDK closure, determinism, generated-code build, review sets, quick conformance, coverage, licenses and quick near-miss passed.

Affected Gradle deep tests passed in **4,457.1 s**. Fresh XML reports from this invocation record **80 tests**, zero failures/errors/skips:

| Module | Tests | Failures | Errors | Skips |
|---|---:|---:|---:|---:|
| cli | 7 | 0 | 0 | 0 |
| emit | 8 | 0 | 0 | 0 |
| lift | 4 | 0 | 0 | 0 |
| structure | 61 | 0 | 0 | 0 |

Affected deep conformance passed in **0.9 s**, selecting 0 of 91 operations for this change. Affected deep differential passed in **997.7 s**: 2,571 methods in 15 generated units, all pass, **11,540,283 rows**, zero mismatches, timeouts, not-modeled results or errors, no comparisons memoized.

The structure worker reported a nonfatal full-code-cache diagnostic at worker elapsed 3,149.519 s: 49,152 KB total, 49,151 KB used, compiler disabled. All structure deep tests passed. No JVM flag was changed. This is evidence for the existing M5-T8 task, not a test failure.

## Red row, owner and stop

After the passing affected differential, `scripts/gate.sh` selected `generator at scale (9999 programs, fresh seed)` because the affected unit list includes generated units. It started `scripts/gen-step.sh`, PID 373720, seed 20261009, 9,999 programs, chunk 25, under `ionice -c 3 nice -n 19`.

`plan/M5-tasks.md`, "Every task", says: **"Its step `generator at scale (9999 programs, fresh seed)` is never a task's (decision "M4-decide", item 3): record it as not run."** The referenced M4-T2a activation (`docs/notes/m4-t2a-step5-eighth.md`, "Scale exclusion") used the documented `ACHATES_CLI` override to exclude exactly that call before launching it and honestly retained its raw red scale row. This session missed that exclusion when launching the otherwise correct foreground command.

**Owner: builder-trusted session launch/scope handling.** This is a scope stop, not a product mismatch or a reviewer finding. Once discovered, the scale step was stopped using its documented interface, `kill -TERM 373720`. `scripts/gen-step.sh` terminated its run's process group, printed its resume instructions and returned **143**. The owning tier then finished normally with its final table and exit 2. No scale acceptance result is claimed; the scale step did start, so it cannot honestly be described as never launched.

The red row is **`generator at scale ... FAILED (143)`, 120.1 s**. The final table has no row for the 50-program near-miss suite: `step` does not start it once `FAILED` is set. It is **not run**, not passed. No standalone `make gate`, second deep invocation, missing-stage recovery run, implementation change, fixture change or golden change followed the red row. The person explicitly instructed this session to record a red row and its owner and stop.

## Final tier table, verbatim

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
install the achates command                  ok                  0.4     none      0.5
achates fixtures lint                        ok                  1.2     none      1.6
achates fixtures build                       ok                  3.5     none      7.3
achates fixtures list                        ok                  1.6     none      3.3
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  5.2     none      4.7
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 22.1     none      9.5
JDK model closure (35 roots)                 ok                 89.7     none     36.6
make check-roles                             ok                  2.5     none      0.3
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 33.2     none     26.9     1.08     24.8         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 72.9     none     38.5     1.00     38.3         0/0ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4                          ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 62.7     none     25.6     1.06     24.1         0/0ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok                 31.4     none      4.5     1.08      4.1         0/0ms
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok (memoized)       0.0        -        -
build of generated code                      ok                 85.1     none     90.9
conformance --profile quick                  ok                  8.6     none      9.8
determinism check (extract, lean twice, cmp) ok                192.1     none    224.0
near-miss quick (11 programs, all compilers) ok                  8.0     none      1.9
diff --profile quick, fixtures + generated   ok                127.6     none    147.9
evidence --all                               ok                 47.9     none    111.0
coverage rule (achates coverage)             ok                  5.1     none      4.3
licenses of the public fixtures (achates licenses check) ok                  6.1     none      5.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        ok               4457.1     none      5.5
conformance --profile deep --affected        ok                  0.9     none      0.9
diff --profile deep --affected               ok                997.7     none   2293.8
generator at scale (9999 programs, fresh seed) FAILED (143)      120.1     none    323.3
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    185.3  took   3.7  cpu   2.0  factor 1.00
  at    209.0  took   5.6  cpu   2.2  factor 1.11
  at    234.6  took   3.7  cpu   2.1  factor 1.06
  at    258.3  took   3.9  cpu   2.2  factor 1.11
  at    282.2  took   7.5  cpu   2.1  factor 1.08
  at    309.7  took  11.6  cpu   2.4  factor 1.22
  at    341.3  took   8.1  cpu   2.3  factor 1.15
  at    369.5  took   3.5  cpu   2.2  factor 1.09
  at    393.0  took   3.1  cpu   2.1  factor 1.05
  at    416.1  took   2.7  cpu   2.1  factor 1.04
  at    438.8  took   3.7  cpu   2.2  factor 1.13
total                                        FAILED           6034.1     none
```

## Affected deep differential, verbatim

```text
diff, profile deep
methods      pass    rows  mismatch timeouts    jvm ms  model ms  unit
166           166  744915         0        0    122698     23342  gen/javac/s1/c0000
173           173  776175         0        0    122800     23580  gen/javac/s1/c0001
173           173  780749         0        0    118332     24163  gen/javac/s1/c0002
177           177  798791         0        0    125047     23244  gen/javac/s1/c0003
168           168  746131         0        0    122162     26682  gen/javac/s1/c0004
166           166  744915         0        0    128055     22298  gen/ecj/s1/c0000
173           173  776175         0        0    127851     25250  gen/ecj/s1/c0001
173           173  780749         0        0    111125     23232  gen/ecj/s1/c0002
177           177  798791         0        0    138357     37270  gen/ecj/s1/c0003
168           168  746131         0        0    136916     33766  gen/ecj/s1/c0004
166           166  744915         0        0    135066     29461  gen/kotlinc/s1/c0000
173           173  776175         0        0    149438     32006  gen/kotlinc/s1/c0001
173           173  780749         0        0     91717     20795  gen/kotlinc/s1/c0002
177           177  798791         0        0     96790     20597  gen/kotlinc/s1/c0003
168           168  746131         0        0     93197     22864  gen/kotlinc/s1/c0004
2571 method(s) in 15 unit(s): 2571 pass, 0 fail, 0 not modeled, 0 error(s); 11540283 row(s), 0 mismatch(es); 0 memoized
```

## Where to continue and what changed since approval

M5-T1-f2 stays under "Tasks in progress". All affected module deep tests and affected deep conformance/differential now have passing results. The remaining task checks are the **50-program near-miss suite** and the requested **standalone `make gate`**. Do not repeat the passing heavy checks or resume the 9,999-program scale run as this task. A continuation must settle the explicit scale exclusion and the red-stop instruction, then run only the missing checks; it cannot call this tier green or move Done from its current raw result.

Since approval `8476224f`, `7e48dd17` changed only `STATUS.md`, the acceptance/reader notes, and the review-file handoff. This session changes only `STATUS.md` and this new note. It preserves the review file from `7e48dd17` and changes no trusted implementation, fixture, golden, promise, comparison, budget or input count. Round 1 approval is retained.

Run tables are recorded here because `agents/paths.toml` excludes `docs/runs/**` from builder-trusted's allowlist. Triage can transcribe this complete table and the earlier tables into `docs/runs/M5.md`.

## Documentation commit checks

Explicit `make t0` passed in **10.8/60 s**, every step ok. Staged builder-trusted role-path and whitespace checks passed. The review file was compared byte for byte to `7e48dd17` and is unchanged. The pre-commit hook must also pass normally.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.3     54.0      0.4
achates fixtures lint                        ok                  0.6     53.6      0.8
achates fixtures build (--affected)          ok                  0.8     52.9      1.0
achates fixtures list                        ok                  1.1     52.0      1.2
golden IR and Lean of the fixtures (--affected) ok                  0.9     50.9      1.0
lake build AchatesExec                       ok                  0.1     56.2      0.0
achates diff --affected --profile smoke      ok                  0.5     49.9      0.6
total                                        ok                 10.8     60.0
```
