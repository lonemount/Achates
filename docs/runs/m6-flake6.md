# M6-flake6: review/M3-T12 stops making progress inside lane-T gates

Triage, 2026-10-21, lane S1 (cores 12-15, nproc 4, cgroup 7.5 GB, same shape as lane T). Base `068797b70` (main). No code, set or
fixture changed; all runs below are diagnostics, none is a gate record. Evidence: `docs/runs/m6-flake6/`.

## Result in one paragraph

**Not reproduced in 6 valid gate runs (M3-T12 fresh each time, ok in 54-99 s); the stall is located from the two stalled gates' own Gradle
daemon logs, which survive in their worktrees. The cause is not shown. Best fit: the probe's `./gradlew` client in M3-T12's copy waits before it
connects to the daemon (a wait with no timeout in the harness's Gradle entry, `scripts/gradle-env.sh` `achates_gradle_serialize`, or in the wrapper/client
start), not on another set, not on the gate's own Gradle (idle), not on stdin. Owner of the fix: the harness's builder (the gate / `gradle-env.sh`), first
step a bounded, self-diagnosing wait; the set's reviewer has nothing to fix.** Details and what is proved versus guessed follow.

## What is established (forensics of the two stalled gates)

The Gradle home of a checkout is inside it (`.gradle-user/daemon/8.10/daemon-<pid>.out.log`), so the daemon logs of the lane-T gates are in
`wt/M6-flake5` and `wt/M6-S1-f2` (copies of what matters: `forensics/`).

| | M6-flake5 gate 7485724d (daemon-1188) | M6-S1-f2 gate 09db96f8 (daemon-2675) |
|---|---|---|
| M3-T12 started | about 05:42:06 (gate start 05:36:44 + 322 s, right after `gradle build`) | about 02:35:08 |
| Its Gradle builds in the log | the checkout probe, then **11 builds in `/tmp/tmp.m6PFvO7Xst/copy`** (copy baseline + 10 of the 15 root probes), the last at 05:42:38-39 | the checkout probe, then **1 build in the copy** (the baseline), at 02:35:15 |
| After that | **no further build of M3-T12's copy for 24 min** (next entry in the log 06:07:48, after the gate ended) | none for 21 min (next 02:56:43) |
| The daemon meanwhile | idle, healthy: registry lock lines every 3 min, no error, heap 10%, "Marking the daemon as idle" at 05:43:27; other gate steps' builds in the checkout were served at 05:43:23-27 | likewise (other builds served at 02:35:40-46) |
| Other daemons started | none (no new `daemon-*.out.log` between gate start and end) | none |
| Host while M3-T12 was alone | probe factor 1.00-1.02 from 472 s on: every other step had ended | load 2.63 |

From this:

1. **M3-T12 does not stall inside a Gradle build.** The last build before the stall had finished and been answered ("Finished").
2. **It is not waiting for the daemon.** The daemon was idle and served other clients at the same time; no new daemon was started, which the
   client would do if it found none idle. The next probe never sent a `Build` message.
3. **It is not another set.** In the flake5 gate everything else had ended; M3-T12 sat alone for about 1400 s at 0.0 CPU.
4. **It is not at one fixed place**: after the baseline probe in one gate, after the 10th root probe in the other. So it is a wait in the step from
   "probe n returned" to "probe n+1 reaches the daemon": the shell (`cp -p`, `printf >>`, `python3 tools/keys.py ...`, `find ... | sort | head -1`), the
   `./gradlew` script (`achates_gradle_serialize`: `flock -o "$_lock"` on the copy's directory, no timeout), the wrapper JVM (distribution lock, 120 s timeout
   in the wrapper, so it would end), or the client JVM before the connect.
5. The "Timed out waiting for finished message from client" warnings in the daemon logs are in healthy builds too (12 in flake5's window, mostly
   before the stall); they do not mark the stall.

What is NOT shown: which of those the process waited on. No `ps`, wchan, stack or lock listing exists from either stall: both containers are gone.
The task's watchdog could not capture one because the stall did not occur here.

## The reproduction

Method (all diagnostic): `make gate` of this branch in the foreground of a background driver (`build/repro.sh`, not committed), the gate memo store
`ACHATES_CACHE/gate` replaced by an overlay of the shared one without the entries of M3-T12 (and of `gradle build`, `gradle test`, and, from run 7,
every review set, the determinism, conformance and near-miss steps), so that M3-T12 ran fresh in the gate's pool as in the failed gates; every other
cache (`compile`, `extract`, Gradle build cache, seed) the shared one. `docs/runs/m6-flake6/watchdog.sh` ran beside it: every 10 s the CPU
(utime+stime+children) of the tree of `tests/fixtures/review/M3-T12/run.sh`; when the tree is at least 120 s old and used under 1 CPU s in
120 s, it snapshots (once per 300 s, at most 3): `ps` of the container, `/proc/<pid>/{status,wchan,stack,syscall,stat,cwd}` and thread wchans of the tree,
every open fd of every process with its inode, `/proc/locks`, jstack and status of every Gradle process, the Gradle home's lock/registry files and the
daemon logs' tails, the temp dirs and logs of the run, cgroup cpu/memory/io pressure and events. The watchdog was tested on a stand-in tree (it
fires at 120 s and writes the above).

