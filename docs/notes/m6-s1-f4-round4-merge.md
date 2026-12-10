# M6-S1-f4: main `ddae3a8cc` merged before round 4's gate

> **Round 5 moved the init script.** Where this note says `scripts/gradle-install-ready.init.gradle`, the file is now `gradle/install-ready.init.gradle` (round 4's F5; `docs/notes/m6-s1-f4-round5-repair.md`). The text below is the record of its day.

Builder, 2026-10-22, lane T (`nproc` 4, `cpuset.cpus.effective` `0,2,4,6`, both read first), branch `M6-S1-f4` at `870c9e8fd`.
The session `7dc68f1e6` had stopped before this merge because `git merge-tree --write-tree --name-only HEAD main` exits 1 on two
files, both the builder's. The person's standing instruction (to the operator, 2026-10-21, "Go to bed keep it going") routes a
merge whose conflicts are all in the builder's own files to the builder, as for M6-T2g.

## 1. What conflicted

`git merge-tree` named `mutation/GateListing.java` and `scripts/gate.sh` and nothing else. `STATUS.md`, `docs/runs/M6.md` and
`docs/testing.md` changed on both sides and merged by text. Every other file is as git merged it, but one: see section 3.

## 2. The resolution, by the two texts

- **`gradle_and_cli`:** this branch's text (`... && rm -f frontend/cli/build/install/achates/.built && touch
  frontend/cli/build/install/.built`, the marker outside Sync). Main did not change that line since the merge base `84b6139d4`.
- **`gradle_only`:** gone, as on this branch. Main kept the base's definition; nothing uses it (the two self-test checks that did
  moved to `scripts/gate-install-test.sh` on this branch).
- **`gradle_build`:** main's bounded lock as main has it (`bash -c '. scripts/gradle-env.sh && achates_gradle_locked_run "$PWD"
  bash -c "$0"'` with the command string as `$0`), around this branch's command string, `./gradlew -q --no-configuration-cache
  build -x :frontend:cli:installDist && bash scripts/gate.sh --check-gradle-reads`. Main's comment on the lock (the second build of
  a checkout waits at most 120 s, a bare `flock` would wait to the wall-clock limit) replaces this branch's "same Gradle lock" line;
  the R1 comment above it stays. The bare `flock -o . env ACHATES_GRADLE_LOCKED=1` is gone.
- **`GateListing.family`:** the two `"G"` lines name exactly those two word lists (the first is this branch's `gradle_and_cli` as
  it was, the second the merged `gradle_build`).

## 3. A consequence in a file git merged cleanly

`scripts/gate-install-test.sh`'s first check runs `"${gradle_build[@]}"` in a stand-in checkout `$gd`. The merged words source
`scripts/gradle-env.sh` from the working directory, and `$gd/scripts` held only a stub `gate.sh`: the check failed with
`scripts/gradle-env.sh: No such file or directory` (20 of 21 ok before the line below). One line copies
`scripts/gradle-env.sh` into `$gd/scripts`, as main's own lock self-test does for its stand-in (`cp scripts/gradle-env.sh
scripts/deep-verdict.sh "$gb/scripts/"`). The expected log is unchanged (`-q --no-configuration-cache build -x
:frontend:cli:installDist` then `model --check-gradle-reads`). 21 of 21 ok after it (`bash scripts/gate-install-test.sh`).

## 4. The round-4 `gradlew` against main's `scripts/gradle-env.sh`

By reading, in the order the wrapper runs:

1. `gradlew` computes `APP_HOME` with `cd -P` and sources `$APP_HOME/scripts/gradle-env.sh`, then calls
   `achates_gradle_serialize "$APP_HOME" "$APP_HOME/gradlew" "$@"` **before** it adds its own options. From the gate's step the
   lock is held already (`achates_gradle_locked_run` took it by the bounded acquisition and `_achates_gradle_run_held` exported
   `ACHATES_GRADLE_LOCKED=1`), so `serialize` returns at once. Called bare, `serialize` takes the lock, re-executes the wrapper with
   the caller's words (not the wrapper's options) and exits with its status; the inner run sees the variable and goes on.
   Either way the options are added once, in the run that reaches them.
2. `achates_gradle_env` sets the private Gradle home. `install_step` exports `ACHATES_INSTALL_READY_ROOT="$(pwd -P)"`, which is
   `APP_HOME` for a checkout run from its root, so the test `[ "${ACHATES_INSTALL_READY_ROOT:-}" = "$APP_HOME" ]` holds and
   `set -- --no-configuration-cache -I "$APP_HOME/scripts/gradle-install-ready.init.gradle" "$@"` puts the options first.
3. `serialize`'s scan for `--stop --status --version -v --help -h` sees the caller's words only.
4. Inside the locked step, `bash scripts/gate.sh --check-gradle-reads` runs `env -u ACHATES_INSTALL_READY_ROOT ./gradlew -q
   --dry-run ... build :frontend:cli:installDist` (gate.sh, `check_gradle_reads`), so the wrapper adds nothing there and the model still
   sees `installDist` planned. It inherits `ACHATES_GRADLE_LOCKED=1`, as it did under the old `env`.

By running, after the merge, in this checkout with `--dry-run :frontend:cli:installDist` added and the count of task lines that
name `installDist` (the dry run listed 335 lines each time but D, which listed one more):

| probe | words | exit | `installDist` lines |
|---|---|---|---|
| A | the gate's way: `achates_gradle_locked_run`, `./gradlew -q --no-configuration-cache build -x :frontend:cli:installDist`, variable set | 0 | 0 |
| B | the same without `--no-configuration-cache` and `-x` (the wrapper alone) | 0 | 0 |
| C | bare `./gradlew`, lock variable unset (serialize's re-execution), variable set | 0 | 0 |
| D | control: `ACHATES_INSTALL_READY_ROOT` unset | 0 | 1 |

The text settles it; nothing stays for the reviewer except that round 4 reads the merged `gradle_build` with main's lock as a
moved part (the reviewer's own words in STATUS).

## 5. Rule 5 and the root Gradle command

`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once in the foreground on the merged tree before the first
commit: exit 0, quiet, no `MutationNativeTraceTest` stop.

## 6. Alone, on the merged tree (`2b9571555`), foreground, one after the other

Lane T, nothing timed beside them; the host's 1-minute load read 4.5 before the first and 17 to 21 before the later ones (other
lanes' work, not these). The outputs are `docs/notes/m6-s1-f4/r4merge-*.out`.

| run | result | wall |
|---|---|---:|
| `bash scripts/gate-install-test.sh` | 21 of 21 ok, exit 0 | 1 s |
| `bash tests/fixtures/review/M6-S1-f4/run.sh` | all 16 checks ok, exit 0 | 10 s |
| `bash tests/fixtures/review/M6-S1-f4/run.sh --deep` | all ok (check 1 with the whole prover, control 7 of 7, the planted repair 13 of 13), exit 0 | 39 s |
| `bash scripts/gate.sh --self-test` | 389 ok, 0 FAIL, exit 0 (this lane runs the `taskset -c 0` checks the S2 lane could not) | 103 s |

(The set's first try was started from inside its own directory, with `.` as the root: it failed at `scripts/gate.sh: No such file
or directory`, which is the call and not the set. Its usage is `run.sh [--deep] [<repo root>]` from the root. The outputs here
are the calls from the root.)
