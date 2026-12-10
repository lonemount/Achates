# Keeping a cold `make t0` under 60 s (M1-budget)

Five tasks (M0-T9, M1-T5a, M1-T10b, M1-F5, M1-F2) ended a `make t0` at 60.3 s, and M1-T1a and M1-T1b hit Gradle lock timeouts. Budgets are unchanged (t0 60 s, gate 600 s, second gate run 30 s) and no check was dropped. What changed is where the time goes. Measured 2026-09-30 in the agent image on a host of 4 cores that other containers were using (load average 3 to 14, noted with each number).

## Causes

1. **A shared writable Gradle home across containers.** Every container mounts the `achates-cache` volume (`/cache`), so all of them used `GRADLE_USER_HOME=/cache/gradle`. Gradle releases its cache locks on request over a local socket, and each container has its own network namespace (`172.17.0.x`), so a request never reaches the owner. A daemon of another container (idle for up to 3 h) that holds `fileHashes` or `modules-2` makes a build wait until the lock times out. Seen here: `bin/achates fixtures lint` failed with `BUILD FAILED in 1m 9s` and the next call took 49 s with 2 s of CPU. It cannot be reproduced in one container; what can be checked is that the new flow never writes `/cache/gradle` (below).
2. **A second Gradle run inside t0.** The step `install the achates command` ran `./gradlew installDist`, which does not write the stamp that `bin/achates` checks, so the first `bin/achates` call found the install stale and ran Gradle again (the step `achates fixtures lint` was the one over budget: 31 s).
3. **The cold start of Gradle itself.** With everything else cached, `./gradlew help` in a fresh checkout took 19 s: daemon start, the Kotlin DSL convention plugin in `build-logic` (configuring it 3 s, its first application 4 s), compile of the build scripts.
4. **Nothing was remembered between runs.** Gradle tests, Lake and the CLI were redone at every t0 (the review fixtures already were memoized).

## What was done

