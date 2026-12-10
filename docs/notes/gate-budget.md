# A cold `make gate` well under 10 minutes (M1-budget2)

The gate went over 600 s on M1-F4's merge (about 355 s on a quiet machine): about 330 s in the ten review-fixture sets, 150 s building the generated packages, plus conformance, determinism and diff, all one after the other. Budgets are unchanged (gate 600 s, second run 30 s) and no check was dropped. The steps now run side by side where they do not touch each other, and the package builds are memoized one by one.

## What changed

| Change | Where | Effect |
|---|---|---|
| **A pool of background steps** (`BG_MAX` at a time, `nproc` up to 4): the review sets, the Gradle build, the generated packages, conformance, determinism and diff. `bg_begin_after <dep>` starts a step when another has passed. | `scripts/gate.sh` | the steps overlap; the table's seconds are each step's own and the total is the wall time |
| **A failure is reported when it happens** (`bg_report_failed`, polled while the foreground waits), and the steps still running are killed (row `cancelled`) | `scripts/gate.sh` | a red gate ends when the first failure is seen, not when its turn in the table comes |
| **Ordering where steps share something**: the Lake build of `lean/` (`AchatesExec`, `AchatesProof`, `conformance`) is finished before anything that builds or runs Lean starts (concurrent *no-op* `lake build`s were tried: six at once, three rounds, all fine, but a real build must not overlap one); the differential run waits for the package build (both write `build/fixtures-lean`); a review set that runs `./gradlew` (found by `grep gradlew run.sh`: M1-T2, M1-T6) waits for the Gradle build (two Gradle builds of one tree work, three at once took 2 to 7 s each, but one is less to go wrong). | `review_begin`, `tier_gate` | |
| **Wall-clock sets run alone, first**: M1-T4b's `Stress.lean` gives each case a budget in milliseconds (1,000,000-digit `int`: 10,030 ms against 10,000 with the gate at load 12, about 5 s alone). `TIMED_REVIEW_SETS` in `scripts/gate.sh` lists such sets; a reviewer who writes one adds its name. | `scripts/gate.sh` | +21 s, serial, on a cold gate |
| **`scripts/build-generated.sh` memoizes each package** under the SHA-256 of its files (but `.lake/`; the lakefile and manifest with the path of `lean/` replaced, so another checkout has the same key), every file of `lean/` (but `.lake/`), the versions of Lake and Lean, and the script itself. The import and forbidden-word greps run for every package every time. A package with a recorded pass is not built again. | `scripts/build-generated.sh`, `scripts/memo.sh` | a gate after a change that leaves `lean/` and the generated text alone builds no package; a change to `lean/` builds all 64 |
| `scripts/memo.sh`: the memo store (`memo_dir`, `memo_key`, `memo_path`, `memo_record`), shared by `gate.sh` and `build-generated.sh`; same layout and keys as before | | |
| `lake build AchatesProof conformance` join `AchatesExec` in one Lake step at the start (the reviewers' sets and the harness ran them anyway) | `lake_all` | |
| `conformance`, `diff` and `determinism` are *not* memoized by the gate: conformance and diff keep their own finer memo (D8), and a determinism check that is skipped for a tree it passed before checks nothing | `bg_begin_always` | second gate run: 13 s |
| `scripts/measure-t0.sh --tier gate [--second]` measures a cold gate the way it measures a cold t0 | | |

Memo keys: a review set, Gradle and Lake steps keep the key they had (the content of every file of the checkout, tool versions, step name and command). Packages are keyed as above. Nothing was loosened.

## Numbers

`scripts/measure-t0.sh --tier gate --second`: every ignored build output, the private Gradle home and the memo cache are removed, the Gradle seed stays. Agent image, 4 cores, 15 GB. Another session was on the machine for part of the runs (`load before` in the log, which also holds the tail of my own previous run, so it is an upper bound); there was no way to hold the other session's load steady.

| Run (2026-10-01) | total | load before | Note |
|---|---|---|---|
| old gate, quiet | 303.5 s | 0.9 | install 17, gradle 59, review sets 134 (sum), packages 53, conformance 22, diff 23 |
| old gate, again | 294.9 s | 11.2 (my previous run's tail) | |
| new gate, first try | 206.5 s, **FAILED** | 0.7 | all four of the pool's heavy steps and the sets at once (load 12.8): M1-T4b's stress case took 10,030 ms against 10,000. Hence `TIMED_REVIEW_SETS`. |
| new gate | 235.5 s | 7.4 | |
| new gate | 232.3 s, second run on the same tree 6.0 s | 7.9 | |
| new gate, with `conformance`/`diff`/`determinism` as always-run steps | 232.1 s, second run 13.1 s | 5.8 | |
| new gate | 237.8 s, second run 13.2 s | 8.4 | |
| planted failure (`exit 1` in M1-T6's `run.sh`, a scratch copy, not committed) | 80.6 s, `FAILED`, three steps `cancelled`, no process left | | |

The new gate's wall time is 232 to 238 s: about 55 s before the pool (install 17, fixture steps 5, Lake 9.5, the timed set 21), then 135 s for the packages with the pool running beside them, then the differential run (46 s under load, 23 s alone) that waits for them. The critical path is the package build and what follows it. The machine is CPU-bound in the pool (load 12 on 4 cores), so more overlap does not help a cold run any more; it needs less CPU.

## What is left

- A cold package costs 3.2 CPU-seconds (1.75 s wall; Lean's elaboration and the C compile of four modules and the link of `main`, with 0.15 s of Lake start-up). 64 of them are 210 CPU-seconds, the biggest cost. Putting all packages in one Lake workspace needs distinct module names per package (every package has `Types`, `Consts`, `Funs`, `Bridge`, `Main`); that is a change to the emitter's output, so not taken here. The memo is what saves it on a gate that does not change `lean/` or the emitter.
- The review sets are keyed by the whole checkout, as before: a change to any file reruns all ten (about 190 CPU-seconds). A narrower key needs each set's reads: a declared list would go stale when a reviewer edits a `run.sh` (they may), and a traced one (reads, absent files, directory listings) is a build system. Not done here; done in M2-T9 (below) with the names that a set's files hold, and the deep tier to prove it.
- The timed set is serial, and it is only as quiet as the machine: another session's load can still fail it, as it could before.
- A step that fails while the foreground is running a *foreground* step (the fixture steps, before the pool) is seen as before, at the end of that step.

---

# M2-T9: the gate at M2's size (2026-10-01, builder)

Decision "M2-plan", item 9: a cold `make gate` on main stays under 450 s and a cold `make t0` under 60 s; the budgets (600 s, 60 s, 30 s for a second gate run) are unchanged and no check was dropped. M2 adds about 300 compiled fixture variants to M1's 68 (`ecj` doubles the Java ones, the Kotlin files arrive) and about ten review sets. This section measures what a package costs, takes two reducers (several fixtures to a Lake package; narrower keys for the review sets, proved in the deep tier), and projects the cold gate at M2's size.

## Measuring: one cold package

A package of one fixture (`spec.Arith`, 4 modules of text and an empty `Types` and `Consts`), cold, in the agent image (host load 10 to 12 on 4 cores, so read the CPU, not the wall):

| Part | CPU | Evidence |
|---|---|---|
| the whole `lake build` | 2.4 s (1.65 user, 0.78 sys); 3.5 s wall | `time lake build` |
| five `lean` runs (`Types`, `Consts`, `Funs`, `Bridge`, `Main`) | about 1.75 s, 0.35 each | `lake env lean <module>` is 0.41 s CPU, of which `lake env` is 0.06; **a `lean` run on an empty file is 0.41 s**: the start and the load of `Init`; `import AchatesExec` adds nothing measurable. `Funs` with three definitions: 0.45 s. |
| C compile of the five modules (`<module>:c.o`) | about 0.5 s | the progress lines of Lake (0.16 to 0.48 s wall each) |
| link of `main` (4.6 MB) | about 0.2 s | 0.43 s wall |
| Lake start-up, a no-op `lake build` | 0.07 s; 0.3 s wall | |

So a package costs a fixed 2.4 s, of which three quarters are five processes that each start a Lean, and almost nothing for what is in the modules. Measured by size (the same fixtures, in a package of 1, 8 and 32 fixtures: 3, 24 and 96 definitions; user + sys):

| Fixtures in the package | 1 | 8 | 32 |
|---|---|---|---|
| CPU | 2.8 s | 4.1 s | 8.6 s |
| per fixture | 2.8 s | 0.51 s | 0.27 s |

That is a fixed 2.4 s and 0.19 s for each fixture. Whole sets: 68 packages of one fixture, `scripts/build-generated.sh`, JOBS=3: 196 CPU s (86 s wall); the same 68 fixtures in 12 packs of at most 8: 61 CPU s (21 s wall), 31 %. At 419 documents (the grown copy below): 30 packs of at most 16, 196 CPU s; 56 packs of at most 8, 275 CPU s; 419 packages of one fixture, about 1,200 CPU s (419 × 2.9 s).

## Several fixtures to a Lake package

`achates fixtures lean` (and so `scripts/build-generated.sh` and the differential run) now builds **packs**: the fixtures of one compiler and one directory of `tests/fixtures`, at most 16 in the order of their paths, emitted as one document (`PackagePlan`, `frontend/cli`). A pack is `build/fixtures-lean/<compiler>/<directory>/_pack-<first fixture>/`; a fixture that is alone in its run keeps `<compiler>/<fixture path>/`. 16 is the point where the fixed cost has gone: 0.34 s a fixture, against 0.27 at 32; a bigger pack rebuilds more when one fixture changes.

- **The golden Lean stays one package for each fixture and compiler** (`tests/fixtures/expected/lean/<compiler>/<fixture path>/`, compared by `achates fixtures golden`). Nothing under `expected/` changed.
- **The memo key of a method's differential result stays its own fixture's Lean.** A `Unit` is still one fixture's (its classes, its methods, the SHA-256 of its own golden modules as `leanHash`); only the build is shared: the units of a pack share one `prepare`, which writes the pack and builds it once, by whichever unit asks first. A change to one fixture changes its pack's text (so the pack is built again, one `lake build`) and the key of that fixture's results only. The results already in the store are still found: the keys did not change.
- **Why the build of a pack checks what the builds of its fixtures checked.** The emitter writes each method on its own (each definition, each `#call` and each registry entry from that method's id and body), so the pack's modules are the members' modules put together. This is checked, not assumed, for each pack: `PackagePlan.sameText` requires every blank-line-separated block of each member's golden module to be in the pack's module word for word, and every registry entry of the member's `Main`. A block of comments only (the list of refused methods in the header of `Funs`) may differ, since it is the document's: its lines must be there. The `lake build` of the pack then builds those very blocks: the output rules of the build (no warning, no `PANIC`, `--list` answers, the import and forbidden-word greps, which run on the pack's modules as before) hold for each of them. What a pack adds is the meeting of names: two members whose functions would meet (one under the other, `p.f` and `p.f.g`, decision M1-T6, 4d) make the emitter refuse the merged document; classes with the same binary name are never in one pack; a pack that the emitter refuses, or that fails the check, is not used and its members are built as the packages of the goldens, one each. That costs time and never changes a model. Unit tests: `PackPlanTest` (the plan, the text of a pack, the refusal, the failed check).
- **A failure names the definition** (Lake prints the file and the line, and the definitions are named for their methods), and the line of `build-generated.sh` names the pack.

## Narrower keys for the review sets

Before, a change to any file reran every set. Now the key of a set is the content of the checkout's files without what no set reads, plus the milestone of `STATUS.md`:

- left out: `docs/runs`, `docs/reviews`, `docs/notes`, `docs/decisions.md`, `plan/`, `PLAN.md`, `RUNBOOK.md`, `agents/`; the whole of `STATUS.md` except its `**Milestone:** M<n>` value (M1-T2 reads it); the directories `tests/fixtures/review/<other set>/` of the sets that this one does not name;
- **a path stays in a key when a file of the set's directory holds its name** (a mention in a comment too: the keys err towards rerunning), and the sets that a set names stay (transitively: M1-S2 names M1-S1, which names M1-T1a). M0-T5 and M0-T6 read `docs/notes` and `docs/decisions.md` (the oracle listings in them), so those two keep both; M1-S1 holds the path `tests/fixtures/review` (its `Goldens.java` judges every fixture of every set) and keeps all the sets' directories. The paths a set holds are found by `grep -F` over its directory, not declared: a reviewer who edits a `run.sh` needs no change here;
- **the deep tier proves the keys** (`review_scratch`, `make deep`): each set runs once in a copy of the checkout from which its left-out paths are removed and `STATUS.md` reduced to its milestone line (the copy holds the files git lists with their times and, by hard link, the build outputs, in a repository of its own). A set that reads a path its key leaves out fails there, loudly. All 13 sets pass (checked 2026-10-01: M0-T3b, M0-T4, M0-T5, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M1-T6, M2-T1c). One thing the copy needed: M0-T4's `check.sh` asks `git rev-parse --show-toplevel`, so the copy is a repository (`git init`, nothing added);
- **`run.sh --deep`**: `make deep` runs, after the proof of the keys, each set whose `run.sh` holds `--deep`, as `bash run.sh --deep` from the root. No set has one yet, so none runs;
- `scripts/gate.sh --self-test` has seven new checks of the keys (what a change to `docs/runs`, `plan/`, `PLAN.md`, the body of `STATUS.md` leaves; a named path stays; a named set stays; all sets for a set that reads the directory; any other file and the milestone change the key).

A cold gate is not shorter for this (the store is empty); a gate after an edit of a note, a review file or the plan, which is most of the commits of a milestone, runs no set. Second run on the same tree, memoized: sets 0 s.

## Projection: the cold gate at M2's size

Scratch copies at milestone M2 under `build/scratch/` (not committed): `git archive` of the revision, `STATUS.md` set to M2, the ECJ goldens written by `achates fixtures golden --update`, `tests/fixtures/review/M2-T1c` removed (it is red at M2: STATUS "Findings"). `scripts/measure-t0.sh` now also prints the CPU seconds of the container's cgroup (`/sys/fs/cgroup/cpu.stat`) for each run; **the host was shared and at load 7 to 33 on 4 cores for every run below, so the wall times are the other tenants' as much as the gate's, and the CPU is the number to read**.

| Copy | Documents; sets | Cold gate | CPU | Second run |
|---|---|---|---|---|
| main as it is (`33bb913`) | 120; 12 | 433.6 s (load 7 to 10) | 1,046 s | 18.1 s, 42 s CPU |
| this branch (packs of 8; keys) | 120; 12 | 428.8 s (load 10 to 24) | 835 s | 34.6 s (load 24), 46 s CPU |
| this branch, grown (below) | 419; 22 | over 600 s: killed at 601.6 s, load 13 to 27 | 1,060 s until the kill | the rest of the gate, 246.8 s, 427 s CPU |
| main as it is, grown | 419; 22 | over 600 s: killed at 601.4 s, `build of generated code` not done at 521 s | 1,281 s until the kill | |

"Grown": 150 programs of `achates gen --seed 7` placed as fixtures of `tests/fixtures/java/spec` for `javac` and `ecj` (300 variants, 419 documents in all), and ten review sets that stand in for M2's (five existing sets, each twice, renamed `M7-T<n>`). The second line of the third row is what the killed run left undone, so the complete cold gate of the grown copy is about 1,060 + 427 − 150 (the three steps that always run) = 1,340 CPU s with packs of 8; with packs of 16, 80 CPU s fewer: **about 1,260 CPU s**. Main as it is would need about 2,300 (the packages alone: 419 × 2.9 s). So at M2's size the reducer takes the cold gate from about 2,300 to about 1,260 CPU s.

Wall time on a quiet machine of 4 cores: at least CPU / 4 = 315 s, and the critical path (install and Lake about 40 s, the timed set 25 s, the packages about 65 s on 3 jobs, then the differential run about 60 s) is about 190 s, so about 315 to 350 s, **below 450 s**. A quiet machine is the unknown: the measured gates at M1 (232 s, `docs/notes/gate-budget.md` above) and here (1,046 CPU s in 434 s wall at load 7 to 10, 835 in 429 at load 10 to 24) show 2.4 to 2.0 cores' worth of the 4. At that rate the grown gate is 1,260 / 2.2 = 570 s. So: **below 450 s when the host gives the gate three or more cores; near the 600 s budget at two**.

**Cold `make t0`.** Not measurable here: every cold t0 of this session (main as it is, this branch, the grown copy) was killed at 60 s in the Gradle test step at load 17 to 33; the uncontended numbers of `docs/notes/t0-budget.md` stand (a cold run alone 17 to 19 s). What this change does to t0: nothing for a clean tree (`achates fixtures build --affected` and `golden --affected` are the fixtures the change affects; the diff step builds the packs that hold them, which is one pack of at most 16 instead of one package); a run of `make t0` on this branch took 31.5 s with the Gradle test step 23 s.

## Acceptance run: this branch at M1's size

`scripts/measure-t0.sh --tier gate --second` in the worktree of M2-T9 (milestone M1: 68 documents, 13 review sets, packs of up to 16), 2026-10-01 at the end of the task, the host at load 5 to 17 on 4 cores:

| Run | Wall | CPU | Notes |
|---|---|---|---|
| cold gate | 397.2 s | 650 s | install 38.4, Gradle build 31.8, review sets 10 to 123 each (they run side by side), build of generated code 71.3 (8 packages; 12 at 8 to a package and 68 before), conformance 80.5, determinism 41.7, differential run 87.5 (waits for the packages) |
| second run, same tree | 26.9 s | 41 s | limit 30 s; the three steps that always run: conformance, determinism, differential run |

`make gate` on the committed tree (the same gate, the host at load 6 to 9): green, 246.2 s; a second run 17.6 s. A third run after a trailing blank line added to `docs/notes/gate-budget.md` (a file no set reads except by name): 49.3 s, with the key of nine of the thirteen sets unchanged (memoized) and M0-T3b, M0-T5, M0-T6 and M1-T3, which hold the path `docs/notes`, run again.

The 232 to 238 s of M1-budget2 is the same gate on a quiet host; this one ran at load 5 to 17. What changed in the gate itself since: the 13th set (M2-T1c) and M2-T4's ECJ wiring (not yet active at M1), and the packs. `scripts/determinism.sh` now runs its four processes at once, since the second run has the cores free (the step took 41.7 s in the cold gate above, under load, and 9 s alone at 14 CPU s).

## What is left (for M2-S2)

- The CPU of a cold gate at 419 documents and 22 sets is about 1,260 s. By step (the grown copy, wall seconds under load as the run printed them; they overlap): review sets about 1,500 in all (M7-T5a and M7-T6b, the copies of M0-T5 and M0-T6, 157 each; M1-T1d 92; M1-T1a 66), the Gradle build 134, the packages 300 (196 CPU), conformance 73, determinism 61. **The review sets are the largest share and a cold gate runs them all**: they are the reviewers' files, so a builder cannot make them cheaper. The next reducer is one of: a cap on the CPU of a set (it fails when over, and the reviewer splits it), the sets that start Lean (`lake env lean` of the spikes of M0) run once for all in a shared process. Packs of 32 would save 0.07 CPU s a fixture, about 30 s at 419 fixtures, and rebuild twice as much when one fixture changes: not worth it.
- The determinism check runs the extraction and the emission twice more, 61 s under load. Limiting it to the fixtures the build changed saves nothing in a cold gate, and a check that is skipped for an input it passed before checks nothing (above, the rule for `conformance` and `diff`); not taken.
- The timed set (M1-T4b) runs alone and first, 25 s of the cold gate, and fails when the host is loaded: more of the loaded machine than of the set.
- `scripts/gate.sh` has no CPU column; `scripts/measure-t0.sh` has the total only. Per-step CPU would need a cgroup per step.

---

# M2-budget3 (2026-10-02)

The container has a quota of two cores (`cpu.max`), so a cold gate's wall time is its CPU seconds (815 to 1,100 at M2's size, 52 % of them in the 17 review sets) divided by the cores the host gives it: 453 s at light load, 552 s at host pressure 70 to 90 %, 650 to 770 s when Gradle also runs the tests. The gate table has a `cpu` column now; test JVMs and the CLI run on C1 and the serial collector in t0 and the gate (CPU -2 % to -6 % cold, the second run 33 s to 17 s); two tests that failed at host load 27 have more room. 450 s at load 8 needs about 675 CPU s or more cores. Measurements, what grows with load, and what is left: `docs/notes/budget3.md`.

---

# M2-T13: each review set under a cap of 60 CPU seconds (2026-10-02, builder)

Decision "M2-S2" item 6: a review set is limited to 60 CPU seconds in the gate (two cores' worth of the 30 s of decision "M2-plan" item 9), and the gate fails a set over it. M2-R1 moved the slower checks of the four sets over it behind `run.sh --deep`; this task is the check.

## Step 1: every set alone, cold

`bash tests/fixtures/review/<set>/run.sh .` from the root, one set after the other, the jars and the Lean build present, no memo. Agent image: 4 cores with a quota of two (`cpu.max 200000 100000`); the host at load 11 to 23 on its 4 cores, so **read the CPU, not the wall**. CPU = user + sys of the processes the set started and waited for (bash `time`, the same count as the gate's `cpu` column: the `times` of the step's subshell). "Daemon" = what the Gradle daemons' processes (`/proc/<pid>/stat`, utime + stime, before and after) spent during the run; it is not in the CPU column (the gate does not count it either: a set that runs `./gradlew` waits for the daemon's work, which the table below shows to be under 2 s). Script: `build/m2t13/measure.sh` (scratch, not committed).

| Set | wall s | CPU s | daemon s | host load |
|---|---|---|---|---|
| M0-T3b | 7.9 | 3.8 | | 13 |
| M0-T4 | 13.7 | 10.4 | | 14 |
| M0-T5 | 27.3 | 23.2 | | 13 |
| M0-T6 | 33.7 | 29.1 | | 13 |
| M1-S1 | 20.1 | 21.5 | | 15 |
| M1-S2 | 13.0 | 13.5 | | 14 |
| M1-T1a | 23.3 | 23.4 | | 13 |
| M1-T1d | 34.8 | 28.7 | 1.6 | 14 |
| M1-T2 | 14.4 | 17.8 | 0.6 | 14 |
| M1-T3 | 11.4 | 12.2 | | 13 |
| M1-T4b (timed) | 28.6 | 27.2 | | 11 |
| M1-T6 | 36.5 | 34.9 | 0.8 | 12 |
| M2-S1 | 16.3 | 24.2 | | 14 |
| M2-T1a | 40.3 | 33.0 | | 15 |
| M2-T1c | 15.5 | 13.1 | 0.1 | 16 |
| M2-T1d | 41.0 | 36.7 | 0.1 | 16 |
| M2-T2a | 42.1 | 22.5 | 0.7 | 19 |
| M2-T3a | 31.0 | 18.0 | | 23 |
| M2-T3b | 55.5 | 48.4 | 0.6 | 22 |

Sum 442 CPU s in 19 sets (698 before M2-R1, `docs/reviews/M2-R1-report.md`). Every set is under 60; the largest is M2-T3b, 48.4, with 11.6 s of margin. These agree with R1's measurements of the sets M2-R1 did not change (to within 1 to 2 s) and of those it changed (M2-T1a 33.0 against 34.3, M2-T1d 36.7 against 41.5, M2-T2a 22.5 against 25.9, M2-T3b 48.4 against 52.3).

**Is 60 CPU seconds what a set of 30 s uses?** Two things in the table bear on the architect's question. The sets whose wall is about 30 s alone on this host (M0-T6 33.7, M1-T4b 28.6, M1-T6 36.5) use 27 to 35 CPU s, about one core, since their work is sequential; a set that keeps both cores of the quota busy for 30 s would use 60. So the cap is what two busy cores give in 30 s and a set that takes 30 s at one core is at half of it. The cap is not met by any set today, so this task did not stop for the architect.

**The CPU grows with the host's load**, about 30 % (M2-R1: M2-T3b 50 CPU s at load 9, 62 at load 21 for two runs of one form; here 48.4 at load 22): the work is the same, and more of it is spent in the kernel and in waiting for caches and in the spin of the JIT's compiler threads. In the gate the sets run four at a time on two cores beside the host, so a set's `cpu` column has the gate's load in it. A cap checked against that column fails a set for the machine, not only for the set. M2-T3b has the least margin (48 of 60 at load 22), then M2-T1d (37) and M1-T6 (35); a gate that fails on `OVER CAP` with a set measured under 55 alone says that, and the reviewer cuts that set's gate part (R1 names three cuts for M2-T3b: the fuel-mode plant 2.5 s, the Gen programs 3 s, the fixpoint check 1.5 s). The cap was not set from this observation: the architect sets it (task text).

## Step 2: the cap

`scripts/gate.sh`: `REVIEW_CPU_CAP_MS=60000`, passed by `review_begin` to every `review fixtures: <set>` step (the timed set too) as `BG_CPU_CAP_MS`. In `bg_end`, a step that passed with its `cpu` over its cap prints `OVER CAP: <step> used <n> CPU seconds ...`, adds the row `OVER CAP` (the CPU in its column), fails the tier and is **not** memoized (a memoized set is never measured again: its row says `ok (memoized)`). `run.sh --deep` runs through `review_deep` as plain steps, with no cap. `bash scripts/gate.sh --self-test`: a step over its cap fails and shows its CPU; the same step is not memoized; one under it passes; every review set gets the cap. `docs/testing.md` §7 says it in the row of `make gate`.

## Step 3: the projection at M2's size, redone

A cold `scripts/measure-t0.sh --tier gate` of this branch (main with the cap), 2026-10-02, with the host at load 33 and CPU pressure 96 %: **FAILED, over budget at 605 s**; the Gradle build alone took 427 s (it needs 60 to 130 s on a free host) and four steps that waited for it never ran, so the table is not a measurement of the gate (rows of the sets that ran: M1-T4b 25.9 CPU, M0-T3b 3.9, M0-T4 10.1, M0-T5 23.6, M0-T6 30.9, M1-S1 22.7, M1-S2 16.1, M1-T1a 24.4, M1-T1d 23.3, M1-T3 14.5, M2-S1 24.5, M2-T1c 13.1, M2-T3a 18.5; no set `OVER CAP`). What it does give: **866 CPU s for the container** (daemons included) over 605 s, which is 1.4 cores' worth of the 2 of the quota.

The projection, from numbers measured:

- the review sets: 442 CPU s (the table above) against the 1,500 wall seconds of M2-T9's copy with ten stand-in sets; the sets are 51 % of this cold gate's 866 s;
- the rest of the cold gate now (120 documents, no M2 fixture active): 866 − 442 = 424 CPU s (Gradle build and install, packages 140, conformance 79, determinism 10, the fixture build 20, Lake 47);
- the growth of M2's fixtures once they are active (T9: 419 documents, packs of 16): packages 196 CPU s instead of 140, the fixture build, golden and diff steps in proportion, about +130 CPU s in all.

So a cold gate at M2's size is about **1,000 CPU s** (442 + 424 + 130), not the 1,260 of M2-T9. On the quota of two cores that is 500 s at best, and at the 1.4 cores this run got, about 715 s. **It is over the 450 s of decision "M2-plan" item 9 at every core count the quota allows (450 s needs 2.2 cores, the quota is 2), by about 50 s at best and 265 s at the host's load of today; and over 600 s when the host is at load 30.** The gap is about 100 CPU s on a free host, and the whole of the host's load otherwise; the next checkpoint plans the next reducer. Candidates in this note: the packages (140 to 196 CPU s, `docs/notes/gate-budget.md` above: all packages in one Lake workspace needs distinct module names in the emitter's output), the Gradle build's tests (they run in t0 too), and the review sets still above 30 CPU s (M2-T3b 48, M2-T1d 37, M1-T6 35, M2-T1a 33).

A cold gate on main itself is for the operator after the merge (the same tree as this branch plus the merge).
