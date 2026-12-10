# M8-T5m: one definition of the suite, the scan script, one listing with the axioms, the order

Base: `b1d76c6d4` (`Merge M8-T5l`, on `main`'s first-parent line). Design: branch `M8-T5`, `plan/M8-tasks.md`, "M8-T5m" (items 1 to 6);
`docs/notes/m8-t5b-binding.md`, "The check" (the round-6 bullets) and "The scan (M8-T5l, M8-T5m; round 6)"; decision "M8-T5b", round 6, items 53, 55,
56, 58, 59 to 61. No schema, fingerprint, promise or fixture was changed, and no trusted file (`lean/AchatesProof/**` is M8-T5l's; this task reads it).

## What was built

| File | Change |
|---|---|
| `scripts/proof-suite.sh` (new) | The one definition, sourced: `suite_files <root>`, `suite_modules <root>`, `lean_modules <root> <Lib>`, and `suite_data <root>` (a model's `SOURCE`, which is no Lean file). The root is a module like any other; a path that is no module name is an error. `--self-test`. |
| `scripts/scan_sources.lean` (new) | Takes the suite's table, makes each file's import closure with the library's `importClosure`, refuses a refused closure before importing anything, and runs the library's `scanFile` in one environment for each group of files with the same imports, **each group in a process of its own** (below). |
| `scripts/check-proof-statements.sh` | `--scan [--root DIR]` runs it (after `lake build AchatesProof` in the checkout's `lean/`), exit 0, 1 (every refusal on stderr, `REFUSED` and the file named), 2. `scan_file`, the old `scan_sources`, `DENY_COMMANDS`, `DENY_ATTRS`, `DENY_NAMES`, `DENY_OPT_PREFIXES`, `DENY_OPTIONS` and the lexer's self-test cases are gone. New modes `--values` and `--decide --listing FILE` (the phases `scripts/proofs.sh` runs apart); the default mode is the same phases in one process. The modules are `suite_modules` (the root and `Models/` included) plus `--library` (`lean_modules` of `AchatesProof`); the shortcut "no module: no statement" is gone (a suite with no module is exit 2). `--self-test` gained the table's plants and every spelling of the former lists (the lists are its data now, and the lines are computed from them), all through one `--scan` run, and the admitted cases. |
| `scripts/check_statements.lean` | One listing: the modules given positionally are the suite's, `--library <modules>` the library's; by one enumeration of the constants by module index (no test of a name) it prints the statement lines for the suite's declarations as before, and the `axiom` and `type` lines for every declaration of both. The header gains `; <l> declarations of the library audited`. |
| `scripts/print_axioms.lean` | Removed. |
| `scripts/audit-axioms.sh` | Reads that listing: the header's prefix and counts (suite plus library), the statement check's lines skipped; the `axiom` and `type` forms and the rules unchanged. Self-tests follow (and gain the `_nd` case). |
| `scripts/proofs.sh` | The eight steps in the order of the note (its header lists them); the listing is keyed by the compiled modules, the script and the toolchain, as `axioms.txt` was. |
| `scripts/proof-models.sh` | `model_dirs` is the definition's `Models/` files and `SOURCE`s. |
| `scripts/gate.sh` | `proofs_tree` lists the suite by `suite_files` and `suite_data`; `PROOFS_PATHS` gains `scripts/proof-suite.sh` and `scripts/scan_sources.lean`, loses `scripts/print_axioms.lean` and the two `ProofRegression` entries. Step tests: the key (Models/, nested and loose files, `proof-suite.sh`); the order through `proofs.sh --root <plant>` for `run_cmd` in `lean/ProofRegression/`, in `Models/`, and the second opinion's `Interpolation.lean` body; the root plant through the check (built, refused by the listing for want of a witness). |
| `docs/proof-regression.md`, `docs/testing.md`, `docs/notes/m8-t5h.md` | "The commands", "What the statement check refuses", "The axiom audit"; the paragraph "The lists are the self-test's data now" in the deny-list section. |
| `docs/notes/m8-t5m/` | `snapshot.sh`, `plants.sh`, `past-the-scan.sh` (the commands behind the runs below) and `plants.log` (the plants' output, 6 KB). |

## A finding of this task: one process for each import group

The first scan script made every group's environment in one process, as `docs/notes/m8-t5l/scan.lean` does for a census group. On the snapshot (39 files, four import
groups: `AchatesExec` only, `AchatesProof`, `AchatesProof` with `AchatesProof.Array`, and with `.Compare`) it peaked at **7.6 GB** of resident memory, in a container
whose cgroup limit is 7,516,192,768 bytes; one more group (a plant that only imports `AchatesProof`) took it past 8.6 GB and the kernel killed it (exit 137, `memory.events`
`oom_kill`). `importModules` leaves data behind for the life of the process (M8-T5l's note saw the same on the census). The script now starts itself once for each group
(`--child`, the suite and the group's files on its standard input) and the parent holds no environment: the largest process peaks at 2.7 GB, the snapshot's scan takes 5.8 s,
and any number of groups fits. The flag `enableInitializersExecution` is also set before each import: measured on v4.34.1, with it set once the second
`importModules (loadExts := true)` of a process refuses.

## The snapshot, end to end (item 5)

`docs/notes/m8-t5m/snapshot.sh` builds it under `build/`: this checkout's `lean/` (its `.lake` kept), `scripts/`, `Makefile`; the doc of branch `M8-T5`; the files of
`lean/ProofRegression/` of `M8-T3a` (`9d034924e`), `M8-T3b` (`132a3b71e`) and `M8-T3c` (`c8f261e6e`) by `git show <branch>:<path>`; the nine models' goldens. 38 `.lean` files
and the root: **39**. `ACHATES_CLI=bin/achates make proofs` in it, exit 0, twice:

```
== 2. the source refusal (check-proof-statements.sh --scan)       scan_sources: 39 files admitted
== 3. the models are what the emitter writes now                  proof-models: ok (9 model(s) match the emitter)
== 4. the library's schemas against the doc                        (4 templates in the doc, none refused)
== 6. the listing ...   # check_statements: 39 modules, 536 declarations, 379 without a source range left out, 4 axioms left to the audit, 24 verified, 0 refused; 2352 declarations of the library audited
== 7. the axioms of the suite and of the library                   audit-axioms: 2888 declarations audited, 1750 use standard axioms, native: 48 declarations; audit-axioms: ok
== 8. the statement check                                          check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)
```

18.6 s the first time (the suite built), 10.2 s the second (the listing of unchanged compiled modules audited and decided again). The listing has 12 statement lines, 24 verified
declarations (12 statements and 12 witnesses), 0 refused, 3,623 `axiom` lines and 24 `type` lines, 228,508 bytes. The 536 suite declarations plus the 2,352 of the library are the
2,888 the audit reads; the old script's isAudited listing had 1,484 declarations of the two libraries without the suite's models.

## The plants (item 5)

`docs/notes/m8-t5m/plants.sh build/m8-t5m-snapshot <dir>` adds each to a copy of the snapshot and runs `scripts/proofs.sh --root <copy>` (output in `docs/notes/m8-t5m/plants.log`):

| Plant | Result |
|---|---|
| the second opinion's `Interpolation.lean` as given | exit 1 at step 2: `Interpolation.lean:1:7: Lean outside admittedImportRoots` (its `import Lean`); nothing built |
| the same body under `import AchatesProof` | step 2: `3:22: termS!_`, `interpolatedStrKind`, `4:2: Lean.Parser.Tactic.runTac`; nothing built |
| `RootVacuous.lean` as the root, `Model.lean` as `Models/Funs.lean`, a child importing the root, as given | step 2: `lean/ProofRegression.lean:7:2: Lean.Parser.Tactic.contradiction outside admittedKinds` (see "What does not match the entry") |
| the same with `exact False.elim hpre` | the scan admits the 41 files; step 3 refuses the stand-in: `proof-models: FAIL: Models/. has no SOURCE` |
| a vacuous `exnFree` (`pre := False`) in the root module over the real `AlgoGcdIter` model, a child importing the root | scan admits 40 files, the suite is built (step 5), step 8: `theorem rootVacuous has no witness`. The control, the same in a child module: `theorem childVacuous has no witness` |
| round 4's `QuotedAttribute.lean`, `Order.lean` as given | step 2: `1:7: Lean outside admittedImportRoots`; nothing built |
| the same under `import AchatesProof` | `QuotedAttribute.lean:4:0: Lean.Parser.Term.attributes`, `4:2: Attr.simple`, `8:0: Command.check`; `Order.lean:4:0: Lean.runCmd`; nothing built |
| `Models/Probe.lean` with `run_cmd` | step 2: `Models/Probe.lean:3:0: Lean.runCmd outside admittedKinds`; nothing built |
| `audit-internal-name.sh`'s `ProbeNd.lean` (name `_nd`) | step 2: `ProbeNd.lean:14:36: Lean.Parser.Tactic.nativeDecide outside admittedKinds`; nothing built |

Planted past the scan (`docs/notes/m8-t5m/past-the-scan.sh build/m8-t5m-snapshot <dir> _nd`, and `nd`): the file built with Lake directly, then the listing and the audit by hand.
The listing has `statement …ProbeNd._nd funCorrect 833ae01b…` (the file is a real statement), `axiom …ProbeNd._nd …_nd._native.native_decide.ax_1`, and the audit exits 1:
`audit-axioms: REFUSED, ProofRegression.ProbeNd._nd uses the axiom ProofRegression.ProbeNd._nd._native.native_decide.ax_1` (and the axiom itself, listed as a declaration); `nd` likewise.
The `_nd` name is audited like any other.

## The review sets and the self-tests

`tests/fixtures/review/M8-T1b/run.sh`, `M8-T5i`, `M8-T5j`, `M8-T5e` and `M8-T5l`: ok on the branch. `scripts/audit-axioms.sh --self-test`, `scripts/proof-suite.sh --self-test`,
`scripts/proof-models.sh --self-test`, `scripts/check-proof-statements.sh --self-test` (about 14 s: 438 plants through one `--scan`, the closure plants, the controls): ok. `scripts/gate.sh --self-test`: all ok
(2 m 22 s; the proofs key, the three order plants, the root plant).

## What does not match the entry

1. **`tests/fixtures/review/M8-T7-r5/run.sh` is not ok on the branch** (F1 ok; F2 and the control fail): `RootVacuous.lean` proves its statement with `contradiction`, and `Lean.Parser.Tactic.contradiction`
   is not among `admittedKinds` (the 157 were measured on the provers' files, which do not use it; M8-T5l added 17 emitter kinds, not this one). The scan therefore refuses the plant at step 2,
   before the listing, and the script looks for the listing's message `rootVacuous has no witness`. The plant is refused, as it should be, but not by the rule the script pins. With
   `contradiction` replaced by `exact False.elim hpre` in a copy of the script and files (`build/r5v/`, not committed), F1, F2 and the control are all ok (run on this branch). **Request for the trusted
   builder (`STATUS.md`):** decide whether `Lean.Parser.Tactic.contradiction` joins `admittedKinds`: it closes a goal from a contradictory hypothesis by Lean's own code and runs nothing the file supplies, the
   criterion of the note; a change to the list is a reviewed change. This task does not edit the list (trusted path).
2. **`tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh` cannot exit 0**: it runs `make proofs` on the `_nd` and `nd` files and counts a verdict only when the run reached the audit; since the scan refuses
   `native_decide` at step 2, neither run does, and it ends `the run did not reach the audit` (exit 2). The property it pins (a statement named `_nd` is audited like one named `nd`) holds twice over:
   the scan refuses the file, and past the scan the audit refuses it with the `_nd` axiom listed (above). The tool is the reviewer's and was not edited.
3. **`scripts/proofs-plant.sh` and `scripts/audit-plant.sh` are stale**: the former's plant library no longer builds since M8-T5l (`AchatesProof.ScanTest` against its stand-in `Templates.lean`) and its
   expectations are the old scan's messages; the latter has failed since M8-T5h and reads `build/proofs/axioms.txt` (now `listing.txt`). Neither is run by the gate; `docs/proof-regression.md` says so.
   A repair is a task of its own (the plants of the table now live in the shell's self-test).

## The gate

`make gate` once, lane T (cores 0,2,4,6), on `475c540ed`: all 171 rows ok (147 ran, 24 memoized), no cap, no step ended by the limit; wall 951.6 s, judged 3,517.5 CPU s of the 2,400 s share
(load factor 1.00 to 1.14): over budget only, which counts and is not rerun. The table and the totals are in `docs/notes/m8-t5m-gate.md`.
