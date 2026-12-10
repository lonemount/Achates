# Review set M6-flake6

The reviewer's checks for M6-flake6 (`docs/reviews/M6-flake6.md`, round 1 on `812b08c44`, round 2 on `5783f689e`, round 3 on
`b8ff45ecb`): the bounded
Gradle lock of the checkout (`scripts/gradle-env.sh`: `achates_gradle_serialize`, `achates_gradle_locked_run`) and the gate's
stall dumps (`scripts/GateSupervisor.java`, `scripts/gate.sh`).

**The property** (`docs/testing.md`, section 7, "Gradle and the build cache" and "Gate stall diagnostics";
`docs/runs/m6-flake6.md`, "Hand-off to the builder", items 1 and 2):
- A second Gradle build of a checkout whose lock another process holds waits at most 120 seconds, then fails without a retry and
  names the holder's pid and command. So a stuck holder shows as a failure with a name in seconds, not at the gate's limit.
  Every taker of the lock (`./gradlew`, the gate's `gradle build` step, `make deep`'s verdict step) goes through that one
  acquisition, and runs its command once, whether or not it takes the lock.
- A step's stall dump reaches the run's log before the step is ended, whatever ends it ("Every saved dump reaches the run's log,
  whatever ends its step").

`run.sh [--fixed] [<repo root>]` runs ten checks (check 8 has two runs, 8a and 8b) and exits 0 only when all pass. Its header
gives each check's shape. Checks 1 to 7 are round 1's: on `812b08c44` checks 1, 2, 4, 6 and 7 fail; on `5783f689e` (F1 to F3
repaired in `71cf3cc03`) all seven pass. Checks 8 and 9 are round 2's: on `5783f689e` both fail; on `b8ff45ecb` (F4 and F5
repaired in `8b1f57cfe`) both pass. Check 10, and the count in checks 5 to 7, 9 and 10, are round 3's: guards that pass on
`b8ff45ecb`. On `5783f689e`'s files check 10 fails like check 9. A mutant of `b8ff45ecb` whose `bg_print_output` prints the saved
dump even when the log holds it fails check 5 by the count (two whole copies).

| Check | Finding | What fails |
|---|---|---|
| 1 | F1 (a) | The gate's own `gradle build` step (`gradle_build` in `scripts/gate.sh`) is `flock -o . env ACHATES_GRADLE_LOCKED=1 ...`. Its wait has no bound, and `ACHATES_GRADLE_LOCKED` makes `./gradlew` skip the wrapper's bounded wait. Against a planted holder it is still waiting at 150 s and names nobody. |
| 2 | F1 (b) | `scripts/deep-verdict.sh` takes the same lock the same way: the same failure. |
| 3 | guard | The checkout's `./gradlew` against a live holder: exit 75 in about a second, holder named. This is the request's own first attack, and it passes. |
| 4 | F3 | The holder inherited the lock: the process that took it forked a child that keeps the descriptor, then exited. The kernel leaves such a lock out of `/proc/locks`, because the locker's pid is no longer in the namespace. The holder's `/proc/<pid>/fdinfo/<fd>` still shows the `lock:` line. The wrapper prints `holder pid unavailable command unavailable` for a live holder. |
| 5 | guard | A pool step that waits without CPU gets its low-CPU dump, ends, and is collected. The dump is in the run's output. |
| 6 | F2 (a) | The same step is cancelled by `bg_end` because another set failed. The dump was written to the step's log, but the cancel path prints no log. The tier ends with a verdict, so the renderer copies no diagnostic, and the supervisor deletes the control directory. The dump never reaches the run's log. |
| 7 | F2 (b) | A foreground step fails and `run_tier`'s `bg_cleanup` ends the waiting step: the same loss. |
| 8 | F4 | `scripts/deep-verdict.sh` runs itself again through `achates_gradle_locked_run` unless `ACHATES_GRADLE_LOCKED` is exactly `1`. When that function takes no lock, it runs the command as it is and leaves the variable unchanged. Two such cases are run: (a) `ACHATES_GRADLE_LOCKED=0` (`gradle-env.sh` reads any non-empty value as held); (b) no `flock` on `PATH`. In both, `deep-verdict.sh` execs `sh -c` again, and the same pid execs for ever, at about one CPU second a second, with no output. On `5783f689e` both runs are still going at 5 s. Main's script runs the verdict in (a) and exits 127 at once in (b). |
| 9 | F5 | The dump is in the step's log as well as in its `.diagnostic`. The step then writes one line with `> /dev/stderr`. That idiom opens the log again by its path, with `O_TRUNC`, so the dump the supervisor appended is gone. The step then ends by itself. `bg_end` prints the log and marks the dump printed because a `.diagnostic` exists, so `bg_cleanup` and the renderer skip it. The dump never reaches the run's output. |
| 10 | guard (round 3) | The step opened its log again by path before the dump (`exec 3> /dev/stderr`: its own description, at offset 0, without `O_APPEND`, while the log was empty). After the dump is in the log, it writes one line on descriptor 3. The line lands over the dump's first bytes, its begin marker, and the log keeps the rest of the dump, but not line for line. The whole dump must be in the run's output. A repair that judged the log by a part of the dump (its end marker, its step line) would mark it printed; the branch's line-for-line match prints the saved copy. |

