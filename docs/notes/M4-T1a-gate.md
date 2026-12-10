# The gate of M4-T1a and M4-T1b (builder-trusted, 2026-10-05)

Written to `docs/notes/` and not `docs/runs/M4.md`: `docs/runs/**` is triage's path (`agents/paths.toml`), as for the other trusted tasks (`m3-t1c-gate.md`).

## 1. The gate of record: red at a reviewer's set, as the plan allows

**Commands.** T1a's text alone: `make gate` at `54ccbb05`: **ok, 584.6 s of 600** (host load 17 to 24; every step ok, nothing over budget, cancelled or over cap). With T1b's code (the working tree before its commit, the commit being held by t0's cost: "The commit" below): `make gate`, foreground and then background, log `build/gate-logs/M4-T1b.txt` (git-ignored):

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.3    598.3      0.3
achates fixtures lint                        ok                  0.8    597.4      0.7
achates fixtures build                       ok                  2.5    596.6      2.3
achates fixtures list                        ok                  1.0    594.0      0.9
no forbidden keyword in AchatesExec          ok                  0.0    592.9      0.0
mutation runner self-test                    ok                  2.5    592.8      3.7
make check-promise                           ok                  0.0    590.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.7      0.0
review fixtures: M3-R2                       FAILED (1)         16.7    541.8      6.5
gradle build                                 ok                  4.4    597.4      0.7
review fixtures: M3-T12                      cancelled             -        -        -
review fixtures: M3-T3c                      cancelled             -        -        -
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.9    592.9      1.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
total                                        FAILED             78.8    600.0
```

The gate stops at `review fixtures: M3-R2` (16.7 s): its 459 probes pin the rules of M3, and eight of them fail for what M4 changes on purpose: the reserved place `field`, the reserved expression `new` and the reserved statement `throw` are kinds now (V-KIND-1 expected, V-SYN-2 or V-FIELD-1 reported on the probe's document), a call with a `Z`, an array, a `void` or a `B` callee is a valid call now (V-CALL-1 expected, none reported), and a code outside the nine is one of the thirteen (V-RSN-3 expected); the set's corpus step stops on `Canon2`'s "no member order for a node of kind field" (it reads every valid document of the repository, the `m4-` examples now). The builder cannot edit `tests/fixtures/review/`.

## 2. The sets that are red for the change, found one by one

Every `run.sh` of `tests/fixtures/review/` run alone (`bash tests/fixtures/review/<set>/run.sh .`, load 12 to 25). **Ten are red, all for the same two reasons**, and none is a step this task owns; the reviewer step brings them to the M4 text (`plan/M4-tasks.md`, M4-T2a step 3 and the reviewer step of this task):
- **Their tools switch exhaustively over `Ir.Place`, `Ir.Expr` or `Ir.Stmt` and do not compile** with the new nodes: `M2-T1d` (`tools/Blocks.java:263` and `:332`, read by `M2-T1e`, `M2-T2b`, `M2-T6a`, `M3-D2spike` and `M3-S1` through `../M2-T1d/tools`), `M1-T2` (`tools/Drive.java:886`, `:938`, `:1020`), `M2-T1c` (`tools/Drive.java:426`) and `M3-T3b` (`tools/Judge.java:479`).
- **`M3-R2` pins M3's rules** (item 1).

The other 29 sets are green alone: `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1a`, `M2-T2a`, `M2-T3a`, `M2-T3b`, `M3-T11`, `M3-T12`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3c`, `M3-T4a`, `M3-T6` (and `M3-T4b`, which has no `run.sh`).

## 3. The scratch copy with the ten off: ok, 527.0 s

`build/m4t1b-scratch/` (git-ignored): `git archive` of the staged tree, committed alone, the `run.sh` of the ten sets renamed (their tools kept), `./gradlew -q :frontend:cli:installDist`, `make gate` (a first run, with seven off, stopped at `M3-D2spike`; this is the second, with the passed steps memoized). **Never the gate of record.** Host load 11 to 20.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  2.9        -        -
install the achates command                  ok                  1.2    596.1      0.3
achates fixtures lint                        ok                  1.6    593.5      0.8
achates fixtures build                       ok                  5.7    591.8      2.4
achates fixtures list                        ok                  2.6    586.1      1.0
no forbidden keyword in AchatesExec          ok                  0.1    583.4      0.0
mutation runner self-test                    ok                  8.0    583.2      3.9
make check-promise                           ok                  0.0    575.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.4    597.0      0.0
gradle build                                 ok                  4.5    593.5      0.8
golden IR and Lean of the fixtures           ok                 93.0    330.1     12.4
make check-roles                             ok                  0.1     96.5      0.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 78.3    272.4     38.9     1.00     38.9
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 51.3    193.7     20.3     1.00     20.3
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                120.4    465.9     35.6     1.00     35.6
review fixtures: M2-S1                       ok                 42.1    123.7     17.1     1.00     17.1
review fixtures: M2-T1a                      ok                 73.2    539.4     29.9     1.02     29.2
review fixtures: M2-T2a                      ok                 63.1    236.7     19.6     1.00     19.6
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 72.7    345.4     42.8     1.00     42.8
review fixtures: M3-T11                      ok                 72.2    413.3     18.3     1.00     18.3
review fixtures: M3-T12                      ok                 92.9    216.8     16.5     1.00     16.5
review fixtures: M3-T13a                     ok                 67.4    539.6     19.2     1.02     18.8
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.3     96.1      0.0     1.00      0.0
review fixtures: M3-T1a                      ok                 65.5    142.1     33.8     1.00     33.8
review fixtures: M3-T1c                      ok                 58.0    471.9     25.0     1.00     25.0
review fixtures: M3-T3a                      ok                 76.4    173.4     23.1     1.00     23.1
review fixtures: M3-T3c                      ok                103.6    340.7     27.1     1.00     27.1
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 80.2    162.0     21.3     1.00     21.3
build of generated code                      ok                102.4    540.0     21.6
conformance --profile quick                  ok                 19.9    237.0      6.2
determinism check (extract, lean twice, cmp) ok                209.1    539.7     77.5
diff --profile quick, fixtures + generated   ok                157.7    437.4     33.4
evidence --all                               ok                117.1    279.4     26.7
coverage rule (achates coverage)             ok                  4.8    583.4      1.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
total                                        ok                527.0    600.0
exit 0
```

Everything that is not a reviewer's set is green: the goldens (992 documents, 992 manifests, 4,960 Lean modules, all equal), `build of generated code`, `conformance --profile quick`, the determinism check, `diff --profile quick`, `evidence --all`, `coverage`, `make check-roles`.

## 4. The commit

`make t0`, which the pre-commit hook runs, spends 12.7 s on the goldens of the affected fixtures and then gives `achates diff --method all --affected --profile smoke` what is left of the 60 s, about 40 s. For a change to `frontend/ir` the command first does `achates affected`, which reads every method (1,305 of 8,169 in 15 units are affected): 45 s of user time and 10 s of system time, by hand (`bin/achates affected --since HEAD`: 73 s wall at load 16); the memoized differential after it costs little. Four attempts were cut at 38.9 to 40.1 s with 33 to 34 CPU seconds used (loads 9.5, 5.8, 14 and 16), and the third variant of `t0-over-budget-warm-gradle` (wait for a quiet host, run `make t0` once) worked at the fifth, when the load fell to 3.7 after about 40 minutes of loads of 6 to 27 from the other containers: the commit `c02270d0` passed with the table below (the step at 37.7 s of the 40.1 s it was given).

```
tier t0: step                                result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.5        -        -
gradle test (tag fast)                       ok (memoized)       0.0        -        -
install the achates command                  ok                  0.4     57.2      0.3
achates fixtures lint                        ok                  0.7     56.8      0.7
achates fixtures build (--affected)          ok                  2.1     56.0      2.4
achates fixtures list                        ok                  0.9     53.9      1.0
golden IR and Lean of the fixtures (--affected) ok                 12.7     52.9     11.4
lake build AchatesExec                       ok                  0.2     58.4      0.0
achates diff --affected --profile smoke      ok                 37.7     40.1     35.9
total                                        ok                 57.8     60.0
```

**For the architect:** `t0` cannot be met on a host whose load is above about 4 when a commit changes any trusted module, because `achates affected` alone needs about 55 CPU seconds (M4-T10 replaces its reader of Lean with the elaborated environment; the cost of the analysis for a change to `frontend/*` is not in its scope). Under the usual load of four containers a trusted commit waits for a quiet moment, and may never get one.

## 5. The deep tier, by hand (the whole `AFFECTED=1 make deep` starts with the gate, which is red at the reviewer's sets)

- **`./gradlew :frontend:{ir,own,structure,lift,emit,cli}:deepTest`** (the modules `achates affected` lists): **BUILD SUCCESSFUL in 1 h 15 min** (4,506 s, host load 5 to 38), on the tree of `c02270d0`. `FixtureTreeTest`, `GeneratedArraysTest` and `GeneratedKotlinTest` among them: no existing fixture or generated program meets a guard.
- **`bin/achates conformance --ops all --affected --since main --profile deep`**: 0 of 81 operations affected (no runtime change), exit 0 in 1 s.
- **`bin/achates diff --method all --affected --since main --profile deep`**: 8,169 of 8,169 methods in 864 units are affected (a change to `frontend/ir`). **8,167 pass, 2 fail, 0 not modeled, 0 errors; 35,577,009 rows, 1,314 mismatches; 3,911 memoized; 1,769 s** (exit 1), on the tree of `c02270d0`. The two failures are one method, `review.Checks#sizeFromElem([II)I` of `review/M3-T4b/Checks` under javac and under ecj: 657 rows each where the JVM says `out-of-memory` (a `new int[…]` of a count the heap cannot hold, A9) and the model's process says `INTERNAL PANIC: out of memory` (a `crash` row since M3-memcap). **Not caused by this change:** the same unit on a scratch copy of `main` (`git archive main`, built and run alone with `--profile deep --jobs 1`) gives the same result, 1,331 of 1,333 methods pass, 2 fail, 657 crashes each. It is the memory of this container against that fixture's largest counts (filed under "Findings" for triage).
- **The generator at scale** (9,999 programs) is the person's step (`STATUS.md`, "Needs a human"), not run.
- **`MutationFuzzTest`** (new, in the fast tier at 6,000 edits): 250,000 edits of the 30 examples with the seed of the test and 300,000 with seed 7. The first long run found a crash of the validator that M3 had (a duplicate parameter name whose first declaration has an invalid type, and a second one of type `Z`: `copy` looked its type up and got `null` from an immutable map); fixed in `4d925ae6` (a second parameter of a name is no parameter of its own), and both runs are clean after it.

## 6. Round 2 (2026-10-06): the two findings fixed, the gate once more, over budget again

**What changed** (decision "M4-T1b, round 2"): `IrValidator.named` exempts a predefined class from V-CLS-2 for a `throw` alone (finding 1); `M4Nodes.requireNoObjects` reads the conditions and the selectors of the terminators, which `Structurer.method` collects (finding 2). `./gradlew test` passes in every module (2 min 39 s at load 22); `bin/achates fixtures golden`: 992 IR documents, 992 manifests and 4,960 Lean modules, all equal; `bin/achates diff --method all --affected --profile smoke`: 1,305 methods, 1,305 pass, 0 mismatches.

**The reviewer's set alone** (`tests/fixtures/review/M4-T1a/run.sh`, not the gate): the 274 probes give the verdict of the text (the four `FINDING 1` probes are refused now), the five examples pass under both writers, the structurer stops on both `FINDING 2` block forms, and the thirteen record values are refused. **One `FAIL` line is left, and it cannot be removed by the code:**

```
FAIL consumer: FINDING 1's document: a const of a predefined class's type and nothing else of M4: the document is not valid: V-CLS-2 p.A#f(II)I /methods/0/body/0/cond/arg/type: the class java.lang.RuntimeException, named by a const, has no record in classes (2.6)
M4-T1a review fixtures: FAILED (1 FAIL line(s), 21 ok of at least 21, exit 1)
```

`Review4.java` section 3 (`guards`, the last of the twelve) builds `docC(null, f("", iff(nullcmp("isnull", cst("Ljava/lang/RuntimeException;", "null")), RET_0, "") + "," + RET_A))` and requires the validator to accept it (`guard()` returns "the document is not valid" otherwise); `Probes4.java` line 453 has the same expression as the probe `FINDING 1: ... as the arg of a nullcmp` and requires the validator to refuse it. The two bytes are equal (compared as text after dropping the `Probes4.` and `Probes.` qualifiers), so no validator passes both. The text (section 1, V-CONST-1, V-TYP-1, V-CLS-2) and finding 1 say refuse; the fixture is not edited. The reviewer's step takes the guard out of `Review4.java`, or makes it a document that is valid with a construct that only the consumers stop on.

**`make gate`, once** (`build/gate-logs/M4-T1a-round2.txt`; host load 13 at the start, 28 to 33 during the run; foreground, moved to the background by the tool cap): **FAILED, over budget, 611.3 s of 600; every step that finished is ok.** Five rows were cut as `OVER BUDGET` when their turn came with no budget left (the determinism check, `M1-T1a`, `M3-T3a`, `M1-S1`, `M3-T3b`), and eight pool sets have no row (not started): `M4-T1a`, `M1-T2`, `M2-S1`, `M2-T6a`, `M3-S1`, `M3-T6`, `M3-T13a`, `M3-T1c`. Not rerun (`CLAUDE.md`). Three steps that the table does not list were not reached: `golden IR and Lean of the fixtures`, `make check-roles` and `evidence --all`; by hand, `bin/achates fixtures golden` is 992, 992 and 4,960 equal (above), and `bin/achates evidence --all` is exit 0 (992 equal to `expected/evidence`, 7,665 methods judged, 7,665 pass, 0 fail; 32 s).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.5    597.8      0.4
achates fixtures lint                        ok                  1.4    596.3      0.8
achates fixtures build                       ok                  3.5    594.8      2.4
achates fixtures list                        ok                  1.1    591.3      0.9
no forbidden keyword in AchatesExec          ok                  0.0    590.1      0.0
mutation runner self-test                    ok                  4.5    590.0      4.0
make check-promise                           ok                  0.0    585.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.4      0.0
determinism check (extract, lean twice, cmp) OVER BUDGET        26.4     26.4      6.0
review fixtures: M1-T1a                      OVER BUDGET        26.3     26.2     10.2
review fixtures: M3-T3a                      OVER BUDGET        53.6     53.6     16.6
gradle build                                 ok                  6.0    596.3      0.8
review fixtures: M0-T5                       ok                141.7    285.7     22.5     1.00     22.5
review fixtures: M1-S1                       OVER BUDGET        41.6     41.5      4.1
review fixtures: M1-T1d                      ok                 54.9     82.0     20.6     1.00     20.6
review fixtures: M1-T6                       ok                 95.0    410.8     35.5     1.00     35.5
review fixtures: M2-T1a                      ok                 78.6    382.9     30.4     1.00     30.4
review fixtures: M2-T1d                      ok                 94.1    315.4     30.2     1.00     30.2
review fixtures: M2-T1e                      ok                 53.3    135.4     25.3     1.00     25.3
review fixtures: M2-T2a                      ok                 62.5     89.5     19.9     1.00     19.9
review fixtures: M2-T2b                      ok                 71.6    500.2     29.6     1.00     29.6
review fixtures: M2-T3b                      ok                115.7    221.0     43.4     1.00     43.4
review fixtures: M3-D2spike                  ok                 88.8    499.9     34.4     1.00     34.4
review fixtures: M3-R2                       ok                116.3    499.7     38.0     1.00     38.0
review fixtures: M3-T11                      ok                137.4    273.6     18.3     1.00     18.3
review fixtures: M3-T12                      ok                140.0    194.0     17.1     1.00     17.1
review fixtures: M3-T1a                      ok                108.5    303.8     34.8     1.00     34.8
review fixtures: M3-T3b                      OVER BUDGET         0.1      0.0      0.0
review fixtures: M3-T3c                      ok                101.3    143.4     27.4     1.00     27.4
review fixtures: M3-T4a                      ok                142.0    428.2     37.9     1.00     37.9
build of generated code                      ok                 89.0    500.4     22.1
conformance --profile quick                  ok                 15.0    104.9      6.2
diff --profile quick, fixtures + generated   ok                136.8    411.0     33.9
coverage rule (achates coverage)             ok                  1.7    590.1      1.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     99.9  took   4.3  cpu   1.9  factor 1.00
  at    124.2  took   3.9  cpu   1.9  factor 1.00
  at    148.1  took   4.4  cpu   1.9  factor 1.00
  at    172.5  took   6.3  cpu   1.9  factor 1.00
  at    198.8  took   6.6  cpu   2.1  factor 1.07
  at    225.5  took   6.7  cpu   1.9  factor 1.00
  at    252.2  took   6.1  cpu   1.9  factor 1.00
  at    278.3  took   5.1  cpu   2.0  factor 1.00
  at    303.6  took   9.1  cpu   2.2  factor 1.11
  at    332.7  took  12.9  cpu   1.8  factor 1.00
  at    365.7  took   8.9  cpu   1.8  factor 1.00
  at    394.6  took  14.4  cpu   1.9  factor 1.00
  at    429.1  took  10.0  cpu   1.9  factor 1.00
  at    459.1  took   7.8  cpu   2.0  factor 1.00
  at    486.9  took   7.2  cpu   1.9  factor 1.00
  at    514.1  took   5.8  cpu   2.0  factor 1.03
  at    540.0  took   7.2  cpu   2.0  factor 1.01
  at    567.2  took   4.7  cpu   1.9  factor 1.00
  at    592.0  took   7.7  cpu   1.9  factor 1.00
total                                        FAILED, over budget    611.3    600.0
```

**The cut and unstarted sets, each alone, one after another** (`build/round2/alone.log`; not the gate): `M1-T1a` 35 s, `M3-T3a` 42 s, `M1-S1` 46 s, `M3-T3b` 45 s, `M1-T2` 26 s, `M2-S1` 20 s, `M2-T6a` 28 s, `M3-S1` 40 s, `M3-T6` 51 s, `M3-T13a` 44 s, `M3-T1c` 33 s: **all exit 0** (load 26 to 33). The determinism check alone (`bash scripts/determinism.sh` after `fixtures build`): exit 0, 992 IR documents, 992 manifests and 672 package files identical in two runs, 196 s. `M4-T1a` alone is the run above: red by the one line.

**The commit.** `make t0`, which the hook runs, was cut twice at its last step (`achates diff --affected --profile smoke`: 27.4 s and 31.1 s of wall, 11.3 and 20.7 CPU s) at host load 13 to 17; the same command by hand, fully memoized, takes 48 CPU s of user time and 60 s of wall at load 14 (the analysis of `achates affected`, not the rows; the container has a two-CPU quota). Nothing was moved or hidden. Gate-time runs of the cut step by hand did not help (it was fully memoized and still took 48 CPU s of user time): the commit went through at the third attempt, with a watcher that committed once when the host's one-minute load fell below 3.5 (`140794ef`, 02:03 UTC): `make t0` **ok, 59.2 s of 60** (golden step 13.4 s, `achates diff --affected --profile smoke` 39.0 s of 40.0, 36.0 CPU s). `make check-roles` by hand after it: exit 0.
