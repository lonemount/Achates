status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 8

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 8e), 2026-10-27, lane L1 (cores 8 and 10), nothing timed.
- Branch `M8-T5` is at `5f0b7b230`.
- `main` is at `2b9a07bde`. It is not merged into `M8-T5`: the branch holds `main` as of `1f17c0b48`, and `main` has since taken M8-T5p and M8-T5q. So I read the mechanics from `main` and ran them on a snapshot.
- The prover branches are unchanged since round 2: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`.
- Precondition: the line "M8-T7 second opinion, promise final round 8" is in `STATUS.md`, and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet. One finding is open, F23. It is about round 8's new rule, "Lake runs on a checkout in one way, `scripts/lake.sh`". The rule holds for the shell scripts and for every tier. It does not hold for the Java CLI and the Gradle build on `main`, which run `lake` directly from directories the census does not read. Either the text can be repaired alone, or the code and the text together. There is no schema change, and no statement is affected.

Round 7's two findings and its three observations are resolved, in the text and on `main`'s code, by run. On the snapshot (`main` + the three prover branches + `M8-T5`'s `proof-templates.md`), `scripts/proofs.sh` passes all nine steps:
- the configuration matches its pins;
- the scan admits 39 files;
- 9 models match the emitter;
- 12 statements and 12 witnesses are verified against the 4 templates;
- the audit passes (2,894 declarations).

On a full archive of `main` with a planted `lean/lakefile.lean`, both `make t0` and `make gate` stop at their first step, `lake preflight … FAILED (1)`, and no Lake process starts.

**Disclosure.** The precondition read of `STATUS.md` printed M8-T7's round-8 line:
- its verdict, rejected;
- its F1: "the package promises a comprehensive Lake/Lean census, while the check is an enumerated-forms tripwire with the host-probe exception", with two shell spellings the census admits (`tests/fixtures/review/M8-T7-r8/`);
- that `main` `2b9a07bde` plus the three prover diffs passes the proof pipeline.

My F23 is about the same rule from another side. It is not a spelling the census misses inside its four directories. It is the callers that exist on `main` outside them. I found them with `git grep '"lake"'` over the tree outside `lean/` and `docs/`, and confirmed them with one probe. I did not open M8-T7's fixtures or its review. I read no other review of the package and no note.

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F21** (section 5 said `bv_decide` uses `Lean.ofReduceBool`) | **Resolved.** The new sentence matches the pinned source. `Lean/Meta/Tactic/BVDecide/Prover/Bitblast.lean` 26-45 puts the reflected formula and `toExpr cert` in two auxiliary definitions and applies `verifyBVExpr` to them. `Lean/Meta/Native.lean` 37-90 (`nativeEqTrue`) then declares `_native.bv_decide.decl_<n>`, compiles it, runs it (`evalConst`) and declares the axiom `_native.bv_decide.ax_<n>`. The audit lists those axioms under "native" by name and type (48 lines on the snapshot). One cosmetic leftover is the builder's: the heading `audit-axioms.sh` prints is still "native (Lean.ofReduceBool and the bv_decide auxiliaries)" (`scripts/audit-axioms.sh:69`, pinned by its self-test at line 124). |
| **F22** (the walk's cases; "module name" undefined) | **Resolved.** Section 1 states the clauses and defines the name rule: letters, digits and underscores, the first not a digit. The code is `lean_modules`'s pattern (`scripts/proof-suite.sh` 104-106), and `make proofs` stops at its `suite=` line before step 0 (`scripts/proofs.sh:52`). Smaller gaps in the case split, all on the refusing side, are O2. |
| r7 **O1** ("one of three things") | **Resolved.** The five things are named, each with its guard: the suite's syntax, the suite's tree, the configuration, the libraries, and Lake's build directory. The key reads the first four. On the fifth, see O1. |
| r7 **O2** (the key reads the tree) | **Resolved.** The text says so. `proofs_tree` (`scripts/gate.sh` 1255-1290) lists `find -P lean` with `lean/.lake` pruned, with each entry's kind, path and link target, and hashes every regular file's bytes. It also reads `PROOFS_PATHS` by kind and the goldens the models name, and no git listing. The self-test cases (`gate.sh` 2644-2716) cover an ignored module, an untracked file, links, a pipe and `lean/lakefile.lean`. |
| r7 **O3** (the fourth list's line read backwards) | **Resolved.** `Refusal.toString` now writes `<name> in nativeReductionNames (the component <c>)`, and `ScanTest` pins five forms. **By run:** a plant naming `@Lean.ofReduceBool` gives `lean/ProofRegression/ProbeO3.lean:4:11: Lean.ofReduceBool in nativeReductionNames (the component ofReduceBool)`. |
| F1–F20 | Resolved in earlier rounds, and this diff reopens none. `Templates.lean`, `scripts/scan_sources.lean`, `scripts/check_statements.lean` and `scripts/audit-axioms.sh` have not changed on `main` since round 7 (`git diff 36586939d 2b9a07bde`). |

## 2. New finding

### F23. "Lake runs on a checkout in one way, `scripts/lake.sh`": on `main`, the CLI and the Gradle build run Lake directly, outside the census's four directories

**The sentences.**
- Section 1: "Lake runs on a checkout in one way, `scripts/lake.sh`, which, before it starts Lake on any route (`make proofs`, the gate's and `make t0`'s first build, the generated packages' builds, the scan's and the listing's Lean steps, the version lines), refuses … ; and the gate's census refuses any other invocation of `lake` or `lean` in `Makefile`, `scripts/`, `ops/` or `bin/`."
- Section 1: "the build's configuration, fixed by its pin and compared by the one preflight before any Lake run on any route".
- Section 5, what the reviewer reads: "that `scripts/lake.sh` is the one way Lake runs on the checkout, … and that the census finds no other `lake` or `lean` in `Makefile`, `scripts/`, `ops/` or `bin/`".

**What `main` holds.**
- **The CLI.** `frontend/cli/src/main/java/achates/cli/LeanBuild.java:116-122`: `operation` sets `command[0] = "lake"` and runs `new ProcessBuilder(command).directory(dir)`. `library(leanDir)` (from line 87) runs `lake build` in the checkout's `lean/`. `prepare(pkg, leanDir)` (line 98) runs `lake build` in a generated package that requires `lean/` by path, so Lake reads the checkout's configuration there too. The callers:
  - `ConformanceCommand.java:170` (`lake build conformance` in `<repo>/lean`);
  - `DiffUnits.java:187` and `:594`;
  - `CorpusUnits.java:146`;
  - `CounterexampleCommand.java:215`;
  - `MutationToolCommand.java:37` and `:45` (`lake build <targets>` and `lake env lean <file>` in `<root>/lean`), which the mutation runner calls for each mutant (`mutation/RunCatalog.java:1334`).
- **The Gradle build.** `build-logic/src/main/java/achates/convention/JavaModulePlugin.java:108-118`: for `:frontend:cli`, `:frontend:conformance` and `:frontend:emit` it runs `sh -c "lake --version 2>&1"` in `lean/`, which is a version line, and its comment says "These tests start lake from PATH in lean/".
- **Two Makefile targets that are not tiers.** `Makefile:28` (`make mutate` = `bin/achates mutate`) and `Makefile:30` (`make corpus` = `bin/achates eval-corpus`) reach those calls. Neither runs `scripts/lake.sh --check`.
- **The census cannot see any of them.** It reads `git ls-files -- Makefile scripts ops bin` (`scripts/lake.sh:211`). Its own Java rule, "a quoted `"lake"` in a `.java` file is a refusal" (`lake.sh` 38-39, self-test line 337), would catch `LeanBuild.java:118` if it read `frontend/`.

**Scenario.** The probe is `build/rvpf8/plantJ`, and its only effect is a build error. The tree is `main` + the three prover branches, with one planted `lean/lakefile.lean` that reads `#check M8_T5_R8_LAKEFILE_READ`.
- `bash scripts/lake.sh --check` gives `lake: REFUSED, lean/lakefile.lean exists …`, exit 1.
- `bash scripts/lake.sh --census` gives `lake: census ok (no lake or lean command in Makefile, scripts/, ops/, bin/ outside scripts/lake.sh)`, exit 0.
- `bin/achates mutation-tool --root plantJ build AchatesExec` is the mutation runner's judging operation. Lake read the planted file and elaborated it: `error: …/plantJ/lean/lakefile.lean:1:7: Unknown identifier 'M8_T5_R8_LAKEFILE_READ'`, then `package configuration has errors`, exit 2. Nothing refused it before Lake started.

