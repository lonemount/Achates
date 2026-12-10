# D2 spike: can `partial_fixpoint` build every program M2 found failing, if the kernel cannot unfold the runtime's primitives?

Spike M3-D2spike (builder-trusted, 2026-10-03, branch `M3-D2spike`), for the person's decision on D2. **No decision and no default is changed:** `achates lean` still writes `partial_fixpoint` (the emitter's default is untouched), decision "D2 at scale" stands, `PLAN.md` is not edited. The branch holds a change to the runtime and to its proofs that the person may keep or drop.

Lean v4.34.1 (D0), Linux, 4 cores shared with other sessions. Everything below was run, by `docs/notes/d2-spike/run_cases.py` (the driver), `docs/notes/d2-spike/min/` (the minimal examples) and `frontend/emit/src/test/java/achates/emit/D2SpikeDump.java` (writes the random documents as packages); raw results are in `docs/notes/d2-spike/results/*.tsv`.

## Answer

**Yes.** With every operation of the `Java` namespace sealed (below), `partial_fixpoint` builds every case that M2 found failing, and builds it as fast as fuel:

- the four failing rows of item 3's table and the three callee examples I added: 7 of 7 build in 0.4 s (with the transparent runtime six ran out of memory after 29 to 44 s and one hit "deep recursion" after 0.6 s);
- the five of twelve full-range documents of `ScaleFlowTest` that failed: 12 of 12 build, the longest in 15.3 s (fuel, same runtime: 14.5 s; the CPU time of the 12 is 82.3 s in `partial_fixpoint` and 80.7 s in fuel);
- the 52-method document of `RandomFlowRunTest`: builds with `partial_fixpoint` in 28.0 s (fuel: 27.3 s; 17.1 s and 17.6 s in the first pass, at a load of 4 instead of 16). It does **not** fail for another reason: the kernel's evaluation of the callees' bodies stops at the first primitive in them, as for the examples;
- M2's fixtures (53 packages) and the generated seed set (15 packages): 68 of 68 build with `partial_fixpoint`; the whole smoke differential on the sealed runtime is 4,685 methods, 0 mismatches, 248,010 rows; `./gradlew test` is green;
- the counting loop of 3,000,000 iterations: 365 to 377 ns an iteration in both modes, with and without sealing (the compiled code is the same).

What it costs: a runtime module of 68 lines (the macro), three declarations more for each of the 36 operations (`real`, the holder, the `csimp` theorem), in `AchatesProof` a command that declares the equations (43 lines) and a check (105 lines), **67 small edits in three `AchatesProof` modules** (51 diff hunks, about 160 changed lines, no statement changed), and one rule for later runtime code (a definition directly in `Java` is `sealed def`). Building the library takes 0.5 CPU s more (`AchatesExec`) and 4.7 CPU s more (`AchatesProof`, which gains two modules); a package builds in the same CPU time (84.8 s without sealing and 82.5 s with, over six packages, three runs each, in alternation; 86.3 and 88.9 s in the first pass).

**Recommendation: keep the change** if the person wants `partial_fixpoint` back as D2's form. It removes the failure that decision "D2 at scale" item 3 rests on, without changing a rule, a comparison or a promise sentence, and without a cost at run time. The two things to weigh against it are in "What this does not show" (nothing larger than 52 methods was built; M8's proofs on emitted models were not tried). If D2 stays at fuel, the change gives that decision nothing to use, and a plain `def` is simpler for proofs: drop it. A review request is in `docs/reviews/M3-D2spike.md`.

## The mechanism

The cause recorded in `docs/notes/emitter-m2.md` (item 3): the kernel, checking the monotonicity proof of a `partial_fixpoint` definition, reduces the first argument of a bind, so it opens `Java.checkDivisor (Java.iadd p 1000000#32)` down to `Nat.add (toNat p) 1000000` and reduces that one unit at a time. A reducibility attribute does not help (the elaborator reads it, the kernel does not). The idea is from Aeneas's Lean backend (the task text names `irreducible_def` of Mathlib in `backends/lean/Aeneas/Std/Scalar/Core.lean` at `557eff8`; Aeneas's source was not read for this spike). Lean core has what it needs (D6):

`sealed def f binders : ty := body` (`lean/AchatesExec/Java/Sealed.lean`, a macro over `Init` syntax) declares

| name | what |
|---|---|
| `Java.f.real` | the definition, an ordinary `def` |
| `Java.f.holder` | `opaque holder : Java.Sealed @Java.f.real := ⟨@Java.f.real, rfl⟩`; `Sealed v` is a value and a proof that it is `v`. The kernel never unfolds an opaque constant |
| `Java.f` | `(Java.f.holder).val`: the name the emitter writes. The kernel unfolds it, to a projection of the holder, and stops |
| `Java.f.csimp` | `@[csimp] theorem : @Java.f = @Java.f.real`: the one theorem of the library; the compiler reads it where a model is compiled |

and, in `AchatesProof` (`SealedEquations.lean`, D7: the library holds definitions), `Java.f_def`, the theorem `Java.f x = body` that proofs rewrite with: the command `seal_equations` declares it for every holder, with the binders and the body of `Java.f.real`, proved by the holder's own equation.

- **No new assumption.** The holder is an opaque declaration with a value, and the two theorems (`csimp`, `f_def`) are proved from it. `lean/AchatesProof/Sealed.lean` checks it on the built library: every definition directly in `Java` has the four companions, `real`, holder, `f_def` and `csimp` (a plain `def` fails the build); the equation and the `csimp` theorem depend on no global assumption that `Java.f.real` does not; the compiler's table maps `Java.f` to `Java.f.real`; and, with `Kernel.isDefEq`, four ground probes (`iadd`, `idiv`, `icmplt`, `checkDivisor`): the kernel does not reduce the sealed application to its value and does reduce the real one. The count is pinned (36). Four one-line mutants, each in a scratch copy, are caught by this file: a plain `def` directly in `Java` (six problems named), a transparent `def` for the holder (36 problems; with the structural check skipped, the kernel probe alone fails on `iadd`), the macro without `@[csimp]` (36 problems: "the compiler does not replace it"), and `seal_equations` skipping one operation ("no equation theorem").
- **Compiled code runs the real definition.** The IR of the counting loop calls `Java.icmpge.real` and `Java.iadd.real`, the loop's self-call stays a tail call (`lean -Dtrace.compiler.ir.result=true`). `csimp` is what the library's README names for a substitution that has a proof. In a prototype without it the compiler also reached the real definition (probably because `Sealed` has one relevant field; not investigated), but that is the optimizer's choice and not a promise, so the theorem is kept and checked. Conformance, the JDK grid (`AchatesProof/JdkGrid.lean`, 26 checksums) and the 52,000-row `RandDiff` of the M1-T3 review all run compiled code and pass.
- The generated text does not change: it still writes `_root_.Java.iadd`. Every `Java.*` name in the Funs of the 12 wide documents, the fixtures and the seed set (36 names) is one of the sealed operations.
- `ofBool`, `toBool`, `i2l` and `l2i` are sealed too, with the arithmetic, the comparisons and the divisor check: 36 operations.

