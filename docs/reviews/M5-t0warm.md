status: approved

# Review: M5-t0warm

**Round 3 repair (builder, 2026-10-09):** F5 is repaired in the shared convention plugin: all CLI, conformance and emitter `Test` tasks declare the `lake --version` output resolved in `lean/`, using `ProviderFactory.exec`. All 46 unchanged review rows pass. With configuration-cache reuse, selecting Lean 4.0.0 through either `ELAN_TOOLCHAIN` or `PATH` executes and fails the affected tests; restoring the pin takes the passing results from cache. The warming proof passes, and T0 passes 42.2/60 s. The foreground gate ends only over budget, 604.1/600 s, with every completed step passing, including this review set, Gradle build, conformance, determinism, quick differential and evidence. Cancelled steps and the full table are in `docs/runs/M5.md`; API notes are in `docs/notes/m5-t0warm-lean.md`.

## Round 3 (reviewer, 2026-10-09): approved

**Branch** `M5-t0warm` at `92a75905` (the repair on round 2's `f3c9cfa7`). Under review:
`git diff f3c9cfa7..92a75905 -- build-logic docs/testing.md`, which is: in `JavaModulePlugin`, an input property `achates.lean.version` on every
`Test` of `cli`, `conformance` and `emit`, the output of `sh -c 'lake --version 2>&1'` run in the root's `lean/` through
`ProviderFactory.exec` (exit value ignored). It is round 2's candidate, with one provider per project instead of one per task.

The property is unchanged: **a change to anything a T0 test reads changes its task's key.**

**F5 is closed.**
- `run.sh` at `92a75905`: `0 row(s) failed` of 46 (10.2 s wall with a daemon start, 4.5 CPU s).
- End to end on `92a75905` (`tools/demo.sh`, scratch `build/rvt0w3/e2e`). A producer copy ran the gate's `build` of `conformance` and `emit`
  (`gateTest`, then `test`) and published the seed (69 entries). Three fresh consumers then ran T0's Gradle command for both modules:

| Consumer | `:frontend:conformance:test` | `:frontend:emit:test` | Gradle |
|---|---|---|---|
| no change | FROM-CACHE | FROM-CACHE | BUILD SUCCESSFUL in 26 s |
| `ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0` | executes: 90 tests, 2 failed | executes: 106 tests, 13 failed (`EmitterTest` reserved words and constructors, the run tests) | BUILD FAILED in 44 s |
| a `lake` first on `PATH` that runs v4.0.0 for itself only | executes: 90 tests, 2 failed | executes: 106 tests, 13 failed | BUILD FAILED in 39 s |

- Configuration cache (on in `gradle.properties`). Round 2's worry for the other direction is a value tracked by the key but frozen in the
  test JVM's environment. Then a run under another Lean would store a pass computed on the pinned one.
  - A scratch copy (`build/rvt0w3/cc`) has a probe test in `conformance` that records `ELAN_TOOLCHAIN` and `lake --version` as the test JVM
    sees them.
  - Run 1, no variable: the configuration is stored, and the JVM sees 4.34.1.
  - Run 2, `ELAN_TOOLCHAIN=leanprover/lean4:v4.34.0`: "Reusing configuration cache.", "Value of input property 'achates.lean.version' has
    changed", and the test JVM sees the variable and Lean 4.34.0 (`5.0.0-src+293d5d0`).
  - So the key and the test JVM's environment both follow the current run, not the stored configuration.

No finding is new. No fixture is filed this round; the set stays at 46 rows.

### What I tried in round 3 that did not break it

- **Lean runs outside `lean/`.** `emit`'s `LeanScratch` and `cli`'s `LeanPackage` build generated packages under `/tmp`, and each gets a
  `lean-toolchain` copied from `lean/`.
  - elan walks up from the working directory and takes the nearest level (at each directory, an override, then a toolchain file). Shown with
    a private `ELAN_HOME`: with an override on a parent, a child holding the pin file gets 4.34.1 and the parent gets 4.34.0.
  - So an override on `/tmp` or `/` reaches neither the packages nor `lean/`. An override must sit on `lean/` itself, which the provider sees.
  - `ELAN_TOOLCHAIN` and `PATH` reach both, and both are in the key (the table above).
- **Lake running another Lean than its own.** I tried `LEAN_SYSROOT` and `LEAN` pointing at v4.34.0, both through elan's proxy and with the
  toolchain's own `lake` first on `PATH`. `lake env lean --version` stays 4.34.1, and `lake env` resets `LEAN_SYSROOT` to Lake's own toolchain.
  So `lake --version` (`Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)`, with the build commit) names the Lean that Lake runs.
- **Another `PATH` or directory for the tests' `lake`.**
  - No test and no CLI path sets `PATH` for a child (`Git` strips `GIT_*` only).
  - `achates.lean.dir` is the root's `lean/` in all three modules, the provider's directory.
  - `sh` and Java's `ProcessBuilder` search `PATH` the same way for an absolute `PATH`.
- **Round 1's child processes not followed in round 2.** The child JVMs in the trace (`JvmBatch`, 99 in `conformance`; `WorkerMain` in `cli`,
  `diff`, `jvmrun`; `VerifierChild` in `lift`) run on the test JVM's class path, on files under `/tmp` or `build/`. They make no repository read.