| run | what | M3-T12 | gate | host load before |
|---|---|---|---|---|
| 1 | shared memo | memoized (no run) | ok, 6m33 | 2.4 |
| 2, 3 | fresh `ACHATES_CACHE` (wrong overlay; a torn jar install in 2; 3 stopped in `build of generated code` OVER LIMIT) | not started | failed | 12 |
| 4 | overlay mistake (an empty memo store: every step fresh) | not started (gate at its limit in `build of generated code`) | failed | 16 |
| **5** | M3-T12 fresh | **ok 99.0 s**, CPU 24.6 | ok | 16.0 |
| **6** | + `gradle build`, `gradle test` fresh (8 s: build cache) | **ok 54.3 s** | ok | |
| **7** | + all review sets fresh | **ok 75.3 s** | ok, over budget by wall only | 11.5 |
| **8** | same | **ok 64.3 s** | failed over budget only | |
| **9** | same | **ok 90.6 s** | ok | |
| **10** | same | **ok 79.9 s** | ok | |
| 11 | + test results removed, `GRADLE_OPTS=-Dorg.gradle.caching=false` to make `gradle build` really run | not started (a `conformance` test failed: see below) | failed | 13.6 |
| 12 | same | FAILED in 106 s (33 FAILs: "no build cache key in the log", my `GRADLE_OPTS` turned the cache off for the probes too: an artefact, not the stall); `gradle build` ran 1012 s | failed | 13.6 |

Runs 5-10 are the valid ones: six of six M3-T12 passes, none came near an idle period; the watchdog never fired (`docs/runs/m6-flake6/run*/watch/`).
Host load from other lanes was 11-18 during these runs; the container's `memory.max` was reached constantly (`memory.events max` 61447, page cache,
`memory.pressure` full total 67 s since container start) without any stall of M3-T12. Run 11's failing test is
`BatchProcessTest.aProcessThatNeverStartsAnswersNothingAndEveryRowIsACrash` (`expected: true but was: false`), one more occurrence of a conformance
test flake outside this task; not classified here. Runs 2-4 and 11-12 are kept in the directory with a `summary.txt` and the final table only.

So the stall is rare (2 of the lane-T gates that ran M3-T12 fresh in the last two days) and does not come from load, from the memo shape, from a
fresh versus warm Gradle build step, or from the memory limit alone.

## Classification (PLAN §9.6 has no row for a harness hang; closest: untrusted tooling, flaky)

- **Process that waits:** M3-T12's own process tree between two probes (shell, `./gradlew` entry, or the Gradle client before its connect). Candidate
  that fits both stalls without a timeout: `exec flock -o "$_lock" "$_gw"` in `achates_gradle_serialize` on the copy directory, if a holder of that lock
  survives the previous probe. A holder would be a process that kept the lock open: `flock -o` closes it for the command, but the Gradle client forks
  helper processes (file-system watcher is off; the `Finished` handshake time-outs above show the client lingering after the daemon let go).
  **This is a guess; the watchdog's `fds-all.txt` and `proc-locks.txt` decide it at the next occurrence.**
- **Held by:** not shown. Not another set, not the daemon, not the gate's Gradle build, not the memo store.
- **Owner of the fix:** the harness's **builder** (untrusted tooling: `scripts/gradle-env.sh`, `scripts/gate.sh`). The set's reviewer has nothing to
  change: the set does what its header says and passes alone and in the gate five times in six hours here. The gate's own limit worked as designed.

## Hand-off to the builder (through STATUS.md)

1. Make the next occurrence self-explaining: when the gate ends a step at its wall limit (or a step has used under 1 CPU s in 120 s), the supervisor
   writes the step's process tree with `/proc/<pid>/{wchan,stack}`, fd targets and `/proc/locks` into the run's log. The watchdog in this
   directory is the working model (read-only, no dependencies); it can be moved into `scripts/` as is.
2. Bound the wait in `achates_gradle_serialize` (e.g. `flock -w <seconds>` then report whose lock it is, from the holder's pid in `/proc/locks`) so a
   stuck holder shows as a failure with a name in seconds, not at the gate's limit.
3. Until then a lane-T gate that ends OVER LIMIT only at `review fixtures: M3-T12` with under 10 CPU s is this stall: record the table and the host's
   load and rerun the set alone (it passes in 25-100 s); do not count it against the branch.

Not done in this session by instruction: no code, set, fixture or gate record changed.
