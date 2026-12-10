# M4-T2b: the checker for calls

Builder-trusted, 2026-10-06, branch `M4-T2b`. Authority: `docs/ownership.md` sections 1, 3 to 5.1, 8 and 9; PLAN sections 6.2, 6.3 and 7. No promise vocabulary or comparison changes.

## Reading the JVM and IR contracts

Inspected the Java SE 21 JVMS:

- [6.5, invokestatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokestatic): arguments become the new frame's locals; entry performs no narrow integer conversion.
- [6.5, invokespecial and invokevirtual](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokespecial): the receiver precedes the explicit arguments; virtual selection depends on the receiver's class, while constructor invocation is direct.
- [6.5, ireturn](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ireturn): byte, short and char results are narrowed by their conversions; boolean results retain the low bit.
- [4.9.2, structural constraints](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.9.2): constructor invocation requires an uninitialized receiver; a receiver created by `new` must invoke a constructor of its own class. An initialized instance cannot be initialized again.

The IR is the boundary: 3.3 and V-CALL-2 require one target, lifted in the same document; V-CALL-3 requires dispatch on an instance call. L34 establishes `exact` or `cha`; L19 and 3.2.3 establish narrow argument range. The checker relies on those lifter guarantees as ownership section 1 says. It does not redo bytecode dispatch or narrow range inference. The task brief's “call with two targets” is tested with two call nodes on opposite branches; a multiple-target node has no valid IR representation.

## Implementation

- `CallGraph.components`: iterative SCC walks of every call, including calls in dead code and outlines, then callee-first order. Component members have deterministic order. No recursion through the Java stack.
- `Summary`: immutable sets of shapes. Each round unions the old summary with the analysis result, including results of methods with reasons. The last round supplies reasons and resolution; the union supplies manifest reads and writes. Open-class methods retain M4-T1d's type-only rejection and empty summary; their callers leave the accepted closure.
- `MethodAnalysis.Budget`: one counter per method for all component rounds and all nested loop passes, at the existing limit of 1,000,000 statements. Exceeding it ends the document with no manifest.
- `CallAccess`: the caller's path followed by the callee's wildcard shape. Concrete argument indices keep their distinction (two different constants), summary indices are `[*]`, and field names remain distinct. These accesses are internal to call checking; neither bindings nor public resolutions acquire wildcard paths.
- `MethodAnalysis.call`: arguments and their paths are read before effects. It checks reference uses and nulls, class flow, both independence clauses, constructor DA and value-receiver L; substitutes every read and write; ends covered bindings; and treats an assigned reference result as a fresh root. Scalar arguments judge their `alen`s; narrow arguments add no caller word.
- `Scan`: assigned reference calls get allocation numbers in text order. Every `cha` call is recorded, including unreachable calls and calls in outlines.
- `CallGraph.closedWorld`: the one dispatch trigger and its closure through callers; the entry inserts the existing word after `clinit_ok`. M4-T16d adds the leaf trigger here.

## Boundaries and following tasks

`FunctionNames` remains unchanged, as M4-T1d left it: overloaded constructors have no suffix for `V` or a class descriptor, and a single constructor still has the quoted `<init>` name. M4-T4a/T4b own that change together with the emitter. Constructor-chain transition tests validate the document and call the analysis with call-free callee summaries, before naming; other call tests use the public checker. This dependency must be covered again in the activation's integration tests.

M4-T1d review note N2 remains a lifter obligation. A `new` used before its constructor is outside the claim (ownership section 1, L31/L33). This task follows the specified call transitions; it does not add an initialization state or change the verdicts of hand-made, call-free documents. The reviewer should attack that boundary as well as the summary and alias checks.

M4-T4b reads the reference arguments' `StatementFacts.uses` from the state before the call and writes back the callee's updated trees at those paths. A reference result has `StatementFacts.allocates`; its root is independent of its arguments. The receiver of a constructor remains at its existing fresh root or P(0), and is the constructor's result even though it is absent from its manifest writes.

## Validation