## How the cases were run

- `lake build` of a scratch package (the `LeanScratch` lakefile of the emitter's tests, plus `moreLeanArgs = ["-M", "3500"]`), one after the other, for each runtime: **stock** is `lean/` at `HEAD` of `main`, **sealed** is this branch. Wall and CPU seconds (user plus system of the processes of the case). A case ends at 150 s (300 s for the 52-method document); every Lean process had `-M 3500`, a cap of 3.5 GB, so a runaway case ends as the kernel's own "excessive memory consumption" and not as the host's out-of-memory kill. (The notes of M2-T3b gave 14 s for item 3's fourth row without the cap; with it, 29 s. The classification is the kernel's own either way.)
- **Two passes of the sealed runtime.** The first had `Java.f_def` declared by the macro in `AchatesExec`; that is a theorem in a library that PLAN D7 says holds definitions only, so the committed form moves the equations to `AchatesProof` (`seal_equations`) and leaves `csimp` as the one theorem in the library. Every sealed case was run again on the committed form: all of them built both times; the tables and the TSVs are the second pass. Where the first pass differs in a number that matters, the text gives both.
- The host had other sessions running: load average 4 to 24 at the starts of the runs (the load of each case is in the TSV). **Wall times are therefore rough; CPU times are steadier, and differences below about 10 % are noise.** The paired runs in "Costs" repeat six packages three times, alternating the runtimes.
- The minimal examples are the rows of item 3's table written as files (`docs/notes/d2-spike/min/gen_min.py`): a recursive function over two `JInt` whose body is `<step>; f p y`, built with `partial_fixpoint`, elaborated by `lean`. The stock runtime reproduces the table (rows 1 to 3: 0.3, 0.9, 4.9 s; the failing rows fail).
- The random documents are those of `ScaleFlowTest` (seeds `0x5700 + d`, nine methods each, 24 with constants of at most 1000, 12 with the whole range) and the document of `RandomFlowRunTest` (seed `0xF10`, six documents of nine methods, merged by method id as the test does: 54 generated, 52 distinct), each emitted in both modes by `D2SpikeDump` (so the emitter's text is the same for both runtimes).
- M2's fixtures: `achates fixtures lean` (the default emitter, `partial_fixpoint`: 34 of the 53 packages hold a loop or a recursion). The seed set: `achates gen --seed 1 --count 50 --lang both`, as `achates diff` builds it (15 packages: three compilers, five chunks; every one holds `partial_fixpoint` functions, 44 to 165 in a package).

## Results

### Summary

| group | cases | runtime | built | longest wall | sum wall | sum CPU |
|---|---|---|---|---|---|---|
| wide fixpoint | 12 | stock | 7 of 12 | 80.6 s | 241.8 s | 242.9 s |
| wide fixpoint | 12 | sealed | 12 of 12 | 15.3 s | 104.0 s | 82.3 s |
| wide fuel | 12 | stock | 12 of 12 | 7.9 s | 65.0 s | 80.9 s |
| wide fuel | 12 | sealed | 12 of 12 | 14.5 s | 105.3 s | 80.7 s |
| small fixpoint | 24 | stock | 24 of 24 | 9.3 s | 140.6 s | 140.8 s |
| small fixpoint | 24 | sealed | 24 of 24 | 11.7 s | 147.9 s | 137.4 s |
| small fuel | 24 | stock | 24 of 24 | 10.0 s | 132.6 s | 134.7 s |
| small fuel | 24 | sealed | 24 of 24 | 11.8 s | 139.7 s | 134.3 s |
| run54 fixpoint | 1 | stock | 0 of 1 | 74.5 s | 74.5 s | 71.6 s |
| run54 fixpoint | 1 | sealed | 1 of 1 | 28.0 s | 28.0 s | 25.1 s |
| run54 fuel | 1 | stock | 1 of 1 | 25.4 s | 25.4 s | 24.5 s |
| run54 fuel | 1 | sealed | 1 of 1 | 27.3 s | 27.3 s | 25.3 s |
| fixtures | 53 | stock | 53 of 53 | 39.4 s | 241.5 s | 343.6 s |
| fixtures | 53 | sealed | 53 of 53 | 63.0 s | 407.8 s | 350.5 s |
| seed | 15 | stock | 15 of 15 | 16.8 s | 171.0 s | 225.7 s |
| seed | 15 | sealed | 15 of 15 | 25.0 s | 275.9 s | 251.5 s |

"built" is the gate's meaning: exit 0 and no warning or error. Wall and CPU sums are over the group's cases.

### The minimal examples (item 3's table and three more)

`r01` to `r09` are the rows of item 3; `r10a` to `r10c` are a callee that is a function of the package (the notes' "a call of a function of the package that does" branch on its argument), called with `Java.iadd p 1000000#32` or `Java.iadd p (-1#32)`.

| case | stock runtime | sealed runtime |
|---|---|---|
| `r01-checkDivisor-iadd-100` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.3 s CPU) |
| `r02-checkDivisor-iadd-10000` | builds (0.9 s wall, 0.9 s CPU) | builds (0.3 s wall, 0.3 s CPU) |
| `r03-checkDivisor-iadd-65536` | builds (4.9 s wall, 4.9 s CPU) | builds (0.4 s wall, 0.3 s CPU) |
| `r04-checkDivisor-iadd-1000000` | FAILS: kernel, excessive memory after 29 s | builds (0.6 s wall, 0.3 s CPU) |
| `r05-checkDivisor-iadd-const-first` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.3 s CPU) |
| `r06-checkDivisor-iand` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.3 s CPU) |
| `r07a-checkDivisor-isub-neg` | FAILS: kernel, excessive memory after 31 s | builds (0.6 s wall, 0.3 s CPU) |
| `r07b-checkDivisor-lshr-neg` | FAILS: kernel, deep recursion after 1 s | builds (0.4 s wall, 0.4 s CPU) |
| `r07c-idiv-iadd-minus-one` | FAILS: kernel, excessive memory after 30 s | builds (0.9 s wall, 0.3 s CPU) |
| `r08a-checkDivisor-isub-const-first` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.3 s CPU) |
| `r08b-idiv-isub-one` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.3 s CPU) |
| `r08c-irem-hash-constant` | builds (0.3 s wall, 0.3 s CPU) | builds (1.1 s wall, 0.3 s CPU) |
| `r09a-let-no-bind` | builds (0.3 s wall, 0.3 s CPU) | builds (1.1 s wall, 0.3 s CPU) |
| `r09b-in-condition` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.3 s CPU) |
| `r09c-as-argument` | builds (0.3 s wall, 0.3 s CPU) | builds (0.5 s wall, 0.4 s CPU) |
| `r10a-callee-tests-argument` | FAILS: kernel, excessive memory after 44 s | builds (0.4 s wall, 0.3 s CPU) |
| `r10b-callee-checks-divisor` | FAILS: kernel, excessive memory after 38 s | builds (0.6 s wall, 0.3 s CPU) |
| `r10c-callee-divides` | FAILS: kernel, excessive memory after 35 s | builds (0.7 s wall, 0.3 s CPU) |

