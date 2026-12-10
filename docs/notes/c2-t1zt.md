# C2-T1zt deep test heap

2026-11-30, builder, branch `C2-T1zt` at base `bd7e9262d`, lane L
(cores 8–11, 16 GiB), Temurin 21.0.12.1+1 and Gradle 8.10.

## Reproduction

C2-T1l's `deeptest` used C2-T1j's command through `scripts/deep-verdict.sh`.
Gradle Test Executor 13 failed with `java.lang.OutOfMemoryError: Java heap space`
and reported `ExtractionMemoTreeTest` as one skipped test in 188.9 seconds.
The other modules passed.

The root Gradle warm-up (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`)
exited 0 in 306 seconds. `bin/achates fixtures build --out build/fixtures`
exited 0 in 3 seconds with 2,415 units built and zero errors. The built tree
contained 4,884 files with 4,830,868 payload bytes. The checked-in expectations
include 2,328 IR documents, 2,328 manifests and 16,587 Lean files.

The focused reproduction used the same `deepTest` task, Serial collector,
tiered compiler and 512 MiB worker heap, with the Gradle filter selecting
`achates.cli.ExtractionMemoTreeTest`. An init script enabled the `STARTED`,
`PASSED`, `SKIPPED` and `FAILED` test log events. The first measurement attempt
passed `-Xlog` at startup and the lift verifier refused the argument. The
recorded reproduction configured logging dynamically with
`jcmd <worker-pid> VM.log output=file=<absolute-log-path> 'what=gc*,gc+heap=debug' decorators=uptime,level,tags`.
`jcmd <worker-pid> VM.flags` confirmed `MaxHeapSize=536870912` and `UseSerialGC`.

```text
./gradlew --console=plain :frontend:cli:deepTest --tests achates.cli.ExtractionMemoTreeTest --init-script build/C2-T1zt/stock.init.gradle
BUILD FAILED in 1m 13s (exit 1)
ExtractionMemoTreeTest: tests=1 skipped=1 failures=0 errors=0 time=71.801s
Gradle Test Executor 3: Caused by: java.lang.OutOfMemoryError: Java heap space
[71.227s] GC(728) Pause Full (Allocation Failure) 494M->494M(494M)
[72.023s] GC(735) Pause Full (Allocation Failure) 494M->494M(494M)
[72.239s] GC(737) Pause Full (Allocation Failure) 494M->212M(494M)
```

The test's executor reproduced the skip and the heap failure with only this
method selected. Serial GC reported 494 MiB of usable capacity at saturation.

## Cause and repair

A second run used the same task and observations with a temporary
`maxHeapSize = "768m"`. `-XX:ActiveProcessorCount=18` gave the worker the
release run's processor count. The extraction pool therefore used its cap of
eight threads on the four-core lane. Periodic `jcmd <worker-pid> Thread.print`
samples identified the phase of the test.

```text
./gradlew --console=plain :frontend:cli:deepTest --tests achates.cli.ExtractionMemoTreeTest --init-script build/C2-T1zt/measured.init.gradle
BUILD SUCCESSFUL in 1m 38s (exit 0)
ExtractionMemoTreeTest: tests=1 skipped=0 failures=0 errors=0 time=97.539s
[61.711s] GC(475) Pause Full (Allocation Failure) 742M->674M(742M)
[81.214s] GC(558) Pause Full (Allocation Failure) 742M->595M(742M)
[81.550s] GC(559) Pause Full (Allocation Failure) 742M->211M(742M)
[97.846s] GC(649) Pause Full (Allocation Failure) 698M->600M(742M)
```

The highest observed post-full-GC occupancy was 674 MiB during the first
pack comparison. The test holds the fresh and memoized extractions for the
byte and parsed-IR comparisons, and it holds both pack results for the pack
comparisons. The worker stack was building the memoized pack plan at 59.085
and 64.449 seconds. The 384 MiB drop after the first comparison shows that
its working objects became collectible. At 86.221 seconds the worker was
planning packs for the read-back comparison. The evidence points to the
working set of comparing the whole corpus. Both comparisons exercised the
same complete fixture tree. C2-T1zb applies its size limits to the input
shapes and treats the number of programs separately. [C2 size rules](../../plan/C2-tasks.md)

With 768 MiB configured, the measured live peak left only 68 MiB of usable
heap for transient allocations. The final Gradle setting reserves a maximum of
1 GiB for `:frontend:cli:deepTest`, giving the existing comparison room for
those allocations and the full suite.

## Acceptance

```text
./gradlew --console=plain :frontend:cli:deepTest --tests achates.cli.ExtractionMemoTreeTest --rerun --init-script build/C2-T1zt/stock.init.gradle
BUILD SUCCESSFUL in 1m 20s (exit 0)
ExtractionMemoTreeTest: tests=1 skipped=0 failures=0 errors=0 time=46.925s
[36.298s] GC(456) Pause Full (Allocation Failure) 989M->660M(989M)
```

The test worker reported `MaxHeapSize=1073741824` with the checked-in Gradle
setting and the lane's default processor count. The cgroup's `oom_kill`
counter stayed at zero for the isolated runs.

```text
bash scripts/deep-verdict.sh :frontend:cli -- --rerun
BUILD SUCCESSFUL in 7m 11s (exit 0, wrapper wall 432s)
deep verdict: modules=1 entries=7 files=1 passing-tests=7 exit=0 -> ok
```

The CLI's seven deep tests executed with zero skips, failures or errors. The
memo-tree test finished in 44.685 seconds within the suite.

The root Gradle warm-up from `scripts/gate.sh` exited 0 in 193 seconds.

```text
make t0
total ok wall=7.2 budget=60 limit=180.0 C=10.4 f=1.00 judged=10.4 Q=4/1 S=240.0
```

The cold worktree had no compiled `AchatesProof` modules. The gate's Lake
command (`bash scripts/lake.sh build AchatesExec AchatesProof conformance`)
completed all 434 jobs in 906 seconds before the single gate run.

```text
make gate
review fixtures: M5-T10b-port                FAILED (1)          0.6     82.9      0.5
total FAILED wall=1723.4 budget=600 limit=1800.0 C=6104.2 f=1.16 judged=5253.2 Q=4/1 S=2400.0 (wall over the budget)
```

The gate exited 2 after `M5-T10b-port` received `No space left on device`
while creating and indexing its scratch checkout. The Gradle build passed.
The gate cancelled `proofs`, `M4-T2a` and `M6-flake7`. This is an environment
failure outside the CLI repair. [Lane L gate table](../runs/C2.md#c2-t1zt)

The pre-commit `make t0` rerun exited 0.

```text
total ok wall=6.8 budget=60 limit=180.0 C=9.5 f=1.00 judged=9.5 Q=4/1 S=240.0
```

On 2026-12-01 the lane T gate passed all 229 checks, including
`M5-T10b-port`. It exceeded only the aggregate CPU budget and counts under
`CLAUDE.md`. [Lane T gate table](../runs/C2.md#lane-t-gate-rerun)

## Raw evidence

Logs are under `build/C2-T1zt/`. The init scripts there contain the temporary
settings and `measure.sh` enumerates the test worker and configures its GC log.

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `stock.log` | 7,556 | `64486b0f27408a2cc73a3830d06609e9ba644ae8780ec5e6ab18ca057f3cd7d9` |
| `stock.gc.log` | 2,371,077 | `555cece8d1ecc8a0e36d89b91922956fd071649d76062a1f30984d477cf6fb54` |
| `TEST-Gradle#20Test#20Executor#203.xml` | 2,505 | `bda3e973038eb08f9982b4b432e027e644fe30aa7b51ad89582ddc26b5ff1e88` |
| `measured.log` | 7,202 | `d8013fc7eed41f8505e2b52de1acdf554ee87d6c85e95b187b5ab4ef7df4ca07` |
| `measured.gc.log` | 2,040,108 | `649a15130ae24fa6235caa61329e9bc1a34e26c6e3a4eddcee9a10a7eb52efc7` |
| `measured.attach.log` | 12,039 | `6d6562004d007f45effdee0d3123b4c2b85e8e1aa1bd746391ec990667b1daa5` |
| `focused.log` | 7,210 | `da0f3962267821cf6a4414ce1ef982381a7e4a6700a6eb2cf92a6e72e19546f3` |
| `focused.gc.log` | 1,684,259 | `e369b031926160057bc4f1d7b519c1dca936b275e5c6889dd711d8f33503125a` |
| `cli-deep.log` | 7,099 | `37873a8c2350acd1c0bc97f9f63a989b10af7f5cf1e1fc128312ad74e0f47c2a` |
| `t0.log` | 2,558 | `7c7c5947904d742ab66eb25a2345730e13cbfc054384b86579dda4276bb6a105` |
| `gate.log` | 3,973,712 | `0f13651c235834138c9f8f48acfc1bd2ec2a8e0620e26444eddd7beb43177e5d` |