Initial implementation: `./gradlew :frontend:own:test :frontend:emit:test --console=plain` passes (373 own tests, 96 emitter tests). New tests cover chains, mutual recursion, argument permutations, final-round rejection, shared statement budget, constant versus symbolic rows, wildcard detachment, both alias clauses, snapshots of argument paths, fresh results, null arguments, constructors, class flow, both dispatch forms, dead and outlined calls, and narrow words. Existing static calls and golden-document tests pass. The full acceptance and gate results are recorded in the continuation below.

First `make t0`, on the implementation tree, exited 2 (make) solely over budget; no test failure was reported before the Gradle step was cancelled. The budget was not changed. The original run is not repeated as a standalone command; committing still invokes the required normal pre-commit hook on the full tree.

| Step | Result | Wall seconds | Budget seconds |
|---|---|---:|---:|
| content hash | ok | 1.1 | — |
| gradle test (tag fast) | OVER BUDGET | 58.4 | 58.3 |
| lake build AchatesExec | ok | 0.1 | 58.8 |
| total | FAILED, over budget | 60.7 | 60.0 |

Cancelled/not reached: CLI install, fixture lint/build/list, affected golden comparison, affected smoke differential. The targeted own/emit acceptance above is green; this table is not a successful t0.

The first commit attempt's normal hook also timed out: content hash 1.4 s; Gradle fast tests 57.8 s against 57.7 s; Lean build 0.1 s; total 60.9 s against 60.0 s. No commit was made. To inspect the cancelled step, `./gradlew test :frontend:cli:installDist --console=plain` was run directly, on the same full tree, with no altered input, hidden file or raised budget: **passes, 60.955 s wall**, 147 tasks (the CLI test task ran, 146 up-to-date). Every module's fast tests are green. The original standalone t0 is not repeated; the next normal commit hook still must pass.

The normal hook for implementation commit `91b29414` passed: 24.0 s total, hash 1.0 s, fast Gradle 0.7 s, CLI 0.2 s, lint 0.5 s, fixture build 1.4 s, list 0.6 s, affected goldens 6.4 s, Lean 0.1 s, affected smoke differential 11.8 s. Differential: all 1,305 methods pass in 15 generated units, 76,992 rows, zero mismatches. Full `bin/achates fixtures golden`: **passes, 5.596 s wall**, 992 IR documents, 992 manifests and 4,960 Lean modules in 992 packages equal. No golden files changed.

### Gate run 1 and the diagnostic repair

`make gate`: **FAILED, 401.8 / 600.0 s**, not just a budget failure. M3-T3b's javac and ecj `PlainNest.own.txt` differed solely in the parenthetical explanation of the statement limit. Its fixture verdicts, 12 random programs, and planted-fault checks all passed. The repair restores the old diagnostic string in `MethodAnalysis.Budget.take`; the shared counter, threshold and refusal remain unchanged. No review fixture is edited. M1-T6 completed all checks successfully but exceeded its 60 CPU-second cap; the cap and inputs remain unchanged.

| Step | Result | Wall seconds | CPU seconds |
|---|---|---:|---:|
| content hash | ok | 1.1 | — |
| install CLI | ok | 1.1 | 0.4 |
| fixtures lint | ok | 1.9 | 0.9 |
| fixtures build | ok | 6.8 | 2.5 |
| fixtures list | ok | 4.3 | 1.1 |
| Exec forbidden keywords | ok | 0.1 | 0.0 |
| mutation runner self-test | ok | 9.1 | 3.7 |
| check promise | ok | 0.0 | 0.0 |
| lake Exec, Proof, conformance | ok | 27.5 | 37.3 |
| review M3-T3b | FAILED (two diagnostic strings) | 79.1 | 37.8 |
| Gradle build | ok | 18.3 | 0.8 |
| review M1-T6 | OVER CAP | 137.1 | 62.6 |
| review M2-T1a | ok | 67.7 | 32.4 |
| review M2-T1d | cancelled | — | — |
| review M2-T1e | ok | 43.5 | 26.1 |
| review M2-T3b | ok | 60.6 | 43.9 |
| review M3-R2 | ok | 177.1 | 59.8 |
| review M3-T12 | ok | 103.1 | 16.9 |
| review M3-T3c | ok | 81.3 | 28.4 |
| review M3-T4a | ok | 180.1 | 59.9 |
| review M4-T1d | cancelled | — | — |
| review M4-T3a | ok | 64.7 | 25.0 |
| build generated code | ok | 113.0 | 50.2 |
| conformance quick | ok | 14.6 | 6.2 |
| determinism | cancelled | — | — |
| diff quick, fixtures and generated | ok | 18.8 | 10.2 |
| coverage | ok | 5.7 | 1.4 |
| licenses | ok (no public fixtures) | 2.0 | 0.3 |