| Change | Where | Effect |
|---|---|---|
| **A private Gradle home per checkout** (`<checkout>/.gradle-user`, ignored by git) used by every `./gradlew` (the wrapper sources it) and by `scripts/gate.sh`; reads dependencies from the shared home through `GRADLE_RO_DEP_CACHE` (works offline: checked with `--offline`), links `wrapper/dists` to the shared distribution. Opt out with `ACHATES_GRADLE_SHARED=1`; outside the container nothing changes. | `scripts/gradle-env.sh`, `gradlew`, `.gitignore` | no lock is shared between containers |
| **A seed** under `$ACHATES_CACHE/gradle-seed/<gradle version>/`: the generated Gradle API jars, the compiled build scripts, the transforms (what makes a first build in a fresh home take over a minute) and the local build cache entries (a fresh checkout's first build and test run is a cache hit for every module whose inputs somebody has built). Copied, never shared; `scripts/gate.sh` adds to it after a *passing* tier, every write through a temporary name and a rename. Before any seed exists, the shared home's own caches are the source. | `scripts/gradle-env.sh`, `scripts/gate.sh` | a fresh home starts warm |
| **One Gradle run for the tests and the CLI**, and the stamp written by the gate, so `bin/achates` does not build again. | `scripts/gate.sh` | one daemon start less |
| **Memo steps** for `gradle test`, `gradle build` and `lake build` (same key as the review fixtures: content of the checkout, tool versions, name, command). Not the fixture steps: they write `build/fixtures`. | `scripts/gate.sh` | second t0 on a tree: 2 s |
| **The Lake build runs beside Gradle** (`bg_begin`/`bg_end`; its row keeps its own seconds and the budget that was left when it started). | `scripts/gate.sh` | Lake's 2 to 5 s are off the critical path |
| **The convention plugin `achates.java-module` in Java** (`build-logic/src/main/java/achates/convention/JavaModulePlugin.java`, a Groovy `build.gradle`) instead of a Kotlin DSL precompiled script. Same behaviour: `java-library`, `--release 21`, `-Xlint:all -Werror`, JUnit from the catalog, `test` without `deep`, `deepTest`. Checked: `test --rerun-tasks` passes, a raw type in `frontend/ir` fails the compile. | `build-logic/` | `help` from 12 s to 7 s |
| **Daemon JVM flags** `-XX:+UseSerialGC -XX:TieredStopAtLevel=1 -XX:-UsePerfData` and `org.gradle.vfs.watch=false` (build is start-up work; test workers are other JVMs). | `gradle.properties` | `help` from 19 s to 12 s, before the plugin change |

`scripts/gate.sh --self-test` covers the new parts (12 new checks: background steps overlap, record a pass, never record a failure, are killed at the budget; the private home, the seed pull and publish, the opt-out, the nested call). The budgets are still constants that the environment cannot change.

## Numbers

`scripts/measure-t0.sh [--no-seed] [--second]` makes the state of a fresh worktree in a fresh container (stops the daemon, deletes every ignored build output and the private home, empty memo cache, a scratch file so that the tree is new) and runs `scripts/gate.sh t0`. "Contended" means two other checkouts ran the same cold t0 in a loop at the same time, each with its own home (the closest one container allows to "two other containers running Gradle"), on top of whatever the host's other containers were doing.

Before (HEAD `dd452fc`, shared home, warm daemons; project directories cold):

| Run | gradle test | install | fixtures lint | total | Note |
|---|---|---|---|---|---|
| first, load 3 to 4 | 26.3 | 2.5 | 31.1 (killed: over budget) | 60.0 | `bin/achates` ran Gradle again; waiting on the shared home |
| two loops of `test --rerun-tasks` running, cold | 32.0 | 4.0 | 2.3 | 43.2 | daemons of the loops already warm |
| same, second run (build cache warm) | 4.6 | 3.0 | 1.9 | 15.2 | |

After (seed present, everything cold):

| Situation | gradle test | lake | total |
|---|---|---|---|
| host load 3 to 6, alone | 15.1, 13.7, 12.5 | 1.7 | 17.5, 18.7, 19.0 (and 17.2) |
| contended, run 1 to 4 (load 4 to 14) | 24.5, 24.7, 30.3, 25.1 | 2.6, 2.6, 5.1, 5.0 | 28.2, 31.8, 47.2, 31.2 |
| second t0 on the same tree | 0 (memo) | 0 (memo) | 2.0 to 2.3 |
| no seed anywhere and no shared home cache (the very first run on a new volume) | over 60 (killed) | | fails once; with the shared home as the source of the first seed: 25.3 |

`make gate`: 100.8 s uncached (review fixtures 96 s of it), 2.5 s the second time (limit 30 s).

Intermediate steps, contended, to show what each bought (load differed from run to run, so read them as orders of magnitude): private home with seed 40, 46, 49 s; plus JVM flags and the Java convention plugin 29 to 46 s (an unseeded run of the new plugin: 54 s and over, because the seed had no entry for it yet); plus one Gradle run and the parallel Lake 28 to 47 s.

## What is shared and how

During a cold run, the only file written under `/cache/gradle` was the log of another container's daemon (`find /cache/gradle -newer <marker>`). The volume is still used for: the read-only dependency cache and the distribution (read), `/cache/achates` (memo entries and the seed, written with rename or hard link, no locks) and `/cache/elan`.

- A dependency that is not yet in the shared cache is downloaded into the private home, and not shared. If that becomes slow, publish `modules-2` into the seed the same way.
- The seed's big directories are taken once from the first passing run. If the Gradle version or the build-logic layout changes in a way that makes them useless, delete `$ACHATES_CACHE/gradle-seed` and the next passing tier rebuilds it. Its build cache entries older than 30 days are deleted at publish.
- `build-logic` is Groovy and Java now. The root `settings.gradle.kts`, `build.gradle.kts` and every module's `build.gradle.kts` are still Kotlin DSL (module discovery in `settings.gradle.kts` looks for `build.gradle.kts`).
- Not done: a cold run still costs about 7 s of Gradle configuration and a daemon start; the rest is the tests' cache restore. A further cut would be one `make t0` process that keeps the daemon warm across tasks, which a fresh container cannot have.

## Update: a host commit (M2-budget3, 2026-10-02)

The cold numbers above are for a tree whose tests are in the Gradle seed. A commit that touches no Java on the host (a fresh container, no daemon) found its test inputs in no seed whenever it was the merge of two branches, and the Gradle step then took 39 s and more at a loaded host. t0's Gradle step is now memoized under a key of what a test reads (not the whole checkout), and the CLI install is copied from the memo store when a checkout has none: such a commit's cold t0 is 6.5 s (45 s before). The container's quota is two cores, which every wall number here depends on. Details, proofs and numbers: `docs/notes/budget3.md`.
