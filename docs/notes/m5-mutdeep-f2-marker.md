# M5-mutdeep-f2: a writer other than the producing task, in a directory R1 declares (architect, 2026-10-14)

The evidence for the second note to the fourth amendment in `plan/M5-tasks.md` (decision "M5-mutdeep-f2, step 1, the
install's marker"). The builder stopped at S6 (a) (`c4388080`, recorded at `6690a132`; `STATUS.md` "Needs a human"): the
install held 41 files, one an empty `.built` that `installDist` does not make; with the install removed whole, `installDist`
made the other 40 again byte for byte, and both test tasks executed where the first note said `UP-TO-DATE`. Read on the head
`6690a132`; merge base `e9e38f2b`; `main` not merged. One probe of seconds beneath `build/`; no Gradle run in the checkout.

## 1. The probe: the marker, S6's runs, and a copy put in place of the install

`docs/notes/m5-mutdeep-f2-marker/probe.sh <new directory beneath build/>` builds a private project with Gradle 8.10 (the
wrapper's distribution, a private Gradle home, `org.gradle.caching=true`, the local build cache only). It has a `java-library`
jar, an `installDist` (a `Sync` of the jar and a launcher) and a cacheable task, `consume`, that stands for a `Test` task with
R1's third line: `inputs.files(install)`, the output directory whole. The marker is written as the gate's t0 line and
`bin/achates` write it (`touch <install>/.built`). Output: `probe.out` beside it. Run 2026-10-14 about 03:43 UTC, load 0.2 to
0.5, from a cold Gradle home: 11.7 s wall, exit 0. A scratch outside `build/`, or one that exists, is refused (exit 2).

| step (what it stands for) | what the probe printed | so |
|---|---|---|
| first run | `jar`, `installDist`, `consume` executed; the marker absent | |
| the marker written (the t0 line after Gradle) | `installDist UP-TO-DATE`, `consume` executed | an added file does not make `installDist` out of date; it moves the consumer's key |
| repeat | all `UP-TO-DATE` | |
| a source changed, the marker present | `jar`, `installDist`, `consume` executed; the marker absent after | the `Sync` deletes the marker whenever it executes |
| the marker written again | `consume` executed | so each install change costs the consumer one more execution |
| S6 (a) from a baseline with the marker: the install removed | `installDist` executed, `consume FROM-CACHE`; installDist's files equal; the marker absent | the key without the marker was cached by an earlier execution |
| S6 (a′): removed again | `installDist` executed, `consume UP-TO-DATE`; equal | an install made again byte for byte keeps the key |
| S6 (b): a byte of the installed jar | `installDist` executed, `consume UP-TO-DATE`; equal | |
| step 4 | all `UP-TO-DATE` | |
| a copy made earlier put in place, the marker in it (install_cli), after the jar was made again (`--rerun-tasks`) | `installDist` executed: "Output property 'destinationDir' file …/lib/p.jar has changed."; the marker absent after | a copy whose bytes are not the last `Sync`'s makes the next build rewrite the install |
| the project's history removed (a fresh worktree) | "Deleting stale output file: …/build/install/p", then `installDist` executed | with no history Gradle deletes the whole install first (M3-T9c's mechanism) |

## 2. The writers, read from the head

- `scripts/gate.sh`:
  - `:679`, t0's Gradle line: `./gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && touch frontend/cli/build/install/achates/.built`.
  - `:645` to `:648`, `install_cli`: when the install lacks `bin/achates` or `.built` and the memo store holds
    `$(memo_dir)/install/<key>`, it copies that directory (`cp -a`) beside the install, writes `.built` into the copy, and
    moves it into place. `:652`: it publishes the checkout's install (`cp -a`, the marker included) when the store has none.
    The key hashes the tree but its left-out paths (`_install_left_out`), so a jar made again under one tree (S7's restore)
    leaves the store's copy older than the checkout's install.
  - `:662`, `install_step`: then `export ACHATES_NO_REBUILD=1`, so no later `bin/achates` of the tier builds or touches.
  - `:1159` to `:1178`, `tier_gate`: `install_step`, then `bg_begin "gradle build"` (`./gradlew -q build`, `:686`) beside
    `fixture_steps` (`bin/achates fixtures lint`, `build`, `list`), `bin/achates coverage`, `bin/achates licenses check`
    and `bin/achates mutate --self-test`.
  - `:680` to `:683`: "The gate's Gradle build does NOT install the CLI (M3-T13d) [...] a step that starts a JVM in between
    fails with 'Could not find or load main class achates.cli.Main' (M3-T9c's merge gate; reproduced [...])".
  - `:2422`, the gate's self-test: `! declare -f tier_gate | grep -q 'gradle_and_cli'`, a check by the line's name.
  - `:1621`, `:2415` to `:2425`: installs of scratch trees (the keys' proof, the gate's self-test); no CLI test task runs there.
- `bin/achates`: `:11` `stamp="$install/.built"`; `:13` to `:19` `stale()` (`-f "$stamp"`, `find ... -newer "$stamp"`);
  `:27` and `:28` its build line, `./gradlew -q :frontend:cli:installDist`, then `touch "$stamp"`.
- `ops/sh`: puts the checkout's `bin/` first on `PATH` and runs the command; it writes nothing beneath the three directories.
- Readers only: `scripts/determinism.sh` (`cli_id`), `scripts/review-reads.sh`, `scripts/review-loaded.sh`,
  `RunCatalog.java`'s frozen copy of the install (`freezeInputs`, into its scratch).
- Scratch trees only: `scripts/review-loaded-test.sh`, `tests/fixtures/review/M5-T10b/tools/plant.sh` (`:95`).
- The CLI's tests: every write of a test that also names the checkout is beneath its own `@TempDir`
  (`MutateCommandTest`, `MutationChangedPathsTest`, `ConformanceCommandTest`, `SnapshotFifoTest`,
  `MutationCommandListingTest`, `MutationHitsTest`, `MutationStoreWalkTest`). No test, no CLI source and no file beneath
  `mutation/` names `.built` (the only matches of `built` are `r.built()`, a count).
- `settings.gradle.kts`, lines 34 to 40: `mutation/` is a module only when `mutation/build.gradle.kts` is a file. It is not,
  on the head or at the merge base, so no Gradle output is written beneath `mutation/`.

## 3. T1's record (`stage14-T1-opens.tsv.gz`, `c9d54118`)

- Beneath the three directories R1 declares: 4,439 opens (the install 4,043, `conformance/cases/` 253, `mutation/` 143),
  none with a write flag (`O_WRONLY`, `O_RDWR`, `O_CREAT`, `O_TRUNC`) or `creat`, none of `.built`.
- 44 execs of the install's own launcher (`frontend/cli/build/install/achates/bin/achates`, exit 0); no exec of the
  checkout's `bin/achates`. The checkout's `bin/` was probed by name only (`git`, `sh`, `bash` and the toolchain's build
  tool, each refused, `ENOENT`), J8's (d) class.
- The tracer sees opens and execs, not `stat`: a test that read only the marker's time would not show. None names it (§2).

## 4. The stop's own records (`docs/notes/m5-mutdeep-f2-domain-data/j10-S/`)

- S6's first run: `installDist UP-TO-DATE`, `gateTest FROM-CACHE`, `test UP-TO-DATE`; the repeat: all `UP-TO-DATE`,
  with the marker present: the marker, written after `installDist`'s last execution, did not make it out of date.
- S6 (a): `installDist`, `gateTest`, `test` executed; the 40 other files equal by SHA-256; the marker absent
  (`S6-3-tree.diff`, one line).
- The stop's t0 (`stop-t0.log`): its Gradle step memoized, then "the CLI is the install of the memo store (65a9…)":
  `install_cli` put the store's copy in place, the marker in it. Read at about 03:40 UTC on the head: the install's 40 files
  equal `S6-3-tree.sha256`'s, and the marker is present (written 03:28:32).
