# C2-T1g — the logs of `--prove-t0-key` and `--prove-keys` name their cause

Builder (untrusted), branch `C2-T1g` from `49674016d` (`Merge C2-T1a`), 2026-11-17, lane S1 (cores 12 to 15), this container 16 GB, machine wy-home-dual.
Opened from `docs/runs/C2.md`, "C2-T1a", F1 and F2 (and the two entries of "Failures under triage" in `STATUS.md`). Only `scripts/gate.sh` changes; no `lean/` change.

## What changed (`scripts/gate.sh`)

**F1, `--prove-t0-key`.** `gradle_scratch` ran `./gradlew -q --no-build-cache cleanTest test` in the proof's scratch copy and dropped the copy: a failing test left
"17 tests completed, 1 failed" and a path into the copy, whose report was deleted with it. Now, when Gradle fails, `gradle_failed_tests <copy> <since>` runs
before `scratch_drop`: for every `build/test-results/*/TEST-*.xml` of the copy that is newer than the run's start (the copy's older reports are the checkout's and
say nothing of this run) and holds a `<failure` or `<error`, it prints `gradle: FAILED <module> <class> > <test>` and the first 12 lines of the failure (the
message with the entities decoded, then the stack), each cut to 400 characters, at most 20 tests, then `gradle: N failing test(s) in M report(s)`. A report's
`<system-out>`/`<system-err>` text is skipped (a failure-like line there is no failure). When no report of the run holds a failure (a build or configuration
error, a test JVM that ended before it wrote its report) it says so. The commands and their results are unchanged (`rc` is Gradle's).
Self-test: `self_test` has a block of two checks with fabricated reports (a failing one, a passing one, a stale one, a failure-like output).

**F2, `--prove-keys`.** (a) `lake_lib` kept nothing of Lake's output (`> /dev/null 2>&1`). It now writes it to `<copy>/keys/lake.txt` and, when the build fails, prints the
line it printed before, then `Lake's last lines:` and the last 20 lines (each cut to 400 characters). (b) The cause of the stopped plant, reproduced here before
the change (a scratch copy of this worktree, `build/pc-check`, the plant as it was, `lake build AchatesExec`, exit 1, 13 s):
`error: AchatesExec/Sem/Eval.lean:61:42: Unknown identifier 'Java.imul'`. The plant (`dd64f08f4`, 2026-10-03) renames `Java.imul` in `lean/AchatesExec/Java/Prim.lean`
alone; `Sem/Eval.lean` (`ed3d53f3f`, 2026-10-30) has since used `Java.imul` in its `imul` case, so the runtime itself no longer built, and the line "the plant does not
build in lean/ (lake build AchatesExec)" was the proof's own error, not its result. The plant now renames the runtime's use with the definition
(`keys_replace` of `"imul", .int a, .int b => some (.int (Java.imul a b))` to `Java.imulX` in `Sem/Eval.lean`), so that `AchatesExec` builds (checked: exit 0, 6 s)
and what is outside the runtime uses a name that is no longer there: the same change as the plant was written for, no other. `prove_keys` copies `Eval.lean` to
`keys/Eval.orig` and `restore` puts it back with the other four files. The conformance runner (`lean/Conformance/Main.lean:85`) also fails to build with the plant, as
before (the plant's conformance expectation is `skip`).

## The runs

Both on this branch with the changes above, in the worktree, from a cold start (this worktree had no `lean/.lake` and no `build/`): `bash scripts/lake.sh --root . build AchatesExec
conformance` (65 jobs, exit 0, minutes), t0's own Gradle test and install command (exit 0, about 6 min), `bin/achates fixtures build --out build/fixtures` (2280 built, 2 s).
Each run detached (`setsid nohup`, pid and done-file under `build/`), the host busy beside it (1-minute load 4 to 15 on this lane's 4 cores; the proofs are not timed).

| command | exit | wall | log (bytes, sha256) |
|---|---|---|---|
| `bash scripts/gate.sh --prove-keys` | **0** | 877 s | `build/c2-t1g--prove-keys.log` (12,985; `6221fb93372b9fc8b67f2d4bb3311c4b1943257d60475dc93b6e2fd3a3c51621`) |
| `bash scripts/gate.sh --prove-t0-key` | **1** | 1060 s | `build/c2-t1g--prove-t0-key.log` (11,073; `aa40d350acdeca709ed2af3272013371c7ad0dc8be449feec080dee22df5aec3`) |

**`--prove-keys`** (all nine plants read, `0` lines with FAIL or STALE). Deciding lines (the plant of F2, lines 103 to 149): `== plant: Java.imul renamed (the packages that use it do not
build)`, five `error: Funs.lean:<l>:<c>: Unknown identifier '_root_.Java.imul'` lines (the generated packages that use it), `build: 4 package(s); the selection kept 0 and built 2; 2 failed
in the fresh run; 0 kept result(s) differ from the fresh run`; last line `keys: every result a selection kept is the result of a fresh run, for each planted change`.
The plant breaks two of the four packages, as its label says; the other eight plants' lines are unchanged in form.

**`--prove-t0-key`** (the log now names the tests). Deciding lines: `17 tests completed, 2 failed`, `BUILD FAILED in 15m 58s`, then the helper's:

1. `gradle: FAILED frontend/emit achates.emit.SemTermTest > leanPrintsExactlyTheGoldenProjectionAndFullDocumentDigest(Path)`, failure
   `<scratch>/scripts/proof-models.sh: line 29: <scratch>/scripts/proof-suite.sh: No such file or directory`, `line 117: suite_files: command not found`, `proof-models: the suite of <scratch> is
   refused by scripts/proof-suite.sh (its line above): no golden is named`, `expected: <0> but was: <2>` (`SemTermTest.java:29`).
   **Cause (read, not guessed):** the test runs `scripts/proof-models.sh --named` (`SemTermTest.java:28`); a Java source names that script, so `named_scripts`/`keep_named` keep it in the
   copy; it sources `scripts/proof-suite.sh` (line 29), which no Java source or build file names, so `scripts/` leaves it out of the key (with the proof's `MEMO_FILES`, `gradle_left_out` lists
   it: 38 paths of `scripts/` are left out) and out of the copy. Two consequences, one defect: the copy lacks a file the test reads (this failure), and a change of `scripts/proof-suite.sh` does
   not move t0's Gradle key although a test of `frontend/emit` reads it through the script (a stale pass can be kept). The proof found a hole of the key, which is what it is for.
   Owner: builder (untrusted, `scripts/gate.sh`: `named_scripts`/`keep_named` follow the scripts a named script sources or runs, to a fixed point; then the lists of `scripts/**` that
   the other Gradle tests read are looked at the same way). Not mine to change in this task (the brief: record it), not a test to edit.
2. `gradle: FAILED frontend/emit achates.emit.TvEmitterTest > aChangedArithmeticModelFailsTranslationValidation()`, failure `timeout after 300 s: [<scratch>/scripts/lake.sh, --root <scratch>,
   -C /tmp/achates-emit-…, build, Tv]` (`LeanScratch.java:225`).
   **Cause, by inspection (not re-run with the library built):** the emitted `Tv` module starts `import AchatesProof` (`TvEmitter.java:174`) and this worktree's `lean/.lake` holds `AchatesExec` and the
   conformance runner only (I built those two), so the test's `lake build Tv` builds the proof library cold inside its 300 s (the cold library is about 25 to 30 min here, see the
   memory note of a fresh worktree), on a host at load 9 to 15 on 4 cores. The C2-T1a record's run, on a built checkout, had one failing test of 17, not two. Owner: none by this run; no
   timeout is changed. The operator's rerun on a built checkout shows whether it stays.

So `--prove-t0-key` is not at exit 0 on this branch: its failing tests are named and the first one has an owner (above). It does not stop this task's acceptance (the brief).

## `bash scripts/gate.sh --self-test` and `--check-keys-reading` (the module tests of `gate.sh`)

`--check-keys-reading`: `keys reading: all ok`, rc 0, 11 s (it pins the proof block's text: the plant's edit is inside it, and the key of the block moves).
`--self-test` (`build/c2-t1g-selftest.log`, 1779 s: it builds the proof library cold in a scratch root): **exit 1**, 565 `self-test ok` and 7 `self-test FAIL` lines. **My two new checks pass** (lines 497 and 498:
`a failing test of this run is printed with its module, class, name and failure lines…`, `no report of the run: the line says so…`). The seven lines are checks that read nothing this task changed (the diff is
`gradle_failed_tests`, `gradle_scratch`, `lake_lib`, the `imul` plant and `restore` of `prove_keys`, and the new block of `self_test`); none is mine to repair here (the brief). They are recorded, with the command, in
`STATUS.md`, "Failures under triage". What each is, as far as it was read:

| lines | check | what was read |
|---|---|---|
| 366, 368 | `tier_gate's first two lines are the lake preflight and the census`, `tier_gate's first build comes after the preflight and the census` | `scripts/gate.sh` lines 3262 to 3267 read `declare -f tier_gate | sed -n 3p`, `4p` and `5p`; `tier_gate` now begins `local solo_cmd;` (C2-T1f, `45f3c87bb`), so each line is one further down: the checks are stale against that merge, on `HEAD` as well |
| 449, 470 | `the actual gate build excludes R1's installDist dependency…`, `the install writer, external marker and launcher checks` | `scripts/gate-install-test.sh:25` expects the gate's build command as `… build -x :frontend:cli:installDist` followed by two model checks; the command is now `… build -Pachates.solo=defer -x :frontend:cli:installDist && … --check-solo-split pool` (C2-T1f); 470 is that script's own exit |
| 274 | `check_statements.lean keeps the module in two private declarations…` | the log's line before it: `lake: REFUSED, the statement lister's imports do not resolve on its search path: …/lib/lean/Init.olean`; not examined further (this worktree's `lean/.lake` holds `AchatesExec` and the conformance runner only) |
| 377, 383 | `proofs.sh refuses a file with run_cmd…`, `proofs.sh refuses a tactic inside a string interpolation…` | not examined (the lines before them show no cause); both are in the block of `proofs.sh` plants, which build Lean in scratch roots |

The first two rows are certain by the text read; the last two are not classified and may be this worktree's missing proof library.

## Impact on the review sets (rule of the plan's "Review-set impact by rule")

The change is to what two proofs print on failure and to one plant's text; no report's form, store record or tier row changes, and no set's command is run differently.
The one grep (over `tests/fixtures/review/*/run.sh` and `tools/*`): `grep -lE 'gradle_scratch|lake_lib|prove_keys|prove-keys|keys_proof_text|prove-t0-key|keys_plant|keys_replace'`
finds `C1-S2-f2`, `M6-r12-f1` and `M6-S1-f4` (the others name `scripts/gate.sh` for other options). Run, `run.sh .` and, where the set has it, `run.sh --deep .`:

| set | `run.sh .` | `run.sh --deep .` |
|---|---|---|
| `C1-S2-f2` | `all ok` (6 s) | has none |
| `M6-S1-f4` | `all ok` (46 s) | `all ok` (140 s) |
| `M6-r12-f1` | `all ok` (1 s) | **`1 FAILED`** (5 s): `FAIL control: planted left-out tests/fixtures/review/Planted-set/run.sh is in the key`, `FAIL check 3 (walk)` |

`M6-r12-f1 --deep` is red **without this change**: with `HEAD`'s unmodified `scripts/gate.sh` (copied in for one run, mine put back after) the same two lines and `1 FAILED` (`build/c2-t1g-sets/M6-r12-f1-deep-head.log`).
Cause: `_gradle_left_out` returns nothing at all when a Java source or build file names `tests/fixtures/review` as a whole (every set is then in t0's Gradle key, which is the safe direction),
and since `cacd544c9` (C2-F1, 2026-11-17: `C2: mutation: the tvcheck component: lean-patch entries, suites, controls and listing`) `mutation/RunCatalog.java` does, in its lines 3151, 3218 and 4877
(`tree.resolve("tests/fixtures/review")`, `dir.resolve("tests/fixtures/review").resolve(su.arg())…`). The C2-T1a run (head `cbf4ba7c2`, before that commit) had the set green (rc 0). It is not this task's
set to make red; it is the set's reviewer's and the owner of `RunCatalog.java` (builder, untrusted) to decide which side moves (the lines name a set directory built from a variable, which the
rule reads as "the whole directory"). Recorded in `STATUS.md`, "Failures under triage".

## Commands, for the next reader

```
bash scripts/gate.sh --prove-keys       # exit 0, 877 s here
bash scripts/gate.sh --prove-t0-key     # exit 1, 1060 s here: the two tests above
bash scripts/gate.sh --check-keys-reading
bash scripts/gate.sh --self-test
for s in C1-S2-f2 M6-r12-f1 M6-S1-f4; do bash tests/fixtures/review/$s/run.sh .; done   # and --deep for the last two
```
