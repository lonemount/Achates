# The generator step ran out of heap (M3-genheap)

Found by M3-T16b (`AFFECTED=1 make deep`): `bin/achates diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed <day> --gen-chunk 25`
died with `OutOfMemoryError: Java heap space` after 771 s in `JsonTree.value` under `Lifter.validate`. The CLI's JVM has the default maximum heap,
a quarter of the container's memory (1.25 GB here, the container's limit is 5 GiB).

## Where the memory went

`DiffUnits.generated` lifts, checks and emits every chunk of 25 programs for each of the three compilers (javac, ecj, kotlinc: about 1,200 chunks
for 9,999 programs) before the first unit is run, and each `Unit` was given the text of its Lean modules (`Unit.modules`), which only
`achates affected` reads. A `jcmd GC.class_histogram` of the run at 1,000 programs showed 153 MB of `byte[]` (the Lean text) in 122,000 arrays and
nothing else of size; the old generation after a collection was 247 MB and growing at about 250 KB a program, so 2.5 GB at 9,999. The collector
spent more and more of the time on it (the lift phase of 1,000 programs took about 250 s, and 77 s with the fix).

## The fix

No heap setting: the units keep what the run needs (the hash of the Lean, the path of the package, the method ids) and read the modules back from the
package that `LeanPackage.write` has already written, when `Unit.modules()` is called (`achates affected` only).
`Unit` has a constructor taking a `Supplier<Map<String, String>>` for the modules; the constructors with a `Map` wrap it, so a fixture's unit is as it was.
`DiffUnits.generated` uses the supplier, `readModules(pkg, names)`.

Retained heap after a collection at 1,000 programs: 247 MB and growing before, a flat 30 MB after (GC logs with `-Xlog:gc`). The run at 9,999 programs
is in `docs/runs/M3.md` and `STATUS.md`.

## The run at 9,999 programs (2026-10-04, seed 20261004, host load 4 to 17 on 4 cores)

`bin/achates diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed 20261004 --gen-chunk 25`, in the foreground of the session
(`JAVA_OPTS=-Xlog:gc:file=...`, default heap; the GC log is `build/deep-logs/m3-genheap-gc.log`, git-ignored):

- The phase that ran out of heap, lifting, checking and emitting 3 x 400 chunks, **finished** (about 2,400 s). Occupancy after a collection: 40 to
  230 MB while it ran (one pause of 433 ms near the end), 65 to 90 MB for the rest; the largest committed heap 1.2 GB; no full collection, no
  `OutOfMemoryError`. Before the fix the same phase held about 250 KB a program and died at 1.25 GB.