### The documents with constants of the whole range (`ScaleFlowTest`, third and fourth rows of M2-T3b's table)

| case | stock runtime | sealed runtime |
|---|---|---|
| `wide-0-fixpoint` | builds (7.1 s wall, 8.5 s CPU) | builds (5.7 s wall, 4.7 s CPU) |
| `wide-0-fuel` | builds (6.0 s wall, 4.9 s CPU) | builds (4.8 s wall, 4.5 s CPU) |
| `wide-1-fixpoint` | FAILS: kernel, excessive memory after 81 s | builds (7.0 s wall, 6.2 s CPU) |
| `wide-1-fuel` | builds (4.9 s wall, 6.3 s CPU) | builds (6.6 s wall, 6.3 s CPU) |
| `wide-2-fixpoint` | builds (5.9 s wall, 7.4 s CPU) | builds (7.4 s wall, 7.0 s CPU) |
| `wide-2-fuel` | builds (5.7 s wall, 7.1 s CPU) | builds (7.2 s wall, 7.0 s CPU) |
| `wide-3-fixpoint` | FAILS: kernel, excessive memory after 29 s | builds (5.5 s wall, 5.6 s CPU) |
| `wide-3-fuel` | builds (3.9 s wall, 5.8 s CPU) | builds (6.7 s wall, 5.6 s CPU) |
| `wide-4-fixpoint` | builds (3.0 s wall, 4.5 s CPU) | builds (5.3 s wall, 5.1 s CPU) |
| `wide-4-fuel` | builds (3.6 s wall, 5.1 s CPU) | builds (7.8 s wall, 5.0 s CPU) |
| `wide-5-fixpoint` | builds (5.0 s wall, 6.4 s CPU) | builds (8.6 s wall, 6.1 s CPU) |
| `wide-5-fuel` | builds (4.6 s wall, 6.0 s CPU) | builds (7.8 s wall, 5.8 s CPU) |
| `wide-6-fixpoint` | FAILS: kernel, excessive memory after 63 s | builds (12.2 s wall, 7.7 s CPU) |
| `wide-6-fuel` | builds (5.6 s wall, 7.3 s CPU) | builds (14.5 s wall, 8.4 s CPU) |
| `wide-7-fixpoint` | builds (4.6 s wall, 5.8 s CPU) | builds (10.2 s wall, 5.8 s CPU) |
| `wide-7-fuel` | builds (4.4 s wall, 5.8 s CPU) | builds (7.8 s wall, 5.7 s CPU) |
| `wide-8-fixpoint` | FAILS: kernel, deep recursion after 17 s | builds (8.7 s wall, 7.0 s CPU) |
| `wide-8-fuel` | builds (5.4 s wall, 6.8 s CPU) | builds (11.2 s wall, 6.6 s CPU) |
| `wide-9-fixpoint` | FAILS: kernel, deep recursion after 10 s | builds (15.3 s wall, 9.9 s CPU) |
| `wide-9-fuel` | builds (7.1 s wall, 8.9 s CPU) | builds (12.2 s wall, 9.4 s CPU) |
| `wide-10-fixpoint` | builds (9.2 s wall, 9.9 s CPU) | builds (10.4 s wall, 9.7 s CPU) |
| `wide-10-fuel` | builds (7.9 s wall, 9.5 s CPU) | builds (10.9 s wall, 9.4 s CPU) |
| `wide-11-fixpoint` | builds (6.8 s wall, 7.6 s CPU) | builds (7.7 s wall, 7.5 s CPU) |
| `wide-11-fuel` | builds (5.9 s wall, 7.4 s CPU) | builds (7.8 s wall, 7.0 s CPU) |

Stock `partial_fixpoint`: 7 of 12, the five that fail are the notes' five. Sealed: 12 of 12 in both modes.

### The 52-method document (`RandomFlowRunTest`)

| case | stock runtime | sealed runtime |
|---|---|---|
| `run54-0-fixpoint` | FAILS: kernel, excessive memory after 74 s | builds (28.0 s wall, 25.1 s CPU) |
| `run54-0-fuel` | builds (25.4 s wall, 24.5 s CPU) | builds (27.3 s wall, 25.3 s CPU) |

### The fixtures, the seed set and the small-constant documents

Per-case tables are in the appendix. Both runtimes build every case (53 of 53 packages, 15 of 15, 24 of 24 documents in each mode); the sums are in the summary. `javac/review/M2-T3b/Calls` is the slowest package (39 s stock, 42 s sealed; 4,834 lines, 110 `partial_fixpoint` functions in 28 blocks): its `Funs` module elaborates in about 15 s of Lean with 1.35 s of kernel type checking, so the time is the size of the text and not a kernel cost, in either runtime.

### The differential and the tests

Each of these was run on the first form of the change and again on the committed form; the numbers are the same where they are counts.