Since round 3, checks 5 to 7, 9 and 10 also count the whole copies of the dump in the run's output (begin marker, the step's line,
..., end marker): exactly one, as `docs/testing.md` says ("a saved dump is printed once").

## How the checks run

**Checks 1 to 4** run under `env -i` in scratch checkouts. Each checkout holds copies of the root's `gradlew` and
`scripts/gradle-env.sh`, a stand-in `scripts/gate.sh`, and a stand-in `java` named by `JAVA_HOME`.
- The planted holder (`m6flake6-holder` in its command line) takes `flock LOCK_EX` on the checkout's directory, as the wrapper
  does.
- `tools/flock-shim.sh` is `flock` on `PATH`. It shortens any wait bound to 1 second, as the branch's self-test shortens its own
  call. So a bounded wait ends in about a second, and an unbounded one still waits.
- Each run is ended at 150 s. That leaves room for a repair whose bound does not go through `flock -w`.

**Check 8** copies the root's `scripts/deep-verdict.sh` and `scripts/gradle-env.sh` into two scratch checkouts. Each has a
stand-in `gradlew`, one module `m8`, and a stand-in `java` first on `PATH` for the verdict's judge. Run (b) has a `PATH` of links
to the image's tools without `flock`. Both runs go side by side under `env -i` and are ended at 5 s. A run that ends by itself
takes about 10 ms. A run passes when it ends by itself and prints something.

**Checks 5 to 7** run `tools/cancel-tier.sh`, a tier's bash on the branch's own `gate.sh` code (`span_start` as the gate,
`bg_begin`, `bg_end`, `step`, `run_tier`) with stand-in commands.
- It runs under a copy of the root's `scripts/GateSupervisor.java` whose self-test tier's limit reads 60 s instead of 2 s. The
  copy differs in that one literal, or the checks fail.
- The self-test tier's one-second stall window is the branch's own.
- Checks 9 (`reopened`) and 10 (`overwritten`) release the waiting step only once the step's log holds the whole dump (its `END`
  line). Before that, the supervisor has written the `.diagnostic` but not yet appended to the log.

**`--fixed`** runs the same checks on a copy of the files they read, with `tools/plant.py`'s sketch repairs applied. `plant.py`
tells the copy's round by whether `scripts/gradle-env.sh` defines `achates_gradle_locked_run`, and applies only that round's
sketches:
- Round 3 (`b8ff45ecb`, where `scripts/gate.sh` defines `bg_print_output`): round 3 found nothing, so nothing is replaced;
  `plant.py` only asks that the texts of `8b1f57cfe`'s two repairs are in the copy, once each.
- Round 1 (`812b08c44`):
  - F1: `gradle_build` and `deep-verdict.sh` lock through `achates_gradle_serialize`.
  - F2: the cancel path and `bg_cleanup` print the slot's `.diagnostic`.
  - F3: the holder is found from `fdinfo`.
- Round 2 (`5783f689e`):
  - F4: `deep-verdict.sh` runs itself again as `achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash ...`.
  - F5: `bg_end`'s ordinary route marks the dump printed only when the log it printed holds as many dumps as the `.diagnostic`.
    Otherwise it prints the `.diagnostic`.

On `5783f689e`, all ten pass with the round-2 sketches, so the checks ask for nothing the harness cannot do. On `812b08c44`'s
files, the round-1 sketches pass checks 1 to 8; check 9 fails there too, since round 1 had the same gap. These sketches are not
the repair the builder must write.

## Cost

When the checks pass: about 13 s of wall and 5.5 CPU s (one `javac` and five supervised stand-in tiers). On `812b08c44`, checks 1
and 2 run side by side to their 150-second end. On `5783f689e`, check 8's two runs loop side by side to their 5-second end: 17 s
of wall and about 16 CPU s, on lane S2 alone. Every run ends at a fixed bound far beyond its expected wall, so the set does not
need `TIMED_REVIEW_SETS`. Its `run.sh` names `gradlew`, so the gate queues it after `gradle build` (`review_kind` `gradle`).

## Files

| File | What it is |
|---|---|
| `run.sh` | The checks. |
| `reads` | What the set reads (`scripts/review-reads.sh`). |
| `tools/flock-shim.sh` | `flock` on the checks' `PATH`; wait bounds shortened to 1 s. |
| `tools/cancel-tier.sh` | The stand-in tier of checks 5 to 7, 9 and 10. |
| `tools/plant.py` | The sketch repairs for `--fixed`, by round. |

None of these is a judged fixture, so no file carries the `// achates-fixture` marker.
