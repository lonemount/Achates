# C2-T2c: the patches of the validation check's entries, and the stale ones

Task `C2-T2c` (builder, lane L, cores 8 to 11, this container 16 GB), decision "C2-plan", item 4; `plan/C2-tasks.md`, "C2-T2c". Item 3 (the reviewer's step) is not here. What was written, how each patch was made and checked, and what the commands reported. The kind and the harness are in `docs/mutation.md`, "The `tvcheck` component", and `docs/notes/c2-t2b.md`.

## Item 1: the 19 patches (`mutation/patches/tvcheck/<id>.patch`)

Each is a `git diff` of existing files under `lean/AchatesProof/TvCheck/` (`--no-prefix` over a pristine and an edited copy, so the headers read `a/lean/...`, `b/lean/...`); none adds, removes, renames or re-modes a file. The catalog entries were written by the test writer from the promise package alone (C2-F1), so a patch plants the entry's `bug` in the place of the check that does what the `spec` says, not what the entry's `caught_by` expects; whether a suite catches it is the harness's reading (C2-T2d's lines), not a claim here.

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

Two choices that a reader of the entries would not guess:

- **`tvcheck-refusal-exit-zero` is a plant of the package mode only.** A `return 0` on every error makes the self-test's wrapper end with exit 3 and `tv-check self-test FAIL: the program left no P1 plant package`, which `docs/mutation.md` reads as a harness error, not a catch; the self-test's own refusal (`self-test.rule`, from a plant that now exits 0) is the catch the entry names, and it needs exit 1 in `--self-test` mode.
- **The replay entries use `importModules`, not an unchecked insert.** `Lean.Kernel.Environment`'s constructor and `add` are private; the public way to take constants as imported is `importModules` over the package's compiled output (`searchPathRef` with the package's entry added). The base of `tvcheck-replay-skips-dependency` imports `AchatesProof` too (the `Tv` theorems rest on its lemmas; a first form without it failed an honest package with `unknown constant 'AchatesProof.Tv.ClassFacts.all_true_cons'`).

## How the patches were checked before the harness

The library was built once in this worktree (`scripts/lake.sh --root . -C lean build AchatesProof AchatesProof.TvCheck.Main AchatesProof.TvCheck.InputTests`, about 20 min cold, then `build ProofRegression` 50 s). Then, for each patch: the patch applied to a copy of the 12 files, and the files it changes elaborated alone against the built oleans (`scripts/lake.sh --root . -C lean env lean -DautoImplicit=false <file>`, about 1 s each; a planted type error in the same copy was reported, so the check reads): all 19 elaborate, the only warning is the unused `expected` of `tvcheck-theorem-name-only`. Six of them were also run on `ProofRegression.Models.java.tricky.AlgoAdler` (`scripts/tv-check.sh`, patch applied to the worktree and reverted): the unplanted check validates its six methods; `tvcheck-replay-trusts-olean`, `tvcheck-replay-skips-dependency` and `tvcheck-type-defeq-not-equal` validate them as well (an honest package passes, as the bugs say); `tvcheck-id-other-method` and `tvcheck-assumes-drop-last-word` refuse it with `statement.term`; with `tvcheck-refusal-exit-zero` and `tvcheck-assumes-drop-last-word` together the refusal line is printed and the exit is 0.

## Item 2: no patch is stale or uncompilable

`bin/achates mutate --targets runtime,jdk,lift,structure,own,emit,ir,kotlin --check-patches --with-waiting` (the Java part of acceptance 1; this worktree on `0960ffa6d`, lane L, 4 cores, 16 GB; log `build/c2t2c/check-patches-java.log`, 10,567 bytes, sha256 `1b577d4ab627543b…`; 62 min at host load 6 to 32; the catalog's 116 `java-patch` entries). `mutation-snapshot` line, then one line per entry: **110 `applies, compiles, changed <n>` with n > 0, none `stale`, none `does not compile`**, and six lines that the command counts as bad (rc 1):

| Entry | Line | Pin |
|---|---|---|
| `lift-cf2-name-only` | ``fixtures dump` fails with the mutant's CLI: ... 16 more` | `review/M3-T18/expected/check-patches.tsv`: `dump stops: CF2: duplicate method` (M12-S4; decision "M5-F3b-f2", round 2: not catchable) |
| `kotlin-fact-wrong-overload`, `kotlin-arity-guard-dropped` | `changed 0 (no fixture part is changed)` | `not applicable` (M12-S4; the test writer's gap, M6-F6) |
| `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed`, `lift-ks1-final-check-dropped` | `changed 0` | `not applicable` (M6-F6b; "M6-F4's part 2 plans the fixtures") |

Each line is a pin of `review/M3-T18` since M12-S4 and M6-F6b; a refresh of a patch cannot make a fixture's dump change (the five need a fixture that the test writer has not written) or make the dump of `lift-cf2-name-only` not stop (the planted reader's refusal of kotlin-stdlib's `kotlin.ContextParametersKt__ContextKt` is the class-path index's decided stop). So **acceptance 1's "exit 0" cannot hold on this tree for a reason that is not a patch**, and C2-T2d's fourth line (`bin/achates mutate --targets all --check-patches --with-waiting`: "a failed ... `--check-patches` line stops the lines") would stop at it. Handed to the architect in STATUS ("Needs a human"). No patch was edited for it.

The two `lift-const-d4-*` entries of "Findings" (M6-T3b) are not stale on this head: `lift-const-d4-loader-defines-classpath` prints `changed 4` and `lift-const-d4-loader-reused` `changed 1`. Their patches were redefined after the findings were written (`b4f3a1e4e` "refresh definitions-map loader patches", `d6f0373a1` "repair F1 class-path loader patch", M6); `git apply --check -p1` accepts all 116 patches. Their findings in STATUS are closed by this line, not by an edit of a patch. `lift-jdk-link-interface-methodref` (`changed 1`) and `own-jdk-arraycopy-unequal-paths-accepted` (`changed 3`) have no pin, as M12-S4 left them.

## The acceptance commands (item 1's, this worktree, branch `C2-T2c` on `108b3217e`)

- `bin/achates mutate --check-planting --tier quick --targets tvcheck`: **exit 0**; 19 entries, each `step=apply/build/suite:first`; the base build (cold, in the harness's scratch) 992 s inside the first entry, 30 to 410 s for each other; log `build/c2t2c/planting-tvcheck.log`, 5,404 bytes, sha256 `8b5b1930b725244f…`. 12 caught at their first suite, 7 `survived` it (a planting check passes on `caught`, `survived` or `not applicable`; the verdict is the deep run's, which runs the later suites too):

| Entry | First suite | Planting status (what caught it) |
|---|---|---|
| `tvcheck-assumes-drop-last-word`, `-add-word`, `-swap-first-two` | `tvcheck:models` | caught: `statement.term` on `tricky.AlgoAdler#adler32([B)I` (the first model) |
| `tvcheck-writes-drop-first` | `tvcheck:models` | **survived**: no model has a method with a written parameter that the first position would change |
| `tvcheck-id-other-method` | `tvcheck:models` | caught: `statement.term` on `adler32Range` (the second method of the first model) |
| `tvcheck-digest-not-compared` | `tvcheck:self-test` | **survived**: no plant of the self-test changes the IR file's bytes or the manifest's digest |
| `tvcheck-doc-from-package` | `tvcheck:self-test` | caught: plant `implemented-by` (expected `ir.term`, exit 0) |
| `tvcheck-type-defeq-not-equal` | `tvcheck:self-test` | **survived**: no plant has a type that is definitionally, not syntactically, the built statement |
| `tvcheck-theorem-name-only` | `tvcheck:self-test` | caught: plant `binding` (expected `statement.term`, exit 0) |
| `tvcheck-instance-funs-admitted` | `tvcheck:self-test` | caught: plant `foreign-instance` (expected `instance.module`, exit 0) |
| `tvcheck-instance-library-replaced` | `tvcheck:self-test` | **survived** (round 2, F1's patch; round 1's patch also survived, for a reason that was the plant's own defect): no plant of the self-test declares a package instance of a library class at a type the library has an instance for. The deep run's later suites decide it; the reviewer's witnesses `i-high` and `i-other` (`tests/fixtures/review/C2-T2c`) are accepted by the check built with this patch and refused (`instance.module`) by the unplanted one |
| `tvcheck-replay-skips-dependency`, `-replay-trusts-olean` | `tvcheck:self-test` | caught: `self-test.replay` (the kernel-cheat plants of `ReplaySelfTest`) |
| `tvcheck-axiom-sorryax-admitted` | `tvcheck:self-test` | **survived**: no plant rests on `sorryAx` |
| `tvcheck-axiom-bvdecide-admitted` | `tvcheck:self-test` | caught: plant `native` (expected `axioms.standard`, exit 0) |
| `tvcheck-axioms-direct-only` | `tvcheck:self-test` | **survived**: every axiom plant names its axiom in the theorem's own value |
| `tvcheck-two-theorems-one-method` | `tvcheck:self-test` | **survived**: no plant adds a second `Sem.tv` theorem |
| `tvcheck-missing-theorem-validated` | `tvcheck:self-test` | caught: plant `manifest`, by its rule: the check refuses `theorem.extra` (the existing theorem is validated by no manifest entry), not the expected `theorem.missing` |
| `tvcheck-refusal-exit-zero` | `tvcheck:self-test` | caught: plant `class-value` (expected `types.command`, exit 0) |

  The reasons given for the survivors are read from the self-test's plant list (`SelfTest.lean`) and the check's code, not measured; the planting check reports `status=survived` and nothing else. The survivors are for C2-T2d's reading and the test writer, not failures of this task: an entry whose first suite does not catch it runs its later suites in the deep run (`review:M12-T7b` for `-writes-drop-first`, `-digest-not-compared`, `-type-defeq-not-equal`, `-instance-library-replaced`, `-axiom-sorryax-admitted`, `-axioms-direct-only`, `-two-theorems-one-method`), and one of them, `tvcheck-writes-drop-first`, names no `tvcheck:self-test` although the self-test's `writes` plant (`writes = ["x"]` against a theorem of none) would catch it: the built statement of the plant has the theorem's `writes`.
- `bin/achates mutate --check-planting --one-per-path --tier quick`: **exit 0**; 10 plantings (`rt-ishl-mask6`, `ir-break-outer`, `lean-exit-tag-swap`, `lift-drop-check-index`, `own-off-alias-store-params-borrowed`, `emit-tuple-drop-this`, `rt-jdk-abs-i-saturate`, `ir-reader-long-const-wraps-32`, `kotlin-nullable-fact-dropped-return`, `tvcheck-assumes-drop-last-word`), none `FAILED`; log `build/c2t2c/planting-onepp.log`, 1,978 bytes, sha256 `89631b537df0…`.

## For the reviewer's step 3: `review/M3-T18 --deep` reads the default `--targets all`, which holds `tvcheck`

`tests/fixtures/review/M3-T18/run.sh` (deep 1, line 67) launches `bin/achates mutate --check-patches --with-waiting --keep` with no `--targets`, and `MutateCommand`'s default is `all`, which has held `tvcheck` since C2-T2b. The set's judge, `tools/checkpatches.py` (`judge`: every standard-output line must be a `LINE` whose id is a `java-patch` entry of the catalog, `java_patches`), has no reading of the 19 `tvcheck-*` lines (`applies, builds (<n> s)`, one for each entry of C2-F1). The other sets that run `--check-patches` give `--only` (M12-S4, M4-F4, M5-F3a, M6-F6b), so none is affected.

Checked, without the 70 min launch: the judge run on the real output of the acceptance command (`bin/achates mutate --targets all --check-patches --with-waiting`, `build/c2t2c/check-patches-all.log`, split into standard output and its one snapshot line):

```
python3 -I tests/fixtures/review/M3-T18/tools/checkpatches.py build/c2t2c/judge/out.txt build/c2t2c/judge/err.txt 1 "$PWD" tests/fixtures/review/M3-T18 build/c2t2c/judge/jp
checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other), exit 1, 1 snapshot line(s) on standard error; 21 failure(s)
FAIL a line that is no entry's: tvcheck-assumes-drop-last-word           applies, builds (928 s)      (and 18 more, one for each tvcheck-* entry)
```

The 116 `java-patch` lines are judged as pinned (the five `not applicable` ones and `lift-cf2-name-only`, each as recorded). The 21 failures are: the 19 `tvcheck-*` lines; one, `no kept install at .../jp/lift-cf2-name-only/install/bin/achates`, of my driver (no `--keep` scratch, so the judge's rerun of the dump stop has no install: not a finding); one, the log's trailing `rc=1` line of my capture (not the runner's). `build/c2t2c/judge/judge.log`, 2,114 bytes, sha256 `fc174bb8e499cd00…`.

So `review/M3-T18 --deep` is red on this tree from its deep 1 for a cause that is neither (a) nor (b) of its STATUS entry: the judge must read the `tvcheck` lines (or `run.sh` must pass `--targets` the eight components; the set's reviewer chooses: the first judges the harness's real default, the second stops judging it). It is red on `main` too since C2-T2b (that task's own gate does not run the set's `--deep`), so it is not this branch's patches that make it red; with the patches the lines read `applies, builds`. Not edited here: `tests/fixtures/review/**` is the reviewer's.

## Round 2: F1's repair of `tvcheck-instance-library-replaced` (`docs/reviews/C2-T2c.md`, "F1")

The reviewer's round 1 found that the patch of round 1 added `&& !interpretationClass (...)` to the condition of `library.declaration`, which only moved a refusal to `instance.module` and so planted nothing a package can show (the check built with it answered as the unplanted one on all 28 witnesses of `tests/fixtures/review/C2-T2c`). The repair is applied word for word, and nothing else of the change moves:

```
cp tests/fixtures/review/C2-T2c/repair/tvcheck-instance-library-replaced.patch mutation/patches/tvcheck/tvcheck-instance-library-replaced.patch
```

exit 0; the file is 42 lines, sha256 `740635315fcbc26da64d814ac7fb3336c1caf716c807f272a0448252e74b3493` (the reviewer's). What it plants is in the entry's row of "Item 1" above. Then `main` had been merged first (`1d38fe87d`, no conflict; `lean/` unchanged by it, so the built library of this worktree is current). The two commands of the follow-up (lane T, cores 0,2,4,6; host 1-minute load 0.9 to 1.3 at start and end; the harness's base build is cold in each, a new scratch each time):

| Command | Exit | Summary line |
|---|---|---|
| `bin/achates mutate --targets tvcheck --check-patches --only tvcheck-instance-library-replaced` | **0** | `tvcheck-instance-library-replaced        applies, builds (853 s)`; 03:12Z to 03:26Z; log `build/c2t2c/r2-check-patches.log`, 153 bytes, sha256 `269bce6df8b1ea4f…` |
| `bin/achates mutate --check-planting --tier quick --targets tvcheck --only tvcheck-instance-library-replaced` (the command "The acceptance commands" records, with `--only`) | **0** | `planting tvcheck-instance-library-replaced        ok: step=apply/build/suite:first status=survived:  (1186.1 s)`; 03:26Z to 03:46Z; log `build/c2t2c/r2-planting.log`, 265 bytes, sha256 `a35e10d4ab9e0bb9…` |

The planting check reads `apply` and `build` ok and `survived` at the first suite (`tvcheck:self-test`): the plant is in the check, which builds, and no plant of the self-test reaches it (O3 of the reviewer's round 1: the witnesses `i-high` and `i-other` are what catch it). That is the planting check's pass (`caught`, `survived` or `not applicable`), not a harness error. Neither `scripts/tv-check.sh --self-test` nor the witnesses were rerun by the builder: the reviewer measured both on this very file (`tv-check self-test: ok (22 plants and 22 honest forms)`; `i-high` and `i-other` move, the other 26 as the control).
