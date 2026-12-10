# M3-T4b: the activation commit, attempt 2 (2026-10-05): a stop at step 5, on the CPU cap of two reviewer sets

Session: builder-trusted on `M3-T4b`, the instruction after the reviewer step: (A) commit the fix of `GoldenDocumentsTest`; (B) the person's decision of 2026-10-04 on the names (decision "M3-T4b-names", `docs/naming.md` rule 4a); (C) the activation again, steps 1 to 7 of `plan/M3-tasks.md`, M3-T4b, "Amended at M3-T4b-done". **Result: (A) and (B) are committed and checked; (C) stopped at step 5: nothing of steps 2 to 6 is committed, the tree is restored.** Attempt 1 is `docs/notes/m3-t4b-activation.md`. Logs and copies are in `build/names/`, `build/deep-logs/` and `build/gate-logs/` (git-ignored); the activation-state `STATUS.md` is `build/names/STATUS.activation.md`.

## 1. What is committed

| commit | what |
|---|---|
| `0624a82` | (A) `GoldenDocumentsTest`: a scalar method is accepted as before, or every reason is `UNKNOWN_EXTERNAL` naming a method of the document that is rejected; the assertion stays strict (the patch of `docs/notes/m3-t4b-activation/golden-documents-test.patch`, applied as it was). |
| `11eb412` | (B) rule 4a, `lean-constructors.txt`, `LeanNames.constructorSpelling`, `Scope.bind`, the tests, `docs/naming.md`, decision "M3-T4b-names" in `docs/decisions.md`. |

### (B) in detail

- **The set** is derived, not written: for `Z B S C I J` and arrays of them to three dimensions (24 Lean types, from `LeanEmitter.leanType`) the installed Lean (`lake env lean`, `import AchatesExec`) reduces each type with `whnf` and the probe collects the constructor names of the head and, recursively, of the arguments that are types. Result: `Bool` (`false`, `true`), `BitVec` (`ofFin`), `Option` (`none`, `some`), `Subtype` (`mk`), `List` (`nil`, `cons`): `cons false mk nil none ofFin some true`. `V` (`unit`) is not a type of a local (`docs/ir-spec.md` section 1). The file is `frontend/emit/src/main/resources/achates/emit/lean-constructors.txt`; `EmitterTest.theListOfConstructorsIsWhatTheInstalledLeanSaysAboutTheTypesOfLocals` compares it with the probe exactly, and asserts that `Ir.Type` permits `Prim` and `ArrayType` only, so a new kind of type fails it until the test and `leanType` know it. Mutant: the file without `mk` fails it (run, then restored).
- **The rule is by name, not by type** (`Scope.bind(irName)` does not know the type; one set for every variable). The person's text says "a constructor of its Lean type"; the set is the union over the types, so every variable that the linter would read is renamed and a few more are (a `some` of type `I`). Said in the decision (item 3).
- **The collision check.** The person's text says "the existing collision check (refuse the document, name both ids) still applies to the new names". For a variable the check that exists is `Scope.unique` (a `_` is appended until the spelling is free), not a refusal; the refusal that names both ids is the check on function names, which the rule does not touch. So `none` and an IR local that is literally `j_none_` give `j_none_` and `j_none__` in either order (`NamesTest`, and the shape `p.A#ctors` has that pair). **If the person meant a refusal for variables, that is a different rule and a new decision.**
- **Tests:** `NamesTest.aVariableNamedLikeAConstructorGetsJBeforeAndAnUnderscoreAfter` and the property test of the spellings (the constructors and their spellings are in its pool; no spelling is the name of a constructor); `ArraysTest.everyNameOfAConstructorOfATypeOfLocalsIsSpelledJBeforeAndUnderscoreAfter` (the text of `p.A#ctors([I[IIII)I`: array parameters `none`, `some`, an array local `cons`, `true`, `false`, `nil`, `mk`, `ofFin`, and a local `j_none_`); `ArraysRunTest` builds that shape with Lean (a warning is a failure) and runs four rows against outcomes worked out by hand. **Without the rule the build prints the reviewer's warning** (`Funs.lean:33:15: Local variable 'none' resembles constructor 'Option.none'`), run to see it and restored. `./gradlew :frontend:emit:test` 94 tests ok; `make t0` ok (28.1 s).
- **No committed golden changed:** `achates fixtures golden` after the change: 532 IR documents, 532 manifests, 2,660 Lean modules equal, 0 failures. In the activation tree (attempt 2) the only documents with a parameter or local of one of the eight names are `{ecj,javac}/review/M3-T4b/Names.ir.json`, method `globals([I[IIII)I` (`some`, `none`); their `Funs.lean` has `(j_some_ : _root_.JArrayRef _root_.JInt) (j_none_ : _root_.JArrayRef _root_.JInt)`, and the locals `JArrayRef`, `JArray` and `Bridge_` of the same method are as before.