- **The gate's scratch copies.** `lean/` is not in `GRADLE_LEFT_OUT`, so the provider's directory exists in every copy.
- **Main since the base** (`bd5c2ff6..main`, 15 commits). The new `frontend/jdkclosure` declares `java.home/lib/modules` on its tests. The
  `cli` test it adds runs a child JVM on a `versions.toml` written under `/tmp`. Nothing in `main` adds `lake` runs to another module.
- **The rest of the diff.** `git diff main...HEAD` has no trusted path, golden, fixture or `docs/promise` file.

### Notes (round 3, not filed)

- **N11.** Under an elan override, the provider's text holds elan's notice with the override's absolute path ("note: using toolchain ... from
  override set on '<path>'"). The first run after elan installs a toolchain holds its download progress. Each makes keys differ across copies
  or runs (misses), never equal, so neither is a soundness problem.
- **N12.** The three modules are named in a list. A module whose tests start `lake` later needs adding by hand, and the `lean` rows cover only
  the three. This is round 1's recommendation: prove the declarations by construction instead of listing them.
- N9 (`gradle_tree` leaves out `docs/promise`, which the license tests read), N10 (`LEAN_CC`, `LEAN_PATH`, `JAVA_TOOL_OPTIONS`) and round 1's
  N1 to N8 stand.

### Runs (round 3)

- Scratch work is under `build/rvt0w3/` (ignored):
  - `cc`: the configuration-cache probe;
  - `e2e`: the branch's seed, with its consumers `plain`, `elan400` and `pathstub`;
  - `elanhome` and `ov`: the override-precedence probe.
