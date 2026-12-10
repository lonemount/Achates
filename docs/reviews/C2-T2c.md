status: approved (round 2)

# C2-T2c — the patches of the validation check's entries, and the stale ones: review

Request (builder, 2026-11-17, the gate's session). **Range:** `git diff main...C2-T2c` (branch merged with `main` at `6cbfa7fba`, `Merge C2-T1g`, as `4bc234f50`; the branch's own part is 22 files, 429 insertions, before this file). **Paths** (all untrusted; the narrow review): `mutation/patches/tvcheck/*.patch` (19 new files, each a `git diff` of existing files under `lean/AchatesProof/TvCheck/`; `lean/` itself is unchanged), `docs/notes/c2-t2c.md`, `docs/runs/C2.md` ("C2-T2c", twice: the patches, then the gate), `STATUS.md`, this file. Task: `plan/C2-tasks.md`, "C2-T2c"; the note `docs/notes/c2-t2c.md` has the commands, logs and checksums.

## Item 3 of the entry (the reviewer's), as `plan/C2-tasks.md` has it

> **The reviewer** (`ops/finish -r C2-T2c`, on this branch, before the merge): each new or redefined patch against its entry's `bug`; and the sets that read the patches or the catalog which C2-T1a's record found red, or this branch makes red: `review/M3-T18` (its pins: the entry under "Failures under triage", (a) and (b); the `not applicable` pins of the six entries of M6-F6 and M6-F6b; the changed-line hashes of each redefined patch) and `review/M4-F4` (its deep 1 rows, by C2-T1a's class), each with `run.sh .` and `run.sh --deep .` exit 0.

**C2-T1a's routing of `review/M6-F6`** (`docs/runs/C2.md`, "C2-T1a", F5; "Routing": "C2-T2c's reviewer step: `review/M6-F6` (F5)"): `review-M6-F6 --deep` rc 1, 37 s, `FAIL the lines differ from expected/own-corpus.txt`: every line of the control is `2193 documents, 15405 entries`, the pin says 2192 and 15404 (the corpus grew by one document and one entry; `ValidationBoundary` of M12-T8 is the candidate; the per-plant `differ from the control` counts are the same as pinned). Class: pin of the corpus size stale; owner: its reviewer. Its `tools/Judge6f.java` and `tools/Plant6f.java` match the grep for `mutate|catalog.toml|mutation/patches`, so it is in this step. The set's gate part `run.sh .` exits 0 (this gate: `review fixtures: M6-F6` ok, 21.7 s); the builder did not run its `--deep`.

## The patches: each new, none refreshed

**New: the 19 patches below**, one for each C2-F1 entry of `mutation/catalog.toml` (component `tvcheck`, kind `lean-patch`), under `mutation/patches/tvcheck/<id>.patch` (a subdirectory: `review/M3-T18` reads the top level). **Refreshed or redefined: none.** `bin/achates mutate --targets all --check-patches --with-waiting` reports no stale and no uncompilable patch: the two `lift-const-d4-*` entries (STATUS "Findings", M6-T3b) read `changed 4` and `changed 1` (redefined in M6 by `b4f3a1e4e` and `d6f0373a1`), so the plan's item 2 asks for no change and none was made. How each patch plants its entry's `bug` (from the note, "Item 1"; each elaborates against the built library; the unplanted check and six plants were run on a model by hand, the others by the planting check below):

| Entry | Where | What the patch does |
|---|---|---|
| `tvcheck-assumes-drop-last-word` | `Check.lean`, `checkMethod` | the built statement takes `m.words.dropLast` |
| `tvcheck-assumes-add-word` | same | `m.words ++ [Sem.Word.noOom]` |
| `tvcheck-assumes-swap-first-two` | same | the first two words of a list of two or more are swapped |
| `tvcheck-writes-drop-first` | same | `m.writes.drop 1` |
| `tvcheck-id-other-method` | `Check.lean`, `checkMethod` and its one call | a new parameter `stated`, the first accepted method's id (`methods[0]!.id`), is the `<id>` of the built `Sem.tv` term |
| `tvcheck-digest-not-compared` | `Input.lean` `checkDigest`; `Check.lean` `compareIr` | the manifest's `ir_sha256` and the file's digest are read and not compared; `compareIr` skips the constant `sha256` (the package's `Ir.sha256` against the digest of the IR file is the second place that compares them: the writer's `Ir.sha256` is the digest of the file it was given) |
| `tvcheck-doc-from-package` | `Check.lean`, `validateTerms` | the comparison of the package's `Ir` module with the writer's fresh terms (`compareIr`) is not made |
| `tvcheck-type-defeq-not-equal` | `Check.lean`, `checkMethod` | `Expr.equal ci.type expected \|\| Lean.Kernel.isDefEqGuarded imported {} ci.type expected` |
| `tvcheck-theorem-name-only` | same | the block that compares the theorem's type with the built statement (and prints the differing arguments) is removed; the kind, module, function and axioms checks stay |
| `tvcheck-instance-funs-admitted` | `Check.lean`, `checkInterpretations` | `instance.module` is not raised for a declaration of the package's `Funs` module |
| `tvcheck-instance-library-replaced` | `Check.lean`: a new `libraryTwin`, `checkInterpretations`, `checkMethod` | round 2 (F1's repair, the reviewer's file `tests/fixtures/review/C2-T2c/repair/tvcheck-instance-library-replaced.patch`, 42 lines, sha256 `740635315fcb…`; round 1's patch only chose between two refusal rules and planted nothing a package can show). The package's instance stands where the library's stands in the interpretation, and is admitted: `libraryTwin` gives, for a package declaration whose type is an interpretation class (`Sem.Abs`, `Sem.AbsRes`, `Sem.Fn`) at a type for which the library has an instance, the library's instance (by synthesis in the reconstructed environment); `checkInterpretations` does not raise `instance.module` for such a declaration; `checkMethod` compares the theorem's type with the built statement after each such package instance in it is read as its library twin. The priority is extension state that the check never loads, so any package instance of the library's class and type is taken. An instance of a type the library has none for (`Funs`'s) stays `instance.module` |
| `tvcheck-replay-skips-dependency` | `Check.lean`, `replayPackage` | the package's modules but `Tv` (and `AchatesProof`) are imported from their compiled output (`importModules`, `loadExts := false`); only the `Tv` module's declarations go to `replayChecked` |
| `tvcheck-replay-trusts-olean` | same | the package's modules are imported from their compiled output and no declaration reaches `replayChecked`; the result is that import's kernel environment |
| `tvcheck-axiom-sorryax-admitted` | `Check.lean`, `checkAxioms` | `sorryAx` is in the list of admitted axioms |
| `tvcheck-axiom-bvdecide-admitted` | same | `bvDecideAxiom` (`<theorem>._native.bv_decide.ax_<n>`, a `Name.str (Name.str _ "bv_decide") "ax_..."`) is admitted beside the three |
| `tvcheck-axioms-direct-only` | `Check.lean`, `axiomClosure` | the axioms are those among the constants the declaration's own type and value name; the recursion into them is gone |
| `tvcheck-two-theorems-one-method` | `Check.lean`, `validateTerms` | the loop that refuses a `Sem.tv` theorem of the `Tv` module that no manifest entry validated (`theorem.extra`) is removed |
| `tvcheck-missing-theorem-validated` | same | an accepted entry with no `<fn>.tv` and no uncovered record is pushed to `validated` |
| `tvcheck-refusal-exit-zero` | `Main.lean`, `main`'s `catch` | in the `--package` mode a marked refusal ends with exit 0; the self-test's own refusals (mode `--self-test`) keep exit 1 |

Two choices a reader of the entries would not guess (the note has the reasons): `tvcheck-refusal-exit-zero` is a plant of the `--package` mode only (a `return 0` on every error ends the self-test's wrapper with exit 3, a harness error); the replay entries use `importModules` over the package's compiled output, not an unchecked insert (`Lean.Kernel.Environment`'s constructor and `add` are private).

## The acceptance's commands, their exits and summary lines

(Lane L, cores 8 to 11, from `108b3217e` and `0960ffa6d`; logs under `build/c2t2c/`, not committed; sizes and checksums in `docs/runs/C2.md`, "C2-T2c — the patches ...". The merge of `main` touched none of what they read, so they were not rerun.)

| Command | Exit | Summary |
|---|---|---|
| `bin/achates mutate --check-planting --tier quick --targets tvcheck` | **0** | 19 plantings, none `FAILED`; last line `planting tvcheck-refusal-exit-zero ok: step=apply/build/suite:first status=caught: refused <self-test> self-test.rule class-value: expected types.command, exit 0`, then `rc=0`. 12 `caught` at the first suite, 7 `survived` it: `-writes-drop-first`, `-digest-not-compared`, `-type-defeq-not-equal`, `-instance-library-replaced`, `-axiom-sorryax-admitted`, `-axioms-direct-only`, `-two-theorems-one-method` (reasons read from `SelfTest.lean`'s plants, not measured: note, "The acceptance commands"; the deep run's later suites decide each) |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | **0** | 10 plantings, none `FAILED`; `tvcheck-assumes-drop-last-word` `ok: step=apply/build/suite:first status=caught: refused tricky.AlgoAdler#adler32([B)I statement.term ... differs from the manifest-constructed Sem.tv term (arguments [6])`, then `rc=0` |
| `bin/achates mutate --targets all --check-patches --with-waiting` | **1** | 115 lines `applies, compiles, changed <n>` (109 with n > 0 and the six below), 19 `tvcheck` lines `applies, builds`; 0 stale, 0 uncompilable; `rc=1` on the six pinned lines |

**The six lines of that exit 1** (the same in the Java-only run; each already pinned by `review/M3-T18/expected/check-patches.tsv`; no patch refresh changes one):

```
lift-cf2-name-only                       `fixtures dump` fails with the mutant's CLI: ... 16 more (4 s)
kotlin-fact-wrong-overload               applies, compiles, changed 0 (no fixture part is changed) (22 s)
kotlin-arity-guard-dropped               applies, compiles, changed 0 (no fixture part is changed) (23 s)
lift-kd2-marker-ctor-body-unchecked      applies, compiles, changed 0 (no fixture part is changed) (22 s)
lift-kd3-marker-slot-read-allowed        applies, compiles, changed 0 (no fixture part is changed) (22 s)
lift-ks1-final-check-dropped             applies, compiles, changed 0 (no fixture part is changed) (22 s)
```

**The question for the architect (task C2-T2e; STATUS "Needs a human", the entry beginning "Architect (then the operator, who opens C2-T2d)"), stated here and not a block on this review or this gate:** acceptance 1's `--check-patches` exit 0 is not met on `main` or on this branch, and C2-T2d's fourth line (a `--check-patches` line that fails stops the lines) reads the same exit. `lift-cf2-name-only`: `fixtures dump` stops, the class-path index refuses the planted reader's `CF2: duplicate method` (decision "M5-F3b-f2", round 2: not catchable, the rate's reading is the person's); the five `changed 0`: fixtures the test writer has not written (M6-F6, M6-F6b; M6-F4's part 2; C2-T2d's open gap). Options: (1) C2-T2d's fourth line passes when its output is exactly these six lines (the judge of `review/M3-T18 --deep`, `tools/checkpatches.py`, reads the same output and its exit, so it is a reading and loosens no rule); (2) the test writer writes the five fixtures and the architect decides what `lift-cf2-name-only` becomes (a plant in the reader of the translated classes alone would not stop the class-path index; it changes what the C1 rate counts: the person's).

**For `review/M3-T18 --deep` (the reviewer's choice; the note's last section):** its deep 1 launches `mutate --check-patches --with-waiting --keep` with no `--targets`, whose default `all` has held `tvcheck` since C2-T2b; `tools/checkpatches.py` judges only `java-patch` ids, so each of the 19 `tvcheck-*` lines (`applies, builds`) fails as `a line that is no entry's` (run on the real output: `checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other)` and 19 such failures; `build/c2t2c/judge/judge.log`). Red on `main` since C2-T2b, for a cause that is neither (a) nor (b) of the set's STATUS entry; the judge must read the `tvcheck` lines, or `run.sh` must pass `--targets` the eight components. Not edited by the builder (`tests/fixtures/review/**`). The set's `run.sh .` exits 0 on this tree (this gate: `review fixtures: M3-T18` ok, 0.2 s).

**Also open for the reviewer's step (STATUS "Failures under triage", by grep):** the entry `tests/fixtures/review/M3-T18` (`run.sh --deep`: pins (a) and (b) stale on `main`), the entry `tests/fixtures/review/M4-F4` (`--deep`, deep 1: `dumps4: 54 failure(s)`, `M4-F4 review set: 1 FAIL`), and the `not applicable` pins of the six entries of M6-F6 and M6-F6b (`mutation/catalog.toml`): five still read `changed 0` (the five of the six lines above), the sixth, `kotlin-unsigned-classifier-as-signed`, reads `applies, compiles, changed 15` (the pin file says so: "changes 15 parts now and has no line"); the gate part `run.sh .` of M3-T18, M4-F4, M5-F3a, M5-F3b, M5-F3b-f2, M6-F6, M6-F6b, M6-G4, M6-G5 and C1-S5-f1 exits 0 on this tree (builder, before the merge: 0 each, 1 s to 46 s; and in this gate).

## This gate's table (`make gate`, lane T, once; the full table in `docs/runs/C2.md`, "C2-T2c — the gate")

Started 22:40:24Z, ended 23:04:17Z, host quiet at the start (load 1.19). Every step `ok` (221 step and set rows: 178 `ok`, 43 `ok (memoized)`; 193 of them are `review fixtures` sets, all `ok`, none over its cap); no `STALL DIAGNOSTIC`; no wall-clock limit ended a step (wall 1431.7 s of 1800 s). The one failing line is the total: **over budget only**, which CLAUDE.md counts (not rerun).

```
total FAILED, over budget wall=1431.7 budget=600 limit=1800.0 C=4890.0 f=1.00 judged=4890.0 Q=4/1 S=2400.0 (wall over the budget)
```

The steps that are not review sets, as the gate printed them:

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  1.6   1797.0      1.7
achates fixtures lint                        ok                  0.4   1794.9      0.5
achates fixtures build                       ok                  1.3   1794.5      2.0
achates fixtures list                        ok                  0.5   1793.1      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.8   1792.5      0.6
semantics sentence citations                 ok                  0.2   1791.6      0.1
deep verdict judge self-test                 ok                  1.0   1791.3      1.2
make check-promise                           ok                  0.0   1790.2      0.0
lake build AchatesExec AchatesProof conformance ok                 38.0   1797.6     23.2
mutation runner self-test                    ok                 52.7   1791.3     57.1
gradle build                                 ok                623.1   1795.0      3.2
golden IR and Lean of the fixtures           ok                  2.3    563.6      2.7
JDK/Kotlin model closure (49 roots)          ok                  2.4    552.7      2.2
make check-roles                             ok                  0.3    632.3      0.1
proofs                                       ok                850.4   1580.1    630.9
build of generated code                      ok                 63.4   1580.1     59.5
keys: the proof's reading of the reports     ok                 14.1    608.4     11.8
conformance --profile quick                  ok                  2.1   1398.6      3.7
determinism check (extract, lean twice, cmp) ok                 39.2   1393.0     19.9
near-miss quick (11 programs, all compilers) ok                  0.7    547.0      0.9
diff --profile quick, fixtures + generated   ok                 64.1   1516.6    105.9
evidence --all                               ok                 38.5   1353.6     82.6
coverage rule (achates coverage)             ok                  1.1   1792.5      0.9
licenses of the public fixtures (achates licenses check) ok                  4.6   1792.5      2.3
gradle child-JVM tests, alone (solo)         ok                106.4    544.8      0.5
gradle daemons                               accounting            -        -   1200.6
the gate's own shell                         accounting            -        -    326.9
```

## Round 1 (reviewer, 2026-11-17 and 18, lane L, cores 8 to 11, this container 16 GB; branch head `95e0a16b8`)

**The property** (`plan/C2-tasks.md`, "C2-T2c", items 1 to 3; `docs/mutation.md`, "The `tvcheck` component"). Each patch plants exactly its entry's `bug`, no more and no weaker: the validation check built with it accepts what the entry says the planted check accepts, refuses what it says it refuses, and answers as the unplanted check on everything else. And the sets that read the patches or the catalog are green on the branch by their own rule (no wider tail, retry, skip or weaker check).

**The question** (the narrow review): can the change make a real failure pass, vanish or read as something else, or make a result be recorded or stored wrong? **Yes, in one place: finding F1.** One of the 19 patches plants nothing that a package can show, so every run records `survived` for a bug that was never in the check, and C2-T2d's reading of the component (`plan/C2-tasks.md`, "C2-T2d": "every entry caught at deep") can never hold for it whatever suite is written. The other 18 patches plant their entries' bugs; the three sets of item 3 are green.

**How the patches were judged.** Not by the planting check alone (seven of the 19 `survived` their first suite, with reasons the builder read and did not measure): the set `tests/fixtures/review/C2-T2c` holds 28 witness packages (its README has the table), each run through the unplanted check and through the check built with each of the 19 patches, in a scratch root whose `lean/` is a copy (19 x 28 runs, each plant built as `scripts/tv-check.sh` builds it). The verdicts are pinned in `expected/verdicts.tsv`: for each entry the witnesses its plant must move, and the control's verdict on every other witness. What each plant moved is the README's second table; in short:

- `-assumes-drop-last-word`, `-add-word`, `-swap-first-two`: the honest packages are refused by `statement.term`, argument 6 (the words), and the manifest with one word more, one fewer, the first two swapped is accepted, each by its own plant only.
- `-writes-drop-first`: the golden with `writes` `[a]` is refused at argument 5; the manifest that names a written parameter the theorem does not is accepted. `-id-other-method`: the golden's second method is refused at argument 2; a package of one method is not touched.
- `-digest-not-compared`: a manifest with another digest, the same document in other bytes, and a package whose `Ir.sha256` is another digest are each accepted; a package whose `Ir.doc` differs stays refused. `-doc-from-package`: that package is accepted (and see O1).
- `-type-defeq-not-equal`: the theorem typed by a reducible name of the statement is accepted; a theorem about another function, other words or other writes stays refused. `-theorem-name-only`: all of those are accepted; the axiom rules and `theorem.missing` stay.
- `-instance-funs-admitted`: an interpretation instance in `Funs` (also under a reducible name of the class) is accepted; one in `Tv` stays refused.
- `-replay-skips-dependency`: a `False` of `Funs` added without the kernel's check, with the theorem proved from it, is accepted; the theorem itself added so stays refused. `-replay-trusts-olean`: both are accepted.
- `-axiom-sorryax-admitted`, `-axiom-bvdecide-admitted` (not `native_decide`'s axiom), `-axioms-direct-only` (not an axiom the theorem's own value names): each accepts its one witness.
- `-two-theorems-one-method`: a second `Sem.tv` theorem (of another function, or the method's own statement under another name) is accepted. `-missing-theorem-validated`: no theorem and no record is `1 validated`; with the emitter's record it stays `0 validated, 1 uncovered`.
- `-refusal-exit-zero`: all 25 refused witnesses print the same rule and end with exit 0; the accepted ones are as before. `Main.lean` takes the `--package` mode in one argument order only, the patch's own pattern, so no call of that mode escapes the plant.

The builder's records were read against the logs under `build/c2t2c/` (sizes, checksums, the counts 110 + 6, 19 `applies, builds`, 12 caught and 7 survived, 10 plantings): they agree.

### F1 (blocking; builder): `tvcheck-instance-library-replaced.patch` plants nothing a package can show

The patch adds `&& !interpretationClass (...)` to the condition of `library.declaration` in `checkInterpretations`. That condition and the next line's are, with A `trusted.contains n`, B and C `moduleOf trusted n` is neither `Types` nor `mod`, D `mod != Types`, I the type's head is an interpretation class:

```
unplanted:  if A && B && C       then refuse library.declaration;   if D && I then refuse instance.module
planted:    if A && B && C && !I then refuse library.declaration;   if D && I then refuse instance.module
```

The two differ only where A, B, C and I all hold. If D holds too, the planted check refuses on the next line by `instance.module`: the same refusal under another rule's name. If D does not hold (`mod` is `Types`), C is B, and a constant of the package's `Types` that the reconstruction has in another module was refused before this function by `compareTypes` (`types.term`). And a package constant under a name of the library never arrives here: `replayInput` refuses it (`kernel`, `declared twice`) or, for a theorem of one statement, drops it without an origin. So the planted check accepts exactly the packages the unplanted one accepts. The entry's `bug` is that the package's instance "replaces the library's in the interpretation of the function and is admitted"; nothing is admitted.

Measured: the check built with the patch gives the control's verdict on all 28 witnesses, among them `i-high` (`Tv` declares `instance (priority := high) : Sem.Abs JInt`, the library's class and type, and `<fn>.tv`'s statement is elaborated with it: `instance.module` in both), `i-other` (the same for `Sem.Abs JLong` in `Funs`: `instance.module` in both) and `i-name` (a module that declares an interpretation instance under a library constant's name: `kernel Sem.tv`, declared twice, in both). The planting check's `survived` is this, not a missing plant of the self-test.

What it records wrong: `survived` at every tier, for a bug that the check never had; no suite, present or future, can catch it, so the component's deep row cannot reach "every entry caught" and the survivor would be read as a gap of the suites.

The same kind elsewhere: none. Each of the other 18 plants moves at least one witness (above), and none answers as the control on all.

**Repair (word for word).** Replace the patch by the file filed with the set:

```
cp tests/fixtures/review/C2-T2c/repair/tvcheck-instance-library-replaced.patch mutation/patches/tvcheck/tvcheck-instance-library-replaced.patch
```

(42 lines, sha256 `740635315fcbc26da64d814ac7fb3336c1caf716c807f272a0448252e74b3493`; a `git diff --no-index --no-prefix` of `Check.lean` as the others are; 17 lines added, 2 removed.) It plants the entry's second alternative, the one Lean allows (a second declaration under the library's own name cannot be in one environment): a new `libraryTwin` gives, for a package declaration whose type is an interpretation class at a type for which the library has an instance, the library's instance (by synthesis in the reconstructed environment); `checkInterpretations` does not raise `instance.module` for such a declaration; and `checkMethod` compares the theorem's type with the built statement after each such package instance in it is read as its library twin. So the package's instance stands where the library's stands in the interpretation, and is admitted. The priority itself is extension state that the check never loads, so the plant takes any package instance of the library's class and type.

Checked before it was given: it applies to the tree (`git apply --check`); the check builds with it as `scripts/tv-check.sh` builds it, `AchatesProof.TvCheck.InputTests` included; through the 28 witnesses it moves exactly two, `i-high` and `i-other`, to `1 accepted, 1 validated`, and leaves 26 as the control (`i-funs`, an instance of a type the library has none for, stays `instance.module`, so the plant is not `-instance-funs-admitted`'s; that entry's plant in turn leaves `i-high` refused); `scripts/tv-check.sh --self-test` with it exits 0 (`tv-check self-test: ok (22 plants and 22 honest forms)`), so the planting check reads `survived`, not a harness error; `tools/tvpatches.py` on a copy of the tree with the file in place prints `19 patches as pinned; 0 failure(s)`. The set's pins for this entry (`expected/changed-lines.sha256`, `expected/patches.tsv`, the two lines of `expected/verdicts.tsv`) are the repair's, so the set turns green with the copy above and nothing else; the patch of round 1 fails it (the gate part: `its changed lines are not the pinned ones`; the deep part: `i-high` and `i-other`). Then: the row of this entry in `docs/notes/c2-t2c.md` and in this file's request (what the patch does), `bin/achates mutate --targets tvcheck --check-patches --only tvcheck-instance-library-replaced` (`applies, builds`) and the planting check of that entry, and the request for round 2. Nothing else of the change is asked to move.

### The sets (item 3), each in the foreground or detached with its PID waited for, on the branch

| Set | What was stale | Repair, by the set's own rule | `run.sh .` | `run.sh --deep .` |
|---|---|---|---|---|
| `review/M3-T18` | (a) and (b) of its entry: nothing, M12-S4 (`49a4608f0`) had repaired both (the pin of `lift-jdk-link-interface-methodref` taken out; `tools/dumps.py` reads an element store of a value rooted at `S(F)` as kept by both own mutants). (c): deep 1's default `--targets all` holds `tvcheck`, and the judge had no reading of its 19 lines | `tools/checkpatches.py` reads them: a `lean-patch` entry passes with `applies, builds` alone, anything else fails and counts toward the exit the lines give; one line each; a `java-patch` entry in that form fails. The launch is not narrowed (the choice decision "C2-T2e" on `main`, item 1 (c), also makes). Twelve new plants in `--self-test` (44 in all). `run.sh`'s view `jp/` leaves the kept roots of those entries out (no dump there; `tools/dumps.py` reads the `java-patch` entries). No pin added, none removed | exit 0: `patches: 116 java-patch entries, 116 patches parsed, 0 failure(s)`; `checkpatches --self-test: ... 44 of 44 plants caught; 6 pins ...; 0 failure(s)`; `M3-T18 review set: all ok` | exit 0, 2026-11-17 23:13Z to 2026-11-18 02:12Z (beside this review's other runs on the lane's four cores, host 1-minute load 6 to 16): `checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)`; `ok   lift-cf2-name-only: the pinned dump stop; ...`; `own: 13385 methods in the control manifests (70 whose ALIAS_STORE is a field's alone, left as they were by both; 8 with an element's ALIAS_STORE of a value rooted at S(F), kept by both)`; `dumps: 0 failure(s)`; ten `ok` rows of the attribution table; `M3-T18 review set: all ok` |
| `review/M4-F4` | nothing: the 54 rows of its entry (found by M8-T5x) were repaired by M12-S4's judges; C2-T1a's run had exit 0, and so has this one | none | exit 0: `M4-F4 review set: all ok` | exit 0, 23:40Z to 00:06Z: `dumps4: 0 failure(s)`; `power4: 12 plants, 0 failure(s)`; `M4-F4 review set: all ok` |
| `review/M6-F6` | C2-T1a's F5: `expected/own-corpus.txt` says 2,192 documents and 15,404 entries, the corpus has 2,193 and 15,405 | re-pinned by `run.sh --deep --update`, the diff read: four lines, each only in its two counts. The one IR golden more is `javac/review/M12-T8/ValidationBoundary` (one method, `review.ValidationBoundary#value()I`), the only file added under `tests/fixtures/expected/ir` since the pin; no own patch moves its entry, and the per-plant counts (2, 3 and 11) are as pinned | exit 0: `M6-F6 review: ok (24 checks)` | before: exit 1, `FAIL the lines differ from expected/own-corpus.txt`; after: exit 0, `M6-F6 review: ok (25 checks)` |

The pins item 3 names, as the deep run of `review/M3-T18` printed them: the five `not applicable` lines of M6-F6 and M6-F6b (`kotlin-fact-wrong-overload`, `kotlin-arity-guard-dropped`, `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed`, `lift-ks1-final-check-dropped`: `applies, compiles, changed 0 (no fixture part is changed)`, each as pinned); the sixth entry, `kotlin-unsigned-classifier-as-signed`, `changed 15` (no pin, as M12-S4 left it); `lift-cf2-name-only` its pinned dump stop; `lift-jdk-link-interface-methodref` `changed 1` and `own-jdk-arraycopy-unequal-paths-accepted` `changed 3` (no pin); `lift-const-d4-loader-defines-classpath` `changed 4`, `lift-const-d4-loader-reused` `changed 1`. No patch was redefined, so no changed-line hash moves (`patches: 116 ... 0 failure(s)`). The other 110 `java-patch` entries print `applies, compiles, changed <n>` with n above 0, the 19 `tvcheck` entries `applies, builds` (the runner's base build of the check, cold, then 24 to 33 s each).

Logs (under `build/rv-c2t2c/deep/`, not committed): `m3t18.log` 14,839 bytes, sha256 `572fa353440785d2…`; `m4f4.log` 6,118 bytes, sha256 `92aa27e4adfa7f63…`. Commands: `bash tests/fixtures/review/<set>/run.sh [--deep] .`.

**The other sets that read the patches or the catalog** (`grep -lE 'mutate|catalog\.toml|mutation/patches'` under `tests/fixtures/review`: 31 sets). The branch's own part adds 19 files in a new directory and changes no patch, no catalog entry and no code, so a pin can move only for a set that walks `mutation/patches` below its top level, that launches the runner over every component, or that names the new kind. None but `review/M3-T18` does: every other launch of the runner names its `java-patch` ids by `--only` (M4-F4, M5-F3a, M6-F6b, M12-S4, M5-mutdeep-f2's tools), the listings of `*.patch` are of the sets' own directories, and `tvcheck` or `lean-patch` occurs in no other set. Every set's gate part ran ok in the builder's gate on this head (193 sets). Nothing else to run or repair.

**Decision "C2-T2e" (on `main` since `b8cb66f99`, after this branch's last merge of `main`)** makes the acceptance's first line `review/M3-T18`'s `run.sh --deep .` exit 0 "on the branch's final head". The run above is on `95e0a16b8` with the set as this commit files it; F1's repair changes one patch that this run applies and builds, so the run for the acceptance is after the repair (round 2 names it).

### Fixtures filed

`tests/fixtures/review/C2-T2c/` (new): `run.sh`, `reads`, `README.md`, `tools/{tvpatches,witness,verdicts}.py`, `inputs/plant.ir.json`, `expected/{changed-lines.sha256,patches.tsv,verdicts.tsv}`, `repair/tvcheck-instance-library-replaced.patch`. No file carries the fixture marker (the judged inputs are packages made at run time). It has no timed assertion, so it is not for `TIMED_REVIEW_SETS`. **It fails against the branch, by F1 alone:**

```
$ bash tests/fixtures/review/C2-T2c/run.sh .
FAIL tvcheck-instance-library-replaced: its changed lines are not the pinned ones (cd3d41f5238d…, pinned d91f041a1f8e…): read it against the entry's `bug` again, run the witnesses (run.sh --deep), then re-pin (tvpatches.py --pin)
FAIL tvcheck-instance-library-replaced: its files and line counts are `Check.lean	2	1`, pinned `Check.lean	17	2`
tvpatches: 19 lean-patch entries, 19 files in mutation/patches/tvcheck, 18 patches as pinned; 2 failure(s)
C2-T2c review set: 1 FAIL

$ bash tests/fixtures/review/C2-T2c/run.sh --deep .
ok   28 witnesses built
ok   control: 28 witnesses
ok   <each of the 18 other entries>: 28 witnesses, <n> moved by the plant as its entry's bug says, <28 - n> as the control
FAIL tvcheck-instance-library-replaced: i-high: expected `0 tv-check: 1 accepted, 1 validated, 0 uncovered`, the check gives `1 instance.module`
FAIL tvcheck-instance-library-replaced: i-other: expected `0 tv-check: 1 accepted, 1 validated, 0 uncovered`, the check gives `1 instance.module`
C2-T2c review set: 2 FAIL
```

The deep part as filed (one witness at a time), alone on the lane, 2026-11-18 02:12Z to 02:56Z, exit 1: `ok   28 witnesses built`; `ok   control: 28 witnesses`; 18 `ok` lines, one per other entry (moved: 14, 14, 14 for the three `assumes` entries; `-writes-drop-first` 2; `-id-other-method` 1; `-digest-not-compared` 3; `-doc-from-package` 2; `-type-defeq-not-equal` 1; `-theorem-name-only` 6; `-instance-funs-admitted` 3; `-replay-skips-dependency` 1; `-replay-trusts-olean` 2; `-axiom-sorryax-admitted` 1; `-axiom-bvdecide-admitted` 1; `-axioms-direct-only` 1; `-two-theorems-one-method` 2; `-missing-theorem-validated` 1; `-refusal-exit-zero` 25; every other witness as the control); the two `FAIL` lines of `tvcheck-instance-library-replaced` above; `C2-T2c review set: 2 FAIL` (the gate part and that entry). Log `build/rv-c2t2c/deep/c2t2c-final.log`, 3,325 bytes, sha256 `2d7cb006160f1f1f…`, not committed. The same verdicts came from the measuring runs before the set was written (each patch planted by hand in a scratch root, 23:25Z to 00:47Z).

`bash scripts/gate.sh --prove-reads C2-T2c` runs the gate part in a copy that holds only what `reads` declares and prints the same lines (`18 patches as pinned; 2 failure(s)`, then `reads: C2-T2c: FAILED with only what it declares`): nothing fails for a file the declaration lacks; the proof passes when the set does.

A note on the first full deep run (00:48Z to 01:31Z): it ran the witnesses three at a time, and under the plant of `tvcheck-replay-trusts-olean` two of them (`t-swap`, `i-alias`) read `1 stage2.run` where the control's verdict was due. The container's `memory.events` showed `oom_kill 2` and `memory.peak` at the 16 GB limit: one run of the check holds up to 5.9 GB under that plant (measured alone, where both witnesses give the control's verdict), and three at a time beside `review/M3-T18`'s deep run did not fit. That was the set's defect, not the patch's: `run.sh` now runs one witness at a time (its comment and the README say why), and the entry is `ok` in that form. `review/M3-T18`'s run was not touched by it (its 116 + 19 lines are all in their judged forms).

Repaired sets: `tests/fixtures/review/M3-T18/{run.sh,tools/checkpatches.py,README.md}`, `tests/fixtures/review/M6-F6/{expected/own-corpus.txt,README.md}`.

### What was tried and did not break it

- A plant that does more than its `bug`: every plant through every witness, the witnesses of the other entries included; apart from O1 no plant moves a witness that its entry does not name.
- `-digest-not-compared`'s two halves apart: the manifest's digest alone (`m-digest`), the file's bytes alone (`ir-bytes`), the package's `Ir.sha256` alone (`p-sha`); all three are needed and all three are planted.
- `-refusal-exit-zero` on a refusal of the parent's own (`manifest.digest`) and of stage 2 (the statement, the instances, the axioms, the kernel's replay): exit 0 each time; a stage's own exit 1 is turned into the parent's refusal line and then into exit 0 (stage 1's is in the builder's planting log, `types.command`, exit 0).
- `-replay-skips-dependency` against `-replay-trusts-olean`: `k-tv` tells them apart, as the self-test's `kernel` and `kernel-dep` plants did in the builder's planting log.
- `-axiom-bvdecide-admitted` on `native_decide` (`…_native.native_decide.ax_1_1`): still refused; the plant's pattern is `bv_decide`'s names only.
- `-id-other-method` when the first ACCEPTED method is the entry itself, `-writes-drop-first` and the `assumes` plants on empty lists (`honest` has `writes` `[]`): no change, as the bugs say.
- The patches' form: each is a diff of existing `.lean` files under `lean/AchatesProof/TvCheck/` and applies without fuzz (`tools/tvpatches.py`; a file beside them, a changed `+` line are refused, tried on a copy).

### Observations (none blocks)

- **O1, `tvcheck-doc-from-package` is a little wider than its words.** It drops `compareIr` whole, so beside `Ir.doc` and its parts the package's `Ir.sha256` and `Ir.entries` are not compared either: `p-sha` (only `Ir.sha256` differs) is accepted under it, as under `-digest-not-compared`. Both suites that catch it do so by a plant of the document (the self-test's `implemented-by`, review/M12-T7b's `doc`), so no record is wrong today; the narrower form is `compareIr (expected.filter fun (n, _) => n matches .str _ "sha256" || n matches .str _ "entries") imported` in place of the removed call (not built here). Pinned as measured.
- **O2, `tvcheck-two-theorems-one-method`'s "validates the method by either of them"** cannot be seen: two theorems of one statement differ only in their proofs, and the planted check reads `<fn>.tv` alone. The plant is the entry's last clause, "a second or extra `Sem.tv` theorem is not refused".
- **O3, which named suite has a plant for the seven that survived their first suite** (read from `SelfTest.lean`'s list and review/M12-T7b's cases, not measured; for C2-T2d's reading): review/M12-T7b's `writes`, `sorry` and `extra` are plants of `-writes-drop-first`, `-axiom-sorryax-admitted` and `-two-theorems-one-method`. For `-digest-not-compared`, `-type-defeq-not-equal`, `-axioms-direct-only` and `-instance-library-replaced` (repaired) I find no plant in the self-test, review/M12-T7b, M12-T7c or M12-T7d: they would survive the deep run as real gaps. This set's witnesses `m-digest`, `ir-bytes` and `p-sha`, `t-alias`, `a-lemma`, `i-high` are the plants that catch them (each refused by the unplanted check, accepted by the planted one); review/M12-T7b's cases are the reviewer's to add, the self-test's the check's owner's.
- **O4, acceptance 1's `--check-patches` exit 0** is not met for the six pinned lines, as the request says; the question is the architect's (STATUS, "Needs a human") and no patch can change it. Not judged here.
- **O5, cost.** review/M3-T18's deep part now also builds the validation check's base and the 19 plants (the judge reads the lines rather than the launch leaving the component out). No measurement made of it beyond the run's wall time above.

## Round 2 request (builder, 2026-11-18, lane T, cores 0,2,4,6, this container 16 GB)

**What is asked.** Round 2 of F1 (`### F1` above): the repair applied word for word, and nothing else of the change moved. **Range:** `git diff main...C2-T2c`; the commits since round 1's rejection (`74b18e745`): `1d38fe87d` (`Merge branch 'main' into C2-T2c`, `main` at `6bc698f55`, `Merge C2-T1h`: `scripts/gate.sh`, `scripts/gate-install-test.sh`, `tests/fixtures/review/M6-r12-f1/**`, `STATUS.md`, `docs/{decisions.md,notes/c2-t1h.md,runs/C2.md}`, `plan/C2-tasks.md`; no conflict; nothing of `lean/`, `mutation/`, `frontend/` moved, so the built library and the 19 patches' other files are as round 1 judged them) and `ad235e259` (`C2: mutation: tvcheck-instance-library-replaced: F1's repair, the reviewer's patch`: the patch, its row in `docs/notes/c2-t2c.md` and its row in the table "The patches" above, the note's "Round 2" section). The commit of this request follows (`C2: mutation: request round 2`: this file, `docs/runs/C2.md` "Round 2 gate", `STATUS.md`).

**The repair.** `cp tests/fixtures/review/C2-T2c/repair/tvcheck-instance-library-replaced.patch mutation/patches/tvcheck/tvcheck-instance-library-replaced.patch`, exit 0; the file is 42 lines, sha256 `740635315fcbc26da64d814ac7fb3336c1caf716c807f272a0448252e74b3493` (as F1 gives it), and no other file under `mutation/` or `lean/` changed. What the patch does is the entry's row of "The patches" above (updated): a new `libraryTwin` in `Check.lean` gives, for a package declaration whose type is an interpretation class at a type for which the library has an instance, the library's instance (by synthesis in the reconstructed environment); `checkInterpretations` does not raise `instance.module` for such a declaration; `checkMethod` compares the theorem's type with the built statement after each such package instance in it is read as its library twin.

**The commands of F1's follow-up, each with its exit and summary line** (this worktree on `ad235e259`'s tree; the harness's base build is cold in each; logs under `build/c2t2c/`, not committed; the note `docs/notes/c2-t2c.md`, "Round 2", has the same):

| Command | Exit | Summary line |
|---|---|---|
| `bin/achates mutate --targets tvcheck --check-patches --only tvcheck-instance-library-replaced` | **0** | `tvcheck-instance-library-replaced        applies, builds (853 s)`; `r2-check-patches.log`, 153 bytes, sha256 `269bce6df8b1ea4f…` |
| `bin/achates mutate --check-planting --tier quick --targets tvcheck --only tvcheck-instance-library-replaced` (the planting check's command of "The acceptance's commands" above, with `--only`) | **0** | `planting tvcheck-instance-library-replaced        ok: step=apply/build/suite:first status=survived:  (1186.1 s)`; `r2-planting.log`, 265 bytes, sha256 `a35e10d4ab9e0bb9…` |

The planting check reads `apply` and `build` ok and `survived` at the first suite (`tvcheck:self-test`; its pass is `caught`, `survived` or `not applicable`): the plant is in the check, which builds, and no plant of the self-test reaches it (your O3: `i-high` and `i-other` are what catch it). The builder did not rerun the witnesses or `scripts/tv-check.sh --self-test` (measured by you on this very file).

**The set `review/C2-T2c`, gate part, in this gate:** `tvpatches: 19 lean-patch entries, 19 files in mutation/patches/tvcheck, 19 patches as pinned; 0 failure(s)`, `C2-T2c review set: all ok` (round 1's head: `18 patches as pinned; 2 failure(s)`). Its deep part (`run.sh --deep .`, about 45 min alone on the lane) and `review/M3-T18`'s (`run.sh --deep .`, about 3 hours: decision "C2-T2e", the acceptance's first line "on the branch's final head") are the reviewer's, after this repair; the builder ran neither.

**This gate's table** (`make gate`, lane T, once, host quiet at the start (1-minute load 1.47); started 03:50:16Z, `make`'s PID 42562, ended 04:11:03Z; the full table in `docs/runs/C2.md`, "C2-T2c — the gate", "Round 2 gate"). Every step `ok` (222 step and set rows: 179 `ok`, 43 `ok (memoized)`; 194 of them are `review fixtures` sets, all `ok`, none over its cap), plus the two `accounting` rows; none failed, none cancelled, none `OVER CAP` or `OVER LIMIT`; no wall-clock limit ended a step (wall 1246.2 s of 1800 s). One `STALL DIAGNOSTIC` (`build/gate.log` line 3953, step `gradle build`, "under 1 CPU second in 120 seconds": the wrapper waiting on its daemon; the step ended `ok` at 595.9 s, as in C2-T1g's and C2-T1h's gates). The one line it fails on is the total: over the budget only, which CLAUDE.md counts, so it was not rerun (the log: 5,030,609 bytes, sha256 `9ea33808cea66175…`, not committed):

```
total FAILED, over budget wall=1246.2 budget=600 limit=1800.0 C=4279.7 f=1.00 judged=4279.7 Q=4/1 S=2400.0 (wall over the budget)
```

The steps that are not review sets, as the gate printed them:

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.2   1796.9      0.3
achates fixtures lint                        ok                  0.3   1796.3      0.5
achates fixtures build                       ok                  1.2   1795.9      2.2
achates fixtures list                        ok                  0.9   1794.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.3   1793.6      0.6
semantics sentence citations                 ok                  0.3   1792.2      0.1
deep verdict judge self-test                 ok                  1.4   1791.8      1.1
make check-promise                           ok                  0.0   1790.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.0
mutation runner self-test                    ok                 51.2   1791.8     57.0
gradle build                                 ok                595.9   1796.3      3.2
golden IR and Lean of the fixtures           ok                  2.2    757.3      2.7
JDK/Kotlin model closure (49 roots)          ok                  2.4    749.9      2.2
make check-roles                             ok                  0.3    813.3      0.2
proofs                                       ok                153.4   1588.3     91.0
build of generated code                      ok                 65.9   1588.3     59.5
keys: the proof's reading of the reports     ok                 11.4    790.7      8.9
conformance --profile quick                  ok                  2.7   1449.9      3.7
determinism check (extract, lean twice, cmp) ok                 23.8   1390.3     19.6
near-miss quick (11 programs, all compilers) ok                  0.8    744.6      0.8
diff --profile quick, fixtures + generated   ok                 71.2   1522.0    104.0
evidence --all                               ok                 41.3   1366.3     84.0
coverage rule (achates coverage)             ok                  1.7   1793.7      1.0
licenses of the public fixtures (achates licenses check) ok                  5.2   1793.7      2.3
gradle child-JVM tests, alone (solo)         ok                 86.5    719.6      0.8
gradle daemons                               accounting            -        -     15.7
the gate's own shell                         accounting            -        -   1487.0
```

## Round 2 (reviewer, 2026-11-18, lane L, cores 8 to 11, this container 16 GB; branch head `3e314cf2a`)

**Verdict: approved.** No finding. F1's repair is the one filed, applied word for word, with the follow-up F1 names; nothing else of the change moved since round 1; the set filed in round 1 is green against the branch, gate part and deep part; and `review/M3-T18`'s `run.sh --deep .` exits 0 on the final head, which is the acceptance's first line (decision "C2-T2e", item 1 (a)).

**The property** (round 1's, unchanged): each patch plants its entry's `bug` and nothing else, so that a `caught` or a `survived` recorded for the entry is a statement about that bug; and the sets that read the patches or the catalog judge the branch as it is.

**The question** (the narrow review): can the change make a real failure pass, vanish or read as something else, or make a result be recorded or stored wrong? **No.** Round 1's one place (F1) is repaired; the other 18 patches and every file they are applied to are byte for byte what round 1 judged.

### F1's repair, checked

- **Word for word.** `cmp tests/fixtures/review/C2-T2c/repair/tvcheck-instance-library-replaced.patch mutation/patches/tvcheck/tvcheck-instance-library-replaced.patch`: identical; 42 lines, sha256 `740635315fcbc26da64d814ac7fb3336c1caf716c807f272a0448252e74b3493`, as F1 gives it. The set's files are unchanged since round 1's commit (`git diff --stat 74b18e745 3e314cf2a -- tests/fixtures/review` lists only `review/M6-r12-f1`, which is `main`'s), so the pins that judge the patch are the ones round 1 filed.
- **The follow-up F1 names, each present:** the entry's row in `docs/notes/c2-t2c.md` (both tables: what the patch does, and why it survives its first suite) and in this file's request table; `bin/achates mutate --targets tvcheck --check-patches --only tvcheck-instance-library-replaced` (`applies, builds`, exit 0); the planting check of the entry (`ok: step=apply/build/suite:first status=survived`, exit 0); the request for round 2. The rows say what the patch does in F1's words. `survived` at the first suite is the true reading: `scripts/tv-check.sh --self-test` with the patch exits 0 (round 1, measured on this very file), and the witnesses below are what catch it.
- **Nothing else moved.** `git diff 95e0a16b8..3e314cf2a` is round 1's commit (`74b18e745`), the merge of `main` (`1d38fe87d`) and two commits of the builder. The merge is git's own, with no edit by hand: its tree is the tree `git merge-tree --write-tree 74b18e745 6bc698f55` writes (`67f1f8f61aac…`), and on every path the branch does not own the branch equals `main` (`git diff --stat main 3e314cf2a`: 39 files, all the task's: the 19 patches, the note, this file, `docs/runs/C2.md` in one added block, `STATUS.md`, the reviewer's sets). `ad235e259` changes the patch, the note and one row of this file's request table; `3e314cf2a` this file (the first line and the request appended; round 1's text is unchanged but for those), `docs/runs/C2.md` ("Round 2 gate", added lines only) and one line of `STATUS.md`. Under `lean/`, `mutation/`, `frontend/`, `scripts/` and `bin/` the only file that differs from round 1's head, `main`'s two gate scripts aside, is the one patch.

### The sets, on the final head `3e314cf2a` (tree clean), one at a time, alone on the lane

| Command | Exit | Result lines |
|---|---|---|
| `bash tests/fixtures/review/C2-T2c/run.sh .` | 0 | `tvpatches: 19 lean-patch entries, 19 files in mutation/patches/tvcheck, 19 patches as pinned; 0 failure(s)`; `C2-T2c review set: all ok` |
| `bash tests/fixtures/review/C2-T2c/run.sh --deep .` (detached, its PID waited for; 04:14:54Z to 04:57:53Z) | not saved by the launch; the last line is printed only on the path that returns 0 (`[ "$fails" = 0 ]`), and the log holds no `FAIL` | `ok   28 witnesses built`; `ok   control: 28 witnesses`; 19 `ok` lines, one per entry, moved / as the control: 14/14, 14/14, 14/14 (the three `assumes` entries); `-writes-drop-first` 2/26; `-id-other-method` 1/27; `-digest-not-compared` 3/25; `-doc-from-package` 2/26; `-type-defeq-not-equal` 1/27; `-theorem-name-only` 6/22; `-instance-funs-admitted` 3/25; **`-instance-library-replaced` 2/26** (`ok   tvcheck-instance-library-replaced: 28 witnesses, 2 moved by the plant as its entry's bug says, 26 as the control`: `i-high` and `i-other` accepted, `i-funs` and `i-name` as the control); `-replay-skips-dependency` 1/27; `-replay-trusts-olean` 2/26; `-axiom-sorryax-admitted` 1/27; `-axiom-bvdecide-admitted` 1/27; `-axioms-direct-only` 1/27; `-two-theorems-one-method` 2/26; `-missing-theorem-validated` 1/27; `-refusal-exit-zero` 25/3; `C2-T2c review set: all ok`. The 18 other entries' counts are round 1's |
| `bash tests/fixtures/review/M3-T18/run.sh --deep .` (detached, its PID waited for; 04:58:10Z to 06:49:42Z) | **0** | `patches: 116 java-patch entries, 116 patches parsed, 0 failure(s)`; `checkpatches --self-test: ... 44 of 44 plants caught; 6 pins (5 not applicable, 0 harness error, 1 dump stop; ...); 0 failure(s)`; `ok   lift-cf2-name-only: the pinned dump stop; the mutant's dump run again stops at the index on kotlin.ContextParametersKt__ContextKt, whose 6 methods named context differ by descriptor (CF2 read on the name alone)`; `checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)`; `own: 13385 methods in the control manifests (70 whose ALIAS_STORE is a field's alone, left as they were by both; 8 with an element's ALIAS_STORE of a value rooted at S(F), kept by both)`; `dumps: 0 failure(s)`; ten `ok` rows of the attribution table; `M3-T18 review set: all ok` |
| `bash scripts/gate.sh --prove-reads C2-T2c` | 0 | `reads: C2-T2c: passes with only what it declares` |

The lines of `review/M3-T18`'s deep 1, which is `bin/achates mutate --check-patches --with-waiting --keep` at the default `--targets all`: 110 `java-patch` entries print `applies, compiles, changed <n>` with n above 0; the six that fail the command are each as pinned (`lift-cf2-name-only` the dump stop; `kotlin-fact-wrong-overload`, `kotlin-arity-guard-dropped`, `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed` and `lift-ks1-final-check-dropped` `applies, compiles, changed 0 (no fixture part is changed)`); the 19 `tvcheck` entries print `applies, builds` (`tvcheck-instance-library-replaced        applies, builds (25 s)`); the exit is the one the lines give. No pin was added or removed in this round, so item 1 (d) of the decision has nothing to judge.

Logs (under `build/c2t2c-r2/`, not committed): `deep.log` 2,712 bytes, sha256 `a666c1a113092de3…`; `m3t18-deep.log` 14,817 bytes, sha256 `e2d44697133610ac…`. The container's `memory.events` read `oom_kill 0` during `review/M3-T18`'s run. The other two sets of item 3 (`review/M4-F4`, `review/M6-F6`) read nothing that moved since round 1 (no patch of theirs, no catalog entry, no golden; `main`'s merge brought gate scripts and `review/M6-r12-f1` only); their gate parts are `ok` in the builder's round 2 gate, as are all 194 sets, and their deep parts stand as round 1 ran them.

### Fixtures filed

None new. `tests/fixtures/review/C2-T2c/` as round 1 filed it, now green against the branch (above). `repair/tvcheck-instance-library-replaced.patch` stays as the record of the repair F1 filed; the gate part reads the patch under `mutation/patches/tvcheck`, not this copy.

### What was tried and did not break it

- The repaired plant against its neighbour: under it `i-funs` (an instance of a type the library has none for) stays `instance.module` and `i-name` stays the kernel's `declared twice`, so it is not `-instance-funs-admitted`'s plant; under that entry's plant `i-high` (an instance in `Tv`) stays refused, and `i-other`, whose instance is in `Funs`, is admitted by each of the two for its own reason. All as `expected/verdicts.tsv` pins them, on the final head.
- A merge that edits by hand: the merge commit's tree against git's own merge of its two parents (equal), and the branch against `main` path by path (only the task's files differ).
- A builder's commit that moves more than F1 asks: the three commits' file lists and, for this file, every removed line since round 1 (the first line and one table row).
- A set that `main`'s merge turned red: none; every set is `ok` in the builder's gate on the merged tree, and the three run here are green.

### Observations (none blocks)

- **O6, `STATUS.md` after the merge of `main`: four lines under "Failures under triage" said open what is closed; this commit takes them out.** The merge is clean, but git placed `main`'s rewrite of the three C2-T1g entries (`scripts/gate.sh` `named_scripts`/`keep_named`; `review/M6-r12-f1/run.sh --deep .`, "red on `HEAD`"; `bash scripts/gate.sh --self-test`, 7 `self-test FAIL` lines) below the branch's older text of the same three instead of in its place, so each stood twice: the text of before C2-T1h, and directly under it `main`'s, which says it is repaired on C2-T1h. It also brought back the entry "review/M2-T6a, review/M4-T15b, review/M6-F6 (C2-T1a, F3 to F5)", which round 1 had taken out (F3 and F4 repaired by C2-T1b, on `main`; F5 by round 1's re-pin of `review/M6-F6`). No failure is hidden by this and no result of the change is wrong (each line says open something that is repaired), so it does not answer the question; left in, the four lines would reach `main` with this branch and send a session to three repaired things and one repaired set. `STATUS.md` is the reviewer's to write: the four lines are removed here, and `main`'s three repaired entries stay byte for byte as `main` has them.
- **O7, the entry under "Needs a human"** (the command's exit 1 on six pinned lines, the builder's of 2026-11-17) is answered by decision "C2-T2e"; `plan/C2-tasks.md` asks the next session after the merge of `main` to mark it so, and the builder's round 2 session did not. Marked in this commit (the entry kept, "Answered" appended); round 1's O4 is closed by the same decision and by the run above.
- **O8, the acceptance's two planting commands** (`--check-planting --tier quick --targets tvcheck`, and `--one-per-path --tier quick`) were run whole on round 1's head; after the repair the builder ran the first with `--only` the repaired entry (exit 0). Each entry is planted in a scratch of its own from files that did not move, so the other 18 results and the one-per-path run stand; not rerun here.
- **O9, round 1's O1 to O3 and O5 stand as written.** O3 for C2-T2d's reading: the repaired entry survives its first suite as six others do, and for four of the seven (`-digest-not-compared`, `-type-defeq-not-equal`, `-axioms-direct-only`, `-instance-library-replaced`) no named suite has a plant today; this set's witnesses are the models.
- **O10, wall time** (no measurement of cost made): `review/M3-T18`'s deep part alone on the lane's four cores took 1 h 52 min (round 1, beside other runs: 3 h); `review/C2-T2c`'s deep part 43 minutes.
