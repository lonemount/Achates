# Review set M5-t0warm

The reviewer's check for M5-t0warm (`4c9ce3c3`, `7cc64e60`; round 2 at `0708b35a`; round 3 at `92a75905`, approved): T0's Gradle step now takes each module's `test` result from the build cache that main's
passing gate fills (the seed `$ACHATES_CACHE/gradle-seed/<version>/build-cache-g2`, pulled into a checkout's private Gradle home), because
the gate and T0 now run the same `test` task with the same filters. Gradle reuses a result when the task's declared inputs are the same, so
the property is: **a change to anything a T0 test reads changes the key of its test task.** Otherwise T0 reports a pass that the test, run now,
would not give. The verdict and the findings are in `docs/reviews/M5-t0warm.md`.

## What runs

`run.sh [<repo root>]` runs a Gradle configuration of the root with `-Pachates.t0=true` and `tools/declared.gradle` (no task runs), then two
more under another Lean toolchain (the `lean` rows, below), then `tools/check.py`. About 6 s with a running daemon, 4.5 CPU s of its own. The dump has, for each module's `test` task: its declared input files (a
declared directory gives every file under it), its input property values, and the variables of the test JVM's environment (`Test.environment`,
which Gradle 8.10 marks `@Internal`, so it is not in the key). `check.py` judges each row of `expected/reads.tsv`:

- `file`: every file of the root that the glob matches is under a declared input of the task. A glob that matches no file fails, so a rename
  does not pass a row by matching nothing.
- `env`: the variable reaches the key (the numeric token `run.sh` gives it appears in a leaf input property value) or the variable is not in the
  test JVM's environment at all.
- `jdk`: the JVM that runs the tests (`java.version`; there is no toolchain, so it is the build's JVM) appears in a leaf input property value of
  every module's test task. The launcher input that Gradle 8.10 keys (`javaLauncher.metadata.taskInputs`) is the language version (21), "any
  vendor" and "vendor-specific": the patch version, vendor and path are `@Internal` (`javap` of `gradle-toolchains-jvm-shared-8.10.jar`).

- `lean` (round 2): the Lean toolchain that `lake` resolves in `lean/` reaches the key of the task. `run.sh` takes another installed toolchain
  (the first that `elan toolchain list` gives and that is not `lean/lean-toolchain`'s; it fails loudly when there is none) and dumps the root
  again twice: with `ELAN_TOOLCHAIN` set to it, and with a `lake` first on `PATH` that runs it with the variable set for itself only. It
  first checks that both change what `lake --version` says in `lean/`. The row passes when a leaf input property of the task differs between
  the plain dump and the dump under the change. The second form stands for what no variable shows: an elan directory override (in
  `$ELAN_HOME/settings.toml`, shared on `/cache`, outside any checkout), which elan applies before `lean-toolchain`, or another Lean on
  `PATH`. `gate.sh` keys its own memo of this step on `lake --version` in `lean/` (`tree_versions`), and `Harness.leanIdentity` keys the
  conformance memo on it; the rows ask the same of Gradle's key.

A property value that the dump writes as `(<class>) <toString>` is a nested bean, not a fingerprinted value, and does not count.

## Where the rows come from

The `file` rows are the reads of a JFR trace of T0's Gradle command (`./gradlew -Pachates.t0=true test`) at `7cc64e60`, in a copy with no build
output and an empty seed, so that every test JVM ran. Events `jdk.FileRead` (threshold 0, stack traces) and `jdk.ProcessStart`. Relative paths
are resolved against the module directory, which is the test JVM's working directory. Reads under the module's own directory, under `build/`,
`lean/.lake`, `/tmp` and the JDK are left out. A directory the tests read whole is a glob. JFR does not see `System.getenv`, so the `env` rows
come from the test sources (`grep System.getenv` over every module's `src/test`). The trace also showed the following, which are not rows:
- `lake` processes in `lean/` started by `cli`, `conformance` and `emit` tests (`lake build conformance`, `lake build AchatesExec`, `lake env lean`);
- `GenCommandTest` reading `$ACHATES_CACHE` (the generator's own memo, which has its own key);
- no read of `STATUS.md`, `build/fixtures` or the CLI install by a T0 test.

At `7cc64e60`, 15 rows fail: F1 to F4 in `docs/reviews/M5-t0warm.md`. The rows marked "declared at 7cc64e60" pass. They are there so that a
declaration removed later fails here.

The `lean` rows (round 2, F5) name the three tasks whose tests start `lake` (the trace's `jdk.ProcessStart` events: `cli`, `conformance` and
`emit`). JFR traces the test JVMs only, not what `lake`, `git` or a child JVM reads; round 2 checked those by hand (the verdict document). At
`0708b35a`, the 40 rows of round 1 pass and the 6 `lean` rows fail.

## Power and the fix

A candidate fix in a scratch copy (`build/rvt0w/fix1`, not committed) makes every row pass: input declarations in the build files of
`frontend/fixture`, `frontend/conformance`, `frontend/cli` and `frontend/ir`, and one input property `java.runtime.version` in
`JavaModulePlugin`. The dynamic attacks below, replayed against that copy, each make T0 run the task and fail. An unplanted fresh copy
still takes all three tasks `FROM-CACHE`.

Round 2: a candidate fix (`build/rvt0w2/fix5`, not committed: an input property `achates.lean.version`, the output of `sh -c 'lake --version'`
run in `lean/`, on every `Test` of the three modules, in `JavaModulePlugin`) passes all 46 rows. A fix that declares only `ELAN_TOOLCHAIN`
passes the three `ELAN_TOOLCHAIN` rows and fails the three `PATH` rows.

Round 3: the repair at `92a75905` is that candidate, with one provider per project. All 46 rows pass. Replayed against its own
gate-published seed, a consumer under `ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0`, and one with a `lake` stub first on `PATH`, each execute
`conformance` and `emit` and fail. An unchanged consumer takes both `FROM-CACHE`.

## The attacks, by hand

`tools/demo.sh` (run from the repo root; not run by `run.sh`: each copy is about 280 MB of tree plus 500 MB of private Gradle home, and the
producer runs the tests for real) reproduces them. A producer copy runs the tier's Gradle command and publishes its caches as a passing tier
does. A fresh consumer copy, with a plant, runs T0's Gradle command. A control runs the planted test alone with `--tests`, which is another
key, so it executes. The plants are `fixfmt` (a row added to the reason table of `docs/fixture-format.md`), `confmt` (`` `iadd` `` unquoted in
`docs/conformance-format.md`), `vectors` (a 186th vector line), `runner` (`iadd` computed with `Java.isub` in `lean/Conformance/Main.lean`),
and `ACHATES_FUZZ_N=not-a-number` in the consumer's environment. The verdict document has the outcomes. Round 2's attack is
`ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0` (an installed toolchain) in the consumer's and the control's environment, with the plant `none`.
