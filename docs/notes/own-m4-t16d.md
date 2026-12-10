# M4-T16d: the leaf-class checker

Builder-trusted, 2026-10-06. Implements the approved decision `M4-leaf` and M4-T16c's amendment of `docs/ownership.md`, sections 3 and 8. No promise vocabulary or comparison changes.

## Sources and API facts

- [JVMS 21 §4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1): class flags distinguish final, abstract and interface classes; `super_class` names the direct superclass. Final classes cannot have subclasses. A record's superclass edge therefore counts even if its kind is abstract or interface, or its name is that of an anonymous/local class. The checker consumes validated IR records, rather than class files.
- [JVMS 21 §6.5 `new`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.new): allocation makes an instance of the resolved named class with default fields; initialization is completed by the constructor. Accepting an existing object of a non-final declared class requires the leaf case of `closed_world`, even when the call of its method is exact. A constructor also has a receiver; a subclass can run its superclass's constructor on that object.
- `docs/ir-spec.md` 2.6, rule 4 and V-CLS-2: a record of an analysed subclass is reached through its superclass of kind `class`, whether or not a method names the subclass. Missing records can only be trusted because the lifter supplies them; this task cannot recover a class file the lifter omitted.
- `Ir.Lifted.hasReceiver()` determines receiver presence by parameter count against the method descriptor, rather than the parameter's name. `Scan.typesOf` includes the constructor's receiver. The receiver is counted for the leaf trigger even though the constructor's manifest has no receiver among reference parameters.
- The CLI's fixture build requires `--out` (`FixturesCommand.Build`, also the gate's `fixture_checks` command): `bin/achates fixtures build --out build/fixtures` prepares the inputs of `fixtures golden`; the golden command alone does not build missing fixtures.
- `docs/ownership.md` section 8, item 7 and approved `docs/promise/assumptions.md` sections 1 and 4: the smallest named-class set includes parameter, local and result class types, allocations, and the declaring class of an instance method/constructor; it closes over class-typed fields and callees, including dead code and outlines. A null constant's type contributes no seed. The existing CHA trigger and the leaf trigger share one closure and produce one word.

## Implementation

`TypeClasses` indexes every record's superclass before classification. Its single `plain` condition accepts final classes with superclass Object/Record or leaf classes: kind class, superclass Object, no record naming them as superclass. The field rules and fixed point are unchanged. Abstract/interface classes, inheritance, non-final classes with superclass Record, unsupported field types and field cycles remain open.

`Scan.namedClasses` holds each method's seeds separately from `constClasses`, which still serves unsupported-type diagnostics. The existing statement walker reads every `new` in the body and outlines. `TypeClasses.namesLeaf` follows class-typed fields with a visited set. `CallGraph.closedWorld` seeds the existing backwards caller walk with either trigger, so recursive components, deep chains and dead calls use the same rule.

The module IR helper now follows rule 4. Its example `Base` now has the `Derived` record that section 11's example specifies; old open-class tests keep their exact rejection assertions. This is a module-test record, not a verdict fixture. No test-writer or reviewer fixture changes.

## Verification and continuation

Raw logs live under `build/m4-t16d/` (ignored). This role cannot write `docs/runs/M4.md` under `agents/paths.toml`, so the run record stays here, as for the earlier checker tasks.

