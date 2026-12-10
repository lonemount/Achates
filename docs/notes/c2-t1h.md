# C2-T1h — t0's Gradle key follows the scripts a script sources; `gate.sh --self-test` is current

Builder (untrusted), branch `C2-T1h` from `6cbfa7fba` (`Merge C2-T1g`), 2026-11-17, lane S2 (cores 16 to 19), this container 16 GB.
Opened from `docs/notes/c2-t1g.md` ("`--prove-t0-key`", "`--self-test`") and the three entries of "Failures under triage" in `STATUS.md`. Changed: `scripts/gate.sh`,
`scripts/gate-install-test.sh`. No `lean/`, no Java, no fixture, no review set, no budget, wait, timeout, limit or assertion changed. Raw logs are under
`build/C2-T1h/` (not committed); the sizes and checksums of the two that decide are below.

The worktree was cold: `bash scripts/lake.sh --root . build AchatesProof AchatesExec conformance` (26 minutes, 20:14 to 20:40 UTC, with t0's cold Gradle build beside it), t0's own Gradle
test and install command (`build/C2-T1h/t0-gradle.sh`, unchanged text of `gradle_and_cli`, exit 0), and `bin/achates fixtures build --out build/fixtures`
(`2280 built, ... 0 error(s)`) ran once before the acceptance runs.

## (a) t0's Gradle key and its copy: the scripts a named script sources or runs

**Cause (read, and shown by the proof of C2-T1g).** `named_scripts` returned the files of `scripts/` that a Java source or build file names (`scripts/<x>.sh`, not in a comment).
`SemTermTest` runs `scripts/proof-models.sh --named`, which sources `scripts/proof-suite.sh` (line 29); no Java source names that file, so `scripts/` left it out of the key
(`gradle_left_out` held 38 paths of `scripts/`) and out of the proof's copy. Two consequences of one defect: the copy lacked a file a test reads (the test failed in `--prove-t0-key`),
and a change of `scripts/proof-suite.sh` did not move t0's Gradle key although a test reads it through the script.

**What changed.** `named_scripts` (`scripts/gate.sh`) now starts from every `scripts/<path>` that a Java source or build file names in code (any file kind, not only `.sh`:
`scripts/x.lean`, `scripts/probe/P.java`; a directory named as `scripts/<dir>` names every file under it) and follows, to a fixed point, the files of `scripts/` that each
file in the set names in its own code (`scripts_naming`, new): a line whose first non-blank character is `#` is a comment and names nothing; any other line names a file when
it holds its path (`scripts/x.sh`, `$root/scripts/x.sh`) or its name after a `/` or alone (`$here/x.sh`, `${BASH_SOURCE[0]%/*}/x.sh`). A name in a string or a message counts too:
the key errs towards running the tests, and the proof (`--prove-t0-key`) runs them in a copy without what the key leaves out. Only files of the checkout count (`tree_paths`);
a cycle ends (a file is read once). `keep_named` is unchanged: its list (now the closure) is kept in the key of every Gradle step and of the install (`install_left_out`), and out of
the left-out list that `scratch_make` removes, so the copy holds it.

**What it holds now.** On this tree the closure is 45 of the 53 files of `scripts/` (`build/C2-T1h/named.out`); left out: `approve-promise.sh`, `bootstrap.sh`, `check-promise.sh`,
`hooks/commit-msg`, `hooks/pre-commit`, `measure-changes.sh`, `measure-t0.sh`, `prove-t0warm.sh`. The closure is large because `scripts/gate.sh` is named (by `mutation/` and by the CLI tests
that read its text) and names most of the others. That is the safe direction (more edits move the key; none left a test's input out), and `gate.sh` was in the key before. The cost: an edit
of any of the 45 files now moves t0's Gradle key and the install key; before, only the 15 named ones did. The computation is about 0.1 s (`named_scripts` over this tree; `tree_files` is 1.7 s of the 1.8 s).

**The other `scripts/**` a Gradle test reads, looked at the same way.** One grep over the Java sources and build files (`frontend generator mutation build-logic build.gradle.kts settings.gradle.kts`)
for every `scripts/` path in code, any kind: only `.sh` files are named (`lake.sh`, `tv-check.sh`, `gate.sh`, `jar-complete.sh`, `gradle-env.sh`, `proof-models.sh`, the fetch scripts, the generator and
verdict scripts, `review-loaded-run.sh`), plus the directory `scripts/` made in scratch trees (`resolve("scripts")`, which names no file). No Java source names `scripts/check_statements.lean`,
`scan_sources.lean`, `GateSupervisor.java`, `ReviewInstall.java`, `probe/`, `hooks/`, `gate-costs.tsv` or the Gradle init scripts (`gradle_tree` hashes `scripts/gradle-reads.init.gradle` itself). The
closure reaches the first six through the scripts that run them. What a test reads through a name built at run time is not found by text; the proof is the backstop, as before.

**Checks (four, `self_test`, after the key checks).** A scratch tree: `ATest.java` names `scripts/a.sh` and the missing `scripts/ghost.sh`; `a.sh` sources `scripts/b.sh` (and has a comment naming `d.sh`);
`b.sh` runs `"${BASH_SOURCE[0]%/*}/c.sh"`; `c.sh` lists `scripts/sub` and runs `scripts/a.sh` (a cycle); `e.sh` and `hooks/h` are named by nothing. (1) `named_scripts` is exactly `a.sh b.sh c.sh sub/s.txt`;
(2) a change of each moves `gradle_tree`; (3) a change of `d.sh`, `e.sh`, `hooks/h` does not; (4) `scratch_make "$(gradle_left_out)"` holds the four and lacks `d.sh`, `e.sh`, `hooks/h` (the failure of the proof).
With the old `named_scripts` (planted in a harness) (1), (2) and (4) fail and (3) passes; with the new one all four pass.

**Run.** `bash scripts/gate.sh --prove-t0-key` on `26362adc3`: **exit 0**, 874 s, `build/C2-T1h/prove-t0-key.log` (7,901 bytes, sha256 `11fdc896cfa131e87b66c1031e5762cfc444709c32c17f68639f758ef7e00ab5`; the Gradle run is quiet:
its lines are the conformance `smoke`, `quick` and `deep` case names, no `FAILED`, no `tests completed`). Both tests that failed on C2-T1g's branch pass here: `SemTermTest.leanPrintsExactly…` (the copy holds
`proof-suite.sh`) and `TvEmitterTest.aChangedArithmeticModelFailsTranslationValidation()` (the library was built: C2-T1g's worktree had no `AchatesProof`, as it guessed).

## (b) `review/M6-r12-f1 --deep`: the key is right, the set's pin is stale (reviewer next)

**What the harness reads.** Since `cacd544c9` (C2-T2b), `mutation/RunCatalog.java` names `tests/fixtures/review` as a whole in code: `tvReviewSets` (line 3150) lists every directory of it (`Files.list`, line 3154) and reads every
set's `run.sh` (`Files.readString`, line 3157); `leanPatchChecks` calls it on the checkout's root (line 4876) and asserts that `M12-T7b` is among the sets and that each has
its `run.sh`. A Gradle test runs that code on the checkout: `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` (`bin/achates mutate --root <the checkout> --self-test`, `achates.lean.dir`'s parent). So the
harness really reads **every set** (each one's `run.sh`, and the listing).

**Shown, not argued.** In a copy of this checkout (`scratch_make ""`, 4.6 s) with one extra set, `tests/fixtures/review/Zbad-utf8/run.sh` holding the bytes `ff fe`:
`bin/achates mutate --root <copy> --self-test` → `FAIL the lean-patch checks ran into java.nio.charset.MalformedInputException: Input length = 1`, `RunCatalog self-test: 1 check(s) fail`, exit 1
(`build/C2-T1h/mutate-selftest-planted.log`); the same command on the unplanted checkout → `RunCatalog self-test: all checks pass`, exit 0, 56 s (`build/C2-T1h/mutate-selftest-real.log`). A change to a set's
`run.sh` changes a Gradle test's result, so a set's `run.sh` belongs in t0's Gradle key; `_gradle_left_out` is right to leave no set out when a source names the whole directory (it names the lines 3151, 3218 and 4877; the
second runs a named set's `run.sh` in a mutant's root, which no Gradle test does). This is the brief's second case: the key stays as it is.

**The set's failing lines** (`bash tests/fixtures/review/M6-r12-f1/run.sh --deep .`, `build/C2-T1h/sets/M6-r12-f1.deep.log`, exit 1, 4 s; `run.sh .` exits 0): `FAIL control: planted left-out
tests/fixtures/review/Planted-set/run.sh is in the key`, `FAIL check 3 (walk)`, `M6-r12-f1 review: 1 FAILED`; its 25 plants are all caught (`ok: all 25 plants caught`). It is the one planted path of four
(`docs/notes/planted-note.md`, `plan/planted.md`, `scripts/planted.sh`, `tests/fixtures/review/Planted-set/run.sh`; `tools/keys.sh` line 35, the control at line 60) that the real `gradle_left_out` of the checkout
does not leave out in the walk mode (`--deep`: "gradle_left_out walks the Java sources and build files as the gate's key does"). The first three are left out with this change too (the closure does not name `scripts/planted.sh`).

**For the set's reviewer** (`tests/fixtures/review/**` is not in a builder's paths): in the walk mode the control's fourth planted path is a set's `run.sh`, which the harness reads: it is in the key by the code above, so the control
cannot ask for it to be left out. The set's pin of "a left-out file moves nothing" is held by the first three paths; the fourth belongs to the fixed-list mode (`tools/keys.sh` without `walk`, where the plant is the set's own
build-file text) only. The README of the set and its decision text say what the walk is for. (A narrower key, which would keep only `tests/fixtures/review/*/run.sh` and leave the other files of the unnamed sets out, would
also leave this control red, because the planted file is a `run.sh`; it would loosen what the key holds, so it is not proposed here.)

## (c) `bash scripts/gate.sh --self-test`: the four stale checks and the three unclassified lines

| lines of C2-T1g's run | check | cause | repair |
|---|---|---|---|
| 366, 368 | `tier_t0's` / `tier_gate's first two lines…`, `tier_gate's first build comes after…` | `tier_gate` began with `local solo_cmd;` (C2-T1f, `45f3c87bb`); the checks read `declare -f tier_gate \| sed -n 3p/4p/5p` | read by structure (`tier_first`, a local helper): the lines of the body after the braces, less the declarations that open it (`local name;`, no command): statement 1 is the preflight, 2 the census, 3 the first Lake build, for `tier_t0` and `tier_gate`; the same strings, the same property |
| 449, 470 | `the actual gate build excludes R1's installDist dependency…`, `the install writer, external marker and launcher checks` | `scripts/gate-install-test.sh` expected the build command without `-Pachates.solo=defer` and the fourth line `--check-solo-split pool` (C2-T1f; `gradle_build` at `gate.sh` line 851); 470 is that script's exit | the expected log is the current exact text: `… build -Pachates.solo=defer -x :frontend:cli:installDist`, then `model --check-gradle-reads`, `model --check-test-outcomes`, `model --check-solo-split pool` (the check's name says so) |
| 274 | `check_statements.lean keeps the module in two private declarations…` | not the code: C2-T1g's worktree had no `AchatesProof` in `lean/.lake` (`lake: REFUSED, the statement lister's imports do not resolve…`); on a worktree with the library built the command exits 0 and `audit-axioms.sh` accepts the two records (`2 declarations audited, 2 use standard axioms`) | none; the check passes unchanged |
| 377, 383 | `proofs.sh refuses a file with run_cmd…`, `…a tactic inside a string interpolation…` | **not the library either**: since `84ca4f4b4` (M12, 2026-11-13) `scripts/proofs.sh` refuses a suite with no generated model (`proofs: FAIL: the suite has no generated model for the words audit`, line 218) before step 3, the source refusal these plants assert; the plants are a Lake package with no `Models/*/SOURCE`, so every plant stopped at that line. Reproduced on the built library (the two lines fail, the other three lines of each plant pass: their assertions hold on any exit 1) | the plants' root holds a model (`proofs_model`): the suite's smallest, `Models/java/tricky/RecursionGcd`, with the golden IR and manifest its `SOURCE` names (copied as they are), and an empty `lean/AchatesExec/<module>.lean` for each `import AchatesExec.<module>` of it (step 2 keeps such an import when the file exists; the plant builds nothing of `AchatesExec`). Steps 0 to 2 pass on it, and every assertion of the plants is unchanged. The one other check that the model touches, `the plant without the file passes --scan`, is now two: `--scan --products-checked` on the plant with the model (the scan `proofs.sh` runs after step 2; the plain scan refuses a generated `Tv.lean`, as it must) and the original plain `--scan` on a plant without a model (`$po.nomodel`) |

**Run.** `bash scripts/gate.sh --self-test` on `26362adc3`: **exit 0**, 311 s (the library was built, so no cold build in the scratch root), `self-test: all ok`, 577 `self-test ok` lines, 0 `FAIL`
(`build/C2-T1h/self-test.log`, 59,124 bytes, sha256 `9591e8e87b20edba3ea11c2ed976d6cb9fff6d59c1f7acff6fb368993f04d757`). Among them the seven lines above, my four, and the two `--scan` lines.
`bash scripts/gate.sh --check-keys-reading`: **exit 0**, `keys reading: all ok`, 9.7 s (it pins the proof block's text; the edit is outside it).

## Review-set impact (the rule: one grep, every set it finds)

One grep over `tests/fixtures/review/*/run.sh` and `tools/*`, for what this task changed (`gate.sh`'s key functions, its self-test, the tier text, the install test, the `proofs.sh` plants):
`grep -lE 'named_scripts|keep_named|gradle_left_out|gradle_tree|install_left_out|gradle_scratch|prove-t0-key|--self-test|gate-install-test|proofs_plant|order_plant|tier_gate|tier_first' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*`
finds 13 sets: `C1-S2-f2 C1-S5-f1 M12-T6a M12-T7c M12-T7e M12-T7g M3-T13a M3-T18 M5-cpubudget M5-T10b M6-r12-f1 M6-S1-f4 M8-T7-r7`. Each ran `run.sh .` and, where its `run.sh` has `--deep`, `run.sh --deep .`, one after
another in the foreground of a detached script (`build/C2-T1h/sets.sh`, rows in `build/C2-T1h/sets/rows.txt`):

The grep as first written matched the generic `--self-test` of a set's own tool, so six of the 13 (`C1-S5-f1 M12-T6a M12-T7c M12-T7e M12-T7g M3-T18`) name nothing this task changed; with `gate\.sh --self-test` in its place the rule's
sets are the seven that name a function or text this task changed (`gradle_left_out`, `gradle_tree`, `install_left_out`, `named_scripts`, `gradle_scratch`, `prove-t0-key`, `tier_gate`): `C1-S2-f2 M3-T13a M5-cpubudget M5-T10b M6-r12-f1 M6-S1-f4 M8-T7-r7`.
I ran the six as well, all but `M3-T18 --deep` (a mutation run of 5 minutes per four entries over the whole catalog, with nothing to do with `gate.sh`: stopped by pid after 35 entries and 3,228 s, the rest of the rule
unaffected; its `run.sh .` passed). Wall seconds are of the set's own run (host load 6 to 15 on 4 cores).

| set | `run.sh .` | `run.sh --deep .` | last line |
|---|---|---|---|
| M6-r12-f1 | exit 0 (1 s) | **exit 1** (4 s) | `M6-r12-f1 review: 1 FAILED` (part (b): the control `planted left-out tests/fixtures/review/Planted-set/run.sh is in the key`; reviewer next) |
| C1-S2-f2 | exit 0 (7 s) | (none) | `C1-S2-f2 review: all ok` |
| M3-T13a | exit 0 (51 s) | exit 0 (232 s) | `M3-T13a review: all ok` |
| M5-cpubudget | exit 0 (48 s) | exit 0 (377 s) | `M5-cpubudget review: all checks pass` |
| M5-T10b | exit 0 (60 s) | (none) | `M5-T10b review fixtures: all ok` |
| M6-S1-f4 | exit 0 (52 s) | exit 0 (148 s) | `M6-S1-f4 review fixtures: all ok` |
| M8-T7-r7 | exit 0 (0 s) | (none) | `M8-T7-r7: ok` |
| C1-S5-f1 | exit 0 (19 s) | exit 0 (58 s) | `C1-S5-f1 review fixtures: all ok` |
| M12-T6a | exit 0 (50 s) | (none) | `M12-T6a review: ok (8 plants)` |
| M12-T7c | exit 0 (49 s) | exit 0 (3,808 s) | `M12-T7c review: ok` |
| M12-T7e | exit 0 (18 s) | exit 0 (2,868 s) | `M12-T7e review: ok` |
| M12-T7g | exit 0 (31 s) | exit 0 (436 s) | `M12-T7g review: ok` |
| M3-T18 | exit 0 (0 s) | stopped by pid, not needed (above) | `M3-T18 review set: all ok` |

The only red set is `M6-r12-f1 --deep`, and it was red on `HEAD` without this change (since `cacd544c9`, C2-F1; C2-T1g recorded it): by (b) it is the set's reviewer's.

## Commands

```
bash scripts/lake.sh --root . build AchatesProof AchatesExec conformance      # once, cold
bash build/C2-T1h/t0-gradle.sh                                                  # t0's Gradle command, unchanged, once, cold
bin/achates fixtures build --out build/fixtures
bash scripts/gate.sh --prove-t0-key          # exit 0, 874 s
bash scripts/gate.sh --self-test             # exit 0, 311 s
bash scripts/gate.sh --check-keys-reading    # exit 0
bash tests/fixtures/review/M6-r12-f1/run.sh .          # exit 0
bash tests/fixtures/review/M6-r12-f1/run.sh --deep .   # exit 1: the control above (reviewer next)
```
