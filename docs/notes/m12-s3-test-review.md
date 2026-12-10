# M12-S3: a review of the tests for redundancy and speed

Architect, 2026-11-10, branch `M12-S3` from `6fbdc3300` (`main`'s head), lane S2 (cores 16 to 19, 4 cores, 16 GB). The person to the operator, 2026-11-10 about 09:03 and 09:04 -0800: review the tests to reduce redundancy and improve test speed, "but without sacraficing quality and coverage". This note is the review: proposals, not changes. No test, script or fixture was changed.

**The second part** (the person, 2026-11-10 about 09:07 -0800: "also make sure each test doesn't unnecessarily repeating the same thing a lot of times without contributing to the quality and the coverage"): work repeated inside one test, set or step. It is P7 to P9, candidates 6 to 11 of section 4, and sections 7 and 8; it also corrects one figure of section 1 (`TvEmitterTest`) and, with it, P6's estimate.

**The rules kept.** No proposal relaxes a rule, loosens a comparison or lowers what a test catches; none changes a time budget, its CPU share, a wall-clock limit, the probe's quiet CPU or an input count; no probe leaves a reviewer's set. A claim of redundancy names both tests and why every failure of one is a failure of the other; anything less is called a candidate (section 4).

**The short answer.** Almost nothing the project runs checks the same thing twice. The time goes to work repeated because a result was not kept, or was kept under a key that moves when only records change, and to work done one at a time on four cores. Six proposals; the first four cost nothing in what is caught and together remove, in the recorded gate examined here, about 1,600 of 2,879 CPU seconds.

**Inside a test, set or step** (the second part) the answer is the same. No loop was found that runs one check on one path again to be sure, and no count above its recorded reason. What repeats is the fixed work around probes that differ: a process start, a compile, a wait. Three more proposals, P7 to P9, each small beside P1 to P4; six more candidates; and section 7, what repeats for a reason.

## 1. Where the time goes (the evidence read)

**t0.** Warm: 13.6 to 15.8 s wall, 16.3 to 17.7 CPU s, judged 8.9 to 9.5 of 240 (this session, twice; M12-T5c's record: 12.4 s). Every step is a memo hit or reads only what the uncommitted change affects. Nothing to gain. Cold (no build-cache entry for a module's tests): its Gradle step is the `test` tasks, 404 classes, 1,434 class-seconds measured here (below); it cannot fit 180 s, which is why a session warms Gradle before its first commit (6 min 43 s here).

**The gate.** M12-T5c's third gate (`docs/notes/m12-t5c.md`, "Lane-T third gate", `4aa6acd8d`, lane T, 4 cores, 2026-11-05): wall 796.2 s, 2,879.3 CPU s, over its budget only. By row:

| what | CPU s | wall s |
|---|---:|---:|
| `gradle daemons` (the Gradle tests; row `gradle build`: 650.9 s wall) | 1,144.9 | 650.9 |
| review sets (173 rows: 79 ran with 3 CPU s or more, 46 under 3, 48 memoized) | 1,132.5 | (pool) |
| `the gate's own shell` (the residual: cgroup less rows less daemons) | 230.1 | — |
| `diff --profile quick, fixtures + generated` | 103.7 | 58.1 |
| `evidence --all` | 84.1 | 40.1 |
| `build of generated code` | 62.2 | 63.0 |
| `mutation runner self-test` | 52.8 | 46.1 |
| `determinism check` | 21.3 | 43.7 |
| every other row | under 10 each | |

Its timeline, from each row's `limit` column (1,800 less the limit is the row's start): the prelude's steps to 55 s (46.1 s of it the mutation runner's self-test, in the foreground); then nothing but the Gradle build until the pool's first step at 221.6 s; the pool to 717 s; the Gradle build from 4.5 s to 655 s; the three timed sets alone from 733.6 to 786.9 s. The gate is CPU-bound while the pool runs (about 170 row-CPU s in each 60 s beside Gradle) and chain-bound outside it.

The cold gates of the same weeks: M12-T5b's 1,686.4 s wall and 6,302.0 CPU s (153 sets ran, 2,097.8 CPU s); M12-T5c's first, ended by the limit at 1,800.6 s with 6,853.8 CPU s (`build of generated code` 1,497.9 s wall and 2,761.8 CPU s after a runtime change; 152 sets ran, 2,136.7 CPU s). The sets' cold cost is flat: the costliest is 41.4 CPU s, the ten costliest are 17 % of the total, the mean 13.7.

