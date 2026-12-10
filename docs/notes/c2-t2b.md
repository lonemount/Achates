# C2-T2b: the harness's `tvcheck` component

Task `C2-T2b` (builder, lane L, cores 8 to 11, 16 GB container), decision "C2-plan", item 4. What the kind is, how to read it, and what was learned by running the check. The form of the kind is in `docs/mutation.md`, "The `tvcheck` component"; this note holds the reasons and the measurements.

## For C2-F1 and C2-T2c: reading the entries before their patches exist

The command that lists the catalog's `tvcheck` entries, with no patch read, is

```
bin/achates mutate --targets tvcheck --list-commands --tier quick
```

It prints one JSON row per command, role `tvcheck`, and every entry's `id` is on the rows of its own build and of each suite it names (the control's rows have an empty `id`). On a catalog with no entry of the component it ends `selection contains no catalog entries` (the harness's rule for any component without entries; it is the answer before C2-F1 merges). `--catalog <file>` reads another catalog under the root (`mutation/self-test-catalog.toml` holds three entries of the kind).

An entry is (`docs/mutation.md` has the rest):

```
[[mutant]]
id = "tvcheck-<words>"
component = "tvcheck"
kind = "lean-patch"
bug = "what the check does instead"
spec = "the text it departs from"
caught_by = "tvcheck:self-test; tvcheck:models; review:M12-T7b"
```

`caught_by` names `tvcheck:self-test`, `tvcheck:models` and `review:<set>` alone (any other suite, `diff:`, `evidence:` and `conformance:` included, is refused when the catalog is read). The suites run in the order written, to the first that fails. The review sets the rule takes today are `M12-T7b`, `M12-T7c` and `M12-T7d`; the rule is in `RunCatalog.tvReviewScript` and in `docs/mutation.md`, and `bin/achates mutate --self-test` checks it against the checkout.

The patch of an entry goes in **`mutation/patches/tvcheck/<id>.patch`**, not in `mutation/patches/`: `review/M3-T18`'s `tools/patches.py` fails any top-level `mutation/patches/*.patch` that has no `java-patch` entry ("a patch with no java-patch entry"), and does not look into a subdirectory. A scratch `lean-patch` patch placed at the top level made that set red at its first check; moved, it passes again. So C2-T2c writes its patches there and the set needs no change. The patch is a `git diff` of existing `.lean` files under `lean/AchatesProof/TvCheck/`; it adds, removes, renames or re-modes none (`patchProblems`).

## What the harness runs, and why

- **Component and kind.** `tvcheck` is in `COMPONENTS` (so `--targets all` holds it, and every report has a `tvcheck` row), and in `MutateCommand.COMPONENTS`. The kind is `lean-patch`, as `java-patch` is for Java; a `target`, `replacement` or `rewrite` is refused, `bug` and `spec` are required, `jvms` is optional, and the component admits no other kind.
- **The build.** `scripts/tv-check.sh` builds `AchatesProof` and `AchatesProof.TvCheck.Main` before each start, and its self-test builds `AchatesProof.TvCheck.InputTests` too. The harness builds the same targets through the hidden build (`mutation-tool build`), so an L1 failure (a positioned Lean error in the planted source) is `does not compile` and every other failure L2, a harness error, as for the runtime entries.
- **The suites.** `tvcheck:self-test` runs `scripts/tv-check.sh --self-test` in the mutant's root. `tvcheck:models` runs `scripts/tv-check.sh --package <model> --manifest <golden> --ir <golden>` over the nine models of `lean/ProofRegression/Models/**/SOURCE`, as `make proofs`' step 6 does. The check refuses a package that is not built (`refused <package> package.build build ProofRegression.Models... first`), so the harness builds `ProofRegression` first, as step 5 does. `review:<set>` runs `bash tests/fixtures/review/<set>/run.sh <root>` (with `--deep` before the root at `--tier deep`).
- **How a suite is read.** From its exit and output alone, never from a human summary. Exit 0 passes (the self-test also needs its closing line `tv-check self-test: ok (`; a passing self-test prints `refused` lines of its plants, so the refusal line is read only at exit 1). Exit 1 fails the suite only with the check's own marked refusal line (`refused<TAB>method<TAB>rule<TAB>detail`, `lean/AchatesProof/TvCheck/Input.lean`, `refuse`), or for a review set a `FAIL` line; exit 1 with neither is a crash or a precondition of the set, which are not catches. The self-test's wrapper has a status of its own, exit 3 ("a status that no verdict of the program has"), for a failed build; but it also ends with exit 3 and `tv-check self-test FAIL: the wrapper refused the honest package` or `... did not pass through P1's statement.term refusal` when the planted check broke what the self-test requires, and that is a failure of the suite (rule `self-test.wrapper`). Every other end (2, 3 without that line, 124 limit, signals) is a harness error.
- **`bin/achates` in a root.** `bin/achates` resolves its own path (`readlink -f`) and runs `<that root>/frontend/cli/build/install/achates`; a harness root's `bin` and `frontend` are links into the frozen tree, which has no build output, so `$root/bin/achates` ("No such file or directory", then `M12-T7b review: FAIL bin/achates does not run`, the first control of the first end-to-end run) did not run, and the self-test's wrapper and every review set call it. `linkInstall` gives the control's root and each mutant's root a real `bin` (a copy of the tree's script) and a real `frontend/cli/build/install` whose `achates` links to `shared/cli`, the snapshot's install; every other entry of `frontend` and `frontend/cli` stays a link into the tree. Nothing is written in the tree or in the install.
- **The control** runs the same suites on the unplanted check first, in the control's root, which was built from the snapshot; a control that does not pass stops the run. A catch is a suite's failure after its control passed.
- **The report** names the suite that caught each entry (`caught_by`) and its check, `caught_check`: `validation self-test`, `model validation` or `review set`; the Markdown counts each beside the CLI's five.
- **`--check-patches`, `--check-planting`, `--list-commands`, `--self-test`** cover the kind. `--check-patches` applies and builds, no suite (exit 1 for a stale or uncompilable patch, or a missing one). `--check-planting` applies, builds and runs the first suite the entry names. Neither builds the fixtures when every entry is of the kind.
- **The listing.** The rows have the role `tvcheck`: the K checks (`KLines.read`) leave them out, because they start no `achates` suite and read no result store, and `controlLines` (item 2's counts) leaves them out for the same reason; so the self-test catalog gains three entries of the kind and the counts `fixture build 1, dump 122, proof build 8` stay.

## The review-set rule

A `review:<set>` suite names a set whose plants are packages for the check and that can run against the mutant's build. The rule is over the logical lines of each `tests/fixtures/review/*/run.sh` (a backslash joins a line; a line that starts with `#` is no line): (1) the script takes the repository root as its argument and runs on no other, `root="$(cd "${1:-...}" && pwd)"`; and (2) a line starts the root's own check on a package: `--package` beside `$root/scripts/tv-check.sh`, `$root/lean/AchatesProof/TvCheck/Main.lean`, or a variable the script set to the first. It takes `M12-T7b`, `M12-T7c`, `M12-T7d`. The others that name the check do not meet it: `M12-T7e` (the words audit; no `--package`), `M12-T7g` and `M12-T7h` (run the check of a copy of the checkout they make, `$co`), `M12-T6a` and `M12-T9` (no package: the replay and the route with stand-ins). A set that copies the checkout and plants into the copy would pass or fail by its own plants, not by the mutant's check.

## What was measured on the unplanted check (this worktree, lane L, host load 8 to 20)

| What | Result |
|---|---|
| cold `scripts/lake.sh ... build AchatesProof AchatesProof.TvCheck.Main` (no `lean/.lake`) | about 25 min (`AchatesProof/Tv/Tests.lean` alone about 14 min) |
| `lake build ProofRegression` after it | 46 s |
| `scripts/tv-check.sh` over the nine models | 83 s |
| `scripts/tv-check.sh --self-test` | 6 min 55 s, exit 0, 22 plants and 22 honest forms |
| review set `M12-T7b`, `M12-T7c`, `M12-T7d`, `run.sh .` | 6 s, 32 s, 17 s |
| a root that starts from a copy of that `lean/.lake`, with a one-line patch of `Check.lean`, `lake build AchatesProof AchatesProof.TvCheck.Main` | 7 modules rebuilt (`Check`, `Stages`, `InputTests`, `ReplaySelfTest`, `SelfTest`, `Main`, `ScanTest`), 1 min 45 s |

The last row is why a mutant's root does not start empty. The snapshot has no `lean/.lake` (`frozenRoot` refuses one), so a root built from nothing costs the cold build above for every entry: with C2-F1's thirteen groups of rules and one or more entries each, `--check-patches` (which runs one entry after another) alone would take a working day. The control builds once the targets of the kind (and `ProofRegression`) in its own root, keeps that root's `lean/.lake` as built (`shared/tv-lake`, before a suite runs in the root), and each mutant's root starts from a copy of it. Lake's traces are content hashes, so the copy at another path is read as up to date for every module the patch does not change and rebuilds those it does and those that import them; a patch that changes no byte cannot be read as up to date. The copy is of regular files only (`copySafe` refuses a link), nothing runs in it, and a mutant writes only in its own copy.

## The kind run end to end (scratch entries, not committed)

Six scratch entries of `lean-patch`, patches of `Check.lean`'s `checkAxioms` (`mutation/e2e-catalog.toml`, `mutation/patches/tvcheck/tvcheck-e2e-*.patch`, untracked and removed before the commit), run with `bin/achates mutate --targets tvcheck --catalog mutation/e2e-catalog.toml --tier quick`. The first run was `--only` the four of the first group, the second the two of the second:

| Entry | Plant | `caught_by` | Verdict |
|---|---|---|---|
| `tvcheck-e2e-axiom-extra` | `Lean.ofReduceBool` admitted beside the three standard axioms | self-test; models; `review:M12-T7b` | **survived**: all three suites pass |
| `tvcheck-e2e-uncompilable` | a syntax error | models | `does not compile`: `AchatesProof/TvCheck/Check.lean:126:37: unexpected token ')'; expected term` (L1) |
| `tvcheck-e2e-stale` | a context that is not in the file | models | `stale`: `patch failed: lean/AchatesProof/TvCheck/Check.lean:126; ... patch does not apply` |
| `tvcheck-e2e-nopatch` | no patch file | models | `harness error`: `no patch: mutation/patches/tvcheck/tvcheck-e2e-nopatch.patch` (exit 2) |
| `tvcheck-e2e-axiom-drop` | `Quot.sound` refused | models; self-test | **caught** by `tvcheck:models` (check `model validation`, detection `oracle`): `refused tricky.AlgoAdler#adler32([B)I axioms.standard tricky.AlgoAdler.adler32.tv depends on Quot.sound` |
| `tvcheck-e2e-axiom-drop-set` | the same | `review:M12-T7b` | **survived**: the set's gate part runs one case (a false theorem refused) and no honest form |

The control passed its three suites (`bash tests/fixtures/review/M12-T7b/run.sh`, the check over the models, `--self-test`) in the harness's own root before any mutant; the whole first run took 3,335 s and the second 2,065 s on this lane (the control's cold base build is most of each). Two things the runs found for C2-F1 and C2-T2c, about the check and not the harness: the check's own self-test, its nine models and the gate part of `M12-T7b` all pass a check that admits `Lean.ofReduceBool` (an entry for "one axiom beyond Lean's three standard ones admitted" needs a plant a suite does catch, or a suite that does: the set's `--deep` part, which the quick tier does not run); and a check that refuses `Quot.sound` is caught by the models and the self-test but not by that set's gate part.

Not to repeat: the three runs of the second group, started together on a 16 GB container, died when the third cold `Tv/Tests.lean` compile (about 4.7 GB resident each) met the others and the container's limit (`oom_kill 1` in `memory.events`); the harness then stopped as it should (`the unmutated validation check and proof suite do not build ... error: build failed`, with the last twelve lines of the build output since). One cold base build at a time on a 16 GB container, two with nothing else beside them.

## The impact rule (decision "M6-G3-r2"'s rule, as `plan/C2-tasks.md` states it)

This task changes what `mutate` writes (every report gains a `tvcheck` row and three names in the table of checks; `--targets` takes a component), how its listing reads, and what `KLines.read` and item 2 skip. The one grep over the sets' scripts and their tools:

```
rg -l 'mutate|mutation-(quick|deep)|achates-mutation|mutation-hit|--targets|--list-commands|caught_check|self-test-catalog|RunCatalog' \
  tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools
```

It selects 21 sets (C2-T2a's query, with `--targets`, `--list-commands`, `caught_check`, `self-test-catalog` and `RunCatalog` added: three sets more, `M5-F3b-f1`, `M6-flake5` and `M6-flake7`); `M5-mutdeep-f2` has no `run.sh`. Every other set passed `run.sh .` on the final tree, and each of the 12 that declares a deep part passed `run.sh --deep .` (`docs/runs/C2.md`, "C2-T2b", has the seconds). Two stops, neither a set made red by the harness: `M3-T18 run.sh .` failed once, on three scratch patches of mine left at the top of `mutation/patches/` (its first check, "a patch with no java-patch entry"), and passed once they were in `mutation/patches/tvcheck/`; `M5-F3a --deep` could not start without `build/fixtures` in the fresh worktree (as in C2-T2a), and passed after `bin/achates fixtures build --out build/fixtures`.

## For the lane-T session and C2-T2c

- `make gate` on lane T. The gate's own steps run `bin/achates mutate --self-test`; nothing here is a step of its own.
- C2-T2c writes each patch at `mutation/patches/tvcheck/<id>.patch` and checks it with `bin/achates mutate --targets tvcheck --check-patches` (one cold base build of about 25 min on this lane, then about two minutes an entry, or less for a patch that does not compile) and `--check-planting --tier quick --targets tvcheck` (the same, and the first suite each entry names: the self-test is about 7 minutes). The unit of memory is the cold `AchatesProof/Tv/Tests.lean` compile, about 4.7 GB resident: one invocation at a time on a 16 GB container.
- The step-2 line `bin/achates mutate --targets all ...` at two jobs runs two mutants at once; each one's own build starts from the copied base, so no second cold build; with nothing beside it that fits 16 GB.
- K0 (`mutation/key-check.sh`) is not a step of any tier and was not run; its reader (`KLines.read`) skips the role `tvcheck` by construction, which no run of it has checked.

## What the lane-T gate found (2026-11-17)

The first `make gate` failed in `M3-T13a`, a review set that the impact grep above did not select. Its section 8 (`tests/fixtures/review/M3-T13a/tools/memo-inputs.sh`) reads every `*.java` and `*.kts` file of `build-logic`, `frontend`, `generator` and `mutation` for the pattern `scripts/[A-Za-z0-9._-]+\.sh` outside comment lines, takes each match as a script the build reads, and requires it to exist and to be in the key of every memoized Gradle step. A string in a self-test that merely names a path (`RunCatalog`'s `"/r/scripts/other.sh"`, a program `commandRow` must refuse) is such a match; a name of a script that does not exist fails the check, and the failure cancels the steps still queued (`gradle build`, `proofs`, `M12-T7m`). The fix is to name a script that exists and is in the keys (`/r/scripts/gate.sh`, `scripts/tv-check.sh`).

For the next task that edits `mutation/*.java`: a `scripts/<name>.sh` in a string of the Java sources is a read of that script for the memo keys, not an example. Run `bash tests/fixtures/review/M3-T13a/run.sh .` (35 s) beside the impact grep, or add `scripts/[A-Za-z0-9._-]+\.sh` over `mutation/*.java` to the grep. The set passes on the repaired tree.