- `achates diff --method all --no-fixtures --generated 50 --gen-seed 1 --profile smoke` (first form): 855 methods in 15 units, 855 pass, 0 mismatches, 50,622 rows; it is also what wrote the 15 seed packages.
- `achates diff --method all --affected --profile smoke` (a change to the runtime affects every method), first form 6 min and committed form 3 min 33 s: **4,685 methods in 504 units, 4,685 pass, 0 mismatches, 248,010 rows**, every package built with `partial_fixpoint` (the default).
- `./gradlew test :frontend:cli:installDist`: green on both forms (3 min 19 s cold, then 50 s). That runs `ControlFlowRunTest`, `RandomFlowRunTest` and `GeneratedCodeTest`, which build generated code in both modes against the sealed runtime and run it against the interpreter of the spec.
- `make gate`, once, on the committed form (commit `e719f08`): **every step ok, 558.3 s of 600** at a host load of 8 to 15. It includes `build of generated code` (every golden package built, and the fixpoint check of `AchatesProof.FixpointCheck` on each: it counts the `partial_fixpoint` functions of the text and finds the same number), `lake build AchatesProof`, `conformance --profile quick` (the runner built from the sealed library), `diff --profile quick, fixtures + generated` and the reviewers' sets of M0 to M2:

```
tier gate: step                              result          seconds   budget      cpu
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.4    599.0      0.4
achates fixtures lint                        ok                  0.7    598.2      0.6
achates fixtures build                       ok                  2.0    597.4      1.7
achates fixtures list                        ok                  0.9    595.3      0.8
no forbidden keyword in AchatesExec          ok                  0.0    594.1      0.0
mutation runner self-test                    ok                  4.0    594.0      3.3
make check-promise                           ok                  0.1    589.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.1      0.0
gradle build                                 ok                  9.3    598.2      0.8
golden IR and Lean of the fixtures           ok                 29.0    102.0      5.5
make check-roles                             ok                  1.0     85.5      0.3
review fixtures: M0-T3b                      ok                 11.1     84.1      4.1
review fixtures: M0-T4                       ok                 28.1    101.9     10.2
review fixtures: M0-T5                       ok                 85.8    577.7     23.8
review fixtures: M0-T6                       ok                 90.8    577.8     28.0
review fixtures: M1-S1                       ok                 93.3    466.6     34.6
review fixtures: M1-S2                       ok                 38.8    124.4     14.9
review fixtures: M1-T1a                      ok                 80.4    491.4     24.0
review fixtures: M1-T1d                      ok                 62.0    335.8     23.9
review fixtures: M1-T2                       ok                 48.1    224.9     18.2
review fixtures: M1-T3                       ok                 48.1    206.2     13.3
review fixtures: M1-T6                       ok                 95.9    373.1     37.2
review fixtures: M2-S1                       ok                 33.3    135.9     16.0
review fixtures: M2-T1a                      ok                 87.5    351.4     34.4
review fixtures: M2-T1c                      ok                 30.5    273.2     12.2
review fixtures: M2-T1d                      ok                 58.3    394.4     31.8
review fixtures: M2-T1e                      ok                 59.2    410.8     26.2
review fixtures: M2-T2a                      ok                 51.4    276.6     20.7
review fixtures: M2-T2b                      ok                110.9    577.9     32.1
review fixtures: M2-T3a                      ok                 57.3    263.7     17.8
review fixtures: M2-T3b                      ok                 91.7    486.4     46.7
review fixtures: M2-T6a                      ok                 33.2    157.9     11.3
build of generated code                      ok                185.7    578.0     97.2
conformance --profile quick                  ok                140.3    242.4     93.3
determinism check (extract, lean twice, cmp) ok                 39.8    176.6     23.6
diff --profile quick, fixtures + generated   ok                317.7    391.8    106.3
coverage rule (achates coverage)             ok                  1.8    594.2      1.1
review fixtures: M1-T4b                      ok                 28.1     70.2     27.3
evidence --all                               skipped (M3)          -        -        -
total                                        ok                558.3    600.0
```