- `./gradlew :frontend:own:test :frontend:emit:test --console=plain`: **387 own tests, 96 emit tests, 0 failures**; own includes 14 new leaf tests. Final run: Gradle 8 s; shell wall 31.817 s (waiting for the previous t0's Gradle lock), user 1.243 s, sys 0.114 s. Gradle's daemon CPU is not included in the shell's child CPU. The first constructor-DA test document accidentally grouped two overloads with a class parameter and hit the pending M4-T4a/T4b overload suffix limitation; the final test uses separate documents, keeping the leaf rules in scope.
- `python3 docs/notes/own-m4-t16d-faults.py`: **7/7 faults detected, unchanged-product control passes**; wall 29.140 s, user 34.015 s, sys 1.641 s. Per-fault compilation and assertion: leafext 4.12 s, leafsuper 5.04 s, nocwfield 3.07 s, nocwctor 2.69 s, nocwlocal 2.62 s, nocwcallee 2.80 s, nocwdeep 2.84 s.
- Initial `bin/achates fixtures golden`: no comparison, 424 missing-build errors (the fresh worktree had only part of `build/fixtures`); building the fixtures before retrying. No golden is written or changed.
- `bin/achates fixtures build --out build/fixtures`: **992 built, 0 errors**, 946 memoized compiles, 0 fresh compiles; wall 2.653 s, user 3.549 s, sys 0.570 s.
- Prepared `bin/achates fixtures golden`: **992 IR documents, 992 manifests and 4,960 Lean modules equal; 0 failures**, wall 9.516 s, user 16.431 s, sys 1.290 s. No golden changes.
- Initial implementation t0: 60.6 s of 60, Gradle over budget with the scoped overload test failure above; the test was fixed. Next t0: all completed steps pass, **60.0 s of 60, over budget** at the fixture build; Gradle 55.5 s passed, lake build 0.1 s passed, host load about 4.5. Under the updated session rule, t0 is rerun after preparation and must pass before the commit; no limit is raised.
- Prepared-tree t0: all completed steps pass, **60.0 s of 60, over budget** at the affected smoke differential (48.9 s slice, 55.9 child CPU s; host load about 6.4). The fresh worktree lacked the affected generated packages' build outputs. Completing the same command on its own, `bin/achates diff --method all --affected --profile smoke`: **1,305/1,305 methods pass in 15 units, 0 mismatches, 0 errors, 76,992 rows**, wall 140.844 s, user 223.450 s, sys 17.485 s; 169 results already memoized. No input count or budget changes. The normal t0 is then rerun and must pass.

The fourteen new module tests cover all seven leaf faults of M4-T16c: `leafext`, `leafsuper`, `nocwfield`, `nocwctor`, `nocwlocal`, `nocwcallee`, `nocwdeep`. `own-m4-t16d-faults.py` compiles each fault in a scratch directory and invokes the corresponding compiled module test; it first runs every targeted test against the unchanged product. It changes no checkout source or installed jar.

Two existing reviewer sets have deliberate temporary pins for the old final-only checker. `review/M4-T1d` has six `until-M4-T16d` lines; `review/M4-T2b` has three. Their scripts fail when those disagreements become agreements. The task's reviewer step must derive their new expected results from the text before round 1; those paths are outside the builder-trusted allowlist. The exact changed lines and continuation will be recorded with the gate result.

## First gate and API compatibility repair

`make gate` once, on committed `a6fe35c2`: **FAILED (1), 393.6 s of 600**, at `review fixtures: M4-T2b`. The reviewer driver called `CallGraph.closedWorld(scans)`, whose signature the first version changed. Restored that signature: the scan uses its existing document-wide `TypeClasses` to compute `namesLeaf()`, and the shared closure calls it. No rule or comparison changed.

Host load about 3.5 at the start, 26 at the end; probe factors 1.00 to 1.08. Cancelled: M1-T1d, M3-T3b, M4-T3a and determinism; the remaining queued work, including the golden step, M4-T1d and evidence, did not run. Every other finished step passed, including quick differential **8,169/8,169 methods, 1,777,166 rows, 0 mismatches**.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  2.1    596.2      0.6
achates fixtures lint                        ok                  2.6    592.6      0.9
achates fixtures build                       ok                  9.2    589.9      2.6
achates fixtures list                        ok                  4.2    580.6      1.1
no forbidden keyword in AchatesExec          ok                  0.0    576.2      0.0
mutation runner self-test                    ok                  7.7    576.0      4.0
make check-promise                           ok                  0.1    568.2      0.0
lake build AchatesExec AchatesProof conformance ok                 34.3    598.8     44.3
review fixtures: M4-T2b                      FAILED (1)          4.4    219.7      1.6
gradle build                                 ok                 20.8    592.6      0.8
review fixtures: M1-T1d                      cancelled             -        -        -
review fixtures: M1-T6                       ok                132.5    367.0     36.6     1.00     36.6   294/20015ms
review fixtures: M2-T1a                      ok                 67.4    494.8     30.6     1.00     30.6   381/26593ms
review fixtures: M2-T1d                      ok                 68.8    288.9     30.7     1.00     30.7    159/8908ms
review fixtures: M2-T1e                      ok                 63.7    341.7     25.1     1.00     25.1   154/12791ms
review fixtures: M2-T3b                      ok                 74.9    417.0     42.9     1.00     42.9   301/25329ms
review fixtures: M3-R2                       ok                156.6    426.9     39.0     1.00     39.0   558/46698ms
review fixtures: M3-T12                      ok                 78.0    495.2     16.6     1.00     16.6   464/33695ms
review fixtures: M3-T3b                      cancelled             -        -        -
review fixtures: M3-T3c                      ok                 97.6    417.3     28.6     1.00     28.6   413/36141ms
review fixtures: M3-T4a                      ok                126.1    493.7     38.0     1.00     38.0   719/56969ms
review fixtures: M4-T3a                      cancelled             -        -        -
build of generated code                      ok                 58.5    495.5     22.1
conformance --profile quick                  ok                 27.7    319.3      6.3
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 19.2    436.8     10.6
coverage rule (achates coverage)             ok                  5.7    576.3      1.5
licenses of the public fixtures (achates licenses check) ok                  0.9    576.3      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    105.0  took   6.1  cpu   2.0  factor 1.02
  at    131.1  took   5.1  cpu   2.0  factor 1.00
  at    156.2  took   5.5  cpu   1.9  factor 1.00
  at    181.7  took   4.5  cpu   1.9  factor 1.00
  at    206.2  took   6.3  cpu   2.0  factor 1.00
  at    232.6  took   7.6  cpu   2.1  factor 1.08
  at    260.2  took   4.9  cpu   2.0  factor 1.02
  at    285.1  took   9.1  cpu   2.0  factor 1.00
  at    314.2  took   6.6  cpu   2.0  factor 1.01
  at    340.8  took  12.3  cpu   2.0  factor 1.01
  at    373.1  took   5.7  cpu   2.0  factor 1.00
total                                        FAILED            393.6    600.0
```

After the API repair: own 387 tests and emit 96 tests pass again (`api-repair-units.log`, Gradle 155 s, shell wall 155.674 s; shell user 1.441 s, sys 0.147 s; daemon CPU not included). All seven faults are still detected, control passes (`api-repair-faults.log`, wall 57.827 s, user 34.579 s, sys 1.556 s).

## Reviewer sets after the repair

Both drivers compile and reach their old pins. No new disagreement with the prototype appears.

- `bash tests/fixtures/review/M4-T1d/run.sh .`: FAILED (4), wall 48.174 s, user 18.956 s, sys 1.577 s. The judge has 203 documents, 216 expectations and the two standing notes. Its eight failures are six old leaf expectations, the full product pin and the six vanished temporary notes. All eight prototype fault checks and all six product plants pass. The six changed probes are `t01_open_Base`, `t03_new_of_open_class`, `t04_const_null_of_open_class_only`, `t05_one_reason_per_descriptor`, `t06_open_local_stops_the_analysis`, `t07_other_methods_are_not_judged_by_it`.
- `bash tests/fixtures/review/M4-T2b/run.sh .`: FAILED (2), wall 66.352 s, user 32.807 s, sys 1.280 s. The judge has 120 probe documents, 197 expectations and the one standing note. Its five failures are the old e06 expectations/pin and the three vanished temporary notes. The three changed methods of `e06_a_cycle_with_an_open_member` are `callOpen([I)V`, `openA([II)V` and `openB([II)V`: all accepted with `closed_world`, agreeing with the prototype. JVM/model: 183/183 accepted probe methods; 60 random documents (the set's unchanged count), four invalid generator documents, 1,951 methods, 1,485 accepted, the prototype agrees on every method and the JVM/model agrees on every accepted one. All four product plants pass; all 103 M4-T3a fixture lines match.

The six plus three temporary differences have therefore become agreements, exactly as their pins require M4-T16d to do. Updating `tools/probes*.py`, `expected/probes.txt`, removing those `until-M4-T16d` lines from `expected/notes.txt` and bringing explanatory text to the change are the reviewer step of the task. Preserve the standing notes. No reviewer-owned file has been edited.

## Affected deep acceptance and stopping point

`AFFECTED=1 make deep`, once, after the API repair: **FAILED (1), 611.7 s**, in its initial gate at `review fixtures: M4-T2b`. The driver compiles; the only failing set is the old e06 leaf expectations/pin and the three vanished temporary notes, as in the focused run above. This is a functional fixture mismatch, not an over-budget pass. This tier has no outer budget, as the unchanged script specifies. Host load about 9.5 at the start, 15.7 at the end, peaking over 20; probe factors 1.00 to 3.22.

All other completed steps pass, including determinism, the M4-T3a set (13 fixtures, 103 lines), quick conformance, and quick differential **8,169/8,169 methods, 1,777,166 rows, 0 mismatches**. Cancelled: M3-D2spike, M3-T13a and M3-T1a. The queued remainder, including M4-T1d, golden and evidence, did not run. The later affected deep tests, deep conformance, deep differential and scale generator did not run after the initial gate failure. The generator is also reserved for M4-genrun1/M4-genrun2 by the plan; no scale generator was started in this session.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.3     none      0.5
achates fixtures lint                        ok                  1.7     none      1.9
achates fixtures build                       ok                  4.6     none      4.5
achates fixtures list                        ok                  2.0     none      2.3
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  6.5     none      3.7
make check-promise                           ok                  0.2     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
review fixtures: M4-T2b                      FAILED (1)        100.5     none     33.3
gradle build                                 ok                 79.8     none      1.5
review fixtures: M1-T1d                      ok                 62.6     none     26.0     1.00     26.0   448/44672ms
review fixtures: M1-T6                       ok                144.4     none     52.1     1.00     52.1 1370/175100ms
review fixtures: M2-T1a                      ok                109.0     none     30.7     1.00     30.7   737/89881ms
review fixtures: M2-T1d                      ok                 81.7     none     30.5     1.00     30.5   528/67053ms
review fixtures: M2-T1e                      ok                 72.4     none     25.1     1.00     25.1   465/61442ms
review fixtures: M2-T3b                      ok                 87.9     none     44.9     1.00     44.9   572/71258ms
review fixtures: M3-D2spike                  cancelled             -        -        -
review fixtures: M3-R2                       ok                217.7     none     51.0     1.00     51.0 1955/230382ms
review fixtures: M3-T12                      ok                 98.4     none     26.4     1.00     26.4   367/24825ms
review fixtures: M3-T13a                     cancelled             -        -        -
review fixtures: M3-T1a                      cancelled             -        -        -
review fixtures: M3-T3b                      ok                 63.4     none     36.7     1.00     36.7   442/42848ms
review fixtures: M3-T3c                      ok                102.1     none     28.6     1.00     28.6   392/29098ms
review fixtures: M3-T4a                      ok                173.7     none     37.9     1.00     37.9   950/79757ms
review fixtures: M4-T3a                      ok                 76.7     none     25.5     1.00     25.5   238/13537ms
build of generated code                      ok                 75.7     none     49.4
conformance --profile quick                  ok                 18.1     none     10.0
determinism check (extract, lean twice, cmp) ok                227.7     none    151.2
diff --profile quick, fixtures + generated   ok                136.3     none     58.5
coverage rule (achates coverage)             ok                  6.3     none      3.7
licenses of the public fixtures (achates licenses check) ok                  0.8     none      0.5
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     92.4  took   5.9  cpu   2.0  factor 1.01
  at    118.3  took  10.4  cpu   4.0  factor 2.03
  at    148.7  took   4.4  cpu   1.9  factor 1.00
  at    173.2  took  19.0  cpu   6.3  factor 3.22
  at    212.2  took  12.9  cpu   2.0  factor 1.03
  at    245.2  took  11.0  cpu   2.1  factor 1.04
  at    276.2  took  13.7  cpu   2.0  factor 1.03
  at    309.9  took   4.7  cpu   2.0  factor 1.04
  at    334.6  took   4.4  cpu   1.9  factor 1.00
  at    359.0  took   6.2  cpu   2.1  factor 1.08
  at    385.2  took   6.3  cpu   2.0  factor 1.01
  at    411.7  took   7.1  cpu   2.0  factor 1.00
  at    438.9  took   9.0  cpu   2.0  factor 1.00
  at    467.9  took   7.9  cpu   1.9  factor 1.00
  at    495.9  took   4.6  cpu   1.9  factor 1.00
  at    520.5  took   6.5  cpu   2.0  factor 1.00
  at    547.0  took   5.4  cpu   2.0  factor 1.00
  at    572.5  took   7.8  cpu   1.9  factor 1.00
total                                        FAILED            611.7     none
```

The final-source t0 attempt before this deep run exceeded its 60 s budget at Gradle while the host was busy (60.4 s total, every finished step passed). After the one-minute host load dropped to 3.19, the foreground retry **passed, 22.1/60 s** (`build/m4-t16d/final-t0.log`; shell wall 22.379 s, user 16.363 s, sys 3.574 s). All finished steps passed, including 1,305 affected smoke methods, 76,992 rows and zero mismatches. No budget or input count changed. The initial implementation had passed t0 in 12.0 s and its commit hook in 11.9 s.

**Exact continuation:** the reviewer step on this branch re-derives the nine moved results in M4-T1d/M4-T2b against ownership sections 3 and 8, updates each set's expectations and product pin, and removes only the nine temporary note lines; the standing notes remain. The builder then runs those sets and the task acceptance on the updated branch, including the gate and affected deep checks, and only on acceptance adds M4-T16d under Done this milestone. Round 1 then reviews the checker against the text and the outside-subclass adversarial question. No golden/header currently moves, and no fixture was edited here.