**What holds, and why this is still a finding.**
- Inside a tier the preflight comes first. By run, `make t0` and `make gate` on a full archive of `main` with the same file stop at `lake preflight (scripts/lake.sh --check) FAILED (1)`, and the marker is nowhere in their output. Every direct call above that a tier makes (the Gradle tests, `achates diff --affected`, conformance, the differential run) runs after that check passed on the same tree. So the gate's verdict, the suite's build and check 6 are not affected.
- The text promises more than that: "one way", "on any route", "before any Lake run on any route". Section 5 asks the promise reviewer to confirm it through a census that by construction cannot see the two callers that exist.
- Off a tier, Lake reads and runs a configuration that the rule says is always checked first: `make mutate`, `make corpus`, `bin/achates conformance|diff|counterexample|eval-corpus|mutation-tool` run by hand, and the Gradle tests of three projects. One of those Gradle runs is the `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` that decision "M4-S3", item 11 has a session run before it commits `STATUS.md`.

**Repair (the person chooses).**
- (a) **Text only.** Section 1 says what holds: within a tier and in `make proofs`, every Lake run follows `scripts/lake.sh --check` on the same tree (each tier's first step). `scripts/lake.sh` is the one way the shell code of `Makefile`, `scripts/`, `ops/` and `bin/` runs Lake, held by the census. The CLI (`LeanBuild`) and the Gradle convention plugin run `lake` directly: after the check inside a tier, and without it outside one, where what they produce is no evidence of the package. Section 5's reviewer list says the same.
- (b) **Code, then text.** `LeanBuild.operation` and the Gradle plugin's version line go through `scripts/lake.sh` (or run its `--check` first), and the census also reads `frontend/` and `build-logic/`. Its Java rule already exists.

**Owner:** M8-T5b for the text. For (b), the builder of M8-T5p's line (`frontend/cli` and `build-logic` are untrusted paths).

## 3. The provers' statements against the amended templates

Round 8 changed no schema. The diff since round 7 touches only lines 3, 16, 130 and 131 of `proof-templates.md`, and no fenced `template=` block. The three prover branches are unchanged. On the snapshot the check verifies all 12 statements and all 12 witnesses, and recomputes each from its tag (`verify`). My reading of rounds 2 to 7, each statement against its template, stands. Section 5's list of trivial and weak instances is unchanged and still complete for what the mechanics admit.

## 4. What held, and what I tried that did not break it

- **The preflight's three checks.**
  - `scripts/lake.sh --self-test` on `main`'s code gives 109 `ok` and "all ok".
  - I also hit check (c) by accident. My first snapshot commit tracked `lean/.lake` (585 entries, with no `.gitignore` in the archive), and `lake.sh --check` refused it: `lean/.lake is tracked by git (lean/.lake/build/bin/conformance)`. After untracking, the check passed.
  - Lake's configuration lookup (`Lake/Load/Package.lean` 93-105, `Lake/Config/Defaults.lean` 26-29) reads `lakefile.lean` first, then `lakefile.toml`, and no other name. So check (a) covers the one file that would come first.
- **The exec.** `exec env -C "$pkg" lake "$@"` runs only after `preflight` returns 0, and its status is the script's (self-test with `STANDIN_RC=7`). The `-C PKG` calls, from `build-generated.sh` (via `LAKE_SH`) and `check-proof-statements.sh`, check the checkout's configuration before Lake starts in the package.
- **The tiers.** `tier_t0` and `tier_gate` start with the preflight and the census. On a refusal nothing else runs, by run as above, with no Lake process. `tier_deep` runs `GATE_FRESH=1 tier_gate` after checking two shell variables. With `AFFECTED=1` it first runs `bin/achates affected`, which runs git and no Lake (`frontend/affected/…/Git.java`).
- **The calls.** `scripts/bootstrap.sh` (`lake.sh --version`), `scripts/build-generated.sh` (three calls, all `"$LAKE_SH" -C …`), `scripts/check-proof-statements.sh` (the scan's and the listing's Lean steps via `lake.sh --root`) and `proofs.sh` step 0 all go through `lake.sh`, by reading and by the run.
- **The key.** I looked for two trees with one key through names that hold a newline (`find`'s `%p` lines can read alike). The bytes part separates them, because `sha256sum` escapes such a name. The definition refuses such a name anyway.
- **The census on `main`.** It passes. I did not look for spellings that evade it (M8-T7's topic, disclosed above).
- **Vacuous instances.** Nothing new: no schema changed.

## 5. Observations (not findings)

- **O1. "Lake's build directory, `lean/.lake/`, never the checkout's content and otherwise the machine's own, as Gradle's caches are."**
  - On the merge route, the gate runs in the task's own worktree: `ops/merge` step 5 calls `ops/gate <task>`, which runs `make gate` in `wt/<task>`.
  - So check 6's verdict on a merge reads three stores that the session being judged can write:
    - `lean/.lake`: Lake reuses an `.olean` whose trace matches, and Lean does not re-check an imported `.olean`'s proofs in the kernel;
    - `build/proofs/listing.txt`: step 6 reuses it when `build/proofs/listing.key` equals a hash of the `.olean` files, the script, the version line and the module lists (`scripts/proofs.sh` 84-95), a hash anyone can compute;
    - the memo store, `$ACHATES_CACHE` (`/cache/achates` in the agent image, a volume every container mounts): a pass there skips `make proofs` on every later tree with the same key.
  - Scenario: a worktree holds a `listing.txt` that omits a statement whose witness is missing, beside the matching `listing.key`. Its merge gate prints `proofs: ok` and records a pass under the proofs key, and every gate on a tree with that key then skips the step. A gate on a tree with another key, or with no stored listing, refuses the statement.
  - This is the project's standing assumption for every memoized step and for the toolchain under `/cache`. The package states it only for `.lake`, only by analogy, and does not name the stored listing.
  - Suggestion (optional; M8-T5b): one sentence in section 1, or in check 6's row of `evidence-assumptions.md`: "the merge gate's verdict assumes that the worktree's build directory, `build/proofs/` and the memo store hold what the tools wrote there; the session whose work the gate judges can write all three".
- **O2. The walk's clauses are not quite "whole", all on the refusing side.**
  - (i) A name that holds a newline is refused whatever its kind (`proof-suite.sh:61`; the self-test's `x\ny`, line 221). The clauses would call such a file "data" and such a directory "walked".
  - (ii) "Letters" means ASCII letters in the code (`A-Za-z`, line 105). `Δ.lean`, a name Lean takes as an identifier without `«…»`, is refused.
  - (iii) The name refusal belongs to `lean_modules`, not to the walk. `suite_files` and `suite_data` admit `foo-bar.lean`, and `scripts/proof-models.sh --check`, which reads them, passes on such a tree when run alone (probe: exit 0, "9 model(s) match the emitter"; `suite_modules` exits 1). In `make proofs` the `suite=` line stops first, so no reader proceeds there. Section 5's "every reader stops on that refusal" holds for `make proofs`, not for the models check run by itself.
  - Suggestion (optional; M8-T5b): say "ASCII letters", add the newline clause, and say that `make proofs` stops at its first line.

## Appendix: probes (all under `build/rvpf8/`, not committed)

- `snap/`: `git archive main lean scripts docs/promise Makefile ops bin tests/fixtures/expected build-logic`, then `git archive M8-T3{a,b,c} lean/ProofRegression`, `M8-T5`'s `proof-templates.md`, `main`'s `.gitignore`, and `cp -a lean/.lake`, committed in a scratch repository.
  - `ACHATES_CLI=<worktree>/bin/achates bash scripts/proofs.sh` gave exit 0 in 39 s wall (43 CPU-s user); the log is `proofs1.log`.
  - `lake.sh --self-test` (`lakeself.log`).
  - The O3 plant (`scanO3.log`, scan only, then removed).
  - The O2 plant (`foo-bar.lean`, removed).
- `plantJ/`: the snapshot without `.lake`, plus `lean/lakefile.lean` = `#check M8_T5_R8_LAKEFILE_READ`. `--check`, `--census` (`probeJ.log`) and `bin/achates mutation-tool --root plantJ build AchatesExec` (`probeJ2.log`).
- `plantT/`: `git archive main` (233 MB) in a scratch repository with the same `lean/lakefile.lean`. `make t0` (`t0T.log`, 22 s) and `make gate` (`gateT.log`, 3 s): each stops at the preflight, and the marker appears in neither.
- Toolchain reads: `Lean/Meta/Native.lean` 26-90, `Lean/Meta/Tactic/BVDecide/Prover/Bitblast.lean` 26-45, `Lake/Load/Package.lean` 93-105, `Lake/Config/Defaults.lean` 26-29.
