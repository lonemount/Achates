# The incomplete compile output in the shared Gradle build cache (M3-T13d, 2026-10-03)

Builder, M3-T13d, first priority of the task. Everything below was measured in this container.

## What happened

A fresh worktree (`wt/M3-replan2`) restored an incomplete compile output from the shared build cache (`$ACHATES_CACHE/gradle-build-cache`, `ACHATES_GRADLE_BUILD_CACHE`, `scripts/gradle-env.sh`, `settings.gradle.kts`): its `frontend/lift` jar was 11 KB against 87 KB and held only the inner classes of `BlockForm`. Review sets compiled against it and failed with "package BlockForm does not exist"; others failed with "Could not find or load main class achates.cli.Main". The operator purged the cache directory (with the person's OK). The entry that was stored is gone, so the original sequence cannot be read back; what follows is the mechanism, reproduced, and the fix.

## Three suspects, and what decides each

1. **Containers without shared locks (a half-written entry).** No. `DirectoryBuildCacheService` of Gradle 8.10 (`javap -c` on `gradle-build-cache-local-8.10.jar`) writes an entry to a temporary file in the cache directory and then `Files.move`s it to its name (`storeInsideLock`); a reader opens the final name. An entry is whole as a file. A corrupt archive is renamed away on load. What can be wrong with an entry is what was packed into it. (The locks that containers cannot signal give a wait and a timeout, not a short file; the reason for the private homes stands.)
2. **A key that misses an input.** No evidence. A key that misses an input restores the *other* input's complete output; here the output had too few classes for any source state of `lift`. Measured below: the same inputs, with one build alone, always give a complete entry.
3. **A task whose outputs are not declared whole.** No: `compileJava` declares its destination directory and its previous-compilation data, and a build alone stores all 43 classes of `lift` every time.

## The cause: two Gradle builds at once in one checkout

Nothing in Gradle makes the builds of one project directory take turns (Gradle's own caches are locked, the build output is not). A compile cleans and rewrites `build/classes`; the other build's snapshot of that directory, taken right after its own compile and packed into the build cache under *its* key, then holds whatever the first has written by then. Gradle also records that snapshot as the task's output, so the next build finds the task up to date, and the jar task packs the same short directory. Reproduction (`/tmp/race.sh`, kept in the proof below): two `./gradlew :frontend:lift:compileJava --rerun-tasks` started 0 to 0.9 s apart, into a directory build cache of their own:

| | rounds | rounds with a failed build (`cannot find symbol` in the other's output) | cache entries of `lift` with fewer than its 43 classes |
|---|---|---|---|
| no lock | 30 | 7 | **5** (28, 32, 36, 37 and 41 classes), stored by builds that reported success |
| one build at a time | 12 | 0 | 0 |
| the proof (`gate.sh --prove-gradle-lock`), no lock | 8 | 3 | 1 |
| the proof, with the lock | 8 | 0 | 0 |

One round ended with 2 classes in `build/classes` after both builds had finished.

Where the gate and the sessions do this:
- in a fresh worktree whose `gradle build` step is skipped by its memo (a commit that changes only notes or the plan, as M3-replan2's did), the review sets that run `./gradlew :frontend:lift:jar` (`kind gradle`: eleven of them) start together on empty `build/` directories, and every one compiles `ir` and `lift` at once;
- `bin/achates` runs `./gradlew installDist` when the install is stale (it takes its own launcher lock, which the gate's Gradle step does not know);
- a commit hook (`make t0`) and a session's own build run side by side.

## What changed

- **`./gradlew` takes the checkout's lock** (`achates_gradle_serialize` in `scripts/gradle-env.sh`, called from `gradlew`): `flock -o <checkout root>` (the directory itself: a lock file under `build/` was lost when `rm -rf build` removed it, and the next build locked a new one beside the first; review round 1, finding 16) for the whole run. The second build waits and says so. `-o` keeps the lock in the waiting parent, so the Gradle daemon does not inherit it (self-test). A build started by a build that holds the lock (`ACHATES_GRADLE_LOCKED`, set for the children) does not wait for it; `--stop`, `--status`, `--version` and `--help` do not wait.
- **The build checks its output against its sources** (`scripts/jar-complete.sh`; the Gradle tasks `verifyMainClasses`, `verifyTestClasses` and `verifyJar` of `achates.java-module`, class `VerifyClasses`): every Java file that declares a type of its own name must have its class file, and no `Outer$Inner.class` may stand without `Outer.class`. The jar is not made from an incomplete directory, a test does not run on one, and a jar that is short fails the build, with the message "run the task again with --no-build-cache". Checked by hand: the `BlockForm.class` removed from `lift`'s classes (`-x compileJava`) fails with the five inner classes listed.
- **The shared build cache is off** unless `ACHATES_SHARED_BUILD_CACHE=1`; the gate and `make t0` do not set it. It stays off until `gate.sh --prove-gradle-lock` (a step of `make deep`) has passed and the person turns it on.
- **A new generation of the local build cache entries** (`_achates_cache_gen=2` in `scripts/gradle-env.sh`). Nothing says which of the entries already stored (the seed `gradle-seed/<version>/build-cache-1`, the private homes' local caches) were stored by a racing build: a scan of the seed and of the private caches for an inner class without its outer found none, which shows no other shape. The seed's entries are now in `build-cache-g2`, a home of an earlier generation drops its local build cache at its first run and starts again from the seed, and the shared home's `build-cache-1` is no longer read. The old directories are left for the operator to remove (`Needs a human`). The cost is one cold Gradle test run per worktree and an empty seed until a tier passes.
- **The copy of the checkout for the deep proofs** (`scratch_make`) copies the `build/` of a Gradle module instead of hard-linking it: Gradle rewrites its classes and jars in place, and through a hard link the write went into the checkout's own files.

## The second symptom: "Could not find or load main class achates.cli.Main"

Reproduced. In a worktree with no Gradle history, `./gradlew :frontend:cli:installDist` over an installed CLI deletes the install directory and copies it again: polled every 10 ms, the jar was missing for a moment (and `bin/achates` listed), and the `.built` stamp was gone afterwards, which sends every `bin/achates` to Gradle too. The gate's step `gradle build` ran `./gradlew -q build :frontend:cli:installDist` beside the review sets, after `install_step` had installed the CLI, possibly from the memo store (the memo's copy is not what Gradle wrote). With history and the same files `installDist` is `UP-TO-DATE`, so a gate in a worktree that had built the CLI before did not show it. Fix in `scripts/gate.sh`: the gate's Gradle step is `./gradlew -q build` (the install step owns the install; `make t0` still installs in its one Gradle run, where nothing else uses the CLI), the memo restore swaps the directory in by rename, and after `install_step` no step rebuilds the CLI (`ACHATES_NO_REBUILD=1`).

## What is not shown

- That the entry the operator purged was made this way. It was not kept. The mechanism makes an entry of exactly this kind, in a worktree whose first builds all ran at once, and the lock removes the mechanism; if another cause exists it is not found here.
- That the entries in the old seed are wrong. None was found; none can be excluded.

## Round 2 (builder, after the reviewer's round 1)

- The shared build cache has a generation in its name, `$ACHATES_CACHE/gradle-build-cache-g<N>` (N is `_achates_cache_gen` of `scripts/gradle-env.sh`, 2). Worktrees on branches from before this fix write `gradle-build-cache` with no lock; nothing reads that directory now. It stays off unless `ACHATES_SHARED_BUILD_CACHE=1`.
- `scripts/jar-complete.sh` (and any file under `scripts/` a Java source or build file names, `named_scripts` in `scripts/gate.sh`) is in the memo key of the Gradle steps and of the CLI's install: `gradle_left_out` and `install_left_out` list the rest of `scripts/` as before.
- Not done, as the reviewer lists them for turning the cache on: a power check inside `--prove-gradle-lock` (check 9 of the review set does it, `--deep`), one deep tier green with the cache on in a copy, a count of refusals in the gate's table, and the orphan scan's second half. The shared cache stays off until a person takes that decision.
