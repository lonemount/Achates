# M5-T2c F4 resume: stopped at the requested T0 limit

2026-10-09, builder-trusted, HEAD `2d9f0b69`. The operator's interrupted
session left `Lifter.java`, `TypeAnalysis.java`, `RefusedCallAnalysisTest.java`
and a task claim in `STATUS.md` uncommitted. This resume changes no
implementation, fixture or review document. The person explicitly required
an immediate foreground T0 and at most one budget-only retry, then a stop
without committing if that retry also exceeded its budget.

Both foreground invocations exited 2 from make solely over their budgets.
No test failure was reported. The first invocation's Lean build passed;
the Gradle step completed in neither invocation. During the retry,
`/proc/loadavg` read `66.70 76.89 65.89`. No budget, count, comparison or
file visibility was changed. No warming command, third T0, gate or
acceptance command was run. These are incomplete test runs, not passes.

First foreground `make t0`:

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  5.5        -        -
gradle test (excluding deep, gate)           OVER BUDGET        51.3     51.0      0.0
lake build AchatesExec                       ok                  0.1     54.3      0.0
total                                        FAILED, over budget     61.9     60.0
make: *** [Makefile:19: t0] Error 1
```

Immediate foreground retry:

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.9        -        -
gradle test (excluding deep, gate)           OVER BUDGET        51.9     51.8      0.0
total                                        FAILED, over budget     62.6     60.0
make: *** [Makefile:19: t0] Error 1
```

Neither reached CLI install, fixture lint/build/list, affected golden
comparison or affected smoke comparison as a completed tier step.

## Specification and API inspection so far

Read `docs/ir-spec.md` L12, 7.1 and E2(3), and review round 2's F4.
L12 preserves an already refused method's reasons regardless of whether
its class verifies. E2(3) needs the operand analysis type for arraycopy;
without a unique supported primitive-array type the call stays unknown.
The failed optional lookup must supply no partial frames. The prior
round-1 note's statement that this lookup inherits the tool-failure rule
is the error identified by F4, not a rule to preserve.

Downloaded and inspected the pinned [ASM 9.10.1 analysis source archive](https://repo.maven.apache.org/maven2/org/ow2/asm/asm-analysis/9.10.1/asm-analysis-9.10.1-sources.jar)
outside the worktree, specifically `Analyzer.analyze`, `findSubroutines`,
`findSubroutine`, `merge` and `Frame.merge`. Subroutine discovery marks
visited instruction indices and tracks subroutine entries by label.
Switch default traversal recursively calls `findSubroutine`, so deep
defaults can exhaust the Java stack despite its visited-index checks.
The dataflow queue adds an instruction again when its frame or subroutine
changes; frame merging rejects different stack heights. Establishing
termination for this project's interpreter, especially legacy subroutine
merges, still needs the full audit; these observations alone are not its
proof.

The carried-over repair discards failed/cross-check-disagreeing analyses,
records that the optional lookup was attempted, guards missing/short
frames, and compares the six supported array descriptors directly.
Its module regressions have not been verified in this resume. Finish the
throwing/termination audit, including `StackOverflowError` and
`OutOfMemoryError` handling and the deep-switch test, before declaring the
repair complete. Then run module tests and the unchanged
`tests/fixtures/review/M5-T2c/run.sh` (F4 is section 9), required validation
and a passing T0 before any commit. Reviewer round 3 is the last round;
the planned triage dry run and activation remain separate later steps.