## 2. The deep tier for the fix (by hand: the generator step is the person's)

`AFFECTED=1 make deep` since `main` selects `:frontend:cli :emit :lift :own :structure` and 872 methods. Run as `tier_deep` runs its steps, without the fresh gate (the activation gate is the one that matters, and the tier would add the generator step, 9,999 programs): log `build/deep-logs/names-*.txt`, script `build/deep-logs/run-deep.sh`.

| step | result | seconds |
|---|---|---|
| `gradle deepTest` of the five modules | ok, exit 0 | 3,177 |
| `conformance --ops all --affected --since main --profile deep` | 0 of 81 operations affected | 1 |
| `diff --method all --affected --since main --profile deep` | **872 methods pass, 0 fail, 0 not modeled, 4,410,010 rows, 0 mismatches**, 24 units, 0 memoized | 194 |
| generator at scale (9,999 programs) | **not run** (the person's decision: once, unattended, after M3-T8) | — |

## 3. The activation, steps 1 to 4 (all as the plan says)

1. `main` is at `43aed74`, already merged (`f17600e`): nothing to merge.
2. `STATUS.md`: the Done lines of M3-T1c and M3-T4b, the 154 waiting lines and the 7 comments removed (the heading and the form comment kept); `fixtures lint` 669 valid, 0 waiting parts.
3. `fixtures build`: 992 built; `fixtures golden --update`: 992 documents, 992 manifests, 4,960 modules, **3,220 changed**; `evidence --all --update`: **exit 0, 7,665 methods judged, 7,665 pass, 0 pending, 0 fail** (6,864 differential results read), 37 s.
4. `git status --porcelain -uall -- tests/fixtures/expected/`: **3,680 lines, all `??`**; 460 IR + 460 manifest + 2,300 Lean + 460 evidence; by compiler (IR files) javac 164, ecj 163, kotlinc 123, assembler 10; every one of the 460 pairs has exactly 1 IR, 1 manifest, 5 Lean, 1 evidence (checked per key). `fixtures golden` ok (992 equal in each of the three kinds), `evidence --all` ok (992 results equal, 0 differ), `fixtures lint` 0 waiting parts.

## 4. Step 5: `make gate`, once, in the foreground (log `build/gate-logs/m3-t4b-activation-attempt2-gate.txt`)

**FAILED, over budget: 605.9 s of 600, and one step `OVER CAP`.** The Bash tool moved the command to the background at 600 s; the log was read, not the wrapper's exit code. Host load 10 to 11 at the end (probe factor 3.5 to 3.8 from 420 s on; 1.00 before).

```
review fixtures: M3-S1                       OVER BUDGET       166.1    165.6     66.7
review fixtures: M3-T1c                      OVER BUDGET       148.8    148.3     40.7
review fixtures: M3-T3a                      OVER BUDGET       120.4    120.0     36.1
review fixtures: M2-S1                       OVER BUDGET        12.6     12.3      0.1
review fixtures: M3-T4a                      OVER CAP          199.5    212.8     93.1     1.00     93.1
determinism check (extract, lean twice, cmp) OVER BUDGET         0.0      0.0      0.0
total                                        FAILED, over budget    605.9    600.0
```

`OVER CAP: review fixtures: M3-T4a used 93.1 CPU seconds (user + sys of its own processes), the factor read while it ran was 1.00, so 93.1; the cap is 60.0`. **Every check of the set passed** ("M3-T4a review: all checks pass"; check 1: `goldens same 992, different 0, skipped 0, partial 400`). Ok in the gate: every other step that finished: lint, build, list, keywords, mutation self-test, `check-promise`, `lake build`, `gradle build` (15.1 s: `GoldenDocumentsTest` passes), the sets `M0-T5 M1-S1 M1-T1d M1-T6 M2-T1a M2-T1d M2-T1e M2-T2b M2-T3b M3-D2spike M3-R2 M3-T11 M3-T12 M3-T13a M3-T1a M3-T3b M3-T3c M3-T6` (`M3-T6` check 1: 992 files, 7,665 methods, 0 pairs without a result; `M3-D2spike` ok), the build of generated code (89.1 s, 38.8 CPU s), `conformance --profile quick`, `diff --profile quick` (7,719 methods, 0 mismatches, 1,696,322 rows, memoized), the coverage rule (594 of 594). **No set with a failing check pins the waiting state** (the only reds the plan allows): `M3-T6` and `M3-D2spike` are green on the activation tree.

**Cancelled or never started** (OVER BUDGET rows, and 14 sets with no row), each run once alone, as the plan says (not a second gate): `M3-S1 M3-T1c M3-T3a M2-S1 M0-T3b M0-T4 M0-T6 M1-S2 M1-T1a M1-T2 M1-T3 M2-T1c M2-T2a M2-T3a M2-T6a M3-T16b M3-T2` three at a time, then the timed `M1-T4b` alone: **all 18 exit 0, every check ok** (`build/names/sets/`); `scripts/determinism.sh`: ok, 992 IR documents, 992 manifests and 672 package files identical in two runs, 108 s.

### The CPU of the sets, alone

Run one at a time with the gate's JVM options (`JAVA_OPTS=-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`, as `short_jvm` exports them), host load 1 to 3 (`build/names/sets2/`); user + sys; the gate's cap is 60 CPU s. The "earlier" column is what an earlier gate read on an earlier tree (`docs/notes/emitter-m3-gate.md`, `docs/reviews/M3-T1c.md`). **The column "HEAD, restored" is the same two sets on the restored tree at `11eb412`, before the activation (waiting lines in, no new golden): the activation is not what makes them heavy.**

| set | wall s | CPU s (activation tree) | CPU s (HEAD, restored) | earlier | cap 60 |
|---|---|---|---|---|---|
| `M3-T4a` | 48.8 | **93.9** | **96.2** | 31.6 to 33 | **over** |
| `M3-T3a` | 37.9 | **74.0** | **72.1** | 23.5 | **over** |
| `M3-T1c` | 27.0 | 51.9 | | 23.3 | ok |
| `M2-S1` | 25.9 | 49.6 | | | ok |
| `M2-T2a` | 21.0 | 38.7 | | | ok |
| `M3-S1` | 20.6 | 35.9 | | 17.6 | ok |
| `M0-T6` | 16.6 | 19.7 | | | ok |
| `M1-T1a` | 12.4 | 19.5 | | | ok |
| `M1-T2` | 8.2 | 15.6 | | | ok |

Two more runs on the current tree say it is not the sets' files either: `M3-T3a` as of `7ce4922` reads 73.9 CPU s, and `M3-T4a` as of `7ce4922` (the whole `tests/fixtures/review` of that commit, one check failing as its old `Reemit3` expects) 101.3. **Where the CPU goes:** `M3-T4a`: check 3 (30 programs of `achates gen` through javac, `extract --closure`, `check` and `lean --manifest`, each a JVM of the CLI) is 36 s of its 49 s of wall time; `M3-T3a`: nine probe JVMs (three in check 1, six planted faults in check 3) of about 7 CPU s each, and the javac of its kit. **I did not find why the earlier readings were 31.6 and 23.5**: the code of `frontend/{lift,own}` is the same since `7ce4922`; the trees before `M3-T3c` ran no `check`, and the emitter did not run the checker.

(The same sets run three at a time without the gate's JVM options read up to 96 CPU s: a measurement of the wrong kind; the gate's own reading of `M3-T4a`, 93.1 at factor 1.00, agrees with the table.)

## 5. Findings (by owner)

**Finding 1: two reviewer sets are over the gate's CPU cap (60 CPU s) at `11eb412`, activation or not, and the cap is not mine to raise.** Owner: **a reviewer step on this branch** (`tests/fixtures/review/M3-T4a/` and `M3-T3a/`), or the architect if the cap is to change (`REVIEW_CPU_CAP_MS=60000` in `scripts/gate.sh`; a budget is not raised by a builder, CLAUDE.md "Never"). Both pass every check. **The activation is not the cause: the same two sets read 96.2 and 72.1 CPU s on the restored tree at `11eb412` (section 4).** The first full gate to reach them on this branch was this one (earlier gates stopped before them or had them switched off in a scratch copy), so it is the first time the cap was read for them since `M3-T3c` and `M3-T4b`:
- `M3-T4a`, 93.9 CPU s in the activation tree, 96.2 before it (cap 60). Check 3 is the part that costs (36 s of 49 s of wall time); check 1 (the second emitter on every Lean golden, 992 now, 532 before) is not the main part, as the same figure on both trees shows. The set has a `--deep` mode already (about 150 CPU s more); the gate part could run fewer programs in check 3 (30 now) and `--deep` the rest.
- `M3-T3a`, 74.0 and 72.1 CPU s (cap 60). Nine probe JVMs of about 7 CPU s each (check 1: three; check 3: six planted faults; `--deep` has twelve). Fewer planted faults in the gate part, or the probes in one JVM, would bring it under.
With the two sets at about 170 CPU s the gate's wall time is near its 600 s on a loaded host (605.9 s at load 10; I cannot say whether a quiet host would have kept it).

**Closed by this attempt (not a finding): `GoldenDocumentsTest` and the naming rule are in and green** (`gradle build` ok in the gate, the 94 emit tests, `build of generated code` ok: the two packages that failed in attempt 1, `_pack-Checks`, build with `j_none_`).

**Nothing for the test writer, the architect on the naming, the lifter or the emitter:** the 7,665 evidence results are all `pass`, `review/M3-T6` and `M3-D2spike` are green on the activation tree, and no committed golden changed.

## 6. What the next sessions do

1. **Reviewer step on this branch** for finding 1 (the cost of `M3-T4a` and `M3-T3a`), or an architect decision on the cap (for these two sets, or a measured per-set allowance with a decision entry). Then no change to anything else. **The gate of this branch is red at these two sets whatever else is done**, with or without the activation; a merge gate would stop there too.
2. **The activation again**, from step 2 (`main` is merged; merge it again only if it moved and merges cleanly). Expected: the same 460 pairs, 3,680 new files (3,220 golden, 460 evidence), `evidence --all` exit 0, the gate green or over budget only; the deep tier of the fix is done (section 2) and is not repeated unless trusted code changes.
3. Then round 2 (`docs/reviews/M3-T4b.md` to `status: requested (round 2)`, with the range, the counts of section 3 and the gate's table), which also reads the fixes of this attempt (`0624a82`, `11eb412`) and the deep result.

## 7. Commands, to redo it

```
git merge-tree --write-tree HEAD main                      # clean and nothing new: skip the merge
python3 docs/notes/m3-t4b-activation/activate_status.py STATUS.md   # the waiting lines out (asserts 154 + 7); then the two Done lines (text: the first two lines under "Done this milestone" of build/names/STATUS.activation.md, now in section 8)
bin/achates fixtures lint && bin/achates fixtures build --out build/fixtures
bin/achates fixtures golden --update                       # 3,220 new files
bin/achates evidence --all --update                        # exit 0, 7,665 pass
make gate > build/gate-logs/<name>.txt 2>&1                # the table, not the wrapper's exit code
```

## 8. The two Done lines, as written in the activation tree (not committed)

```
- M3-T1c · branch M3-T1c (builder-trusted, 2026-10-04): **done: the lifter and the structurer read arrays, narrow types, `void` and the null tests; written with M3-T4b's Done line (decision "M3-integ": M3-T1c reaches `main` with M3-T4b).** Reviewed (`docs/reviews/M3-T1c.md`, round 1 approved); the 62 headers of `review/M3-T1a` and `review/M3-T1c` derived again from the text by the reviewer step on `M3-T4b`; `OPEN_FINDINGS` empty. Notes `docs/notes/lift-m3.md`, decision "M3-T1c".
- M3-T4b · branch M3-T4b (builder-trusted, 2026-10-05): **done: the emitter writes the models of the methods the checker accepts, and the activation of the waiting fixtures is in this commit (decision "M3-T4b-done").** `LeanEmitter` reads the checker's resolution (`docs/ownership.md` section 9, `docs/naming.md` "Arrays, narrow types and the checker (M3)"); round 1 approved (`docs/reviews/M3-T4b.md`); the three stale evidence results written (`c560241`); the activation attempt of 2026-10-04 stopped at step 4 and its four findings are closed (the reviewer step on the 62 headers and the two second emitters; `GoldenDocumentsTest`; the rule 4a of `docs/naming.md`, decision "M3-T4b-names"). **The 154 waiting lines are removed; the goldens (IR, manifest, five Lean modules) and the evidence result of each newly active (fixture, compiler) pair are in this commit (460 pairs: javac 164, ecj 163, kotlinc 123, assembler 10; 3,680 new files, none changed or deleted; `evidence --all` exit 0, 7,665 methods judged, 7,665 pass; `fixtures lint` 669 valid, 0 waiting parts); round 2 confirms them** (`docs/reviews/M3-T4b.md`, "Round 2"). Gate and deep: "Last gate", "Last deep run".
```