M1-T6's factor was 1.00, judged CPU 62.6 s; throttled 1,371 periods / 206,138 ms. The probe's early factors were 1.55, 3.50 and 3.64, then 1.00. Full log: `build/m4-t2b-gate.log` (ignored build output).

After the diagnostic repair, standalone `make t0` exceeded its wall budget with no reported test failure: hash 1.2 s; fast Gradle 58.3 / 58.2 s (cancelled); Lean 0.1 s (ok); total 62.1 / 60.0 s. CLI, fixture checks, goldens and smoke differential were not reached. It is not rerun as a standalone command. The cancelled step is inspected with the full direct fast-test command before the required normal commit hook.

Direct full fast tests after the diagnostic repair: `./gradlew test :frontend:cli:installDist --console=plain` **passes, Gradle 1 min 19 s**, 147 tasks, 5 executed, 142 up-to-date. This includes the own and emitter acceptance modules. The same full tree is committed through the normal hook next.

The diagnostic-repair commit `9d0ce160` passed the normal t0 hook: 27.6 s total (hash 1.2; fast Gradle 0.9; CLI 0.3; lint 0.6; fixture build 1.6; list 0.8; affected goldens 8.6; Lean 0.1; affected smoke diff 12.0).

### Gate run 2: reviewer handoff

`make gate` on the repaired tree: **FAILED, 413.0 / 600.0 s**. M3-T3b passes, including both pinned limit diagnostics. Quick differential: 8,169 / 8,169 methods pass in 864 units, 1,777,166 rows, zero mismatches. All 81 quick conformance operations pass.

The failure is M4-T1d's review driver at `tools/Judge1d.java:77`: it calls the call-free `MethodAnalysis.judge` overload after `OwnChecker.check` has handled the calls. That overload has only one method and cannot derive a callee's summary. It correctly refuses to invent an empty summary, throwing `IllegalStateException: a call without its method and summary (V-CALL-2): p.G#twice(I)I`. The reviewer must pass methods and SCC summaries to analysis, and re-derive the three `z01`/`z02`/`z03` expectations in `probes1d.py` and `expected/probes.txt` that still require `STOP M4-T2b`. No product guard is restored to satisfy the old expectations, and no review fixture is edited. M4-T1a has seven analogous old guards in `tools/Review4.java:174-183` (inspection only, that set has no row in this gate).

