# C2-T1k — manifest ids of skipped rows

2026-11-18, builder-trusted, branch `C2-T1k` from `bd267e1d5`, lane S1
(cores 12 to 15, 16 GB). Implements decision "C2-T1i", items 1 and 2,
and `docs/naming.md`, "Kernel replay in the validation check (M12-T9)".

The [Lean reference, do-notation syntax](https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/)
states that `continue` skips the remainder of the enclosing loop's body and
advances to its next iteration. The pinned Lean 4.34.1 parser's `doContinue`
documentation in `src/lean/Lean/Parser/Do.lean` describes the same operation.
Thus a guard placed directly after the `REJECTED` branch runs on every
non-skipped row, before status admission and before any `Method` is built.

`readMethods` still reads the id and checks duplicates before reading status.
It records a rejected id in `ids`, so a repeated rejected id still refuses
at `manifest.duplicate`. That refusal uses the unchanged `refuse` renderer:
each line-control character in its method field becomes `?`. The guard is
the only production-code change. Accepted ids still refuse at `input.schema`,
as do control-containing ids with an unknown status.

The existing accepted-id self-test keeps its throw and exact expected line
and gains the explicit `ACCEPTED` status. New cases use one rejected id with
U+000A, U+0085, U+2028 and U+2029: reading it yields no methods, repeating it
refuses with `a????b` as the method field, and giving it status `UNKNOWN`
refuses at `input.schema`. Goldens, fixtures, catalog entries and patches
are unchanged.

Validation on machine `achates`, lane S1 (`Cpus_allowed_list: 12-15`, 16 GB):

- `bash scripts/tv-check.sh --self-test`: exit 0. The input tests built
  successfully, as did the cold proof library (286 jobs). The wrapper's
  planted statement and kernel refusals were recognized as expected.
  The program reports 22 plants and 22 honest forms, and the replay tests
  report 17 package variants plus the N-level plants and suite sets.
  Log: `build/C2-T1k/self-test.log` (first output file created 11:56:07 UTC;
  final output 12:33:34 UTC, including the cold build).
- `bin/achates fixtures build --out build/fixtures`: exit 0, 2,280 built,
  0 errors; 6.87 s wall, 8.21 s user, 0.95 s system.
  Log: `build/C2-T1k/fixtures-build.log`.
- `bash scripts/tv-build.sh --fixtures '*/spec/UnsupNelDetail*'`: exit 0,
  4 packages, 0 accepted methods, 0 theorems, 0 failures, 0 memoized;
  369.66 s wall, 409.75 s user, 30.14 s system. Library replay passed:
  15,696 declarations of 214 modules, 324 unsafe or partial not added,
  106 duplicate theorems checked and dropped. No later-phase refusal.
  Log: `build/C2-T1k/four-packages.log`.

The first implementation `make t0` reached its 180 s limit in the cold Gradle
step without reporting a test failure: Gradle `OVER LIMIT` at 158.3 s,
total wall 180.7 s, C=560.5, f=1.00, judged=560.5, Q=4/1, S=240.0,
host load 8.59 (`build/C2-T1k/implementation-t0.log`). Applied the brief's
cold-build procedure, running the exact `gradle_and_cli` array from
`scripts/gate.sh`, with argument `test`, in the foreground:

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

Exit 0, 345.59 s wall (`build/C2-T1k/gradle-warm.log`). The t0 retry passed:
wall 15.3 s, C=35.1, f=1.00, judged=35.1, Q=4/1, S=240.0
(`build/C2-T1k/implementation-t0-retry.log`).

The implementation is committed as `128ca2863`; its normal hook t0 passed
(11.8 s). Then:

- `bin/achates mutate --targets tvcheck --check-patches --with-waiting`:
  exit 0, 19 distinct catalog ids, each with status `applies, builds`.
  The id set was compared with
  `python3 tests/fixtures/review/M3-T18/tools/checkpatches.py --lean-patch-ids .`;
  no missing or duplicate id. Wall 2,458.55 s,
  user 3,043.65 s, system 190.46 s. The command first builds its control
  once, then copies that build for each patch; the first line's 1,601 s
  includes that cold control build. Logs: `build/C2-T1k/patches.{log,err,time}`.
  Standard error is the single snapshot line:
  `71638129286de8f1a958e25b4d8f3f6e91138ca4a7f989aab77912bda80cb106`.
