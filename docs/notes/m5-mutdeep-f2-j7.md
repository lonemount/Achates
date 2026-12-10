# M5-mutdeep-f2, step 1: J7's roots, and the sweep (architect, 2026-10-14)

Evidence for the third note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`) and the decision "M5-mutdeep-f2, step 1, J7's roots and the sweep". Read on the branch's head `7c4498ba`. Probes: `m5-mutdeep-f2-j7/probe.sh` (12.0 s) and `m5-mutdeep-f2-j7/probe-r2.sh` (22.7 s, cold), each run once more after its last edit; outputs `probe.out` and `probe-r2.out` beside them. Both write only beneath a new scratch in `build/` and two new directories beneath `/tmp` and `/var/tmp`, removed at their end. No Gradle run in the checkout.

## The stop

The builder stopped at `2d88ad79` (recorded at `7c4498ba`). J7 says a module test's scratch is under `/tmp`, its listings those of `/` and `/tmp`, and the domain's code does not change. The helper refuses an owner beneath `/tmp` (`mutation/NativeDomain.java`:150). With `--tmp` it refuses a denial beneath `/tmp` (:153) and a store beneath `/tmp` (:154). The builder's two diagnostic launches (`m5-mutdeep-f2-domain-data/j10-S-resume/J7-*`) show both refusals. Both are item 9's protections.

## What the helper lists, read on the head

- `NativeDomain.reads` walks from `/`. For each entry it resolves the real path, then:
  - beneath a denied path: withheld;
  - an ancestor of a denied path: listed in turn;
  - anything else: one read grant, opened `O_PATH`.
- So it lists `/` and every proper ancestor of each denied real path, and nothing else.
- The owner (`--scratch`) is resolved (a `stat`), checked, and opened `O_PATH` for its write grant (:163). The store (`--store`) is resolved and compared. Neither is listed.
- T1 agrees. Five domain runs of `MutationDomainTest` each opened `/`, `/home`, `/home/wenye`, `/home/wenye/projects`, `/home/wenye/projects/codetrans`, the main checkout's root, its `wt/`, the worktree's root and its `build/` (flags 0: the JDK opens a directory `O_RDONLY`, then `fdopendir`).

## Four placements of a case's roots (`probe.sh`)

The unchanged helper (`a62cf740…`), compiled as `MutationDomainTest` compiles it, traced by the branch's own `NativeTrace`. A row counts a directory that the helper's process opened without `O_PATH`, other than `/proc` and `/sys`.

| placement | the helper lists | `--tmp` | with no domain at all, `ln` and `rename(2)` between owner and store |
|---|---|---|---|
| L0, as built: every root beneath the checkout's `build/` | 11: `/`, `/home` to `/home/wenye/projects/codetrans`, the main checkout's root, `wt/`, the worktree's root, its `build/`, the test's two directories | runs | linked (one mount) |
| L1, J7 as written: every root beneath `/tmp` | none: exit 2 at :150 | — | — |
| L2, split: the owner beneath `build/`, the store and its denial beneath `/tmp` | 4: `/`, `/tmp`, the test's two directories | exit 2 at :153 | both refused, "Invalid cross-device link" |
| L3, one new directory beneath `/var/tmp`, every root in it | 5: `/`, `/var`, `/var/tmp`, the test's two directories | runs | linked (one mount) |

- Mounts: the checkout is a bind mount (`/home/wenye/projects/codetrans/achates`). `/tmp` and `/var/tmp` both lie on the container's root overlay.
- So under L2 a hard link or a rename between the owner and a denied path crosses a mount. The kernel refuses it with `EXDEV` before any security hook runs, with or without the domain. Such an attempt shows nothing of the domain.
  - The attempts that touch both roots: `DomainProbe`'s "hardlink denied to scratch", and `DomainLines transfer`'s "denied rename in" and "denied rename out". `Files.move` falls back to copy and delete across mounts, so a move then exercises other rights than a rename's.
- Under L3, `MutationDomainTest`'s four cases, each run as the test runs it with the unchanged helper, `DomainProbe` and `DomainLines`:
  - the driver: exit 0, "domain: abi 6", "38 attempts match", the queue line;
  - the temporary grant: `refused` without `--tmp`, `made` with it (the `--tmp` run keeps its denial);
  - transfer: "14 refused, 0 allowed", both files unchanged;
  - the three stops: exit 2 (descriptor 0; scratch in the store; scratch `/tmp`);
  - the denied spellings: 3 refused.

## Item 15's K0 inside a domain with no `/tmp` grant (`probe.sh`, last section)

The gate's `tree_versions` (`scripts/gate.sh`:197) runs `java -version` and `javac -version` for real when K0 sources the gate. Inside a domain with no `/tmp` grant, both print the same bytes as outside and exit 0 (SHA-256 `4631feea…` both ways). HotSpot runs without its `/tmp/hsperfdata_*` file and prints nothing about it. The other functions K0 runs for real make their temporary files with `mktemp` under `TMPDIR`, or beneath the copy's own store directory (:997, :1458).

## R2's directory, and its action on this build's settings

- The Test task's temporary directory on the pinned Gradle 8.10 (`probe.sh`, a private project): `test` gets `<project>/build/tmp/test`, `gateTest` gets `<project>/build/tmp/gateTest`. The default working directory is the project directory, and there is no system property and no JVM argument. For the CLI that means `frontend/cli/build/tmp/test` and `…/gateTest`, inside the checkout, not `/tmp`.
- The test JVM's `java.io.tmpdir` stays `/tmp`. T1 records 49,015 opens beneath `/tmp/junit-*`.
- `probe-r2.sh`: a private Kotlin-script project with this checkout's `gradle.properties` (configuration cache and build cache on). Its task empties a directory first, then writes its output:
  - the path captured when the task is configured: first executed; repeat `UP-TO-DATE`; planted input executed; restored `FROM-CACHE`;
  - a file put beside the emptied directory, beneath the task's temporary directory, is still there after an executed run. Gradle keeps that directory's content between executions;
  - the same action written through `Task.project`: the build fails ("invocation of 'Task.project' at execution time is unsupported").
- T1: no open with a write flag beneath `frontend/cli/` outside `build/` (0 of the run's opens). On `main` the tests' working directory receives no file, so nothing there is read stale today.

## Other readings for the sweep

- `NativeTrace.OPTIONS` (`mutation/NativeTrace.java`:14) sets `PTRACE_O_TRACEFORK`, `VFORK` and `CLONE`, so every descendant of a traced process is the same tracer's. A process has one tracer, and T1's `PTRACE_TRACEME` failed with errno 1.
- `TraceKinds.kind` (`mutation/TraceKinds.java`:29 and :30) returns `directories` for any directory before any path rule.
- `LeanBuild.LIBRARY_TARGETS` (`frontend/cli/src/main/java/achates/cli/LeanBuild.java`:80) are `AchatesExec` and `AchatesExec:static.export`, built at :92.
- `RuntimeKey.of` walks `lean/AchatesExec` and `Hashes.leanSources` walks `lean/Conformance`. Both are declared directories.
- `:frontend:cli`'s deep-tagged tests take no store from the environment:
  - `ExtractionMemoTreeTest` makes its own `MemoCache` in its temporary directory;
  - `GeneratedKotlinTest` and `GeneratedArraysTest` use none.
- The CLI's tests resolve no file against the working directory: their relative `Path.of` arguments are names only. `FixturesCommand.findRoot` stats upward for `versions.toml`.
- `MutationChangedPathsTest` (K (b)'s cases) runs on stand-ins in its temporary directory and reads only `mutation/ChangedPaths.java`.