**The Gradle build alone** (measured here, no record existed by class): the gate's own command (`gradle_build`'s first, with `scripts/gradle-gate.init.gradle`), once, in the foreground wait of a detached run, load 1.39 at its start. Every Test task finished and no report holds a failure; the last report was written 818 s after the start (the script's exit status was not kept: `achates_gradle_locked_run` ends the shell). 31 of the 44 Test tasks wrote reports (22 modules; 2 tasks have no source; the other 11 are `gateTest` tasks of modules with no test tagged `gate`): 446 classes, 4,060 tests, 2,433.5 class-seconds. A second probe of this session (the keys, section P2) used one core for the last 7 minutes, so the class times are an upper reading.

| module | `gateTest` s | `test` s | chain s | ran from, to (s) |
|---|---:|---:|---:|---|
| `frontend/cli` | 378.6 | 405.5 | 784.1 | 7 to 817 |
| `frontend/emit` (see the correction below: 189.2 and 343.8 with the library built) | 385.6 | 154.6 | 540.2 | 50 to 591 |
| `frontend/conformance` | 96.7 | 200.0 | 296.7 | 8 to 306 |
| `frontend/jdkclosure` | 2.9 | 215.2 | 218.1 | 141 to 360 |
| `frontend/jvmrun` | 67.0 | 98.1 | 165.1 | 308 to 477 |
| `frontend/lift` | 44.2 | 79.6 | 123.8 | 376 to 509 |
| `frontend/structure` | 1.8 | 91.5 | 93.3 | 500 to 597 |
| the other 13 tasks | | | 251.1 | |

A module's two Test tasks run one after the other, each in one test JVM. From 600 s to 817 s only `frontend/cli:test` ran. The slowest classes: `achates.emit.TvEmitterTest` 206.9 s (3 gate tests); `achates.cli.MutationNativeTraceTest` 123.3 s (2 gate tests) and 80.1 s (60 t0 tests); `achates.cli.MutationKeepOutcomesTest` 100.8; `achates.emit.ConstantsRunTest` 100.1; `achates.conformance.EnvironmentTest` 90.8; `achates.jdkclosure.ProgramBootLayerTest` 78.2; `achates.conformance.RowsSnapshotTest` 74.1; `achates.cli.MutateCommandTest` 73.9; `achates.conformance.HarnessTest` 69.1. The 32 classes of `frontend/cli` named `Mutat*` are 509.8 of its 784.1 s.

**Correction (second part).** `TvEmitterTest`'s 206.9 s was this worktree's first build of the Lean proof library, made inside the test: the library's built files carry the times 17:17 to 17:21 UTC, the class started at 17:17:51, and the same three tests alone, with the library built, take 10.5 s (2.7, 3.7 and 4.1 s; measured in the second part, load 0.4). A gate builds the library in its prelude and does not pay this in a test. So `frontend/emit`'s `gateTest` is about 189 s and its chain about 344 s, the classes' total about 2,237 s, and the slowest class is `MutationNativeTraceTest`. The other figures stand; P6 is restated with this one.

**Deep.** The last whole run is C1-S6's (2026-10-18; `docs/runs/C1.md`, the table before "total ok wall=52495.9"; 86 sets then, 174 now): 52,495.9 s wall, 155,322.0 CPU s.

| what | wall s | CPU s | how it runs |
|---|---:|---:|---|
| generator at scale (9,999 programs) | 31,593.6 | 112,183.1 | 3.55 cores busy |
| `review fixtures --deep`, 62 sets | 12,139.8 | 19,658.1 | one after another |
| `diff --profile deep` | 2,485.7 | 9,050.7 | |
| declared-reads proofs, 79 sets | 1,786.9 | 2,390.5 | one after another |
| `gradle deepTest` | 1,669.2 | (daemons) | |
| `keys: kept results against fresh runs` | 615.3 | 1,375.0 | |
| `review cut/whole equality`, 25 sets | 595.0 | 899.2 | one after another |
| `conformance --profile deep` | 395.6 | 1,396.5 | |
| `gradle tests without the paths t0's key leaves out` | 290.8 | (daemons) | |
| sets without left-out paths, 7 sets | 170.0 | 178.8 | one after another |

The generator is 60 % of the wall and CPU-bound; its input count is its cost, and nothing here shows a part of it redundant. The four review-set families are 14,691.7 s, 28 % of the wall, at 1.6 cores.

## 2. Summary

Ordered by time saved over risk. "Measured" is a recorded table or this session's run; "estimated" is derived from them.

| # | what | t0 | gate | deep | cost in what is caught | owner | risk |
|---|---|---|---|---|---|---|---|
| P1 | Record a pool step's pass when the step ends, not when the gate's shell reports it | none | after a gate ended by its limit, or killed: 874.5 CPU s in the recorded case (measured; 83 sets), up to the sets' whole cold cost, 2,137 CPU s; about 220 to 310 s wall (estimated). Other gates: none | the same, for its gate portion | none: the same pass under the same condition | the person (`scripts/gate.sh`) | low |
| P2 | Compute the 174 sets' memo keys in one reading of the tree's listing | none | every gate: about 140 of 164 CPU s (measured 164; the rest estimated), and the pool starts up to about 150 s earlier | the same | none: byte-equal keys | the person (`scripts/gate.sh`, `scripts/review-reads.sh`) | low to medium |
| P3 | A `reads` declaration for the 27 undeclared sets whose key holds `docs/notes`, `docs/reviews`, `plan/` or `docs/runs` | none | after a record-only commit: up to 351 CPU s (their cold sum, measured); in the recorded case 250.5 CPU s with P1 (measured, 16 sets), 89.9 of it without P1 (4 sets) | adds their proofs (`reads_prove` for `review_scratch`): no time | none: deep proves each declaration | reviewer | low |
| P4 | One key, without the record paths, for the tool steps that today rerun on any commit; the mutation runner's self-test out of the serial prelude | none | after a record-only commit: 334.5 CPU s (measured, ten rows) and the prelude's 46 s | one scratch run of the group, about 330 CPU s (estimated) | none, given the deep proof of the key | the person (`scripts/gate.sh`), builder | medium |
| P5 | Deep: the review sets' four families in the pool, not one after another | none | none | 1.7 to 2.5 h of 14.6 h (estimated from C1-S6: 14,692 s serial, 23,127 CPU s) | none: the same commands | the person (`scripts/gate.sh`) | medium |
| P7 | The limit plant of `MutationKeepOutcomesTest` waits on limits of its own | none (`gate` tag) | up to 96 s of `frontend/cli`'s `gateTest`, the Gradle build's longest chain: wall, no CPU (measured: the test alone 100.4 s; eight waits of 12 s by the code) | the same, in its gate portion | none: the stand-in answers at no limit | builder (`frontend/cli`'s test) | low to medium |
| P6 | Two test JVMs for `frontend/cli`'s Test tasks | cold only: `cli:test` 405 s to about 200 s (estimated) | the Gradle step's chain 784 s to about 400 s, if the two JVMs share its classes evenly (estimated; restated in the second part): up to about 380 s wall where the Gradle build decides | none | none: the same tests | builder (`frontend/cli/build.gradle.kts`) | medium to high |
| P8 | Review sets: the same probes with fewer process starts and compiles (ten places in nine sets) | none | a set that runs cold only: about 25 of `M6-T4b`'s 40.7 CPU s (estimated from a measured start), under 10 CPU s in each other place | the same | none: no probe leaves a set | reviewer | low |
| P9 | `determinism check`: two processes that each write both outputs, not four | none | when the CLI or a fixture changed: about 10 of 21.3 CPU s (estimated) | the same | none: each output is still compared between two processes | builder (`scripts/determinism.sh`, the CLI); reviewer (`M3-T13a`'s stand-in) | medium |

The gate examined (796.2 s, 2,879.3 CPU s) with P1 to P4, the rows disjoint: 874.5 (P1: the 69 declared sets that ran, 795.9; the 7 undeclared sets that hold no record path, 24.9; the 7 that hold `docs/reviews` or `plan/` only, which no commit between those gates touched, 53.7) + 250.5 (P3 with P1: the 16 undeclared sets that hold `docs/notes`) + 140 (P2) + 334.5 (P4) is 1,599.5 CPU s. The gate would have been about 1,280 CPU s, the Gradle tests' 1,144.9 most of it, and its wall the Gradle build's 655 s with the timed sets' 53 s after it: there P6 is the one lever, and P7 a part of it that needs no second JVM.

P7 to P9 are the second part: work repeated inside one test, set or step. They stand in the table by the same order (P7 before P6: less time, much less risk).

## 3. The proposals

### P1. Record a pool step's pass when the step ends

**Evidence.** M12-T5c ran three gates on trees that differ only in `STATUS.md` and `docs/notes/m12-t5c.md` (`git diff --stat 33b51d6ea 4aa6acd8d`: those two files): the first on `33b51d6ea`, ended by the wall-clock limit at 1,800.6 s with 152 sets `ok`; the second on `a62d3de8c`, failed at a Gradle lock with 38 sets `ok`; the third on `4aa6acd8d`. In the third, 48 sets were memo hits: the 17 that were already hits in the first, 30 that passed in the second, and `M5-cpubudget`. **Not one of the first gate's 152 passes was a hit**: 68 sets that were `ok` in the first and did not run in the second ran again in the third at the same cost (`M0-T4` 4.9 then 4.3 CPU s, `C1-S4` 7.8 then 7.5, `M3-T3b` 34.4 then 33.5). All 25 declared sets that passed in the second gate were hits in the third, so the keys did not move.

**Why.** A pool step's pass is written to the memo store in one place, `bg_end` (`scripts/gate.sh`, `memo_record` at "a pass of its own, whatever the other steps did"). `tier_gate` calls `bg_end` only after `q_run` returns, and `q_run` returns when every queued step has been started: the last, `evidence --all`, starts when `diff --profile quick` has passed. In a cold gate the differential starts after `build of generated code` (1,497.9 s in that gate). Until then every finished set's pass exists only in the step's slot. The limit ended the tier while `q_run` waited (`diff` `OVER LIMIT`, `evidence` `not started`); the table printed `ok` for the 152 from the supervisor's records (their `throttled` column is `-`, which `bg_end` fills), and nothing was stored. A session that ends, or a container stopped, during a gate loses them the same way.

**What it cost.** In the third gate: the 69 declared sets that ran, 795.9 CPU s, the 7 undeclared sets whose key holds no record path, 24.9, and the 7 whose key holds only `docs/reviews` or `plan/`, untouched between those gates, 53.7: 874.5 CPU s, 30 % of that gate. (The 16 undeclared sets that hold `docs/notes`, 250.5 CPU s, need P3 as well.) CLAUDE.md lets a gate ended by its limit on a busy host count and be recorded; the next gate on that branch, and the merge gate, then pay for the sets again.

**The change.** In `scripts/gate.sh`: a function that settles one finished step (the part of `bg_end` from the read of `$slot.done` to `memo_record`: exit status 0, and for a step with a cap the CPU over the probe's factor read while it ran at most the cap), called for every finished step (a) from `q_run`'s loop and `bg_pause`, as steps end, and (b) from the limit's handler before the tier exits. `bg_end` then reports a step already settled. The condition for a pass is the code that exists, moved, not a second statement of it. A step over its cap, a failed step and a step the limit ended are not recorded, as today.

**What is caught.** Unchanged. The rule "only a pass is recorded" and the rule at the `memo_record` line (a pass counts whatever the other steps did) already hold; today they hold only for a gate that reaches its end.

**Risk: low.** `gate.sh --self-test` has the pool's cases (`st_bg_*`, `st_q_*`, the cap's); the new case is a plant: a pool with a finished step and a step that outlives the limit, and the finished step's entry present afterwards.

### P2. The sets' memo keys in one reading

**Evidence.** Measured here with the gate's own functions (`scripts/gate.sh` is made to be sourced), as `review_begin` calls them (`reads_prepare` in the calling shell, then `review_tree`), on this tree (32,800 files): 174 keys in 151 s wall, 164 CPU s (user 137, sys 27), one after another. By kind: a declared set 0.6 to 1.0 s (`reads_prepare` 170 to 280 ms, the key 420 to 740 ms); an undeclared set 1.6 to 1.8 s (`review_left_out` about 1 s of it). Each key runs awk over the whole listing (`tree_pick`, `tree_without`) once per set. The gate computes them in its own shell before `q_run` starts anything: in the recorded gate the prelude's last step ended near 55 s and the pool's first step started at 221.6 s. A memo hit pays for its key too, so a fully warm gate pays the same. By this measure it is most of `the gate's own shell` (196 to 344 CPU s in the M12 gates read; 230.1 in the gate above, where the gap between the prelude and the pool was 166 s).

**The change.** `scripts/gate.sh` and `scripts/review-reads.sh`: the selections of every declared set, and the left-out lists of every undeclared one, read by one awk program in one pass over `MEMO_FILES`, which writes each set's lines to its own hash; or, with less change, the same per-set computation started `gate_jobs` at a time. Either must give, for every set, the key that today's code gives.

**What is caught.** Unchanged if and only if the keys are equal, which is checkable outright: a listing of the 174 keys by the old code and by the new, compared, on `main` and on plant trees (a changed file in a declared path, in a left-out path, in another set's directory, in `STATUS.md`'s waiting lines). That comparison is the acceptance.

**Saving.** About 140 CPU s of every gate (estimated: one pass costs what one key costs now, about 1 s, plus the per-set parse) and up to 150 s of wall where the pool is the longest chain, as in the recorded gate.

**Risk: low to medium.** The key code is where a mistake gives a stale pass; the equality listing and the existing `rv_key`, `dk` cases of the self-test bound it.

### P3. Declared reads for the 27 undeclared sets that hold record paths

**Evidence.** 36 of the 174 sets have no `reads` file; such a set's key keeps a left-out path when any file of the set holds its name, in a comment too (`review_left_out`: "the keys err towards rerunning"). By that rule, computed over the sets' files: 25 hold `docs/reviews`, 17 `docs/notes`, 14 `plan/`, 1 `docs/runs`; 27 hold at least one: `C1-S5-f1`, `M12-T4c`, `M12-T5a`, `M12-T5b`, `M12-T5c`, `M12-T6a`, `M3-T1c`, `M3-T3b`, `M4-T3a`, `M4-T3b`, `M5-T8-f1`, `M5-t0warm`, `M6-S1-f4`, `M6-T2a`, `M6-T2g`, `M6-T3a`, `M6-T4c`, `M6-T4e`, `M6-T6-act`, `M6-T6`, `M6-flake8`, `M8-F1`, `M8-T1b`, `M8-T3b`, `M8-T5e`, `M8-T7-r11`, `M8-T7-r6`. A commit that adds a note, a review round or a plan line moves every such key: the whole directory is in it. A probe of this session (the gate's `review_tree` on this tree and on its listing with other hashes for `STATUS.md` and one note) on the first 89 sets by name: 56 declared and 22 loaded keys the same; of 11 undeclared, 8 moved (each holds `docs/notes`) and 3 did not (they hold `docs/reviews` or `plan/` only). In the record: `C1-S5-f1`, `M12-T4c`, `M6-T2a` and `M6-T3a` passed in M12-T5c's second gate and ran again in the third (19.6, 28.6, 26.8 and 14.9 CPU s; 89.9 together), the trees one note and `STATUS.md` apart; 16 such sets ran in the third gate, 250.5 CPU s. The 27 cost 351.1 CPU s cold (M12-T5b's gate). The declared sets that read a note name the file (`M3-T3c`: `path docs/notes/ir-spec-check-m3/src/achates/lift/Json.java`), and their keys hold only it.

**The change.** The reviewer writes a `reads` file for each of the 27 (the form of `scripts/review-reads.sh`'s head: `path`, `fixture`, `output`, `cli`, `status`), naming the files the set reads, as 138 sets have. No probe changes; `run.sh` does not change.

**What is caught.** Unchanged, by the existing proof: the deep tier runs a declared set in a copy that holds only what it declares (`reads_prove`), so a declaration that misses a read fails there; alone, `bash scripts/gate.sh --prove-reads <set>`, which is each file's acceptance before it merges.

**Risk: low.** A declaration that is too wide costs reruns, not passes. The work is 27 small files and their proof runs.

### P4. One key without the record paths for the tool steps; the self-test out of the prelude

**Evidence.** Twelve steps of the gate are keyed on the whole checkout; two cost about a second together (`semantics sentence citations`, `deep verdict judge self-test`). The other ten (`MEMO_TREE`: `memo_step`, or `q_add` and `bg_begin` without `BG_TREE`; any commit runs them): `mutation runner self-test`, `build of generated code`, `golden IR and Lean of the fixtures`, `conformance --profile quick`, `determinism check`, `near-miss quick`, `diff --profile quick`, `evidence --all`, `coverage rule`, `licenses`. In M12-T5c's third gate, after record-only commits, they ran and cost 52.8 + 62.2 + 2.7 + 3.7 + 21.3 + 0.8 + 103.7 + 84.1 + 0.9 + 2.3 = 334.5 CPU s, though every package, method and operation was a hit in their own stores. `docs/notes/budget5.md` (M3-T13a) chose this: "Narrowing the whole-tree memo of the steps ... is not done: the finer keys make them read results", at 22 to 51 CPU s for the differential and 10 to 24 for the packages. Reading now costs 103.7 and 62.2: the fixtures grew from 4,685 methods to more than 14,000. The steps beside them that have keys of their own show the other outcome: `proofs` (`proofs_tree`) was `ok (memoized)` in that gate. The self-test is also a foreground step of the prelude: 46.1 s during which the pool has not started.

**The change.** (a) In `scripts/gate.sh`, one key for the group: the checkout without the paths `REVIEW_LEFT_OUT` names, with `plan/coverage.toml` kept, and `STATUS.md` reduced by `status_part`: what `review_tree` gives an undeclared set that names none of them. One key for all twelve, not one each: a hit then skips them together, as a whole-tree hit does today, so no step reads an output that a skipped step did not write in this checkout. `make deep` runs them every time as now (`GATE_FRESH`). (b) In `review_deep`, the proof of that key, in the form of `review_scratch`: the group run once in a copy without those paths. (c) `mutation runner self-test` started with `bg_begin`, as `coverage rule` is, and ended before the pool's report.

**What is caught.** Unchanged if the left-out paths are read by none of the ten, which (b) checks on every whole deep, as `gradle_scratch` and `review_scratch` check the two existing lists. A step that reads `plan/` or a note fails in the copy.

**Risk: medium.** A key that leaves out a path a tool reads gives a stale pass until the next whole deep; whole deeps are rare (the last 2026-10-18). To lower it: run (b) alone once, on `main`, as the change's acceptance, before (a) merges. The builder owns whatever a tool is found to read; the person owns the script.

### P5. Deep: the review sets' families in the pool

**Evidence.** `review_deep` runs four loops of `step`, each set alone and in turn: `reads_prove` or `review_scratch` for every set, `reads_loaded_compare` for the loaded ones, `run.sh --deep` for the sets that have the word. In C1-S6: 14,691.7 s wall for 23,126.6 CPU s, 1.6 cores of 4 (M3-T3c 1,921 s, M3-T18 1,878 s, M3-T11 1,430 s lead). 102 sets have `--deep` today against 62 then, 138 a declaration against 79. The gate runs the same sets `gate_jobs` at a time (`q_add`, `q_run`).

**The change.** In `scripts/gate.sh`, `review_deep`'s loops through `q_add` and `q_run` with `BG_ALWAYS=1`, no cap (as today: `--deep` is "not under the cap"), `BG_MAX` as `tier_gate` sets it; the sets of `TIMED_REVIEW_SETS` stay steps, alone, after the pool. The five self-proof steps before the loops stay as they are (they start Gradle in one checkout).

**Saving.** The CPU bounds it: 23,127 / 4 is 5,782 s, so at most 8,910 s (2.5 h) of C1-S6's 14,692; with sets that use three cores themselves (M3-T18: 5,634 CPU s in 1,878 s), 1.7 to 2.5 h. Estimated; more today, by the sets added since.

**What is caught.** The same commands on the same tree. One difference in reporting, in the stricter direction: a pool finishes the started sets after a failure where the loop of steps stops at the first.

**Risk: medium.** A `--deep` part that judges time or is sensitive to load is not on `TIMED_REVIEW_SETS` today because it ran alone; the flake records (M6-flake3, M6-flake7, M6-flake8) say such probes exist. Four scratch copies at once on disk, and four sets' memory in 16 GB (the person's rule: bound memory per unit of work). A first step that bounds the risk: the pool for the declared-reads proofs only (1,787 s; the gate already runs those commands four at a time), `--deep` after a whole deep has shown it.

### P6. Two test JVMs for `frontend/cli`

**Evidence.** Section 1's table: `frontend/cli`'s `gateTest` (378.6 s) then `test` (405.5 s) are the longest chain of the Gradle build, 784.1 s, each task one JVM running its classes in turn; the next chain is `frontend/emit`'s, 343.8 s by section 1's correction (540.2 s as first measured). From 600 s on, three of four cores had no test to run. In the recorded gate the Gradle build ended at 655 s, 62 s before the pool; with P1 to P4 the pool is shorter and the build decides the wall. M8-S1's gate shows the same floor on a loaded host: `gradle build` 1,025.8 s of 1,120.4, 90 of 190 rows memoized.

**The change.** In `frontend/cli/build.gradle.kts`: `maxParallelForks = 2` for `test` and `gateTest` (not `deepTest`). Gradle counts forks within its workers, so no more JVMs run than cores. Nothing else: no tag, no test, no count moves.

**What is caught.** The same tests; `gate.sh --check-test-outcomes` and the reports' counts (636 and 48 tests) are the check.

**Risk: medium to high**, which is why it is last. `MutationNativeTraceTest` is M6-flake3's class, sensitive to load, and it would share the module's time with a second JVM; classes of one module may share scratch under `build/`; review sets and tests that pin a test worker's command line or temporary directory would need the sweep by rule over all 174 sets before the change. The other route, the `Mutat*` classes (509.8 s) in a module of their own so that Gradle's project-level parallelism does the work, has none of the first two risks and needs the test classes' access to `frontend/cli`'s package-private code solved; the builder weighs the two.

### P7. The limit plant of `MutationKeepOutcomesTest`

**Evidence.** `p44ConformanceFailureIsKeptAndCrashAndLimitAreNotKept` (`gate` tag) took 100.8 s in section 1's run and 100.4 s alone at load 0.4: it waits, it does not work. Its `limit` mode hands the conformance harness a runner that is `exec /bin/sleep infinity`, under the limits the test's helper `conformance(...)` fixes for all three modes: 2,000 ms a call and 10,000 ms for a start. `BatchProcess.run` waits `startupMillis + perCallMillis` for the first line of a start and starts again until `failures > maxFailures` (`MAX_FAILURES = 3`): four attempts of 12 s. The test runs the operation twice (the second run shows that nothing was kept): eight waits, 96 s. The `fail` and `crash` modes end in about a second each.

**What the repetitions cover.** The four attempts of a run are the product's stop rule (the path "stopped after failures") and stay. The two runs are the test (not kept, then not read) and stay. The 12 s of each wait cover nothing: the runner gives no line at any limit, so the outcome, `modelTimeouts() > 0`, the store's contents and the trace's verdict are the same under a shorter one.

**The change.** In the test only: the `limit` mode's harness gets limits of its own, shorter than the other two modes'. The floor is the JVM side, to which `Harness.Config` gives the same two limits ("on both sides"): its first line must still arrive on a busy host, or the run takes another path (a JVM timeout). The builder picks the pair; with 2,000 ms for a start the eight waits are 32 s.

**What is caught.** Unchanged: the same three modes, the same assertions, the same four attempts a run.

**Saving.** Wall only, in the chain that decides the Gradle build: `frontend/cli`'s `gateTest`, 378.6 s, by up to 96 s.

**Risk: low to medium.** A limit too short for the JVM side under load would fail the test where it passes today. What to measure first: the JVM side's first-line time in a loaded gate. `frontend/cli` is M6-flake3's module.

### P8. Review sets: the same probes with fewer starts

**Evidence.** The 28 costliest sets (853 of the 2,098 CPU s of a cold gate) were read for loops, tables and things built again (section 8). No set runs a probe again to be sure, and no count stands above its recorded reason (section 7, items 9 to 11). What repeats is the process around each probe. Measured here, alone: a CLI start 1.1 CPU s and 0.4 s (`bin/achates --version`, the default JVM); a `javac` start on one class 0.6 CPU s (0.4 with one C1 thread); a Lean start through Lake on a file that imports the runtime 0.3 CPU s; a Python start under 0.05. The places where work around the probes can go and every probe stays:

| set | where | what repeats | the same probes with |
|---|---|---|---|
| `M6-T4b` | `run.sh` 100 to 129 (and 57, 59) | `achates check` and `achates lean` for 12 documents, a CLI start each: 24 starts | the set's own driver (`tools/Runs4b.java`, which already runs every `achates run` of these documents in one JVM through the CLI's command line: "every `achates run` of checks 3 and 5 in one JVM") |
| `M4-T2b` | `tools/plants2b.py`, the loop over `GATE` | each of the gate's four plants copies and compiles all of `frontend/own`'s sources for an edit of one line in one file | the changed file alone, compiled against the install's jars and put first on the class path, as `M6-G3` does for its eight plants |
| `M4-T4a` | `run.sh` 108, 109 | one command (`-Dalt=dfsArrayFields`, `TypesOrderArr2`) run twice into one directory; only the module compared differs | one run, two comparisons |
| `M4-T4a` | `run.sh` 136 to 145 | 11 sources with distinct packages, a `javac` start and a JVM start each | one compile (the four examples that all define `p.A` stay apart) |
| `M3-T3c` | `run.sh` 332 to 334 | `check`, then `lean`, on `Arith`, which 5(a) (lines 285 to 290) already checked and emitted from byte-equal inputs | the one new assertion (`names this document`) read from 5(a)'s log |
| `M3-T4a` | `run.sh` 185 to 247 | eight `Flow` JVMs, a group each | the tool's `multi` mode (lines 368 to 391), which takes a group's `-D` options and writes its exit line |
| `M5-F3b-f3` | `run.sh` 83, 90 | both judge JVMs compile the whole plant list; the second uses three plants | the second compiles its three |
| `M6-G4-r` | `run.sh` 57 to 64 | seven plants of one file, a `javac` start each | one JVM with the in-process compiler, as `M5-F3b`'s `Plant6` does for 65 patches |
| `M6-T2d` | `tools/Probe6d.java`, `branch()` | the image's 142 MB module file hashed again in each of 17 renders (0.17 CPU s each, by the set's comment) | `JdkImage`'s overload for one image |
| `C1-N1` | `run.sh` 197 to 209 | each of 37 plants copies all 50 outputs and judges all 50 runs again, one of them changed | the changed run judged again, the other 49 taken from the control |

The rows of `M6-T4b`, `M4-T2b`, `M4-T4a` (108, 109), `M3-T3c` and `M3-T4a` were re-read here at the lines given; the other five are the survey's reading.

**Saving.** Only where a set runs cold (its pass is kept under its key). `M6-T4b`: 24 starts at 1.1 CPU s or more, about 25 of its 40.7 CPU s (estimated; the work inside the JVM stays). Each other place is under 10 CPU s: `M4-T2b` three compiles of 27 files, `M6-T2d` about 3 CPU s, the rest a few starts.

**What is caught.** Unchanged: no probe leaves a set and each keeps its assertions. The reviewer owns the sets and decides each place; where a set's `expected/` is keyed by run, the pins change with the form.

**Risk: low.** One JVM for several probes is wrong where the JVM's options or its per-process state are the probe, where a probe may stop or exhaust the JVM, and where two probes hold one class name. The places of that kind (`M6-T2d-f1`, `M5-T1-f1`, `M5-T2c`'s section 10, `C1-N1`'s 28 one-constructor extracts with their per-run stops) are in section 7, not here.

### P9. The determinism check: two processes, not four

**Evidence.** `scripts/determinism.sh` starts four CLI processes at once, `fixtures ir` twice and `fixtures lean` twice, then compares the first pair's directories and the second pair's ("The four runs are separate processes"). Each of the four runs the whole pipeline for every unit, with no store, on purpose (`GoldenIr`, at "the checker runs between the lifter and the emitter": lift, write, check, emit); `fixtures ir` then writes the documents and manifests and drops the Lean text, `fixtures lean` writes the packages and drops the documents. Each output is computed four times and compared once. 21.3 CPU s and 43.7 s in the gate read, where every fixture was stale (the step's key holds the CLI's jars).

**The change.** Two processes that each write both outputs (an option or a sub-command, the builder's choice), and the same two comparisons.

**What is caught.** Unchanged: documents, manifests and packages are each still compared between two separate processes, the check's own definition ("identical in two runs"). The two computations dropped today are compared with nothing.

**Saving.** About half the step: 10 CPU s of a gate where the CLI or a fixture changed (estimated, not measured: the fixtures are not built in this worktree).

**Risk: medium for its size.** `M3-T13a`'s set runs `determinism.sh` about ten times on a stand-in CLI (`tools/det-pack.sh`, `tools/det-tools.sh`), which answers the sub-commands by name: the reviewer's set changes with the script. Last in the table for that.

## 4. Candidates: not shown redundant, not proposed

Each needs the evidence named before it is a proposal.

1. **The emitter's run tests against the gate's package build and differential.** `ConstantsRunTest` (100.1 s), `ArraysRunTest` (28.6), `RandomFlowRunTest` (26.2), `ClosedTreesTest` (25.3), `ControlFlowRunTest` (20.8), `GeneratedCodeTest` (15.0) emit, build and run chosen programs; `build of generated code` and `diff --profile quick` build and run every fixture. Whether every failure of a class is a failure of those steps is not shown: it needs the mutation report's attribution by criterion (which entries only that class kills).
2. **`mutation runner self-test` against the `Mutat*` Gradle classes.** The script's comment divides them (the self-test: catalog schema, verdict, report; Gradle: the rewrites). Not read further.
3. **In `make deep`, the quick-profile differential and conformance** (132.5 s and 17.9 s in C1-S6) before the deep-profile ones on the same methods. Redundant only if the deep profile's inputs hold the quick profile's; not checked, and at most 150 s of 52,496.
4. **What reading costs.** With every result a hit, `diff --profile quick` still used 103.7 CPU s, `evidence --all` 84.1, `build of generated code` 62.2. Where (JVM starts, hashing class files and packages) was not measured; a profile of one warm run of each would say whether the builder can halve it. P4 removes it only after record-only commits.
5. **The rest of `the gate's own shell`**: 230.1 CPU s less P2's 164; the probe's readings (about 2 CPU s each 20 s by the script's comment) and the supervisor are in it. The probe is not touched.

6. **The mutation runner's self-test, twice in one gate** (second part; it settles candidate 2 in part). The step `mutation runner self-test` (`bin/achates mutate --self-test`) and the test `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` (class tag `fast`: the `test` task, so t0 and every gate; 69.0 s) start the same child, the runner's source under a source launcher with `--root <checkout> --self-test --result-store <store>` and a cleared environment, on the same checkout; both came with `c3e79f927` (M5-T5). Measured alone here through the step's command: 33.6 s, 91.9 CPU s (the gate read shows 52.8 CPU s for the row; the difference was not traced). Not shown redundant: the step's store is the gate's shared, filled one, the test's is its task's emptied one, and the self-test hands that store to its traced checks (`TraceContext`, `--shared`); whether a check can open an entry of it was not determined. The test is t0's only run of the self-test (two catches on record: `docs/notes/m6-t2d-f1.md`, `docs/notes/c1-codecache-f1.md`), so it is the step that could go, if either. What decides: the builder's reading of what the 21 traced checks open under `--shared`.
7. **Inside that self-test: the runner's source, 6,140 lines, compiled 15 times** (second part). Once by the launcher; once in `structuralChecks`; four times in `launcherChecks`, four child source launchers that each stop in the nine-line `checkLauncherClassPath`, a different branch each (`.`, a directory with an entry, two entries, a missing directory); nine times in `sourceChecks` (parse and analysis of the real source, of seven plants and of one quoted string). Measured: one such child start is 6.4 CPU s and 2.0 s, so the launcher and the four are 32 of the 92 CPU s. Its 21 structural checks start three JVMs each (the wrapper, the traced check, the judge): 63 starts, by the survey's count. Every one is a different check; what repeats is the compile and the start. A smaller form (one child start, the other three forms against the function in-process) drops three end-to-end forms, so it is not proposed; no form that keeps all four with less compiling was found.
8. **`EnvironmentTest` of `frontend/conformance`: every plant in two modes** (second part). 58 plants, each a different variable or option (they stay: section 7), each run `interpreted` and `compiled`, a parent and a batch JVM each time: 90.7 s. The second mode is redundant only if both modes' launches build their environment in one place; not read.
9. **`ConstantsRunTest.everyWidthDimensionsAndTheExtractionBoundBuildAndRun`** (second part; 84.7 s, one package build). Eight types, each with two edge scalars and arrays of 1, 2, 3 and 255 dimensions, and two arrays at `MAX_CONSTANT_ELEMENTS`. The boundaries stay. Whether 255 dimensions for each of the eight element types adds to 255 for one type and 3 for all is not shown, and where the time goes inside the one Lean build was not measured (it needs a changed copy of the test).
10. **`fixtures lean` in `scripts/build-generated.sh`** (second part) computes again, without the store, the lift, check and emit that `fixtures golden` stored in the same gate: one pipeline pass, about 5 CPU s (estimated: a quarter of the determinism step). An input of the build, not a check; whether the store may serve it is the builder's reading.
11. **The trial counts** (second part): the generator step's 9,999 programs, the profiles' rows, the gate's 50 generated programs, the seeded loops of the unit tests. The records show no failure that a smaller count would have missed, and none that it would have kept either; section 7, items 9 to 11, gives what they show and why nothing is proposed.

Considered and not proposed, because each would lower what a tier catches: moving the slowest `test` classes to the `gate` tag (the ten slowest are 634.5 of 1,434 class-seconds; t0 would stop running them); moving a review set to deep (the cost is flat: no set is worth its later detection); keeping Gradle test passes in the gate (M7-rerun's rule: the gate never reports a test pass it did not execute); any cut of the generator's 9,999 programs.

## 5. Checked and found not redundant

1. **`test` and `gateTest` of one module.** `test` excludes the tags `deep` and `gate`, `gateTest` includes `gate` (`JavaModulePlugin`): disjoint. Nine classes appear in both reports with different methods (`TvEmitterTest` 15 and 3, `MutationNativeTraceTest` 60 and 2).
2. **t0's Gradle tests and the gate's.** The gate runs both tags every time by rule; t0's pass is kept only for t0.
3. **`achates.conformance.EnvironmentTest` and `achates.jvmrun.EnvironmentTest`** (58 tests each, the same plants): one launches the conformance batch, the other the worker; different launch code.
4. **`NearMissCommandTest` (gate tag) and the step `near-miss quick`** (both seed 1, 11 programs): the test adds the store's hit and invalidation cases; the step goes through the installed command; the step is 0.8 CPU s.
5. **The first steps of t0 repeated in the gate** (preflight, census, lint, build, list): about 5 s, on a tree t0 may not have seen (a merge).
6. **A set in the gate and its declared-reads proof in deep**: the first checks the product, the second the key.
7. **A set's gate part and its `--deep` part**: the set's own split under the 60 CPU s cap; the gate portion of a deep is a memo hit where the key allows.
8. **`proofs`, `make check-roles`, the JDK closure**: keys of their own already; `proofs` was a hit in the gate read.
9. **The Lean test modules** (`lean/AchatesProof/Tv/Tests.lean`, 14,465 lines; `SemTest/*`, `TemplatesTest`, `ScanTest`): built once per content by the one library build; 0.1 s in the gate read.
10. **The conformance cases (138), the regression pins (3 directories)**: read by the conformance and differential steps under per-case and per-method keys; no second reader runs them.

## 6. What was run in this session

Reads: `scripts/gate.sh` (the tiers, the pool, the keys), `scripts/review-reads.sh`, `scripts/memo.sh`, `build-logic`'s `JavaModulePlugin`, the gate tables of `docs/notes/m12-t5c.md` (three), `docs/notes/m12-t5b.md`, `docs/notes/m12-t4c.md`, `docs/runs/C1.md` (C1-S6's deep table), `docs/notes/budget5.md`. Runs, all in the foreground or waited for, none of them `make gate` or `make deep`: the Gradle warm-up before the first commit; `make t0` (twice, and the hook's); the gate's Gradle build command once (log 7,901 bytes, sha256 `11fdc896cfa131e8…`, not committed; the per-class figures above are from the 446 XML reports it wrote); three key probes with the gate's functions (which keys move; the cost of 174 keys; the cost by kind). The probe scripts and outputs are under `build/` (`m12s3-*`), not committed. A probe that called `reads_parse` in subshells was slow for that reason alone and its timing is not used.

## 7. Repeated inside a test, set or step for a reason (the second part)

What was read and stays, with what each repetition is the only cover of.

1. **The costliest test cases** (the 25 slowest are 1,085 of the classes' 2,431 s as first measured, the case that section 1 corrects among them). Each was read. `ProgramBootLayerTest` (78.1 s): four child JVMs, one for each module option of the renderer, started once and shared by the class's nine tests (`RUNS`); the time falls on whichever test runs first. `RendererArgumentsTest` (34.5 and 12.0 s): five whole renders, then four synthetic ones and one linked, each under a different spelling or source of an argument. `RowsSnapshotTest` (74.1 s): every case at every profile against the recorded rows, once, in one worker JVM. `HarnessTest.everyOperationPassesOnTheSmokeRowsAndTheSecondRunIsMemoized` (43.0 s): every operation once; the second run is the memo's test. `ClassDeclarationsTest` (43.5 s): two documents, each built right and with one flag wrong: four different packages. `TvEmitterTest`: three packages of three models.
2. **`MutationNativeTraceTest`'s two `gate` tests** (62.2 and 61.1 s): each waits out the 60 s guard, unchanged, and asserts that 60 s passed; one plant is a child that reads standard input, the other a missing ready event, and the stall report differs. The guard's length is what is tested. No CPU; they wait one after the other, 122 s of `frontend/cli`'s `gateTest` (P6's subject, not a repetition).
3. **Tables of plants.** `EnvironmentTest` in `frontend/conformance` and in `frontend/jvmrun` (58 cases each, 90.7 and 52.8 s): each row is another environment variable or JVM option, and the only cover of that name passing through. (The two modes of the first: candidate 8.) `MutationNativeTraceTest`'s 40 parameterized cases (45.9 s), `MutationExitStopTest`'s 13 (21.8 s), `ShapesTest`'s 150 (11.1 s): one shape, delay or stop a row. All 23 groups of eight or more invocations are 108.7 s together.
4. **Two recursion forms.** `ArraysRunTest` and `ControlFlowRunTest` build and run their examples once with `partial_fixpoint` and once with fuel: two emitted products (D2 and its named fallback), not one run twice.
5. **One generated package, one Lean build.** 31 package builds in `frontend/emit`'s tests, each of a different document; no test builds a package twice. The steps: no Lean module is elaborated twice in one gate (the prelude's library build; `build of generated code` adds object files and one module; `proofs` builds the regression suite only; a generated package requires the built library by path and does not build it again). What does repeat is Lake's own check that a package is up to date, a process a package.
6. **The steps that read, not redo.** `diff --profile quick` reads the extraction that `golden IR and Lean of the fixtures` stored and builds in the packages that `build of generated code` built; `evidence --all` reads the differential's results under the same keys and adds its own witness runs. The determinism check's two runs of each output are its definition (its other two: P9).
7. **The review sets: plants, controls, forms** (28 read). A loop over plants runs a different mutant each time, beside a control (`M6-G3` eight, `M5-F3b` 65 in one JVM, `M6-F6b` five variants on three documents because "each patch plants its bug and nothing else"). A loop over launch forms or JVM options is the probe (`M6-T2d-f1`, `M5-T1-f1`'s 20 forms, `M6-S1-f4`'s 15 dry runs, `M5-T2c`'s five JVM settings). The identical repeats are tests of repetition: `M5-T2c`'s four extracts with no option (its round 3 found documents that differed between runs 1 to 2 and 3 to 4), `C1-codecache-f1`'s four builds of the same six fixtures (the build after a killed compile server must equal the cold one), `M3-T13a`'s determinism runs (a hit after a miss, a race). `C1-N1`'s 28 one-constructor extracts stay apart: a stop is recorded for each run.
8. **Starts that cost little or already cost nothing.** `M3-T13a` (71) and `M3-D2spike` (17) start Lean once a probe file: 0.3 CPU s a start measured, most of it the import each file needs. A Python start a golden (`M3-T4a`, 90): under 0.05 CPU s. The `bin/achates --version` preflight: in most sets it runs only if the install's directory is missing.
9. **Counts in the sets are capped already**: `GATE_DOCS=500` and `GATE_PACKAGES=400` (M5-t0cost-f2), 4 of 24 plants, 60 of 1,500 random documents, 14 of 2,184 packages, 30 inputs a method where deep has 300; the rest runs under `--deep`.
10. **The seeded loops of the unit tests** (about 30 tests in 19 files; about 186 s of the classes' time, the in-process ones about 110). The largest: `RandomFlowRunTest` 26.2 s (52 methods, one package), `GraphsTest`'s irreducibility loop 11.5 s (250 seeds), `GeneratedCodeTest` 10.9 s, `MutationFuzzTest` 10.7 s (6,000 edits), `OwnNamesAgreeTest` 7.5 s (3,000 rounds). Most counts carry their reason as an assertion: more than 20,000 runs and every translatable opcode produced (`lift`'s `RandomProgramTest`), more than 15 graphs of each kind (`GraphsTest`), valid above 1,500 and refused above 100 (`OwnNamesAgreeTest`), 100 methods at depth 64. The record does not show a count beyond what finds failures; it shows the reverse once: the one bug credited to a randomized unit test, `MutationFuzzTest`'s validator crash, was at edit 199,765 of a 300,000-edit run by hand, far outside the default 6,000 (`docs/notes/M4-T1a-gate.md`). No record holds the trial at which any of these tests failed during development, and the mutation reports attribute catches to suites, not to unit tests. Nothing to propose in either direction; `GraphsTest`'s counts were already lowered on 2026-10-02 (`4c9388c18`, no reason recorded).
11. **The generator step and the profiles' rows.** The counts are the plan's: "generator at scale (about 10k programs, all compilers, fresh seeds)", "200 random inputs per operation and 100 per method" for quick, "100k random inputs per operation and at least 5k per method" for deep (PLAN §10), and the decision of M3-S4 kept "The count (9,999)". The promise package names no count. What the records show: full-count runs on four seeds, 2,471,571 methods, no value mismatch and no product bug at any program (`docs/runs/C1.md`: "Real bugs of the product found by C1's tiers (conformance, differential, monitor, near-miss, generator): **none**"); what the step found was its own tooling (a build race at programs 75 to 83, heap at full count, timeouts under load). At C1, of 226 mutants caught at quick, none needed the gate's 50 generated programs, 158 were caught at smoke, and one needed quick's rows; the record says itself that it answers "needed", not "would also catch". No failure index exists from which a smaller count could be shown to cover the same, and each day's fresh seed is the only run of programs not seen before: by the brief's rule the counts stay. The last full run of the step was 2026-10-18, before M6's product code.

## 8. What was run for the second part

Reads: the 25 slowest test cases and their helpers (from the 446 reports of section 6's Gradle run, by case: 4,060 cases); four read-only surveys by sub-sessions of this session, which ran nothing and changed nothing (the 28 costliest review sets in two halves; the seeded tests with the run records and the git log; the gate's tool steps), their strongest findings re-read here at the lines given (the rows named in P8, P7's and P9's code, the self-test's launcher and source checks, the plan's and C1's sentences). Runs, alone on cores 16 to 19, load 0.2 to 1.2, none of them `make gate` or `make deep`: `bin/achates --version` three times; a `javac`, a Lean and a Python start on stand-in files; the runner's source under a source launcher with a class path that stops it (twice); `bin/achates mutate --self-test` once (exit 0); the two classes `TvEmitterTest` and `MutationKeepOutcomesTest` through Gradle with the gate's init script (107 s, exit 0). CPU by the children's resource usage as the starting process sees it. Not measured: the determinism step (the fixtures are not built here), the cost inside one Lean build (`ConstantsRunTest`), any deep-tagged test (their only times are from M2 and M3). The scripts and outputs are under `build/` (`m12s3b-*`), not committed.