- `bash scripts/lake.sh build conformance`: exit 0, 64 jobs, 0.16 s wall
  (prerequisite of the impact sets). Log: `build/C2-T1k/conformance.log`.

The review-set impact search on `128ca2863` was exactly:

```sh
grep -lE 'tv-check|tv-build|TvCheck' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

Its matching files name `C2-T2c`, `M12-T6a`, `M12-T7b`, `M12-T7c`,
`M12-T7d`, `M12-T7e`, `M12-T7g`, `M12-T7h`, `M12-T9`, `M3-T18`.
The literal glob also supplies directory operands: grep exits 2 with
`Is a directory` for those, while retaining the matching-file list
(`build/C2-T1k/impact-paths.txt`, `impact-grep.err`). Every set supports
`run.sh .`; all except `M12-T6a` also support `run.sh --deep .`.

The same grep on the impact run's head, `fe75501c4`, found the same ten sets
(`build/C2-T1k/impact-run-{head,paths,sets}.txt`). Trusted files equal
`128ca2863`'s. Commands are `bash tests/fixtures/review/<set>/run.sh .`
(basic) and `bash tests/fixtures/review/<set>/run.sh --deep .` (deep).
They run in two foreground groups, `C2-T2c` and the other nine sets, within
the same lane's resources, with no case filter. Logs are
`build/C2-T1k/impact/<set>-<mode>.log`; exits are
`build/C2-T1k/impact-{c2,other}.tsv`.

Final result: all nineteen impact commands complete, every exit 0, no red set.
`C2-T2c --deep` checked every patch against all 28 witnesses: every change
and unchanged verdict matched its pin. `M12-T7c --deep` includes the honest
proof-suite copy (nine models, 54 validated) and the planted routes.

| Set | Mode | Wall s | User s | System s |
|---|---|---:|---:|---:|
| C2-T2c | basic | 0.06 | 0.03 | 0.02 |
| C2-T2c | deep | 5164.66 | 3884.39 | 1805.41 |
| M12-T6a | basic | 54.49 | 55.47 | 8.44 |
| M12-T7b | basic | 9.56 | 9.72 | 3.36 |
| M12-T7b | deep | 439.79 | 400.74 | 82.34 |
| M12-T7c | basic | 51.64 | 47.29 | 15.29 |
| M12-T7c | deep | 4158.94 | 4068.92 | 316.80 |
| M12-T7d | basic | 31.60 | 31.83 | 6.66 |
| M12-T7d | deep | 348.91 | 320.35 | 79.51 |
| M12-T7e | basic | 23.37 | 20.12 | 9.15 |
| M12-T7e | deep | 3144.27 | 3021.73 | 279.92 |
| M12-T7g | basic | 29.52 | 26.31 | 7.65 |
| M12-T7g | deep | 448.11 | 676.84 | 79.45 |
| M12-T7h | basic | 15.07 | 8.60 | 5.09 |
| M12-T7h | deep | 115.60 | 85.02 | 43.50 |
| M12-T9 | basic | 82.87 | 59.23 | 21.02 |
| M12-T9 | deep | 2828.18 | 2845.18 | 126.47 |
| M3-T18 | basic | 1.80 | 0.18 | 0.16 |
| M3-T18 | deep | 16713.70 | 23181.59 | 1632.73 |

`M12-T9 --deep` reports zero differences across 342 files and 59,074
constants; the product replay matches the census (57,973 declarations of
341 modules, 558 unsafe or partial not added, 279 duplicate theorems
checked and dropped).

Final command: `bash tests/fixtures/review/M3-T18/run.sh --deep .`. The earlier
session ended while it was running, and the container ended that run;
none of that incomplete command counts. Resumed on `fe4882285` at
2026-11-18 20:16:32 UTC, with the same trusted files. The specified impact
grep repeated there finds the same ten sets
(`build/C2-T1k/impact/resume-{head,paths,sets}.txt`).
The replacement run uses the instructed `setsid nohup` launch, with its PID
saved to `build/C2-T1k/impact/m3-t18-deep.pid`; a foreground parent waited for
that exact PID and captured its exit and Bash wall/user/system timings.
Output is `build/C2-T1k/impact/m3-t18-deep.log`. The session remained active
through the command and its scratch cleanup. It ended at 2026-11-19
00:55:04 UTC with exit 0; its timings are the final table row above.
The log is 14,889 bytes, SHA-256
`8a8919813e6a49be213f394c4cf5321feb76db4d6a1f255e103619b2ce2002a3`.
The raw log remains under `build/`, outside git.

The lines that decide:

```text
checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)
dumps: 0 failure(s)
M3-T18 review set: all ok
```

The runner's exit 1 is the judge's pinned result of the six Java-patch
entries, not the review set's exit (0). Its judge reports no failure;
every Lean-patch line has the required `applies, builds` form. The dump
checks and all ten attribution rows passed. No fixture, patch, catalog
entry, comparison or trusted source changed during this resumed session.

The resumed session's `make t0` passed, exit 0: tier wall 16.6 s,
C=16.4, f=1.00, judged=16.4, Q=4/1, S=240.0; no step failed or reached
its limit. Bash timings: 17.616 s wall, 14.737 s user, 5.459 s system.
Logs: `build/C2-T1k/resume-t0.{log,time,exit}`. The commit also goes through
the normal hook's required t0.

Everything before the gate and review is met. Next: the single `make gate`
on lane T with nothing timed beside it; record its result, then request
the review as `plan/C2-tasks.md` specifies. The gate and review remain
deferred to the later session, as instructed; the task stays in progress.


## Gate session — 2026-11-19 (blocked before review)

Resumed on `c6f4a15cc`, lane T (cores 0,2,4,6, 16 GB). The initial tree
was clean. `git rev-list --left-right --count HEAD...main` returned `6 0`
both before and after the gate, so no merge was needed. The exact impact
search repeated on that head still found the same ten sets; all earlier
acceptance and impact results stand. No implementation or fixture changed.

Foreground command, with no terminal:

```sh
setsid -w make gate </dev/null >build/gate-1.log 2>&1; echo rc=$?
```

Exit 2. This is a real failure, not an over-budget-only gate: `gradle build`
failed at `:frontend:lift:test` (869 tests, 1 failed), and the pool cancelled
`proofs`, review/M12-T7c and the generated-code build. No step reached the
1,800 s limit or a set cap. The tier's wall was 1,013.9 s, C=3,154.5,
f=1.00, judged=3,151.3, Q=4/1, S=2,400.0; the budget overrun does not
excuse the failed test. The operator's untimed run used other host cores;
observed 1-minute host loads included 10.94 at preparation, 25.99 during
Gradle, and 19.93 later.

The failing report is
`frontend/lift/build/test-results/test/TEST-achates.lift.RefusedCallAnalysisTest.xml`:

```text
achates.lift.RefusedCallAnalysisTest: 18 tests, 1 failure, 0 errors
[1] stack: 8.049 s
org.opentest4j.AssertionFailedError: the refused caller did not finish ==> expected: <true> but was: <false>
at app//achates.lift.RefusedCallAnalysisTest.refusedRecordsAreIdenticalInDefaultAndExhaustedAnalysisJvms(RefusedCallAnalysisTest.java:339)
869 tests completed, 1 failed
Execution failed for task ':frontend:lift:test'.
BUILD FAILED in 16m 31s
```

Owner: **builder-trusted, the outstanding C2-T1f follow-up** under
STATUS.md's "Blockers" (`docs/notes/c2-t1f.md`, "For the trusted builder").
`RefusedCallAnalysisTest.java:339` waits 8 seconds for a child JVM;
C2-T1f already calls for one `@Tag("solo")` under its existing `@Tag("fast")`
and the corresponding tag in `LibraryExceptionsTest.java`. Neither tag is
part of C2-T1k's listed paths (`plan/C2-tasks.md`, "C2-T1k"). The gate failure
is not the brief's MutationNativeTraceTest-only exception. No timeout,
comparison, tag, test or code was changed here; no gate retry and no review
request. Stop at this finding as the session brief requires. The task
remains under Tasks in progress.

Full gate table:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1798.9      0.0
lake callers (scripts/lake.sh --census)      ok                  2.9   1798.9      1.9
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  2.1   1793.2      2.2
achates fixtures lint                        ok                  0.4   1790.6      0.6
achates fixtures build                       ok                  1.9   1790.1      2.8
achates fixtures list                        ok                  0.6   1788.2      0.8
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.7   1787.5      0.6
semantics sentence citations                 ok                  0.4   1786.7      0.2
deep verdict judge self-test                 ok                  0.9   1786.3      1.3
make check-promise                           ok                  0.0   1785.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2   1794.1      0.1
mutation runner self-test                    ok                 80.2   1786.3     81.1
gradle build                                 FAILED (1)        991.8   1790.6      1.3
proofs                                       cancelled             -        -        -
review fixtures: M12-T7c                     cancelled             -        -        -
review fixtures: M12-T7m                     ok                 77.2    890.6     25.7     1.00     25.5       66/43ms
review fixtures: M12-T9                      ok                222.3   1212.6     59.1     1.00     59.0     190/152ms
review fixtures: M8-T5n                      ok                205.6   1424.7     53.1     1.13     46.6     288/206ms
review fixtures: M8-T7-r5                    ok                 97.3    989.9     58.7     1.11     52.9       96/64ms
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.1   1787.5      1.1
licenses of the public fixtures (achates licenses check) ok                  3.2   1787.5      2.7
gradle daemons                               accounting            -        -   1334.6
the gate's own shell                         accounting            -        -   1525.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.4  factor 1.70
  at    375.3  took   2.0  cpu   1.0  factor 1.25
  at    397.4  took   2.2  cpu   1.1  factor 1.32
  at    419.6  took   3.6  cpu   1.6  factor 2.00
  at    443.4  took   4.6  cpu   1.8  factor 2.21
  at    468.1  took   3.2  cpu   1.1  factor 1.36
  at    491.4  took   3.0  cpu   1.1  factor 1.31
  at    514.8  took   4.3  cpu   1.5  factor 1.85
  at    539.2  took   3.0  cpu   0.9  factor 1.13
  at    562.3  took   2.0  cpu   0.9  factor 1.16
  at    584.3  took   2.2  cpu   0.9  factor 1.10
  at    606.6  took   1.8  cpu   0.8  factor 1.00
  at    628.5  took   2.5  cpu   1.1  factor 1.32
  at    651.1  took   2.9  cpu   1.0  factor 1.25
  at    674.0  took   5.7  cpu   1.9  factor 2.28
  at    699.8  took   2.6  cpu   1.6  factor 1.90
  at    722.4  took   3.4  cpu   0.8  factor 1.00
  at    745.8  took   3.6  cpu   0.8  factor 1.05
  at    769.9  took   1.7  cpu   0.9  factor 1.08
  at    791.8  took   1.9  cpu   1.1  factor 1.31
  at    813.7  took   3.5  cpu   1.8  factor 2.15
  at    837.3  took   3.5  cpu   1.7  factor 2.06
  at    861.0  took   6.9  cpu   1.5  factor 1.86
  at    887.9  took   2.6  cpu   0.9  factor 1.11
  at    910.6  took   5.0  cpu   0.8  factor 1.04
  at    935.6  took   1.7  cpu   0.8  factor 1.00
  at    957.4  took   1.7  cpu   1.0  factor 1.29
  at    979.1  took   1.9  cpu   1.1  factor 1.36
  at   1001.1  took   2.8  cpu   1.8  factor 2.15
  at   1013.9  took   1.0  cpu   1.4  factor 1.70
total FAILED wall=1013.9 budget=600 limit=1800.0 C=3154.5 f=1.00 judged=3151.3 Q=4/1 S=2400.0 (wall over the budget)
```