The driver failure prevents its product/prototype comparison from completing. Its reported mutation kills must not be treated as independent power evidence while the unmutated driver fails. This is for the reviewer to repair before accepting the new checker.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.3    598.1      0.3
achates fixtures lint                        ok                  1.0    597.1      0.8
achates fixtures build                       ok                  2.8    596.0      2.4
achates fixtures list                        ok                  1.1    593.2      1.0
no forbidden keyword in AchatesExec          ok                  0.0    591.9      0.0
mutation runner self-test                    ok                  3.1    591.9      3.8
make check-promise                           ok                  0.0    588.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
review fixtures: M4-T1d                      FAILED (1)         64.1    257.5     16.7
gradle build                                 ok                  4.9    597.1      0.7
review fixtures: M1-T1d                      cancelled             -        -        -
review fixtures: M1-T6                       OVER CAP          120.9    535.3     60.3     1.00     60.3 1205/171422ms
review fixtures: M2-T1a                      ok                 84.3    387.0     37.4     1.00     37.4   812/94183ms
review fixtures: M2-T1d                      ok                 70.0    267.8     30.4     1.00     30.4   590/63461ms
review fixtures: M2-T1e                      ok                 43.7    301.7     25.1     1.00     25.1   425/44644ms
review fixtures: M2-T3b                      ok                 63.9    343.9     43.0     1.00     43.0   596/64486ms
review fixtures: M3-R2                       ok                148.1    535.6     53.1     1.00     53.1 1476/198357ms
review fixtures: M3-T12                      ok                 73.8    417.9     16.9     1.00     16.9   738/83965ms
review fixtures: M3-T1c                      cancelled             -        -        -
review fixtures: M3-T3b                      ok                 82.6    384.5     39.5     1.00     39.5   795/92554ms
review fixtures: M3-T3c                      ok                 78.5    414.0     29.0     1.00     29.0   784/90117ms
review fixtures: M3-T4a                      ok                151.2    535.8     53.0     1.00     53.0 1504/200955ms
review fixtures: M3-T6                       cancelled             -        -        -
review fixtures: M4-T3a                      ok                 93.4    302.3     25.3     1.00     25.3   888/97324ms
build of generated code                      ok                 83.9    535.9     36.9
conformance --profile quick                  ok                 11.5    279.7      6.3
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 33.4    451.8     16.8
coverage rule (achates coverage)             ok                  2.0    592.0      1.4
licenses of the public fixtures (achates licenses check) ok                  0.7    592.0      0.3
```

M1-T6 completed every check successfully; cap result: 60.3 CPU seconds / 60.0, factor 1.00, throttled 1,205 periods / 171,422 ms. The cap, time budgets and input counts are unchanged. Full log: `build/m4-t2b-gate-final.log`. The task stays in progress pending the reviewer update and affected deep acceptance.

### Affected deep attempt and final checkpoint

Review handoff commit `e4f843ec`: explicit `make t0` passes (6.9 s), normal hook passes (7.0 s). `docs/reviews/M4-T2b.md` requests review of `main...M4-T2b`.

`AFFECTED=1 make deep`: **FAILED, 276.4 s**, at the same M4-T1d driver call without callee summaries. It begins with the gate and never starts affected Gradle deep tests, affected deep conformance, or affected deep differential. These are pending, not passing checks. M1-T6 completes all checks and passes its CPU cap in this run (36.8 s). The same code and unchanged inputs/budgets are used.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.4     none      0.5
achates fixtures lint                        ok                  1.1     none      1.4
achates fixtures build                       ok                  2.5     none      4.2
achates fixtures list                        ok                  1.3     none      2.0
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  4.0     none      3.7
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
review fixtures: M4-T1d                      FAILED (1)         50.9     none     16.7
review fixtures: M1-T1d                      cancelled             -        -        -
review fixtures: M1-T6                       ok                129.3     none     36.8     1.00     36.8   369/28871ms
review fixtures: M3-T3b                      ok                103.2     none     37.7     1.00     37.7   344/27909ms
review fixtures: M3-T6                       cancelled             -        -        -
review fixtures: M4-T3a                      ok                 99.8     none     25.2     1.00     25.2   342/27842ms
build of generated code                      ok                 76.4     none     37.5
conformance --profile quick                  ok                 27.7     none     10.6
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 37.8     none     16.4
coverage rule (achates coverage)             ok                  4.0     none      3.2
licenses of the public fixtures (achates licenses check) ok                  1.0     none      0.5
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
```

Full log: `build/m4-t2b-deep.log`. Exact continuation: the reviewer updates M4-T1d's driver and three old call-stop expectations, and checks the seven analogous guards of M4-T1a; then run the final gate and affected deep acceptance and record their results before moving M4-T2b to Done. No unrelated test, fixture, governance or promise changes are made to get a passing run. The code and review request are committed, and STATUS keeps the task in progress.

Run output and timings are kept here because `agents/paths.toml` excludes `docs/runs/**` from builder-trusted; triage can copy these tables into `docs/runs/M4.md`.

Final checkpoint explicit `make t0`: **passes, 11.2 / 60.0 s**, all steps green (fast tests memoized, no fixtures affected by the documentation-only checkpoint). The normal hook validates the full tree again when committing.
