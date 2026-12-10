# M8-T5s: one route for every caller

Task M8-T5s (builder; decision "M8-T5b", round 9, item 96; the person's answer on F23, 2026-10-27 about 11:55 -0700, "Fix the code too (Recommended)"; and
their answer after M8-T5t's fourth review, 2026-10-27 about 17:58 -0700, "5th round, ASCII-only rule (Recommended)"). Every Lake or Lean start of the
repository's code outside `scripts/lake.sh` is now a call of it, the census reads every code tree by kind, and every place where Java writes a Lean
directory's path into a Lake configuration refuses a path that is not plain printable ASCII. The branch was made from `Merge M8-T5r` and merged with `main` after
`Merge M8-T5t` (`git log --first-parent --oneline -5` on `main`: `Merge M8-T5t`, `Merge M8-T5r`, ...).

## What changed

| Place | Change |
|---|---|
| `frontend/verify` `LakeRoute` (new) | `command(root, dir, args…)` = `<root>/scripts/lake.sh --root <root> -C <dir> <args…>`, absolute paths, never `normalize`d; an `IOException` naming `<root>/scripts/lake.sh`, before any process, when it is no regular file (links followed). `rootOf(leanDir)` = the parent of the **real** path of `leanDir`, and refuses a real path that is not a directory named `lean` (Lake would read one tree and the check another: the reviewer's F1 of M8-T5t, "O1"). `checkedLeanDir(leanDir)` = the real path, refused naming the directory, its real path (the unprintable characters as `\uXXXX`) and the first bad character when a character is outside U+0020 to U+007E or is `"` or `\`. No other method starts a process; the class holds no `"lake"` literal. `LakeRouteTest`: the line, the refusal, a relative root, `rootOf` through a link, the name rule, the ASCII rule on a quote, a backslash, a newline, a tab, DEL, a control character and a letter beyond ASCII (when the JVM can name one). |
| `frontend/cli` `LeanBuild` | `operation(leanDir, dir, err, args)`; the old `operation(dir, err, args)` is `operation(dir, dir, err, args)`; `library(leanDir)` and `prepare(pkg, leanDir)` use their `leanDir`. The root is `LakeRoute.rootOf(leanDir)`; a refusal before the process (a root without the script, a bad `leanDir`) is a `Failure` (L2) like a process that could not start. The seven call sites keep their arguments. |
| `frontend/cli` `LeanPackage` | `lakefile(leanDir)` writes `LakeRoute.checkedLeanDir(leanDir)` as it is (`path = "<real path>"`, no escape, no `normalize`); `tomlString` is gone. `write` checks first: a refusal writes no file. `LeanCommand` checks `--lean-dir` before it emits (`achates lean: --lean-dir: ...`, exit 2). |
| `frontend/conformance` `Harness` | `leanIdentity` and the default build (`Config.buildCommand == null`, which is now kept as `null` and built when the runner is) use `LakeRoute.command(LakeRoute.rootOf(<root>/lean), <root>/lean, …)`; a refusal of the route is the build's error text. |
| `frontend/diff` `Fingerprints` | `leanIdentity` as the harness's. |
| `frontend/cli` `DiffUnits.config` | A root the route refuses (no `scripts/lake.sh` around its `lean/`) gets no runtime key and the lean identity `unavailable`, as a root whose runtime key cannot be computed does: every result is a miss, none is stored, and each unit fails at its library build, which the same route refuses, as an L2 that names the refusal. The first gate run of this branch failed on exactly this: the reviewer's set `M3-T6` plants a root with `lean/lean-toolchain` alone and expects `achates evidence` to reach the library build and exit 2 with its summary line; the identity's refusal was an exception (exit 1). The set is unchanged (fixtures are not a builder's); `Fingerprints.leanIdentity` itself still throws (`CutIdentityTest`). `DiffPreparationTest` pins it. |
| `frontend/verify` `ChildOutput.read` | The failure message ends with the first line of the child's output (at most 300 characters): a refusal of the route is its one line, which the identity's error now shows. |
| `build-logic` `JavaModulePlugin` | `achates.lean.version` = `bash <root>/scripts/lake.sh --root <root> --version` in `lean/`, standard output then standard error (`Provider.zip` of the two), `setIgnoreExitValue(true)` kept: a refusal is the property's text. `bash` reads the script, so a script without its mode bit is a text, not a configuration error. |
| `mutation/RunCatalog.java`, `KSteps.java` | `RunCatalog.lakeRoute(root, dir, args…)` (the line of `LakeRoute.command`), used by the snapshot's Lake-version check and by `KSteps.cold` (the tree's own copy of the script: `k.archive` of its revision, never a checkout path, so `guard` stands). The command row `LAKE_VERSION` is the route's `--version` line for the snapshot's tree and no other line. `mutate --self-test` rows and negative rows follow. |
| `demo/java-to-lean/run.sh`, `lean/Spikes/d3attr/run.sh`, `mutation/test-reads.sh` | The three shell callers through the script. One prose line of the demo (`` `lake build` never sees it``) is reworded: a line that begins with a backquoted `lake` is command position to the shell rule. |
| `scripts/lake.sh` | The census by kind (below); `--root` and the script's own directory keep a trailing newline of their name (`$(…)` stripped it, and the check then read another directory: the reviewer's F2 of M8-T5t); the self-test gains the literal rule's forms, the scope cases, the allowed entries and a `--root` whose name ends in a newline. |
| `docs/proof-regression.md` | The rows of the script, the self-tests and the tiers' first steps say the one route for every caller and the census's scope. |
| Tests | `CutIdentityTest`, `LeanBuildTest`, `EvidenceCommandTest`, `HarnessTest`, `CutHarnessTest`, `CutVectorsTest`, `FramingHarnessTest` plant a tree the route admits (`scripts/lake.sh`, the three configuration files and their copies under `lean/AchatesProof/BuildConfig/`: `LakeTree` in `frontend/cli` and in `frontend/conformance`); `HarnessTest` changes `lakefile.toml` and its copy together; `LeanCommandTest`, `RuntimeImportsTest` start Lake through `LakeRoute`; `GoldenIrTest`, `LeanCommandTest` expect the real path; `OutputConstructionTest`'s two role signatures are `capture(Path, String…)`; new: `LakeRouteTest`, `MutationLakeRouteTest` (pins `RunCatalog.lakeRoute` equal to `LakeRoute.command`), `LeanPackageTest` (real path, refusals before any file), `LeanBuildFailureTest` (bad path fails before a process), `LeanCommandTest` (`--lean-dir` with a bad real path), `HarnessTest` (the default build is the route and a missing script is an error naming it). |

## Why `mutation/` carries a copy of the line

`mutation/*.java` is compiled with an empty class path by `key-check.sh` and by a dozen tests of `frontend/cli` (`MutationKDriverTest`, `MutationCommandListingTest`,
`MutationKLinesTest`, `MutationCheckLaunchTest`, ... each `javac --class-path <empty>`), and it uses product classes only by reflection (`CliModel`, `KPlants`).
A compile-time use of `achates.verify.LakeRoute` would break all of them. So `RunCatalog.lakeRoute` is the same six lines, and `MutationLakeRouteTest` compiles
`RunCatalog.java` as those tests do and compares the two. The census does not need an allowed entry for it: the file holds `"scripts/lake.sh"`, not `"lake"`.

## The census

`bash scripts/lake.sh --census` on `main`'s tree (`git archive main` of the in-scope trees, `git init`, with the new script): the first hit is
`JavaModulePlugin.java:114`. Every hit of the program over that tree (the same awk without `exit`): `JavaModulePlugin.java` 114; `demo/java-to-lean/run.sh` 233, 312,
384 (a prose line), 394; `LeanBuild.java` 118; `LeanCommandTest.java` 340; `RuntimeImportsTest.java` 40, 41, 52; `Harness.java` 63, 120; `Fingerprints.java` 28;
`lean/Spikes/d3attr/run.sh` 15; `KSteps.java` 150; `RunCatalog.java` 240, 5042, 5527; `mutation/test-reads.sh` 49: 19 places of the Java code and the shell, all routed,
plus `RunCatalog.java` 5042 and 5527 (the runner's command rows, which changed with the route) and the demo's prose line 384 (reworded). Two lines are allowed by name:
`mutation/GateListing.java` 137 (reads a gate listing's words) and `CutIdentityTest.java` 32 (the stand-in's file name). On the branch: exit 0
(`lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh)`), about 1,880 files in scope (the tracked ones and the new ones), 0.1 s. `git grep -n '"lake"' -- frontend build-logic mutation`
prints the two allowed lines and `round4-record.txt` (data, not read). `scripts/lake.sh --self-test`: 175 checks, all ok.

The rule over a Java line is the decision's (a) to (d); one widening: (d) also reads `lean` after `List.of(` or `Arrays.asList(` that follows `ProcessBuilder(`,
`commandLine(` or `.command(`, because the entry's own plant `.command(List.of("lean"))` is a form that names a program first. A character literal (`'"'`) opens no
string; a stray apostrophe is nothing, so it cannot hide the literal after it. Over `main`'s tree and the branch the rule refuses the 19 lines above and nothing else.

## The ASCII rule

Where Java writes a Lean directory's path into a Lake configuration (`LeanPackage.lakefile`, the only one: `git grep -n 'path = ' -- '*.java'` outside `frontend/emit`'s
tests and `tests/fixtures/review`), it refuses before any Lake process starts, and before the first file of the package is written, a directory whose real path has a
character outside U+0020 to U+007E or a `"` or `\`, naming it, and writes that checked real path as it is. `LakeRoute.checkedLeanDir` is the one place (the rule that
`frontend/emit`'s `LeanScratch` applies on `main` after `Merge M8-T5t`, which cannot depend on `frontend/verify`). `rootOf` applies it too: a checkout whose real path
holds such a character cannot start the tool's Lake at all, and says so, naming the path.

## The probe of round 8 on every route (`docs/notes/m8-t5s/probe.sh`)

A plant under `build/m8-t5s-probe/plant`: a full copy of the checkout (27,133 tracked and new files, the installed CLI, `lean/` without `.lake`), `git init`ed and committed,
the second opinion's `lean/lakefile.lean` (`#check M8_T5_R8_LAKEFILE_READ`) and a stand-in `lake` first on `PATH` that writes a marker. Each route is refused by the script's
line `lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml`, exits non-zero, leaves no
marker, and `M8_T5_R8_LAKEFILE_READ` is nowhere in its output:

| Route | Refused (exit) | The same plant without the lakefile: the stand-in's calls |
|---|---|---|
| `bin/achates mutation-tool --root <plant> build AchatesExec` | 2 | `pwd=<plant>/lean args=build build AchatesExec` (the first `build` is the operation, the second a target, as before) |
| `bin/achates conformance --root <plant> --ops iadd` | 2 | `args=build conformance`, then `--version` |
| `bin/achates diff --root <plant> --method all <one fixture>` | 1 (the identity's error shows the line) | `--version`, `build AchatesExec AchatesExec:static.export`, then `build` in each generated package |
| `<plant>/bin/achates mutate --root <plant> --check-patches --targets runtime` | 2 (`RunCatalog: pinned Lake version disagrees: lake: REFUSED, ...`: line 240) | not the stand-in: the hermetic environment puts the pinned toolchain's `bin` first, so the real `lake --version` ran through the script and agreed |
| `demo/java-to-lean/run.sh --batch` of the plant | 1 (step 5) | `pwd=<plant>/demo/java-to-lean/out/pkg args=build` |
| `./gradlew -p <plant> :frontend:cli:test --tests *LeanCommandTest*` | 1 | `--version` (the plugin), `build` in the test's package (`-C`) |
| `... :frontend:conformance:test --tests *HarnessTest*everyOperationPasses*` | 1 | `--version` twice, `build conformance` |
| `... :frontend:emit:test --tests *EmitterTest*` | 1 | `--version`, `env lean <scratch file>` twice |
| `bin/achates eval-corpus` | not run: the corpus jars of `scripts/fetch-corpus-jars.sh` are not on this host; it is the `LeanBuild` route of `mutation-tool` | |

`k-domain.sh` runs the route's line of `KSteps.cold` inside the native domain (`mutation/NativeDomain.java`, the session store denied, the environment of
`RunCatalog.environmentForOwner`) for the plant, whose parent is the domain's scratch as K's `root` is: `--version` exit 0 (`Lake version 5.0.0-src+5045d00 (Lean version
4.34.1)`), `build AchatesExec` exit 0. (With a scratch that does not hold the tree, the build fails for lack of write access: the same as the toolchain's own `lake build`
would.) The K steps themselves (`mutation/key-check.sh`: two installs of the CLI, hours of CPU) were not run; `MutationKDriverTest`'s K cases run in the tier and pass.

## The identities (`docs/notes/m8-t5s/identities.sh`)

Byte-equal on `main`'s way (a `lake --version` run by the process in `lean/`, `.strip()`) and the branch's (the same, by the route):
`Fingerprints.leanIdentity` and `Harness.leanIdentity` = `leanprover/lean4:v4.34.1; Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)`; the plugin's
`achates.lean.version` and `RunCatalog.lakeVersion` = `Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)`. `lean --print-prefix` in `lean/` and
`scripts/lake.sh --root . env lean --print-prefix` (the `mutation/test-reads.sh` line) print the same `/cache/elan/toolchains/leanprover--lean4---v4.34.1`. No memo key moves.

## Runs

`lean/Spikes/d3attr/run.sh`: `d3attr: ok` (3.5 s). `demo/java-to-lean/run.sh --batch`: `run.sh: ok (6 methods: ..., 58 inputs agree, proofs check, the false claim is
refused)` (10.6 s). `bin/achates mutate --self-test`: `RunCatalog self-test: all checks pass`. `scripts/gate.sh --self-test`: all ok. The root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: green. `gateTest` of `verify`, `conformance`, `diff`, `cli`: green.

## For the reviewers of round 9

Read: that every Java start of Lake is a call of `LakeRoute.command` (or `RunCatalog.lakeRoute`, pinned equal); that `rootOf` and `checkedLeanDir` are the one place of the
real-path, name and ASCII rules and `LeanPackage` is the only Java writer of a Lake configuration (their own `git grep`); the census's scope, kinds and entries as its header
names them; that the excluded trees (`docs/`, `plan/`, `tests/fixtures/`, `conformance/cases/`, `*.md`) and the data kinds hold nothing that runs as the repository's code.
Not enforced by any check: a command built from parts, a program started from data, a language outside the list.

## The gate (lane T, cores 0,2,4,6; logs `build/gate-m8-t5s.log`, `build/gate-m8-t5s-2.log`, not committed)

Run 1 (implementation `b678258f2`; foreground, 535 s wall, judged CPU 2031.9 of 2400): one row failed, `review fixtures: M3-T6` (the reviewer's root `I` has `lean/lean-toolchain`
alone and expects `achates evidence` to reach the library build, exit 2). Repaired in `3ec59c46e` (`DiffUnits.config`, above); the set passes alone and in run 2.
The first commit hook of the repair stopped over its budget only (`gradle test` re-run for the changed `frontend/cli`: wall 176.7 s of 180); the same commit passed on the
second try with the step memoized (28.6 s). The first commit of the branch needed one cold `diff --affected` (`build-logic/`, `frontend/diff/`, `frontend/verify/`,
`LeanBuild.java` and `LeanPackage.java` make every method affected, `Affected.java`): two hook runs ended at the wall-clock limit while storing 3,000 methods each, then
`bin/achates diff --method all --affected --profile smoke` by hand finished (301 s; 19,861 pass, 985,268 rows, 0 mismatches) and the third run was 28.6 s.

Run 2 (`3ec59c46e`; 854 s wall, judged CPU 3277 of 2400, over budget only): 177 rows, one failed: `review fixtures: M5-F3b-f2` (9.7 s), which cancelled `M2-S1`, `M4-T3a` and
`M5-F3a`; those three pass alone (`bash tests/fixtures/review/<set>/run.sh .`: all ok). The failure is this task's: the set's section 3 builds a stand-in checkout
(`tools/standin.py`) with a stand-in toolchain whose `bin/lake` answers `--version`, and the runner's snapshot check (`RunCatalog` 240) now runs the Lake route in that
checkout, which has no `scripts/lake.sh`: `RunCatalog: the Lake route <tree>/scripts/lake.sh is not a regular file: no checkout to check at <tree>`, exit 2, none of the
entries run. The set is the reviewer's (`tests/fixtures/review/**` is not a builder's path), so it is not edited here. `docs/notes/m8-t5s/standin.patch` is the change to
its `tools/standin.py` (the checkout's own `scripts/lake.sh`, a `lean/lakefile.toml`, and the copies of the three configuration files under `lean/AchatesProof/BuildConfig/`,
written before the stand-in's `git init`); `git apply --check` accepts it, and a copy of the set with it (`build/m5f3bf2-fixed.*`) ends `M5-F3b-f2 review set: all ok` (6 s).
With it applied the gate's one red row is gone; nothing else of run 2 is red.

Run 3 (`a16513253`, the reviewer's set brought to the Lake route; foreground on lane T, log `build/gate-m8-t5s-3.log`, not committed): `total ok wall=708.2 budget=600
limit=1800.0 C=2387.6 f=1.00 judged=2387.6 S=2400.0 (wall over the budget)`; no row other than `ok` or `ok (memoized)`; `review fixtures: M5-F3b-f2` ok (23.9 s), and
`M2-S1`, `M4-T3a`, `M5-F3a` ok. The reviewer changed the set's `tools/standin.py` its own way (a stand-in route, the BuildConfig copies, the stand-in CLI's builds through
the route); `standin.patch` above was not applied and is kept as the first sketch only.