Raw evidence: `build/gate-1.log`, 341,269 bytes, SHA-256
`5981c184436043d14ebae050032eea893cc219d8c01759b7237a05d3410cc871`; outside git.

The failure-record session's `make t0` passed, exit 0
(`build/C2-T1k/gate-record-t0.log`). Gradle was memoized. The census
finished in 84.9 s (2.0 CPU s); no step failed or reached its limit.

```text
total ok wall=92.2 budget=60 limit=180.0 C=16.5 f=1.02 judged=16.2 Q=4/1 S=240.0 (wall over the budget)
```

The record commit goes through the normal hook's required t0.

## C2-T1f follow-up folded into C2-T1k — 2026-11-19

Resumed on `d6e44627c`, lane S1 (cores 12 to 15, 16 GB).
C2-T1f's follow-up (Blockers), folded into C2-T1k by the operator; frontend/lift/src/test/java/achates/lift/{LibraryExceptionsTest,RefusedCallAnalysisTest}.java.
Each class gains exactly one `@Tag("solo")` line immediately under its
existing `@Tag("fast")`. This implements the Blockers entry and
`docs/notes/c2-t1f.md`, "For the trusted builder"; that entry is removed
in the same commit. The gate's existing source-based split check reads
the new tags when the gate runs next.

Foreground validation:

```sh
./gradlew :frontend:lift:test --tests achates.lift.LibraryExceptionsTest --tests achates.lift.RefusedCallAnalysisTest
make t0
```

Targeted command: **exit 0**, summary `BUILD SUCCESSFUL in 48s`;
`33 actionable tasks: 4 executed, 29 up-to-date`.
JUnit XML: `LibraryExceptionsTest` 5 tests and `RefusedCallAnalysisTest`
18 tests; zero failures, errors or skips in either class.
Bash timing: 48.936 s wall, 1.409 s user, 0.140 s system (Gradle daemon
CPU is not included). Log: `build/C2-T1k/solo-targeted.log`; exit and
timing: `solo-targeted.exit`, `solo-targeted.time`.

`make t0`: **exit 0**, every step ok; Gradle 80.5 s, no cold-build
retry needed. Log: `build/C2-T1k/solo-t0.log`; exit: `solo-t0.exit`.

```text
total ok wall=95.7 budget=60 limit=180.0 C=78.2 f=1.00 judged=78.2 Q=4/1 S=240.0 (wall over the budget)
```

Commit through the normal hook with subject
`C2: lift: the two child-JVM classes tagged solo (C2-T1f's follow-up) (gate next)`.
Gate on T and the review remain for the next session.


## Gate after the folded follow-up — 2026-11-19

