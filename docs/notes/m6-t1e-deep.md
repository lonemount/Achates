# M6-T1e item 11: lane-T acceptance, gate and affected deep

2026-10-20, builder-trusted. Starting HEAD `909a6705d1106d4044d16ae5e0b3ae678c2189b9`;
main `73f28f544561469d8c8d6d324fc762ad8cbf9f28`.
Implementation and round-2 approval are unchanged by this continuation.

## Preconditions

Item 10 is committed through all four role-separated steps: architect
`aac20c477` / `fe0a0b61b`, reviewer `519cd5410` / `78b009d7d`, clean merge
`11dc3ec3a` and its separate rule-5 STATUS reading `9cfa0cbcf`, validation
`cc472a88c`, reviewer step (d) `32f41e307` / `909a6705d`.
The committed step-(d) record names every affected reviewer set as passing
alone and leaves round 2 approved.

Main is still the merge's second parent. `git merge-tree --write-tree
--name-only HEAD main` exited 0 and named no file, only tree
`3392c434647cb4ecafb647a497ae8a7c1f9446bc`. No further merge or separate
rule-5 commit was needed. The starting worktree was clean.

Resource checks matched before acceptance and again before deep: nproc **4**,
cpuset **0,2,4,6**, cpu.max **400000 100000**, memory.max **12884901888**.
No other test suite or timed workload ran beside these commands in this
session. No CLI override or JVM option environment was supplied.
[Preflight](m6-t1e-deep/preflight.txt);
[deep environment](m6-t1e-deep/deep-environment.txt).

## Acceptance and gate

All commands ran in the foreground, sequentially, from this worktree's root.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test` | PASS, exit 0 | 41.179 |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | PASS, exit 0; all eight selected planting lines `ok` | 134.802 |
| `make gate` (once) | PASS, exit 0; 134 check rows / 111 review sets ok, 19 memoized rows | 647.6 |

The item-7 targeted planting, patch review, golden/evidence checks and
round-2 repair were already committed; their records remain in the earlier
notes and review. This continuation ran the remaining one-per-path acceptance
once. Its snapshot was
`f41f451ffa1e66425c92c7b78769a35d90cdb829ef00510ecdc0438bc3495e22`.
The Java-patch planting lines check apply/compile/dump and do not claim
mutation-suite kills. [Module output](m6-t1e-deep/modules.log);
[planting output](m6-t1e-deep/planting.log);
[planting load](m6-t1e-deep/planting-load.txt).

The gate began at 20:30:32 UTC and exited 0 at 20:41:21 UTC. Its tier wall
was **647.6 / 1800 seconds**, raw CPU **2056.0**, factor **1.00**, judged
CPU **2056.0 / 2400 seconds**, Q4/1. The wall exceeded the 600-second budget,
but judged CPU stayed within its share. Every step completed successfully;
no set exceeded its cap, no wall-limit termination, refusal or red row.
The once-only gate was not rerun.

[Complete gate table](m6-t1e-deep/gate-table.txt);
[complete gate output](m6-t1e-deep/gate.log).
The Gradle native-trace work progressed and finished; no known native-trace
stop occurred.

## Affected deep

Only after that green gate, once, in the foreground:

```sh
DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | tee docs/notes/m6-t1e-deep/deep.log
```

The shell used pipefail and recorded make's exit status. The sole auxiliary
process sampled time and `/proc/loadavg` every 600 seconds; it was stopped
after the foreground command returned. [Load samples](m6-t1e-deep/load.txt)
include the initial and final readings: 20:41:41 UTC, load4.02;
20:51:41 UTC, load7.25; 21:00:57 UTC, load4.42 (one-minute averages).

**PASS, exit 0**, tier wall **1156.0 seconds** (shell wall1156.591),
raw CPU **3294.4**, factor **1.09**, judged CPU **3014.1**, Q4/1.
All **138 check rows / 111 review sets** were ok (81 memoized rows), with
five explicitly skipped rows. The complete table records budget0/limit0
for the deep tier. No budget, cap, count, profile or quiet-probe setting
was changed.

| Deep row | Result | Wall seconds |
|---|---|---:|
| affected `deepTest` | PASS; 7 modules, 49 selection entries, 7 worker files, 87 passing tests; successful complete worker-record verdict | 722.1 |
| affected deep conformance | PASS; 0 of 125 operations affected since main | 0.7 |
| affected deep differential | PASS; 4,536 of 14,340 methods selected, in 63 units; all 4,536 pass | 83.0 |
| generator at scale | skipped `LATER`, not run | — |
| reviewer left-out paths and `--deep` | skipped `AFFECTED` | — |
| near-miss, 50 programs, fresh seed | PASS under javac, ECJ and kotlinc; zero failures | 25.1 |
| mutation analysis | skipped `AFFECTED` | — |
| real-world corpora / proof regression | skipped `M7` / `M8` | — |

The differential checked **19,007,784 rows**, with **0 mismatches,
0 JVM timeouts, 0 model timeouts, 0 crashes, 0 unmodeled methods,
0 errors, 0 model rows not run, and 0 stopped batches**; 4,221 methods
were memoized. Near-miss seed **1792530032**: 150 exact-code rejections,
5,316 accepted controls/support methods, zero memoized compiler variants,
zero failures. The affected Gradle selection's detailed worker verdict
follows the repository's `docs/testing.md` section 7 rule; passing Gradle
alone was not taken as sufficient.

[Complete deep table](m6-t1e-deep/deep-table.txt);
[complete deep output](m6-t1e-deep/deep.log).
No red row or rerun. The scale generator was held out as required; the
ordinary generated packages selected by the affected differential did run.

## Completion

M6-T1e moved from Tasks in progress to Done this milestone, with its earlier
step records retained there as history. No source, fixture, golden, patch,
comparison, promise, governance, review file or run record was edited in
this continuation. The existing approved review remains unchanged.
The operator's finish is next; no push or operator action was performed.

After the final STATUS edit, the exact required foreground command ran once:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

PASS, exit 0, wall **0.462 seconds**, no failure or native-trace stop.
[Warm-up output](m6-t1e-deep/completion-warmup.log).

Explicit foreground `make t0`: **PASS, exit 0**, all rows ok;
wall **6.7 / 180 seconds**, C **8.3**, f **1.00**, judged **8.3 / 240 CPU
seconds**, Q4/1. No affected fixture or differential result; 1,397 valid
fixture files, zero lint errors. [Full T0 output and table](m6-t1e-deep/completion-t0.log).

The ordinary pre-commit hook still decides the completion commit; it is not
bypassed. Its output is captured under the ignored build directory as
`build/m6-t1e-completion-commit.log`. No additional STATUS edit follows the
recorded warm-up.
