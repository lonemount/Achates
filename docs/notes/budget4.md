# The gate's redundant and badly ordered work (M2-budget4, 2026-10-02, builder)

M2-T6a's second session (`docs/runs/M2.md`, failure (5) in its `STATUS.md` line) found: the first `make gate` ran out of its 600 s with `diff --profile quick` at 277.7 s and 487 CPU s (it had waited about 320 s for a slot behind the review sets); a second gate in a row took 50.6 s against the 30 s of PLAN §10.3 (`golden`, `make check-roles`, `conformance`, the determinism check and the differential run again); a fresh worktree's first Gradle run took 150 to 380 s; and the mutant catalog, 1132 s, can only be rerun whole. Nothing here raises a budget, drops a check or changes a rule: each change makes a step start earlier, or skips it when its result for the same inputs is on record, or makes a key independent of where the checkout is.

## 1. The longest steps start first (`scripts/gate.sh`: `q_add`, `q_run`)

The pool used to start its steps in the order the script wrote them and wait for a free slot (`BG_MAX`, 4) in the foreground, so the differential run, written last, started after the last review set had its slot. Now a step of the pool is declared (`q_add <name> <dependency|-> <command>`) and `q_run` starts, whenever a slot is free, the ready step (no dependency, or the dependency has passed) with the greatest **priority**: its expected seconds plus the longest chain of steps that wait for it (the differential run behind the packages: 360 + 450; the five sets that run Gradle behind the Gradle build). A step the memo has is never queued for a slot (`BG_HITONLY`), a dependency that failed stops the queue, and a failure is reported when it happens, as before. The expected seconds of a step are the larger of what it took the last time it passed (`$ACHATES_CACHE/gate/cost/`) and its line in `scripts/gate-costs.tsv` (the wall seconds of M2-T6a's cold gate), else 30. (The larger, not the last: a first version took the last time, and after a run in which the memo made the differential run quick (100 s) its chain (packages 70 + differential 100) fell behind five review sets, so on the next, cold, run it started at 204 s, not at 31 s, and ran out of the budget. The table is the cold cost; a step only ever counts for more than it.) They order the steps and nothing else.

In the pool now, besides the sets, packages, Gradle, conformance, determinism and the differential run: `golden IR and Lean of the fixtures` and `make check-roles`, which used to run one after the other in the serial prefix (4.9 + 12.9 s of a gate that had changed).

**The Gradle build starts after the install, the timed set runs last.** In M2-T6a's and in this task's first cold gate (host pressure 90 %) the pool started 245 s in, after the install (84 s), the fixture build, the Lake build and the timed set `M1-T4b` (29 s, alone and first), and the Gradle build, the longest chain once its cache has no results (the five sets that run Gradle wait for it), then had 355 s left and ran out. It needs only the installed CLI, so it now starts right after the install, beside the fixture steps and the Lake build; the timed set, which must run alone, runs after everything else (the same 29 s on the path, but no longer in front of the Gradle build).

The Gradle build of the gate is keyed as t0's Gradle step is (`gradle_tree`, the files the tests read): a commit that changes a note, the plan or a run log starts no Gradle at all, and the sets that wait for it do not wait.

Self-test (`gate.sh --self-test`, 9 new checks): the order of start is the priority's (a chain, the longest, the dependent after its dependency), a recorded pass is not started again, a failed dependency stops the queue and the dependent never runs, the cost is the larger of the last time and the table's line, else 30.

## 2. Steps that are memoized now

A pass is recorded under the SHA-256 of the whole tree (every file git lists, tracked or not, ignored ones left out) and the tool versions, as the other memo steps are (`memo_step`, `bg_begin`); a failure is never recorded.

| Step | Key | Why it is sound |
|---|---|---|
| `golden IR and Lean of the fixtures` (gate; t0's `--affected` one is not memoized) | the tree and the tool versions | the goldens, the fixtures, the compilers' versions and the CLI are all in the tree; the step compares and writes nothing |
| `make check-roles` | `HEAD`, `main`, the table of paths (`ROLE_PATHS_FILE` or `agents/paths.toml`, by path and content), `scripts/check-role-paths.sh`, the Makefile (`roles_tree`) | the script reads commits (`main..HEAD`: trailers, authors, changed paths, each commit's `STATUS.md`) and the table, nothing of the working tree; a commit is immutable, so the two names decide the range |
| `conformance --profile quick` | the tree and the tool versions | the cases, the harness, `lean/`, the JDK and the Lean toolchain are in the key; `conformance` keeps its finer memo (D8) beside it |
| determinism check | the tree and the tool versions | **A tree is checked once**: a second run of the same inputs is the same experiment, and a nondeterminism that only shows on some runs would be found by the next change of the tree, or by `make deep`, which runs it fresh every time (`GATE_FRESH`, set by `tier_deep`) |
| `diff --profile quick, fixtures + generated` | the tree and the tool versions | the fixtures, the seed set (seed 1), the profile and the model are in the key; the per-method memo (D8) stays |

Before, `conformance`, `diff` and the determinism check were "always run" steps (docs/notes/gate-budget.md: "a determinism check that is skipped for a tree it passed before checks nothing"). The note's point stands for a check that looks for flakiness on one input; the gate now accepts it (the task's order) and `make deep` keeps the check alive. `make deep` also runs `conformance` and the differential run fresh at the gate's profile.

## 3. A Gradle build cache shared by the worktrees

> **Off since M3-T13d (2026-10-03).** The directory cache described here is used only when `ACHATES_SHARED_BUILD_CACHE=1`; the gate and `make t0` do not set it. It had been given an incomplete compile output under a right key by two Gradle builds at once in one checkout, and a fresh worktree restored it (`docs/notes/build-cache-incident.md`). `./gradlew` now runs one build at a time per checkout and the build checks its classes against its sources; the cache stays off until `gate.sh --prove-gradle-lock` has passed in the deep tier and the person turns it on. The numbers below are those of the cache while it was on: with it off, a fresh worktree's first build and test run is what the seed (generation 2, filled by the next passing tier) gives.

**Diagnosis.** A fresh worktree seeds its private Gradle home from `$ACHATES_CACHE/gradle-seed` (build cache entries, generated jars, transforms), yet its first `./gradlew build` took 142 s: in a probe (a `git archive` of the tree at another path, the real seed) 36 tasks came from the cache and **37 ran, among them 8 of the 14 `test` tasks**, those of `generator`, `coverage`, `cli`, `emit`, `ir`, `lift`, `structure` and `value`. These eight have two things in common, both putting the **absolute path of the checkout into the task's cache key**: `systemProperty("achates.spec", spec.asFile.absolutePath)` (the value of a system property is an input of the `Test` task) and `inputs.file(...)`/`inputs.dir(...)` with the default `PathSensitivity.ABSOLUTE`. So a result stored in `wt/M2-budget3` was never found from `wt/M2-budget4`. (The seed was right; the keys were not.)

**Change.**
- `build-logic`: `achates.convention.PathProperties`, a `CommandLineArgumentProvider` whose arguments are `@Internal` (not an input). The test tasks pass their locations in it; the files at those locations stay declared as inputs, by content and **relative path** (`inputs.dir(...).withPathSensitivity(PathSensitivity.RELATIVE)`), which is what decides whether a result may be reused. Done for `frontend/{cli,coverage,ir,value}` and `generator`.
- **`frontend/{emit,lift,structure}/build.gradle.kts` are trusted paths** (`agents/paths.toml`), so the same change there is a patch for the trusted builder: `docs/notes/budget4-trusted.patch` (`git apply` it; 3 files, 31 lines; applies clean at this commit). Until then those three modules' tests (emit 72 s, lift 39 s, structure 29 s of test time) still run in a worktree at a new path. With the patch applied in a scratch copy a fresh directory built in 45 s with all 14 `test` tasks `FROM-CACHE` (probe pD below).
- `settings.gradle.kts`: a **remote directory build cache**, `$ACHATES_CACHE/gradle-build-cache` (the variable `ACHATES_GRADLE_BUILD_CACHE`, which `scripts/gradle-env.sh` sets in the image), pushed and pulled by every build; the local cache of the private home stays first. The directory cache takes no lock and renames an entry into place, so containers that cannot signal each other's locks (the reason for the private homes) can share it. An entry is available to every worktree as soon as one has stored it, with no tier to pass first (the seed is published only by a passing tier). Gradle's own clean-up removes entries unused for a week. `measure-t0.sh` keeps this cache when it empties the others (`--no-seed` empties it too).

**Result** (probes in scratch copies of the tree, the cache directory fresh, no entries; the host at load 5 to 7; `./gradlew build --console=plain`):

| Probe | Tree | What the cache had | Wall | Tasks | `test` tasks from the cache |
|---|---|---|---|---|---|
| before | HEAD (`f1a5a71`) at a new path | the real seed | 142 s | 37 executed, 36 from cache | 6 of 14 |
| A, the fill | the change, 8 modules | no entries | 246 s | 72 executed | 0 of 14 |
| B, a fresh directory | the same | what A stored (the shared directory) | **40 s** | 29 executed, 44 from cache | **14 of 14** |
| C, the fill | the change + the trusted patch | no entries | 311 s | 72 executed | 0 of 14 |
| D, a fresh directory | the same | what C stored | **45 s** | 29 executed, 44 from cache | **14 of 14** |

The 29 tasks that still execute in B and D are the ones Gradle does not cache (jars, `assemble`, the configuration). Neither probe used the seed's entries (the copies had `caches/` and the stamp, not `build-cache-1`), so the hits are the shared directory's.

## 4. `mutation/RunCatalog.java`

- **A verdict is memoized** under the SHA-256 of the entry (every field of it), the code the run reads (the files git lists under `frontend`, `generator`, `lean`, `conformance`, `tests`, `bin`, `build-logic`, `gradle`, the root build files and `mutation/RunCatalog.java`, and the part of `STATUS.md` that the tools read: the milestone, the entries of "Waiting fixtures" and which of their tasks are done, as `review_status` in `scripts/gate.sh` keeps it) and the tools (the JDK, the platform, `lake --version`). It is kept in `$ACHATES_CACHE/mutation/` (`--memo <dir>` to move it, `--no-memo` to run everything). A harness error is never kept. A suite kind's control is kept the same way, and when no entry is to run the CLI is not built, the fixtures are not built and no control runs: a rerun of the catalog does only what changed.
- **`--only a,b` with `--splice <record>`** replaces only those entries' rows in the record's "Mutant Testing" section; the other rows, the date line and the control are as they were, the totals are counted again over all the rows, and a paragraph says which entries were rerun, when, at which commit, with which control (and how many came from the memo, whose Time is that of the run that made them). Entries that were not in the section stay out of it. A record with no table to update gets the whole section, as before.
- Self-test (`java mutation/RunCatalog.java --self-test`, 20 new checks): the key changes with each field, the code and the tools; the hash of the files; the verdict read back as stored (a newline, a bar and a backslash in the detail); a harness error not kept; garbage not a verdict; the `STATUS.md` key (what it holds and what leaves it); the partial section (only the row, the others verbatim, the totals, the note, the order, a second rerun, a record with no table).
- Run on `rt-l2i-high-bits` against the table of M2-T6a's record (`git show M2-T6a:docs/runs/M2.md`, a copy): the first run 130 s (the Lean copy and build, the control `--ops all --profile quick` of 2.2 million rows, the mutant), the second **2.3 s** (`1 of 1 entries come from the memo`); the diff of the record: that entry's row (its Time, 4 s to 10 s) and one new paragraph; the 90 other rows, the totals and the control line unchanged.

## 5. Numbers

All in the agent container: 4 cores with a quota of two (`cpu.max 200000 100000`), 5 GiB, the host shared with other containers (CPU pressure, `/proc/pressure/cpu` avg60, is given for each run; it was between 15 % and 93 % during this task, and **a gate on this container cannot fit its 600 s when the pressure is above about 70 %: it needs 1,000 to 1,500 CPU-seconds and gets 1.4 to 1.8 cores**). Tables: `docs/runs/M2.md`, entry "M2-budget4".

### The cold gate (`scripts/measure-t0.sh --tier gate`, a scratch copy of the tree, every cache but the Gradle seed and the shared build cache emptied)

| | Before (`f1a5a71`) | After, first order (`5be51dc`) | After (`1b9aee2`, the final order) |
|---|---|---|---|
| host: load / pressure at the start; at the end | 3.4 / 15 %; 7.8 / 88 % | 14.9 / 94 %; 23.1 / 92 % | 13.5 / 73 %; 23.3 / 92 % |
| result | FAILED over budget, 604.0 s | FAILED over budget, 603.0 s | FAILED over budget, 602.2 s |
| CPU of the container | 1,083 s | 834 s | 1,058 s |
| install / fixture build / Lake / timed set | 41.6 / 70.0 / 23.4 / 25.0 s | 83.7 / 113.7 / 51.8 / 28.8 s | 43.1 / 136.6 / 22.4 (the timed set last, never reached) s |
| **`gradle build`** | started at 145 s, **cut at 454 s** | started at 245 s, **cut at 356 s** | started at 45 s, **passed in 242 s** |
| `build of generated code` | started at 145 s, cut at 454 s | cut at 356 s | started at 196 s, cut at 404 s |
| conformance, determinism, differential run | never started | conformance 225 s; the others never started | conformance 166 s; the others never started |
| review sets that passed | 9 of 20 | 2 | 4 |

None of the three finished: the container's two cores and the host's pressure make a store-empty cold gate longer than 600 s whatever the order (the CPU the steps need, below, over 1.4 to 1.8 cores for 600 s). What the three show is the order: in the last, the Gradle build, which the five Gradle sets wait for, started 100 s earlier than before and finished, and the prefix is no longer in front of it. The fixture build's 70 to 137 s is the cold compile memo that `measure-t0.sh` empties (a fresh worktree has the store's: 1 s); the differential run was cut by the packages that it waits for (404 s under that pressure). It *starts when they end* in the runs that reached it (below).

**The CPU of a complete cold gate**, from the `cpu` columns of the complete runs of the final tree (the sets at low host load, `warm2A`): the 21 review sets 479, the differential run 346 to 378 (487 in M2-T6a's, with fewer memo hits), conformance 95 to 104, the packages 140 to 209 when none is built (11 to 25 when all are), the Lake build 32 to 40, the determinism check 25 to 30, the fixture build 92 to 98 when its compile memo is empty, `golden` 6, the rest under 15, and the Gradle tests, in the daemon and so not in a column, about 155 to 230 CPU-seconds when nothing is cached: **about 1,470 CPU-seconds for a cold gate with every store empty (M2-T6a: 1,592), and about 1,330 when the shared build cache covers all fourteen test tasks (the trusted patch applied) and the compile memo is warm.** The condition of decision "M2-S3", item 3 (a cold gate above 1,350) is therefore met on the measure's own terms and not met for a fresh worktree on a warm store; the 450 s of a merge's gate on main at load 8 or less is the operator's to read.

### The gate on the worktree and the second run

Runs of `make gate` in `wt/M2-budget4` (a warm store, the tree changing between the rows):

| Run | Tree | Total | Result |
|---|---|---|---|
| 1 | `1b9aee2` | 602.2 s | FAILED over budget only: every step that finished is `ok`; `golden`, `M0-T4`, `M1-S2` and `M2-S1` were started at 570 s and cut, the differential run **started at 67 s** (right after the packages, 33 s), passed in 394 s |
| 2 | the same | 74.9 s | ok (the four cut steps and the timed set run; the rest memoized) |
| 3, a second run in a row | the same | **30.7 s** | ok; 62 rows memoized. 20 s of it were the keys of the 21 review sets (1.1 s each) |
| | after the keys in bash only (`4a7dc99`) and main merged | | |
| 4 to 7 | the merged tree | 601.6 s, 360.8 s, 191.0 s, 601.3 s | FAILED: **`OVER CAP`** on 3 to 6 of M1-S1, M1-T6, M2-T1a, M2-T1d, M2-T1e, M2-T2b, M2-T3b (61 to 108 CPU-seconds against 60), at host load 8 to 12; the same sets measure 26 to 45 in `warm2 A` below, at low host load |
| **warm2 A** (scratch copy of the merged tree; `REVIEW_CPU_CAP_MS` raised in the copy, nothing committed, so that the sets are judged by their steps) | | 601.0 s | over budget only: the differential run cut at 397 s |
| **warm2 B** | | 323.5 s | ok |
| **warm2 C, the second run in a row** | | **8.4 s** | ok, 64 rows memoized (T6a: 50.6 s) |

The caps: the sets that are `OVER CAP` are the ones that `STATUS.md` ("Needs a human") lists since M2-T2b and M2-T5b: their CPU follows the host's load (the same set, the same tree: 36 at load 3 to 5, 65 to 108 at load 8 to 12), so a gate on this container at that load cannot be green; the merge gate has four cores (decision "M2-cores"). No cap is changed here. The tree of warm2 differs from the worktree's by that constant only; in it, the gate passed twice and then ran in 8.4 s.

The queue in the runs that reached the differential run (runs 1, 4 and 7): it started when the packages were built (67 s, 115 s and 78 s into the gate), not after the last review set had its slot (322 s in M2-T6a's run 1). `warm2 A` is the run that showed the flaw of the first cost rule (the last time, not the larger of it and the table): the differential run started at 203 s behind five sets and ran out of budget; the rule was changed and is the one committed.

### The Gradle step of a fresh worktree (`./gradlew build --console=plain` in a new directory, the real seed and shared build cache)

| | Wall | Tasks | `test` tasks from the cache |
|---|---|---|---|
| before (`f1a5a71`, probe above) | 142 s | 37 executed | 6 of 14 |
| **as committed**: five modules path-independent (probe E, after my worktree's runs had stored their results) | **137 s** (BUILD 2 m 4 s) | 32 executed, 41 from cache | 11 of 14; `emit`, `lift` and `structure` run (about 140 s of test time, in parallel) |
| **with the trusted patch** (probes B and D, shared cache stored by another directory) | **40 s and 45 s** | 29 executed, 44 from cache | **14 of 14** |

So the shared cache and the path-independent keys make the first Gradle run of a worktree a hit for everything but the three trusted modules, and **the 3 x faster first run (142 s to 40 s) needs the patch**: as committed the wall time is set by the emitter's tests, which no longer wait behind the others but still run.

### `mutation/RunCatalog.java`

`--only rt-l2i-high-bits --splice <copy of the record>`, twice: 130 s (a Lean copy and build, the control `--ops all --profile quick`, the mutant), then **2.3 s** (`1 of 1 entries come from the memo`, the control too). The second run changes one line of the record (the paragraph that names the rerun and says how many came from the memo). The full catalog (91 entries, 1,132 s in M2-T6a) was not rerun: with a warm memo it takes the time of reading 91 files.

## What is left

- The cold CPU is about 1,470 (1,330 with the trusted patch and a warm compile memo): the review sets (479, the reviewers' files), the differential run (350 to 490), conformance (100) and the packages (140 to 210) are the work, and no step of them repeats work that the same inputs did before. `plan/M3.md` lists the candidates; the packages in one Lake workspace (distinct module names: a trusted change) is the largest that is not a reviewer's.
- `docs/notes/budget4-trusted.patch` for `frontend/{emit,lift,structure}/build.gradle.kts` (builder-trusted, `plan/M3.md`): until it is applied, 140 s of test time runs in a worktree at a new path.
- A step cut by the total budget leaves nothing in a memo (the differential run's per-method memo apart); the next run does it from the start. A gate that is cut twice at the same step gains from the order only.
- `gate.sh --self-test`'s "background steps run at the same time" (two sleeps of 1.5 s under 2.8 s) and `build-generated.sh --self-test` failed once each at host load 17 and passed on the rerun: timing checks that follow the host's load.