- The phase that runs the units (a Lake build of each chunk's package, 4 units at a time) ran for 2,800 s more with the occupancy flat at 65 to 90 MB
  (7,383 collections in all) and **68 of the 1,200 units built** in that time (about 45 s a unit under this host's load).
- **The step was stopped there, not finished.** At that rate the 1,200 units take about 16 hours, more than an agent session (8 h). Nothing in it
  grows, so the heap is not what bounds it any more; the time is. Results are memoized per unit, so a rerun with the same seed (the seed is the day) goes
  through the 68 at once. Whoever runs `make deep` unattended should expect the step to take most of a day on a loaded 4-core host (STATUS "Needs a human").

# Making the step faster (M3-genfast, 2026-10-04)

The person's choice (option A of the STATUS entry): make the step fast without weakening it. Same programs, same seed, same comparisons, same count; a failure
still names one program and method (the unit is one chunk, the result one method, as before). All numbers are from this host, which is shared with other
agent sessions (load average 3 to 20 during the runs, so every wall time below has a factor of about 2 of noise; the CPU seconds are steadier).

## The host has two CPUs, not four

`nproc` says 4, but the container's `cpu.max` is `200000 100000`: two CPUs of quota. The JVM sees 2 (`availableProcessors`), so `--jobs` defaults to
`min(4, 2) = 2` units at a time in this container, not the 4 the first note said. Four `lake build`s at once ran at 1.9 cores of CPU time, and `--jobs 4`
against `--jobs 2` on 100 programs made no difference beyond the noise (two runs each: 460 s and 400 s against 508 s and 421 s, CPU per unit the same). So the
throughput of the step is the CPU seconds it needs divided by 2, and the only way to a faster step is fewer CPU seconds.

## Where a package's time goes (25 programs, javac, `Funs.lean` 576 KB)

| part | wall | note |
|---|---|---|
| `lake build` of the package, clean | 26 s (32 CPU s) | `Funs` elaboration 11 s (profiler: do-notation 3.7, type checking 3.1, pre-definitions 2.6, typeclass inference 2.0); `Funs.c` with clang -O3 13 s; `Bridge`, `Main`, link 2 s |
| `lake build` again, nothing changed | 0.15 s | so "one shared build of AchatesExec" is already so: the 13 `AchatesExec` modules are built once in `lean/.lake`, and each package replays their traces |
| the runs (JVM and model, 139 methods, 41,576 rows) | 4 to 5 s (about 6 CPU s with the process starts: one model process a method, 1,800 for 12 units) | |
| lifting, checking and emitting the chunk | 0.5 to 2 s | |

The fixed costs are about 1 % of a package. The build is proportional to the size of `Funs.lean`, not to the number of packages:

| programs in the package | `Funs.lean` | `Funs` elaboration | `Funs.c.o` | whole `lake build` |
|---|---|---|---|---|
| 10 | 132 KB | 2.6 s | 3.7 s | |
| 25 | 576 KB | 11 s | 13 s | 26 s |
| 50 | 1,126 KB | 28 s | 30 s | |
| 100 | 2,313 KB | 55 s | 56 s | 113 s |

About 45 s of CPU per MB of `Funs.lean`, flat or slightly worse with size (the elaboration is 20 s/MB at 25 programs and 24 s/MB at 100). **A larger chunk does
not help**: 4 times the programs took 4.3 times the build. I left `--gen-chunk 25`. `--jobs`: no gain (above). The one lever on the build itself is the C
optimization level: `Funs.c` compiled at `-O0` takes 1.8 s instead of 12.9 s (`-O1`: 11.6 s), 11 of the 26 s of a package. I did not take it: the model that
the differential runs would no longer be the binary of the gate's builds, and a slower model times out where the 2 s per call is tight (the timeout is a
mismatch, D13). That is the person's decision if the step is ever not to fit.

## The part that grew with the count: a hash of every class file, at every JVM call

`JvmRunner.run` computed `classpathHash(classpath)` (a SHA-256 over every file of the classpath) at every call, to key its own memo entry. The classpath of a
generated unit is the class directory of the whole seed set, 9,999 class files for each compiler. `Diff` already hashed it once per classpath for its own key
and passed nothing on, so each of the 170,000 methods at full count paid for a walk of 10,000 files.
Measured (a loop over `JvmRunner.classpathHash`, warm): 40 ms for the 1,000 files of a 1,000-program set, **280 ms for 10,000**. Scaled to 170,000 calls that is up to
13 CPU hours (the builds are 8.7): the cost of a call grows with the count and the number of calls does too, so it is quadratic. At 1,000 programs the effect
that I measured was smaller than the scaling gives (a rerun with every result missing, 1,038 CPU s before and about 870 after, against 680 CPU s expected from 40 ms
x 17,079 calls), so 13 h is a ceiling, not a measurement; what I measured at full count is the rate below (41 s a unit before under load, 21.4 s after), and the CPU
of a unit at full count, 42 s, is below the 49.6 s of a unit at 1,000 programs (5,955 CPU s over 120 units, with the compile and the lift), so nothing grows with the count now.

Also at every call, twice: `HeapMonitor.codeHash()` opened the jar of the monitor and hashed its classes (about 1 ms).

The fixes (no key changed: the hash is the same function's value, so the memo entries already stored stay valid):
- `JvmRunner.run` takes the classpath hash when the caller has it (`run(classpath, classpathHash, ...)`; `null` computes it as before); `Sides` has
  `jvm(classpath, classpathHash, ...)` with a default that ignores it; `Diff` passes the hash it keeps per classpath for its own key. The assumption is the one
  `Diff` already made for its key: the class files do not change during a run.
- `HeapMonitor.codeHash()` reads once per JVM (the code of a running JVM does not change).
- Tests: `JvmRunnerTest.aGivenClasspathHashIsTheKeyAndTheFilesAreNotReadAgain` (same key as a computed hash; a classpath that is not there is not read when the
  hash is given and the result is stored; another hash, another key), `DiffTest.theJvmSideIsGivenTheClasspathHashTheKeyUses`.

## The part that did not run side by side: compile, lift, check, emit

`DiffUnits.generated` did the three compilers one after the other, on one thread (the compile of a compiler has its own pool): 274 s for 1,000 programs, about
45 min for 9,999. Now the three passes run on three threads (`COMPILING` lets one compile at a time, since each holds the heap of its compilers; the lifting of the
others goes on), and the units are added in the order of the compilers, so the report and the first error are as they were. Nothing in the lifter, structurer,
checker, emitter or IR writer has static mutable state (grep); `Rewrites` counts with atomics. At full count with a cold compile memo: 33 min from the start to the
first build (javac, ecj and kotlinc compile 29,997 sources and lift 1,200 chunks).

## What it comes to

Results at 1,000 programs (seed 20261004, the step's command), unchanged by the change: 17,079 methods, 17,068 pass, 11 not modeled, 0 mismatches, 4,506,341 rows.

| | before | after |
|---|---|---|
| the whole step at 1,000 programs (fresh cache) | 68 min 50 s wall, 5,955 CPU s (user 5,448, sys 507) | not rerun whole |
| the same with every unit built and the JVM and model runs repeated (new input seed; no build) | 658 s, 1,038 CPU s | 368 s wall, about 870 CPU s (the figure holds the 60 s of gradle that built the new CLI) |
| the step at 9,999 programs, steady state, units built per 9.5 min | about 14 (the first run: 68 units in 2,800 s under load 4 to 17, 41 s a unit) | **24, 27, 27: 21.4 s a unit at 2.0 cores, 42 CPU s a unit** |

**Projected total at 9,999 programs: 1,200 units x 21.4 s = 7.1 h, plus 0.5 h before the first build: about 7.6 h on this host's two CPUs when it is as quiet as it was
for these three samples (load 3 to 10), against about 16 h before. At the load of the earlier runs (load 15 and more) a unit took 35 to 49 s, so 12 to 16 h.** The
CPU is the bound: 42 CPU s a unit, 34 of them the Lean build. On a host with four free cores (`--jobs` defaults to 4 there) the same CPU seconds are about 4 h;
I could not measure that here.

I did not run the step to its end: it does not fit in a few hours, and a foreground command here is cut at 10 minutes, so it ran in the background and I read it
every 10 minutes for an hour (80 units built, then stopped; their results are memoized under `build/genfast-cache-3`, which is not the shared cache).

What is left, for the person (STATUS "Needs a human"): the count for agent runs (the step would be 4 h at 5,000 programs on these two CPUs); running it
unattended on the host, where it gets the host's cores; or the `-O0` C build above.