- `make gate` on `92a75905`: **ok**, 392.8/600 s, every step ok (`build/rvt0w3/gate/gate.log`). `gradle build` is memoized: the builder's gate built the same
  tree. Review sets that were `ok (memoized)` (33) are left out of the table below:

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
install the achates command                  ok                  0.2    596.6      0.3
achates fixtures lint                        ok                  0.5    595.2      0.7
achates fixtures build                       ok                  1.8    594.7      3.3
achates fixtures list                        ok                  0.7    592.8      1.1
no forbidden keyword in AchatesExec          ok                  0.0    592.0      0.0
mutation runner self-test                    ok                  2.3    592.0      5.0
make check-promise                           ok                  0.0    589.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    597.3      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  4.2    219.0      3.8
make check-roles                             ok                  1.1    256.2      0.4
review fixtures: M1-T2                       ok                 27.1    415.3     18.4     1.06     17.3         0/0ms
review fixtures: M2-S1                       ok                 20.3    274.5     18.6     1.10     16.8         0/0ms
review fixtures: M2-T1c                      ok                 19.5    358.0     12.5     1.22     10.2         0/0ms
review fixtures: M2-T6a                      ok                 27.3    444.9     25.8     1.06     24.3         0/0ms
review fixtures: M3-S1                       ok                 26.9    314.1     21.4     1.13     18.8         0/0ms
review fixtures: M3-T11                      ok                 52.1    349.7     19.4     1.09     17.7         0/0ms
review fixtures: M3-T18                      ok                  0.1    214.5      0.0     none      0.0         0/0ms
review fixtures: M3-T1a                      ok                 39.2    389.1     34.6     1.13     30.5         0/0ms
review fixtures: M3-T1c                      ok                 32.0    346.3     27.0     1.09     24.6         0/0ms
review fixtures: M3-T3b                      ok                 59.2    417.5     38.3     1.06     36.1         0/0ms
review fixtures: M4-F2                       ok                  8.9    223.8      6.3     none      6.3         0/0ms
review fixtures: M4-F4                       ok                 23.3    254.8     12.3     1.06     11.5         0/0ms
review fixtures: M4                          ok                  9.1    231.1      6.3     1.06      5.9         0/0ms
review fixtures: M4-T15a                     ok                 10.0    221.9      5.7     none      5.7         0/0ms
review fixtures: M4-T15b                     ok                 13.7    238.3      7.2     1.06      6.8         0/0ms
review fixtures: M4-T16b                     ok                  9.9    224.3      6.0     none      6.0         0/0ms
review fixtures: M4-T16c                     ok                 31.7    306.4     16.2     1.04     15.5         0/0ms
review fixtures: M4-T1a                      ok                  4.3    214.8      3.8     none      3.8         0/0ms
review fixtures: M4-T1c                      ok                  9.1    228.4      6.0     none      6.0         0/0ms
review fixtures: M4-T1d                      ok                 41.4    387.9     20.7     1.13     18.3         0/0ms
review fixtures: M4-T1e                      ok                 20.8    267.1      9.1     1.10      8.2         0/0ms
review fixtures: M4-T2a                      ok                 29.9    297.4     15.9     1.04     15.2         0/0ms
review fixtures: M4-T3a                      ok                 35.3    450.9     25.0     1.04     24.0         0/0ms
review fixtures: M4-T3b                      ok                 17.5    246.2      7.5     1.06      7.1         0/0ms
review fixtures: M4-T6                       ok                 30.5    287.0     14.8     1.04     14.2         0/0ms
review fixtures: M5-diffmemo                 ok                 31.5    338.2     15.6     1.09     14.2         0/0ms
review fixtures: M5-t0warm                   ok                 15.6    254.0      2.8     none      2.8         0/0ms
build of generated code                      ok                 57.8    451.1     66.6
conformance --profile quick                  ok                  5.9    451.1      6.6
determinism check (extract, lean twice, cmp) ok                 61.6    451.0     36.1
near-miss quick (11 programs, all compilers) ok                  1.9    214.3      1.4
diff --profile quick, fixtures + generated   ok                 99.0    393.3    132.8
evidence --all                               ok                 70.0    293.9    103.3
coverage rule (achates coverage)             ok                  1.6    592.0      1.5
licenses of the public fixtures (achates licenses check) ok                  4.3    592.0      4.2
total                                        ok                392.8    600.0
```
- `make t0`: see the commit's hook.

**Round 2 repair (builder, 2026-10-09):** F1/F2 now declare the format documents, Lean conformance inputs and vectors in fixture/conformance/CLI. F3 declares both fuzz environment variables through the shared plugin; F4 declares every test launcher's full runtime/VM version and vendor. All 40 unchanged review rows pass, configuration-cache reuse passes, both invalid fuzz settings execute and fail, and restoring defaults takes the passing cache entry. The corrected foreground gate stopped only over budget (603.2/600 s), every completed step passed; its full table and unfinished steps are in `docs/runs/M5.md`. No fixture or trusted path changed. The round-1 report follows unchanged.

## Round 2 (reviewer, 2026-10-09): rejected

**Branch** `M5-t0warm` at `0708b35a` (the repair on round 1's `0ff812c3`). Under review:
`git diff 0ff812c3..0708b35a -- build-logic frontend/cli/build.gradle.kts frontend/conformance/build.gradle.kts frontend/fixture/build.gradle.kts docs/testing.md`,
which is:
- `JavaModulePlugin`: the launcher's runtime version, VM version and vendor as inputs of every `Test`, and `ACHATES_FUZZ_N`/`_SEED` (`unset` or
  `set:<text>`) for `:frontend:ir`;
- the format documents, `lean/` and the vectors as inputs in `fixture`, `conformance` and `cli`.

The property is unchanged: **a change to anything a T0 test reads changes its task's key.**

**F1 to F4 are closed.**
- `run.sh` at `0708b35a`: the 40 rows of round 1 pass.
- Beyond the rows, every read in round 1's JFR trace that is outside the task's own module now falls under a declared input of its task.
- End to end on the branch (`tools/demo.sh`, scratch `build/rvt0w2/d1`):
  - A producer copy ran the gate's `build` for `conformance` and `emit` and published the seed (69 entries).
  - A consumer copy with the plants `confmt,vectors,runner` then **executes** `:frontend:conformance:test`, which fails: "iadd is not in the
    operations table of the format document", and the `iadd` mismatches.
  - The builder showed F3 the same way. Invalid `ACHATES_FUZZ_N` or `ACHATES_FUZZ_SEED` executes and fails; restoring the default gives
    FROM-CACHE again.
- F4 under the configuration cache: Gradle 8.10's configuration-cache fingerprint holds the daemon JVM's `java.vm.name|vendor|version`
  (`jvmFingerprint`, "JVM has changed"; `javap` of `gradle-configuration-cache-8.10.jar`). So after a JDK update, a stored configuration is
  dropped, and the launcher's metadata is read again. It cannot hold an old JDK's version.

One finding is new.

### F5: the Lean toolchain the tests run is not in the key, only its pin file

The tests of `cli`, `conformance` and `emit` start `lake` from `PATH` in `lean/` (the trace's `jdk.ProcessStart`): `lake build conformance`,
`lake build AchatesExec`, `lake env lean`, and the generated packages' `lake build`. elan chooses the toolchain in this order:
`ELAN_TOOLCHAIN`, then a directory override in `$ELAN_HOME/settings.toml`, and only then `lean/lean-toolchain`.

Each of these gives another Lean in `lean/`. `ELAN_HOME` is `/cache/elan`, shared, and holds `v4.0.0`, `v4.34.0` and `v4.34.1`:
- `lake --version` alone: 4.34.1.
- `ELAN_TOOLCHAIN=leanprover/lean4:v4.34.0`: 4.34.0.
- `ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0`: 4.0.0.
- A directory override, with no variable set (shown with a private `ELAN_HOME` whose `settings.toml` overrides the copy's `lean/`): 4.34.0,
  "using toolchain 'leanprover/lean4:v4.34.0' from override set on ...".

The three tasks declare `lean/lean-toolchain` and nothing that follows the toolchain elan resolves. The project's own keys follow it:
- `tree_versions` in `gate.sh` runs `lake --version` in `lean/`. It is in `gradle_tree`, the memo key of T0's own `gradle test` step.
- `Harness.leanIdentity` and `Fingerprints.leanIdentity` key the conformance and differential memos on `lean-toolchain` plus `lake --version`.

So under another toolchain, T0's shell memo misses and starts Gradle, and Gradle's key then returns the pinned toolchain's results. Round 1
judged the pin enough ("names an immutable elan toolchain"). It is not, because the pin decides only when nothing earlier in elan's order is set.

Attack, on the branch (scratch `build/rvt0w2/d1`, the producer above):
- Consumer: a fresh copy, no plant, `ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0`, T0's Gradle command for both modules. Result:
  `:frontend:conformance:test FROM-CACHE`, `:frontend:emit:test FROM-CACHE`, BUILD SUCCESSFUL in 25 s.
- Controls, with the same variable (a `--tests` filter is another key, so they execute):
  - `HarnessTest`: 12 tests, 2 failed (`everyOperationPassesOnTheSmokeRowsAndTheSecondRunIsMemoized`, expected `<PASS>` but was `<ERROR>`;
    `aProfileOfAnotherSizeIsAnotherResult`).
  - `EmitterTest`: `theListOfReservedWordsIsTheTokenTableOfTheInstalledLean` and
    `theListOfConstructorsIsWhatTheInstalledLeanSaysAboutTheTypesOfLocals` failed.

Why it matters beyond a broken toolchain:
- `theListOfReservedWordsIsTheTokenTableOfTheInstalledLean` exists to catch a Lean whose token table differs, for example a new keyword.
- The time it must run is when someone tries a newer Lean through `ELAN_TOOLCHAIN` or `elan override set`, before the pin moves. T0's
  `lake build AchatesExec` can pass on that Lean while this test fails. T0 and the gate would then show the old Lean's pass.
- The other direction is F3's. A run that executes under an override stores its pass under the pinned key, and a passing tier publishes it.

**Filed:** six `lean` rows in `tests/fixtures/review/M5-t0warm/expected/reads.tsv`, one per task and change: `cli`, `conformance` and `emit`,
each under `ELAN_TOOLCHAIN` and under `PATH`.
- `run.sh` takes another installed toolchain: the first in `elan toolchain list` that is not the pin. It fails loudly if there is none.
- It checks that both changes alter `lake --version` in `lean/`.
- It then dumps the root twice more: once with the variable, once with a `lake` first on `PATH` that runs the other toolchain with the
  variable set for itself only.
- `check.py` passes a row when a leaf input property of the task differs from the plain dump.
- The `PATH` form stands for what no variable shows: the override in the shared `settings.toml` (which a fixture must not write), or another
  Lean on `PATH`. The tests and `tree_versions` both take `lake` from `PATH`.

On `0708b35a`: `6 row(s) failed`, and the 40 rows of round 1 pass. It takes 5.9 s wall and about 4.5 CPU s of its own with a running daemon
(three configurations, no task).

### Power

- **Candidate fix** (`build/rvt0w2/fix5`, not committed): in `JavaModulePlugin`, for every `Test` of the three modules,
  `inputs.property("achates.lean.version", providers.exec { sh -c 'lake --version 2>&1' } in lean/, exit value ignored).standardOutput.asText`.
  - `run.sh`: `0 row(s) failed` of 46.
  - A producer from that copy (the gate's `build` of `conformance` and `emit`, published), then two consumers. Without the variable: both
    tasks FROM-CACHE, BUILD SUCCESSFUL in 21 s, so the change's purpose holds. With `ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0`: both tasks
    **execute** and fail (`emit`: 106 tests, 13 failed; `conformance`: 90 tests, 2 failed).
  - `lake --version` costs about 45 ms.
- **A fix that declares only `ELAN_TOOLCHAIN`:** the three `PATH` rows fail and the three `ELAN_TOOLCHAIN` rows pass.
- The form of the fix is the builder's call. Note that `emit`'s build file is trusted, so the plugin is the builder's place for it.

### What I tried in round 2 that did not break it

- **Every traced read.** All of round 1's trace, not only its rows, is now declared (above).
- **The new properties.**
  - The launcher properties read `21.0.12.1+1-LTS` and `Eclipse Temurin` on all 19 tasks.
  - Configuration cache: see F4 above.
  - The fuzz values: `unset` and `set:<text>` keep an empty value distinct from an absent one.
- **Variables read by main code.**
  - `MemoCache.fromEnvironment` reads only `ACHATES_CACHE` (N8).
  - `Git` drops every `GIT_*` except `GIT_CONFIG*`, and the tests run git in temporary repositories only.
- **Variables read by test sources at `0708b35a`.**
  - `ACHATES_FUZZ_*`: declared.
  - `ACHATES_SCAN_*`: `gate` tests (N2).
  - `ACHATES_CACHE` in `FixtureTreeTest`: tagged `deep`.
  - `D2SPIKE_OUT`: a dump tool.
- **Child processes** (the trace's `jdk.ProcessStart` events, which round 1 listed but did not follow):
  - `lake` in `lean/` (F5). The files it builds are declared in all three tasks, except `emit`'s `lake-manifest.json` (N7: a manifest with no
    packages).
  - `git` in temporary repositories (`affected`, `adapter`, `cli`).
  - Child JVMs from `java.home`, which is the launcher's JDK, F4's property.
  - Generated runners under `/tmp`.
- **Locale.** Main code has no `toLowerCase()`/`toUpperCase()` without a locale, and no `%f` or `%,d` formats.
- **Relocation of the new inputs.** They use relative path sensitivity. Fresh consumers took `conformance` and `emit` FROM-CACHE from another
  copy's seed. The `ELAN_TOOLCHAIN` consumer was also a hit, which is F5.

### Notes (round 2, not filed)

- **N9 (pre-existing, not this change).** T0's shell-memo key `gradle_tree` leaves out `docs/promise`. It has been in `GRADLE_LEFT_OUT`
  since `30aa0811` (M2), but `frontend/license`'s tests read `docs/promise/licenses.md` since `6a930eb4` (M4-T8a). Gradle declares that read,
  but the key in front of Gradle leaves it out. So an approved change to the allowlist alone keeps `gradle_tree`:
  - T0's `gradle test` and the gate's `gradle build` are `ok (memoized)`;
  - `PinTest.theAllowlistIsTheTableOfSectionOne` does not run until a file in the key changes.
  The deep proof (`gate.sh --prove-t0-key`, which runs the tests in a copy without the left-out paths) fails on it. In such a copy,
  `:frontend:license:test` stops with: property '$2' specifies file '.../docs/promise/licenses.md' which doesn't exist. This is for the person
  or the architect, as a task of its own (`scripts/gate.sh`). It is not a condition of this review.
- **N10.** Other variables read by tools that tests start: `LEAN_CC` (the C compiler `lake` uses for native executables), `LEAN_PATH` (which
  `lake env` appends after its own paths, so it cannot shadow `AchatesExec`), and `JAVA_TOOL_OPTIONS`/`JDK_JAVA_OPTIONS` (every test JVM and
  child JVM). None is in Gradle's key or in `tree_versions`, and the image sets none. Not filed.
- Round 1's N1 to N8 stand. For N1: the repaired modules use `withType<Test>`; the trusted modules still configure `tasks.test` only.

### Runs (round 2)

- Scratch work is under `build/rvt0w2/` (ignored):
  - `d1`: the branch's seed, with its consumers `elan400` and `plants`;
  - `d2`: the candidate's seed, with its consumers `plain` and `elan400`;
  - `fix5`: the candidate fix;
  - `elanhome`: the private override;
  - `dump`: a dump of the branch.
- `make gate` was not run, as in round 1. This set is red until F5 is fixed, so the branch's gate fails at `review fixtures: M5-t0warm`.
- `make t0`: see the commit's hook.

Round 3 needs F5 closed.

# Round 1 (reviewer, 2026-10-09): rejected

**Branch** `M5-t0warm` at `7cc64e60` (implementation `4c9ce3c3`, base `bd5c2ff6`). Under review:
`git diff bd5c2ff6..7cc64e60 -- build-logic scripts/gradle-env.sh scripts/prove-t0warm.sh docs/testing.md`, which is:
- `JavaModulePlugin`: one `test` filter for both tiers (excludes `deep` and `gate`), a new `gateTest`, and `test` depending on `gateTest` unless
  `-Pachates.t0=true`;
- `gradle-env.sh`: content-keyed Kotlin DSL and transform workspaces merged into the seed and into existing homes;
- `docs/testing.md`, "Fresh T0 after a merge".

The task is the person's one-off builder task (decisions "M5-plan, the person's answers" and "M4-S3", item 11). It is untrusted, but it
decides when T0 reuses a test result instead of running the test, so decision "M4-S3" rule 1 asks for a reviewer step, as for M5-diffmemo.

The request (the person's, as given to the reviewer):

> Find a change that should make a test in t0 run again, or fail, but gets a cached result instead: a file a test reads that its task does not
> declare (fixtures, goldens, lean/, scripts, versions.toml, the JDK or Lean toolchain, environment variables, system properties), a test whose
> outcome depends on time, order or the machine, or a cache entry written by another branch. Build each attack in a scratch copy and show the
> hit or the miss; file what holds as a check in tests/fixtures/review/M5-t0warm/ with a run.sh.

## The property

T0 reports a module's tests as passing without running them when Gradle finds a result under the `test` task's key. The key is the task's
declared inputs: classes, classpath, filters, JVM arguments, declared files and properties, and a launcher input. Since this change, main's
passing gate computes and publishes that same key (`docs/testing.md`: "main's passing gate supplies the exact test results T0 needs";
"changed inputs execute again"). So the property is: **a change to anything a T0 test reads changes its task's key.** Otherwise T0 shows a
pass that the test, run now, would not give.

## Verdict: rejected (round 1)

Four findings hold (F1 to F4). Each is filed as rows of `tests/fixtures/review/M5-t0warm/`, which fails on `7cc64e60`: 15 of 40 rows. F1 to F3
were each shown end to end in scratch copies. Main's gate (a producer copy) published its results. A fresh consumer copy with one plant ran
T0's Gradle command and took the task **FROM-CACHE: BUILD SUCCESSFUL**. The same planted test, run alone (a `--tests` filter is another key,
so it executes), **FAILED**.

**Where the hole comes from.** None of F1 to F4 is new in kind. Before the change, a test task in a checkout with history is UP-TO-DATE after
an undeclared input changes. Every passing T0 also publishes its private cache to the seed, which a fresh checkout pulls. On `bd5c2ff6`, a
seed published by T0 gives the same `FROM-CACHE` pass (table below).

**What the change adds.** The change makes main's gate the source by design, and its text says the reuse is safe for changed inputs. Before
it, a seed holding only the gate's results made T0 run the three planted tests and fail them. Now it hides them:

| Producer of the seed (scratch `ACHATES_CACHE`) | Consumer: fresh copy + plants `fixfmt,confmt,vectors`, T0's Gradle command | Outcome |
|---|---|---|
| `bd5c2ff6`, the gate's `build` (fixture, conformance), published | `bd5c2ff6` | `:frontend:fixture:test`, `:frontend:conformance:test` **execute**: BUILD FAILED, 3 tests fail |
| `bd5c2ff6`, T0's `test`, published | `bd5c2ff6` | both **FROM-CACHE**, BUILD SUCCESSFUL in 20 s |
| `7cc64e60`, the gate's `build` (fixture, conformance, ir), published | `7cc64e60`, plus `runner` and `ACHATES_FUZZ_N=not-a-number` | all three **FROM-CACHE**, BUILD SUCCESSFUL in 21 s |

The fix is small and in the builder's reach. A candidate is under "Power" below: it passes every row, makes every attack run and fail, and
keeps an unplanted fresh copy at `FROM-CACHE`. Per decision "M4-S3" item 6(d), note that the rows are a list taken from a trace (see
"Recommendation").

### F1: the documents the tests compare with the code are not inputs

- `:frontend:fixture:test`, `HeaderParserTest.theReasonTableMatchesTheDocument`, reads `../../docs/fixture-format.md`: the reason table.
- `:frontend:conformance:test`, `CaseReaderTest.operationsTableMatchesTheFormatDocument`, reads `docs/conformance-format.md`: the operations table.
- Neither module's build file declares the document.
- Builders may edit both documents. No other step of T0 or of the gate compares them with the code. So a document edited away from the code
  passes every tier until the module's code changes, and the next session that changes it inherits the failure.

Attack, on the branch:
- `fixfmt`: a row `` | `ZZ_PLANTED` | `pin` | ... | `` added to the reason table. T0: `:frontend:fixture:test FROM-CACHE`, pass. Control:
  FAILED, `expected: <{ALIAS_STORE=monitor, ALIAS_RETURN=monitor, ZZ_PLANTED=pin, ...}> but was: <{...}>`.
- `confmt`: `` `iadd` `` written as `iadd`. T0: FROM-CACHE, pass. Control: FAILED, `iadd is not in the operations table of the format document`.

### F2: what the conformance runner tests build and read is not an input of `conformance`, and partly not of `cli`

`HarnessTest` (`fast`, in `:frontend:conformance:test`):
- runs `lake build conformance` in the repository's `lean/` and applies the runner to every operation;
- hashes the Lean sources (`Hashes.leanSources`), reading `lean/AchatesExec.lean`, `lean/AchatesExec/**`, `lean/Conformance/Main.lean`,
  `lean/lakefile.toml`, `lean/lake-manifest.json` and `lean/lean-toolchain`;
- round-trips `tests/values/achates-value-0.1.ndjson`, asserting 185 rows.

`frontend/conformance/build.gradle.kts` declares none of these.

`ConformanceCommandTest` (`:frontend:cli:test`) runs `achates conformance --root <repo>`. It reads the same files. `frontend/cli` declares
`lean/AchatesExec*`, `lakefile.toml` and `lean-toolchain`, but not `lean/Conformance/**`, `lake-manifest.json` or the vectors
(`theVectorsAloneAreRoundTripped` asserts "185").

So a change to the model of an operation in `lean/AchatesExec/**` (trusted), or to the runner, never reruns `HarnessTest` in T0.

Attack, on the branch:
- `runner`: `iadd` computed with `Java.isub`. T0: `:frontend:conformance:test FROM-CACHE`, pass. Control: FAILED,
  `iadd [Mismatch[row=1, ... args [-2147483648,-1], jvm 2147483647, model -2147483647], ...] expected: <PASS> but was: <FAIL>`.
  The gate's `conformance --profile quick` step keys on the Lean sources, so it would catch this plant. T0 does not.
- `vectors`: a 186th line (the last vector, renamed). T0: FROM-CACHE, pass. Control: FAILED, `expected: <185> but was: <186>`. No other step
  counts the vectors.

### F3: environment variables the tests read are not inputs

`MutationFuzzTest` (`fast`, `:frontend:ir:test`) reads `ACHATES_FUZZ_N` and `ACHATES_FUZZ_SEED`. Its comment documents
`ACHATES_FUZZ_N=300000 ACHATES_FUZZ_SEED=7 ./gradlew :frontend:ir:test` as a by-hand hunt, which found a crash at edit 199,765. Gradle 8.10's
`Test.getEnvironment()` is `@Internal` (`javap` of `gradle-testing-jvm-8.10.jar`), so neither variable is in the key:
- a hunt with other values gets the cached default result;
- a run that passed under other values stores its pass under the default key, and the next green tier publishes it to the seed.

Attack, on the branch: consumer with `ACHATES_FUZZ_N=not-a-number`. T0: `:frontend:ir:test FROM-CACHE`, pass. Control: FAILED,
`NumberFormatException: For input string: "not-a-number"`.

Builders may not edit `frontend/ir/build.gradle.kts`. The fix can be there (builder-trusted), or in `JavaModulePlugin`: declare the variables,
or remove them from the test JVM's environment.

### F4: the JDK the tests run on is not in the key beyond "Java 21"

The tests run on the build's JVM, since no toolchain is configured. The key holds `javaLauncher.metadata.taskInputs`, which is
`languageVersion 21`, `vendor any vendor` and `implementation vendor-specific`. In Gradle 8.10, `JavaInstallationMetadata.getJavaRuntimeVersion`,
`getJvmVersion`, `getVendor` and `getInstallationPath` are `@Internal` (`javap` of `gradle-toolchains-jvm-shared-8.10.jar`). The dump of every
`test` task shows no property carrying `21.0.12.1`.

`HarnessTest` and the `diff`, `jvmrun` and `cli` tests compare the JVM's own outcomes with the models. The project's own keys name the JDK:
- the gate's memo key of this very step: `tree_versions` in `gate.sh` has `java -version`, `javac -version`, `lake --version` and `uname -sm`;
- the conformance memo: `"jdk"`;
- `versions.toml`, `[java] jdk = "21.0.12.1+1"`.

Only `adapter` and `license` declare `versions.toml`. The seed lives on the `/cache` volume and outlives an image. So after a JDK update, T0
and the gate would take the old JDK's results for 17 of 19 modules.

Not shown dynamically: this image has one JDK, `/opt/java/openjdk`. Shown by the Gradle annotations and the dump.

## Filed

`tests/fixtures/review/M5-t0warm/`: `run.sh [<repo root>]`, `tools/declared.gradle`, `tools/check.py`, `expected/reads.tsv`, `tools/demo.sh`
(the attacks by hand, not run by `run.sh`), and `README.md`.

`run.sh` runs one Gradle configuration of the root with `-Pachates.t0=true` and the init script. No task runs: 1.7 s wall and 1.3 CPU s of its
own, with a running daemon. `check.py` then judges each row:
- `file`: every file the glob matches is under a declared input of the task, and the glob matches a file;
- `env`: the variable's token reaches a leaf input property value, or the variable is not in the test JVM's environment;
- `jdk`: `java.version` is in a leaf input property of every module's `test` task.

The `file` rows come from a JFR trace (`jdk.FileRead` at threshold 0 with stacks, and `jdk.ProcessStart`) of `./gradlew -Pachates.t0=true test`
at `7cc64e60`: 19 test tasks, every test JVM, in a copy with no build output and an empty seed, 11 min 28 s, BUILD SUCCESSFUL. They are every
read outside the task's own module, except under `build/`, `lean/.lake`, `/tmp` and the JDK. JFR does not see `getenv`, so the `env` rows come
from `grep System.getenv` over every module's `src/test`. The 25 rows declared at `7cc64e60` (ir, own, lift, structure, emit, value, coverage,
generator, adapter, license, and part of cli) pass; they stay so that a declaration removed later fails.

On `7cc64e60`: `15 row(s) failed`, which are F1 (2), F2 (10), F3 (2) and F4 (1, over 19 tasks). It is a `gradle` set (its run.sh names
gradlew), so the gate runs it after its own Gradle build. It has no wall-clock limit, so it is not in `TIMED_REVIEW_SETS`.

## Power

A candidate fix in a scratch copy of `7cc64e60` (`build/rvt0w/fix1`, not committed):
- `inputs.file`/`inputs.dir` of the files above in `frontend/fixture`, `frontend/conformance` and `frontend/cli`;
- `inputs.property` of the two variables in `frontend/ir`;
- `inputs.property("achates.java.runtime", providers.systemProperty("java.runtime.version"))` for every `Test` in `JavaModulePlugin`.

Results:
- `run.sh` on that copy: `0 row(s) failed`.
- Replayed with `tools/demo.sh` against the copy's own gate-published seed, each plant makes T0 **execute** its task and fail with the
  control's message: `fixfmt` (88 tests, 1 failed), `confmt` (90, 1), `vectors` (185 vs 186), `runner` (the `iadd` mismatches) and
  `ACHATES_FUZZ_N` (153, 1).
- An unplanted fresh copy still takes `fixture`, `conformance` and `ir` FROM-CACHE (BUILD SUCCESSFUL in 20 s), so the change's purpose survives
  the fix.

## What I tried that did not break it

- **Selection.** I compared test case names between the producers. For `fixture` (88) and `conformance` (90), the old gate's `test` equals the
  new `test` plus `gateTest`, and the old T0 `test` equals the new `test`. The builder compared all 2,366 and 2,353 cases.
- **Gate against T0.** The two tiers now share the key, so any difference between what the gate and T0 give a test JVM would cross over. I
  found none:
  - both tiers set the same `JAVA_OPTS` (`short_jvm`);
  - `achates.t0` is only a configuration switch;
  - no T0 test reads `build/fixtures`, the CLI install or `STATUS.md`, which the gate's other steps write or reduce (trace).
- **Order.** T0's `test` holds the same classes as before. Moving the `gate` tests into their own JVM changes only the gate's composition, and
  T0 never ran them.
- **Time.** Some tests bound wall time (`BatchProcessTest`, `OutliningTest`, `ScaleTest`, the generator tests). A cached pass hides only a
  load-dependent failure of such a test. No test reads the date (`grep` for `now()`, `currentTimeMillis` assertions).
- **Another branch's entries.**
  - Test results are stored only when the task succeeds.
  - An entry from another tree serves a consumer only under equal declared inputs. That is F1 to F3's transport, not a separate hole: with the
    candidate fix, every attack misses.
  - Compiler workspaces: Gradle 8.10's `AssignImmutableWorkspaceStep` checks a workspace's outputs against `metadata.bin`. A modified one
    "will be moved to '%s', and will be recreated" (`javap -c` strings). So a partial or foreign `kotlin-dsl`/`transforms` entry in the seed
    heals and cannot pass a stale result. I checked the `-PS`/`-VC` accessors and the transforms: each holds `metadata.bin`.
- **Other inputs in the request.**
  - `versions.toml`: read only by `adapter` and `license` (declared). `HarnessTest` and `ConformanceCommandTest` only test that it exists.
  - `scripts/`: no test reads it. `VerifyClasses` declares `jar-complete.sh`.
  - Fixtures and goldens: declared by `ir`, `own`, `lift` and `structure`.
  - The Lean toolchain: `lean-toolchain` names an immutable elan toolchain and is declared where `lake` runs, except in `conformance` (F2).
  - System properties: `PathProperties` keeps paths out of the key by design, and every property it passes has a matching declaration (the
    rows that pass).

## Notes (not filed)

- **N1.** `gateTest` is registered by the plugin, but seven modules configure only `tasks.test` (`adapter`, `coverage`, `ir`, `license`,
  `lift`, `value`, `generator`). Their declarations and `PathProperties` do not reach `gateTest`. No `gate`-tagged test lives there today; one
  added later gets a null property, or loses its inputs from the key. `tasks.withType<Test>()` avoids it.
- **N2.** `gateTest` has the same kind of key, in the gate only. Example: `GeneratedArraysTest` reads `ACHATES_SCAN_COUNT`, `_SEEDS` and
  `_COMPILERS`. Out of this request's scope (T0).
- **N3.** Each module keeps its `PathProperties` path and its `inputs` declaration in sync by hand. A branch that changes one without the other
  stores, under the other's key, a result computed on other files. A helper that both declares and passes one value would close it by construction.
- **N4.** `achates_gradle_seed_publish` copies every entry of the private build cache, not only those of the tier that passed: for example, a
  by-hand run under other environment variables. This predates the change. With complete keys it is harmless.
- **N5.** Without `-Pachates.t0=true`, `./gradlew :<m>:test --tests X` now also runs all of the module's `gate` tests, unfiltered (`--tests`
  binds to `test` only). That is a cost for by-hand runs of `cli`, not a soundness problem.
- **N6.** `uname -sm` is in `tree_versions` but not in Gradle's key. The seed is per host volume, so it is out of reach today.
- **N7.** The `lake env lean` runs of `emit` read `lean/lake-manifest.json` through Lake, not through Java, so it is not a row. A manifest
  change comes with a `lakefile.toml` change, which is declared.
- **N8.** `GenCommandTest` uses `$ACHATES_CACHE`, the generator's memo, through `MemoCache.fromEnvironment`. Its own key decides that, not Gradle's.

## Recommendation

The rows are a list. They are complete for what JFR sees at `7cc64e60`, but they will not see a read a later test adds. Per decision "M4-S3"
item 6, a by-construction form would prove the declarations rather than list them. Example: a deep-tier step that runs each module's `test`
task, without the build cache, in a copy holding only that task's declared inputs, its classpath and the module's sources; an undeclared read
then fails there. `gradle_scratch` already removes `GRADLE_LEFT_OUT` this way. Whether that is this task's repair or a follow-up with its own
id is for the person or the architect. Round 2 needs F1 to F4 closed.

## Runs

- Scratch work is under `build/rvt0w/` (ignored):
  - `r1`: branch tip, gate seed;
  - `r2`, `r3`: `bd5c2ff6`, gate seed and T0 seed;
  - `trace1`: the JFR trace;
  - `fix1`: the candidate fix and its replay;
  - `dump1`: the first dump.
- The person asked for `make t0` only, so the gate was not run. With this set red by design, the branch's gate fails at
  `review fixtures: M5-t0warm` until F1 to F4 are fixed.
- `make t0` on this commit: see the commit's hook.