- `bash tests/fixtures/review/M0-T3b/run.sh .` (the root imports every module, 9 modules) and `M1-T3/run.sh .` (the JDK grid's 26 checksums, 52,000 rows): all ok on both forms. `scripts/exec-keywords.sh`: ok. `make t0` passes (after one run of the Gradle tests and one of the differential without the cap, as the notes of M2-T5b and M2-T6a describe for a change that reaches every method).

### Speed of a loop

`ScaleFlowTest.aLoopRunsAtTheSpeedOfD2`: a counting loop of 3,000,000 iterations, best of five, process start included, run twice for each runtime:

| runtime | mode | ns an iteration |
|---|---|---|
| sealed | `partial_fixpoint` | 365, 365 |
| sealed | fuel | 365, 367 |
| stock | `partial_fixpoint` | 370, 377 |
| stock | fuel | 367, 371 |

No difference (the notes of M2-T3b had 410 and 388 ns at a higher load; the first pass of the sealed runtime, the form with the equations in `AchatesExec`, gave 367 to 377).

### Costs

Clean copies of both runtimes, one build each (`lake build`, wall and CPU seconds):

| target | stock | sealed |
|---|---|---|
| `AchatesExec` | 3.8 s, 4.6 CPU | 3.9 s, 5.1 CPU |
| `AchatesProof` (`SealedEquations` and `Sealed` are two modules more, and import `Lean`) | 11.1 s, 19.0 CPU | 13.3 s, 23.7 CPU |
| `conformance` | 4.7 s, 6.7 CPU | 4.1 s, 7.1 CPU |

(The first pass, with the equations declared by the macro in `AchatesExec`: `AchatesExec` 4.0 and 5.4 CPU s, `AchatesProof` 17.7 and 19.7, `conformance` 6.8 and 7.6.)

Six packages built three times each, alternating the runtimes, at a load of 8 to 10 (CPU seconds; the first pass, at a load of 19 to 24, gave 86.3 and 88.9 for the two sums):

| package | stock | sealed |
|---|---|---|
| `seed-ecj_c0004` | 14.2, 16.8, 15.1 | 15.7, 15.7, 15.5 |
| `seed-javac_c0002` | 23.1, 22.4, 20.2 | 21.1, 22.7, 21.0 |
| `seed-kotlinc_c0002` | 24.8, 23.8, 22.9 | 21.0, 24.0, 22.3 |
| `small-15-fixpoint` | 7.7, 7.7, 7.9 | 6.9, 7.9, 7.3 |
| `small-18-fixpoint` | 8.9, 8.3, 8.5 | 7.7, 8.9, 7.9 |
| `small-5-fuel` | 7.6, 7.5, 7.1 | 6.9, 7.8, 7.1 |
| mean of the sums | 84.8 | 82.5 |

So sealing is not measurable in the build of a generated package. **The sums of the summary table are not a comparison of the two runtimes for the packages that build:** the sealed rows of the final pass were taken at a load of 15 to 22 and the stock rows at 4 to 12, and a loaded host makes the same build take more CPU time as well as more wall time (the seed packages: 225.7 CPU s stock, 251.5 sealed; the same packages in the alternating runs above: no difference). The comparison that counts is the alternating one, and the cases that fail with the stock runtime.

## What breaks in `AchatesProof`

Three of the 14 modules: `Compare` (23 errors), `Fixpoint` (1) and `Runtime` (54). (A module that uses an equation imports `AchatesProof.SealedEquations`; the three do.) `Result`, `Bridge`, `JdkGrid`, `JdkGridCmp`, `ExecImports`, `FixpointCheck`, `FixpointNegative`, `FixpointScan` and the three `FixpointStray` modules build unchanged. **No statement changes; 67 edits (51 diff hunks) change a proof**, all of one kind: a proof that opened a primitive by the elaborator's `unfold`/`simp [f]`, by `rfl`, or by `decide` on a closed term, now says `Java.f_def`:

| module | edits (hunks) | what |
|---|---|---|
| `Compare.lean` | 17 (16) | `simp [lcmp]` and `unfold lcmp` to `lcmp_def` (4); `decide` on `1#32 = ineg (-1#32)` and the like needs `ineg_def` first (3); `simp only [icmpX]` to `icmpX_def` (7); `icmpne_not`, `icmpgt_swap`, `icmpge_swap` were `rfl` and are `rw [..._def, ..._def]` (3) |
| `Fixpoint.lean` | 1 (1) | `alwaysThrow_throws`: `simp [Java.idiv]` to `simp [Java.idiv_def]`. The `fixpoint_induct` proofs of D2's spike (`spin_div`, `search_tag`, the mutual `isEven`/`isOdd`) are untouched |
| `Runtime.lean` | 49 (34) | the eight `*_spec` theorems were `BitVec.toInt_add a b` and the like, and are `by rw [iadd_def]; exact …` (8); the six shift specs, `unfold ishl` to `rw [ishl_def]` (6); the 14 `bv_decide` theorems that began with `unfold` (below) (14); the zero, nonzero and `eq_check` lemmas of the four divisions and of `checkDivisor` to `simp [idiv_def, …]` (14); `idiv_min_neg_one` and `irem_min_neg_one` by `decide` need `rw [idiv_def]` first (2); `i2l_toInt`, `l2i_toNat` (2); `toBool_ofBool`, `ofBool_true`, `ofBool_false` (3) |

**What `bv_decide` needs.** It treats `Java.iadd a b` as an unknown value: `example (a b : JInt) : iadd a b = iadd b a := by bv_decide` fails with "a potentially spurious counterexample". After `simp only [iadd_def]` it proves it. All 16 `bv_decide` theorems of `Runtime.lean` pass: 14 had an `unfold f g` before the call and now have `simp only [f_def, g_def]`; the two others (`idiv_neg_one`, `ldiv_neg_one`) go through `idiv_ne_zero`. The checker's axioms are unchanged (`#print axioms` pins of `Runtime.lean` and `Compare.lean` still hold, `Java.idiv` still depends on `propext` alone).

Probes of the other tactics (`docs/notes/d2-spike/tactic-probes.lean`, run against the sealed runtime; the examples that this table lists as failing fail there on purpose):

| tactic on a closed or open goal | sealed |
|---|---|
| `decide` on `Java.iadd 3#32 4#32 = 7#32` | fails (the kernel does not unfold it) |
| `rfl` on the same | fails |
| `simp [Java.iadd_def]`, or `rw [Java.iadd_def]; decide` | works |
| `unfold Java.iadd; rfl`, `simp [Java.iadd]` | fail (they stop at the holder) |
| `simp [inc]` for a model function `inc` that calls `iadd` | stops at `iadd.holder.val`; `simp [inc, iadd_def]` works |
| `#guard` | works (compiled code) |

So every proof about a model that unfolds a primitive names the equation, and a spec lemma for a primitive (D3's `jstep` registers them, as Aeneas's `step` does) is proved from `f_def` once. `attribute [eqns …]` does not exist in this Lean, so `simp [f]` cannot be made to use the equation; a simp set of `f_def` lemmas would need a `register_simp_attr`, which is a module of `AchatesProof` (it may import `Lean`) and not of `AchatesExec`.

## What this does not show

- **Scale.** The largest document built is 52 methods (28 s at a load of 16, 17 s at a load of 4). The deep tier's document (60 documents of nine methods in one package), the generator's 10,000 programs at C1 and anything larger were not run (scope of this spike). The curve from 9 methods (3 to 12 s) to 52 (17 s) does not look like the kernel's blow-up, and the 4,834-line fixture package is size, not kernel; this is not a measurement at C1's scale.
- **Other costs of the kernel.** Sealing removes the one the notes found: the kernel opening a primitive. Another cost that appears only at a shape no document of this spike has would be a new finding; the emitter's own rules (a join point of a cycle is a function, a `switch` is a chain of tests) stay as M2-T3b wrote them.
- **M8.** D2's spike proof shapes rebuild (`Fixpoint.lean`), and the primitives' specs are proved from `_def`. Proofs about emitted models (`jstep`, M8) were not tried on the sealed runtime.
- **The runtime of M3 and after.** Arrays, objects and the JDK models add primitives; each must be `sealed def` or the failure returns for a function that calls it. The check of `AchatesProof/Sealed.lean` makes that a build failure for a definition directly in `Java` (a primitive in another namespace is not covered).
- **Names.** `Java.f.real`, `.holder`, `.csimp`, `Java.f_def` and `Java.Sealed` are new names that a class of a program could meet. Lean refuses a second declaration ("already declared"), so it is a failed build of generated code and not a wrong model; the same holds for `Java.f` since M1 (`docs/naming.md`, "What the emitter cannot see").
- **Aeneas.** The precedent is the task text's; Aeneas's source was not read.
- The `AchatesProof` build and the proofs were not run by `make proofs` (a TODO until M8); `lake build AchatesProof` is a step of the gate.

## For the decision

If the person returns D2 to `partial_fixpoint` (a new entry in `docs/decisions.md`; `PLAN.md` §4 D2, §13, §15, §16 question 1 and D3 would be edited by a person, as plan-change 1 did for fuel):

- the change here is the precondition: merge it first; the emitter's default is already `partial_fixpoint`, `achates lean` passes no option, and the 146 golden modules with a `partial_fixpoint` stay as they are;
- M3's "Fuel by default" task (`plan/M3.md`, "Carried from M2-S3"), the re-golden of the Lean modules and the second emitter's fuel form would not be needed; `docs/naming.md`'s "Fuel" section would stay as the specification of the option;
- §13's fuel bound and the sentence of decision "D2 at scale" item 4 for `soundness.md` would not be needed; D3's induction on the fuel and the measure of a total-correctness proof would go back to `fixpoint_induct` (M0's proofs);
- the two events of item 6 of that decision are not what happens (a Lean version does not change); this is a third route to the same end, and the entry would say so.

If D2 stays at fuel: nothing in this branch is needed. The spike's driver and the minimal examples (`docs/notes/d2-spike/`) stay useful as the evidence that the failure is the kernel opening a primitive and as a regression test for the mechanism.

## Appendix: per-case tables

### Small-constant documents (24 documents in each mode)

| case | stock runtime | sealed runtime |
|---|---|---|
| `small-0-fixpoint` | builds (7.1 s wall, 6.2 s CPU) | builds (7.8 s wall, 5.7 s CPU) |
| `small-0-fuel` | builds (8.0 s wall, 5.7 s CPU) | builds (6.5 s wall, 5.6 s CPU) |
| `small-1-fixpoint` | builds (8.6 s wall, 5.3 s CPU) | builds (7.7 s wall, 5.2 s CPU) |
| `small-1-fuel` | builds (6.7 s wall, 5.2 s CPU) | builds (7.6 s wall, 5.2 s CPU) |
| `small-2-fixpoint` | builds (3.3 s wall, 4.9 s CPU) | builds (3.0 s wall, 4.4 s CPU) |
| `small-2-fuel` | builds (3.3 s wall, 4.8 s CPU) | builds (3.2 s wall, 4.5 s CPU) |
| `small-3-fixpoint` | builds (3.0 s wall, 4.4 s CPU) | builds (2.9 s wall, 4.2 s CPU) |
| `small-3-fuel` | builds (3.3 s wall, 4.4 s CPU) | builds (2.8 s wall, 4.2 s CPU) |
| `small-4-fixpoint` | builds (5.1 s wall, 6.6 s CPU) | builds (4.2 s wall, 5.8 s CPU) |
| `small-4-fuel` | builds (4.4 s wall, 6.1 s CPU) | builds (4.6 s wall, 6.2 s CPU) |
| `small-5-fixpoint` | builds (5.8 s wall, 7.8 s CPU) | builds (5.7 s wall, 7.3 s CPU) |
| `small-5-fuel` | builds (5.6 s wall, 7.3 s CPU) | builds (5.6 s wall, 7.1 s CPU) |
| `small-6-fixpoint` | builds (4.6 s wall, 5.9 s CPU) | builds (3.8 s wall, 5.2 s CPU) |
| `small-6-fuel` | builds (3.9 s wall, 5.4 s CPU) | builds (3.7 s wall, 5.1 s CPU) |
| `small-7-fixpoint` | builds (4.3 s wall, 5.9 s CPU) | builds (6.8 s wall, 6.2 s CPU) |
| `small-7-fuel` | builds (4.2 s wall, 5.9 s CPU) | builds (7.6 s wall, 6.3 s CPU) |
| `small-8-fixpoint` | builds (3.5 s wall, 4.8 s CPU) | builds (5.3 s wall, 4.8 s CPU) |
| `small-8-fuel` | builds (3.0 s wall, 4.5 s CPU) | builds (5.1 s wall, 4.7 s CPU) |
| `small-9-fixpoint` | builds (4.2 s wall, 5.6 s CPU) | builds (7.7 s wall, 6.3 s CPU) |
| `small-9-fuel` | builds (3.9 s wall, 5.4 s CPU) | builds (8.6 s wall, 6.0 s CPU) |
| `small-10-fixpoint` | builds (9.0 s wall, 6.7 s CPU) | builds (9.3 s wall, 6.5 s CPU) |
| `small-10-fuel` | builds (8.4 s wall, 6.4 s CPU) | builds (8.6 s wall, 6.1 s CPU) |
| `small-11-fixpoint` | builds (8.4 s wall, 4.9 s CPU) | builds (7.5 s wall, 4.6 s CPU) |
| `small-11-fuel` | builds (5.8 s wall, 4.8 s CPU) | builds (6.5 s wall, 4.7 s CPU) |
| `small-12-fixpoint` | builds (9.0 s wall, 7.8 s CPU) | builds (10.2 s wall, 7.8 s CPU) |
| `small-12-fuel` | builds (10.0 s wall, 7.2 s CPU) | builds (7.7 s wall, 7.5 s CPU) |
| `small-13-fixpoint` | builds (9.2 s wall, 6.6 s CPU) | builds (8.3 s wall, 6.7 s CPU) |
| `small-13-fuel` | builds (8.6 s wall, 6.4 s CPU) | builds (8.3 s wall, 6.7 s CPU) |
| `small-14-fixpoint` | builds (6.7 s wall, 5.4 s CPU) | builds (8.2 s wall, 5.6 s CPU) |
| `small-14-fuel` | builds (6.8 s wall, 5.2 s CPU) | builds (6.9 s wall, 5.1 s CPU) |
| `small-15-fixpoint` | builds (9.3 s wall, 7.9 s CPU) | builds (9.8 s wall, 8.0 s CPU) |
| `small-15-fuel` | builds (10.0 s wall, 7.7 s CPU) | builds (11.8 s wall, 8.3 s CPU) |
| `small-16-fixpoint` | builds (6.4 s wall, 4.6 s CPU) | builds (5.1 s wall, 4.4 s CPU) |
| `small-16-fuel` | builds (6.5 s wall, 4.5 s CPU) | builds (4.9 s wall, 4.4 s CPU) |
| `small-17-fixpoint` | builds (6.8 s wall, 5.0 s CPU) | builds (5.1 s wall, 5.1 s CPU) |
| `small-17-fuel` | builds (5.6 s wall, 5.2 s CPU) | builds (4.8 s wall, 4.7 s CPU) |
| `small-18-fixpoint` | builds (8.3 s wall, 8.7 s CPU) | builds (11.7 s wall, 9.3 s CPU) |
| `small-18-fuel` | builds (6.9 s wall, 7.3 s CPU) | builds (8.1 s wall, 7.9 s CPU) |
| `small-19-fixpoint` | builds (4.8 s wall, 6.2 s CPU) | builds (4.9 s wall, 6.0 s CPU) |
| `small-19-fuel` | builds (4.7 s wall, 6.1 s CPU) | builds (4.2 s wall, 5.8 s CPU) |
| `small-20-fixpoint` | builds (4.1 s wall, 5.7 s CPU) | builds (3.9 s wall, 5.2 s CPU) |
| `small-20-fuel` | builds (4.0 s wall, 5.6 s CPU) | builds (3.7 s wall, 5.2 s CPU) |
| `small-21-fixpoint` | builds (2.9 s wall, 4.5 s CPU) | builds (2.6 s wall, 4.0 s CPU) |
| `small-21-fuel` | builds (2.8 s wall, 4.3 s CPU) | builds (2.9 s wall, 4.2 s CPU) |
| `small-22-fixpoint` | builds (2.8 s wall, 4.5 s CPU) | builds (3.2 s wall, 4.4 s CPU) |
| `small-22-fuel` | builds (2.9 s wall, 4.4 s CPU) | builds (2.8 s wall, 4.2 s CPU) |
| `small-23-fixpoint` | builds (3.4 s wall, 4.9 s CPU) | builds (3.2 s wall, 4.7 s CPU) |
| `small-23-fuel` | builds (3.3 s wall, 4.9 s CPU) | builds (3.2 s wall, 4.6 s CPU) |

### M2's fixtures (53 packages, the default emitter)

| case | stock runtime | sealed runtime |
|---|---|---|
| `fx-assembler_java_spec__pack-NamesDropDivisionPop` | builds (2.2 s wall, 3.4 s CPU) | builds (5.7 s wall, 3.5 s CPU) |
| `fx-assembler_review_M2-T1a__pack-EcjLoop` | builds (2.6 s wall, 3.8 s CPU) | builds (7.1 s wall, 3.8 s CPU) |
| `fx-assembler_review_M2-T1d__pack-Edges` | builds (2.1 s wall, 3.1 s CPU) | builds (8.0 s wall, 3.3 s CPU) |
| `fx-assembler_review_M2-T1e__pack-AbsentRef` | builds (2.6 s wall, 4.0 s CPU) | builds (5.5 s wall, 4.0 s CPU) |
| `fx-assembler_review_M2-T2a__pack-IfRule` | builds (2.5 s wall, 3.7 s CPU) | builds (7.5 s wall, 3.8 s CPU) |
| `fx-assembler_review_M2-T2b__pack-NopCallee` | builds (2.1 s wall, 3.0 s CPU) | builds (5.4 s wall, 3.2 s CPU) |
| `fx-ecj_java_pitfall__pack-PitAddOverflowInt` | builds (3.7 s wall, 6.1 s CPU) | builds (8.1 s wall, 6.4 s CPU) |
| `fx-ecj_java_pitfall__pack-PitLoopCounterOverflow` | builds (3.4 s wall, 5.5 s CPU) | builds (7.6 s wall, 5.6 s CPU) |
| `fx-ecj_java_spec_UnsupTryResources` | builds (1.8 s wall, 2.2 s CPU) | builds (3.4 s wall, 2.2 s CPU) |
| `fx-ecj_java_spec__pack-Arith` | builds (5.2 s wall, 8.4 s CPU) | builds (10.3 s wall, 8.8 s CPU) |
| `fx-ecj_java_spec__pack-ExitReturn` | builds (6.2 s wall, 9.7 s CPU) | builds (12.6 s wall, 10.1 s CPU) |
| `fx-ecj_java_spec__pack-LongCmp` | builds (4.1 s wall, 7.0 s CPU) | builds (5.9 s wall, 6.9 s CPU) |
| `fx-ecj_java_spec__pack-NamesLeanKeywordParams` | builds (4.2 s wall, 7.0 s CPU) | builds (6.7 s wall, 6.7 s CPU) |
| `fx-ecj_java_spec__pack-StackDup` | builds (2.5 s wall, 3.8 s CPU) | builds (4.3 s wall, 3.8 s CPU) |
| `fx-ecj_java_tricky__pack-AlgoGcdIter` | builds (7.3 s wall, 10.3 s CPU) | builds (10.7 s wall, 10.4 s CPU) |
| `fx-ecj_java_tricky__pack-NestingElseIfChain` | builds (5.5 s wall, 8.7 s CPU) | builds (8.8 s wall, 8.9 s CPU) |
| `fx-ecj_java_tricky__pack-SwitchFallthrough` | builds (4.7 s wall, 7.2 s CPU) | builds (7.6 s wall, 7.3 s CPU) |
| `fx-ecj_review_M2-S1_EcjShapes` | builds (2.2 s wall, 3.5 s CPU) | builds (4.1 s wall, 3.5 s CPU) |
| `fx-ecj_review_M2-T6a_EmitShapes` | builds (2.2 s wall, 3.3 s CPU) | builds (4.3 s wall, 3.4 s CPU) |
| `fx-javac_java_pitfall__pack-PitAddOverflowInt` | builds (3.8 s wall, 6.2 s CPU) | builds (7.1 s wall, 6.4 s CPU) |
| `fx-javac_java_pitfall__pack-PitLoopCounterOverflow` | builds (3.3 s wall, 5.4 s CPU) | builds (6.3 s wall, 5.6 s CPU) |
| `fx-javac_java_spec_UnsupTryResources` | builds (2.2 s wall, 2.3 s CPU) | builds (3.0 s wall, 2.1 s CPU) |
| `fx-javac_java_spec__pack-Arith` | builds (7.1 s wall, 8.8 s CPU) | builds (8.5 s wall, 8.5 s CPU) |
| `fx-javac_java_spec__pack-ExitReturn` | builds (6.2 s wall, 9.7 s CPU) | builds (10.4 s wall, 10.1 s CPU) |
| `fx-javac_java_spec__pack-LongCmp` | builds (4.4 s wall, 7.1 s CPU) | builds (7.8 s wall, 7.2 s CPU) |
| `fx-javac_java_spec__pack-NamesLeanKeywordParams` | builds (4.2 s wall, 7.0 s CPU) | builds (5.6 s wall, 6.8 s CPU) |
| `fx-javac_java_spec__pack-StackDup` | builds (2.5 s wall, 3.9 s CPU) | builds (2.8 s wall, 3.7 s CPU) |
| `fx-javac_java_tricky__pack-AlgoGcdIter` | builds (8.5 s wall, 10.9 s CPU) | builds (10.7 s wall, 10.5 s CPU) |
| `fx-javac_java_tricky__pack-NestingElseIfChain` | builds (8.2 s wall, 9.4 s CPU) | builds (9.6 s wall, 9.1 s CPU) |
| `fx-javac_java_tricky__pack-SwitchFallthrough` | builds (4.9 s wall, 7.3 s CPU) | builds (7.1 s wall, 7.1 s CPU) |
| `fx-javac_review_M1-S1__pack-DeepBool` | builds (3.7 s wall, 6.0 s CPU) | builds (6.0 s wall, 6.1 s CPU) |
| `fx-javac_review_M1-T1a__pack-Bools` | builds (2.7 s wall, 4.0 s CPU) | builds (4.6 s wall, 4.0 s CPU) |
| `fx-javac_review_M1-T1d__pack-Deep` | builds (3.1 s wall, 4.6 s CPU) | builds (5.2 s wall, 4.6 s CPU) |
| `fx-javac_review_M1-T2__pack-CopyBound` | builds (3.6 s wall, 5.0 s CPU) | builds (4.7 s wall, 5.0 s CPU) |
| `fx-javac_review_M2-S1_EcjShapes` | builds (2.4 s wall, 3.6 s CPU) | builds (3.3 s wall, 3.5 s CPU) |
| `fx-javac_review_M2-T1a__pack-Calls2` | builds (5.1 s wall, 7.7 s CPU) | builds (6.3 s wall, 7.5 s CPU) |
| `fx-javac_review_M2-T1c_NoInit` | builds (2.2 s wall, 2.5 s CPU) | builds (3.2 s wall, 2.4 s CPU) |
| `fx-javac_review_M2-T1d_Names` | builds (3.1 s wall, 2.8 s CPU) | builds (3.0 s wall, 2.7 s CPU) |
| `fx-javac_review_M2-T1e__pack-Nestmate` | builds (2.7 s wall, 2.6 s CPU) | builds (3.5 s wall, 2.8 s CPU) |
| `fx-javac_review_M2-T2a__pack-Nest` | builds (3.2 s wall, 4.7 s CPU) | builds (5.0 s wall, 4.8 s CPU) |
| `fx-javac_review_M2-T3b__pack-Calls` | builds (39.4 s wall, 44.5 s CPU) | builds (63.0 s wall, 49.4 s CPU) |
| `fx-javac_review_M2-T6a_EmitShapes` | builds (2.3 s wall, 3.3 s CPU) | builds (4.7 s wall, 3.3 s CPU) |
| `fx-kotlinc_kotlin_pitfall__pack-PitAddOverflowInt` | builds (3.8 s wall, 6.3 s CPU) | builds (8.2 s wall, 6.6 s CPU) |
| `fx-kotlinc_kotlin_pitfall__pack-PitLoopCounterOverflow` | builds (3.4 s wall, 5.5 s CPU) | builds (8.8 s wall, 5.6 s CPU) |
| `fx-kotlinc_kotlin_spec_UnsupTryFinally` | builds (1.7 s wall, 2.1 s CPU) | builds (4.2 s wall, 2.6 s CPU) |
| `fx-kotlinc_kotlin_spec__pack-Arith` | builds (5.1 s wall, 8.5 s CPU) | builds (11.8 s wall, 8.7 s CPU) |
| `fx-kotlinc_kotlin_spec__pack-ExitReturnMulti` | builds (4.3 s wall, 7.2 s CPU) | builds (7.1 s wall, 7.2 s CPU) |
| `fx-kotlinc_kotlin_spec__pack-LookupSwitch` | builds (3.3 s wall, 5.1 s CPU) | builds (5.4 s wall, 5.0 s CPU) |
| `fx-kotlinc_kotlin_tricky__pack-AlgoGcdIter` | builds (4.7 s wall, 7.5 s CPU) | builds (7.6 s wall, 7.4 s CPU) |
| `fx-kotlinc_kotlin_tricky__pack-KtWhenNoSubject` | builds (8.3 s wall, 11.8 s CPU) | builds (12.6 s wall, 12.1 s CPU) |
| `fx-kotlinc_kotlin_tricky__pack-RecursionMutualParity` | builds (5.6 s wall, 8.6 s CPU) | builds (8.3 s wall, 8.5 s CPU) |
| `fx-kotlinc_kotlin_tricky__pack-TernaryNested` | builds (2.9 s wall, 4.4 s CPU) | builds (4.1 s wall, 4.1 s CPU) |
| `fx-kotlinc_review_M2-T2b_Nops` | builds (2.5 s wall, 3.6 s CPU) | builds (4.7 s wall, 3.9 s CPU) |

### The generated seed set (15 packages)

| case | stock runtime | sealed runtime |
|---|---|---|
| `seed-ecj_c0000` | builds (7.9 s wall, 11.3 s CPU) | builds (21.4 s wall, 14.7 s CPU) |
| `seed-ecj_c0001` | builds (10.3 s wall, 13.1 s CPU) | builds (19.2 s wall, 14.3 s CPU) |
| `seed-ecj_c0002` | builds (14.9 s wall, 19.5 s CPU) | builds (25.0 s wall, 21.9 s CPU) |
| `seed-ecj_c0003` | builds (9.6 s wall, 13.4 s CPU) | builds (19.1 s wall, 15.1 s CPU) |
| `seed-ecj_c0004` | builds (10.5 s wall, 14.4 s CPU) | builds (19.0 s wall, 15.9 s CPU) |
| `seed-javac_c0000` | builds (9.6 s wall, 13.2 s CPU) | builds (17.9 s wall, 14.7 s CPU) |
| `seed-javac_c0001` | builds (13.4 s wall, 14.1 s CPU) | builds (15.1 s wall, 14.5 s CPU) |
| `seed-javac_c0002` | builds (15.7 s wall, 20.1 s CPU) | builds (25.0 s wall, 23.1 s CPU) |
| `seed-javac_c0003` | builds (9.9 s wall, 13.7 s CPU) | builds (16.2 s wall, 15.4 s CPU) |
| `seed-javac_c0004` | builds (11.0 s wall, 14.9 s CPU) | builds (18.5 s wall, 17.1 s CPU) |
| `seed-kotlinc_c0000` | builds (9.4 s wall, 13.1 s CPU) | builds (15.3 s wall, 14.6 s CPU) |
| `seed-kotlinc_c0001` | builds (9.9 s wall, 13.5 s CPU) | builds (15.8 s wall, 15.1 s CPU) |
| `seed-kotlinc_c0002` | builds (16.8 s wall, 21.3 s CPU) | builds (23.7 s wall, 23.5 s CPU) |
| `seed-kotlinc_c0003` | builds (10.2 s wall, 14.1 s CPU) | builds (11.6 s wall, 14.8 s CPU) |
| `seed-kotlinc_c0004` | builds (11.9 s wall, 16.0 s CPU) | builds (13.1 s wall, 16.8 s CPU) |