Resumed on `dd9e93988`, lane T (cores 0,2,4,6, 16 GB). Initial
tree clean; `HEAD...main` returned `8 0` before and after. No merge. The
required impact grep still finds the same ten sets (22 matching files);
all prior acceptance and 19 impact commands stand.

Foreground command, without a terminal:

```sh
setsid -w make gate </dev/null >build/gate-2.log 2>&1; echo rc=$?
```

Returned **2** at the **1,800 s wall-clock limit**. This gate **counts under
CLAUDE.md's busy-host rule**: every completed step is ok; no test failed and
no review set exceeded its cap. The limit ended `build of generated code`
while its package builders were still progressing on the busy host. It is
not an over-budget-only completion, and it is not rerun.

The table has 215 rows: 212 ok
(89 memoized), one `OVER LIMIT`, and two
`not started`. `diff --profile quick, fixtures + generated` and
`evidence --all` did not start. The post-pool child-JVM solo step was not
reached and has no row in this table. The earlier targeted validation of
both newly tagged classes remains the recorded test of the folded change.
The merge gate must finish its steps under CLAUDE.md's separate merge rule.

Progress evidence: at 2026-11-19 08:23:06 UTC, generated-code's persistent
`xargs` worker had three new package builders and three Lake/Lean children
(PIDs 535158/535465, 535366/535434, 535448/535469). These had just started
while earlier package workers had completed. `scripts/build-generated.sh`
219–246 captures the whole parallel `xargs` result before printing its
summary; its empty step output was therefore not evidence of a stall.
Other review sets also completed and changed throughout the last minutes.
Observations: `build/C2-T1k/gate-2-progress.tsv` and
`build/C2-T1k/gate-2-generated-processes.txt`. Observed 1-minute host loads
included 16.22 during the run and 14.10 at the limit; the operator's untimed
run used other host cores.

Result lines:

```text
gradle build                                 ok                763.4   1794.4      4.0
proofs                                       ok               1211.7   1568.7    712.7
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
total FAILED, wall-clock limit wall=1800.4 limit=1800 C=6725.3 f=1.06 judged=6338.6 Q=4/1 S=2400.0 tier=gate host-load=14.10
```

Full table: `docs/reviews/C2-T1k.md`, "Gate after the follow-up".
Raw log `build/gate-2.log`: 330,972 bytes, SHA-256
`f7f4d09b92d5fce025714fbd0ef7e050f460fcb825cf18e0c523baa1ed2d56ea`; not committed.
Every tier process ended before continuing. The review is requested; the
task stays under Tasks in progress for the reviewer.

Pre-commit `make t0`: **exit 0**, all steps ok
(`build/C2-T1k/review-t0.log`):

```text
total ok wall=6.7 budget=60 limit=180.0 C=8.7 f=1.23 judged=7.1 Q=4/1 S=240.0
```

Commit through the normal hook as `C2: tvcheck: request the review`.
