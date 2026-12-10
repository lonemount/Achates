# M5-mutdeep-f2: a listed line's JVM whose code cache fills under the short flags

Architect, 2026-10-15, on `272566f0`. The evidence for the twenty-third note of 2026-10-15 to the fourth amendment
(`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, a listed JVM whose code cache fills"). The probe is
`m5-mutdeep-f2-codecache/probe.py`, and its output is `m5-mutdeep-f2-codecache/probe.out`. It runs in under a second under
its usage line's `env -i`, its scratch beneath `/var/tmp`. It starts no achates command and no Gradle, and opens no store.

## 1. The stop

The builder's fresh acceptance on `7c8e1832` stopped in K (d) at K4's line 4 (`m5-mutdeep-f2-k4-codecache-stop.md`).

- The line is B's listed smoke differential over F, with a fresh `S_B` and the gate's `JAVA_OPTS`: `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`.
- It exited 0 with a passing report.
- Its stdout began with HotSpot's code-cache block, and its stderr held the VM's two warning lines.
- KRows stops on the first line it does not know (`KRows.java`:71). So K (d) ended with exit 2 before K4's comparison.

The builder filtered nothing, changed no flag and ran nothing again. The person's interim rule (CLAUDE.md on `main` since
`311e68ef`, decision "C1-codecache", option (A)) is for tiers only.

## 2. The class

A JVM that a line of f2's own measurements starts under the short flags fills its code cache. `-XX:TieredStopAtLevel=1`
means C1 alone, so the JDK reserves one heap of 49,152 KiB (`docs/notes/m5-t8-codecache.md`; decision "C1-codecache"). The fill
shows in three ways:

- **(m1)** HotSpot's block, printed once per JVM when the cache first fills. On stdout it is the unified-logging pair and the
  summary, six lines:
  ```
  [8.785s][warning][codecache] CodeCache is full. Compiler has been disabled.
  [8.785s][warning][codecache] Try increasing the code cache size using -XX:ReservedCodeCacheSize=
  CodeCache: size=49152Kb used=49151Kb max_used=49151Kb free=0Kb
   bounds [0x000073cb9c800000, 0x000073cb9f800000, 0x000073cb9f800000]
   total_blobs=20963, nmethods=19944, adapters=938, full_count=1
  Compilation: disabled (not enough contiguous free space left), stopped_count=1, restarted_count=0
  ```
  On stderr it is `warning()`'s pair: `OpenJDK 64-Bit Server VM warning: ` followed by each of the first two lines' texts.
- **(m2)** A `VirtualMachineError` where a later allocation fails ("Out of space in CodeCache for adapters"). The tool turns it into
  something of its own:
  - kotlinc's compile problem: the differential's "do not compile" and exit 1, as in M6-P1-f1's t0 (decision "C1-codecache");
  - an `InternalError` out of `FixtureBuild.build`, exit 1 (the twenty-first note's probe b);
  - a typed crash, for the lifter (M5-F3b-f3).

  In a Gradle test JVM, Gradle's listener can report it as `<skipped/>` (decision "C1-codecache", from M5-T1b's finding).
- **(m3)** A slower run, the compiler disabled for the rest of it.

The fill belongs to one JVM's run: its timing, and what its store already holds (a kept compile needs no kotlinc). It does not
belong to the code being compared, since the JIT never changes what Java code computes.

**Where the class reaches** (K (d) at `272566f0`). In `KSteps.command` (:86), only gate-listed calls with flags get `JAVA_OPTS`.
- *Inside the class:*
  - Λ_W's 13 word lists that carry the gate's flags (K (d)'s `Lambda-W.tsv`): lint, the build and golden over F, N59's list
    line, the smoke and quick differentials, `coverage`, `licenses check`, the self-test, quick conformance,
    `jdk-closure --check`, `near-miss` and evidence. They run in K1 (A, cold `S_A`), K2 (B, warm `S_AB`), K4 (B, cold `S_B`) and
    A's second K1 (cold).
  - The JVMs those lines start themselves, which inherit `JAVA_OPTS`, such as the self-test's checks.
  - The Gradle test JVMs of T, S and the forced I6 measurement, which get the convention plugin's flag.
- *Outside the class:*
  - Λ_R's lines, K3 and K5 (`new KSteps.Call(false,"",…)`), the preparations and the cold builds, and the overlay passes. All of
    these take `environmentForOwner` and no `JAVA_OPTS`.
  - Λ_W's two deep lines (no flags).
  - The `jvmrun` workers (4,228 KiB at most).
  - Step 4's lines and the deep line, which Ч4 holds outside.

## 3. Measured

**m, the records** (the probe's part m). f2's retained streams of listed JVMs are 203 Gradle logs, 151 stdouts and 128
stderrs. HotSpot's message `CodeCache is full. Compiler has been disabled.` is in:

| record | where | the run |
|---|---|---|
| `K-d-m5-f2-yusha-K-full.y78yBF22/K4/line-4/` | stdout's block and stderr's pair | exit 0, a passing report (the stop) |
| `yusha-acceptance/T-series/base/gradle.log.gz` | `gateTest`'s JVM, 125.687 s | BUILD SUCCESSFUL; T passed |
| `delta-acceptance/stopped-T5-series/T1/gradle.log.gz` | `gateTest`'s JVM, 125.810 s | BUILD SUCCESSFUL |
| `j10-Omega/O1/gradle.log.gz` | `test`'s JVM, 17.054 s | BUILD SUCCESSFUL |
| `j10-X/repaired-base-stopped/gradle.log.gz` | a test JVM | BUILD FAILED on `MutationNativeTraceTest`, a tracer case of its own, not on the fill |

The seventh hit is K (d)'s own STOP line quoting the first. So none of the five fills recorded in f2 changed a result.

**r, the stop under the rule** (part r). On K4's line 4 the block is stdout's first six lines, whole and consecutive, and stderr
holds the pair, whole. Ч1's prototype removes them and records:
- `at 8.785`;
- `used 49151`, `max_used 49151`, `free 0`;
- `total_blobs 20963`, `nmethods 19944`, `adapters 938`, `full_count 1`;
- `stopped 1`, `restarted 0`.

KRows itself (`mutation/KRows.java`, compiled in the scratch) then reads B's report. It equals A's K1 line-4 report exactly
(`KRows.Report` equal): 31 units, 4,353 methods, 197,544 rows, zero mismatches, limits and crashes. KRows on the record as it is
stops at "unexpected report line". So under Ч the stopped line's record is a pass, with the fill recorded.

**Merged streams.** Where Gradle writes a test JVM's stdout and stderr into one console log, the block interleaves mid-line.
Base T's log, lines 4222 to 4229, reads:

```
[125.687s][warning][codecache] CodeCache is full. Compiler has been disabled.
OpenJDK 64-Bit Server VM warning: [125.687s][warning][codecache] Try increasing the code cache size using -XX:ReservedCodeCacheSize=
CodeCache is full. Compiler has been disabled.
CodeCache: size=49152Kb used=49150Kb max_used=49150Kb free=2Kb
```

`warning()`'s prefix and its message reach the log apart. So the exact shape is matched only on separate streams, as K (d)
writes each line's. Gradle's logs are read only for the message (Ч5, Ч6).

**A stand-in did not fill.** These were scratch runs beneath `/var/tmp`, not kept: their output is in section 8.
- A class of 50 methods of about 7 KB of bytecode each was loaded through many class loaders, its methods C1-compiled under
  the exact flags.
- Methods called once, their loaders dropped: the cache never filled (400 loaders). The collector unloads them as they go cold
  (JDK 21's `UseCodeCacheFlushing`).
- 64 loaders kept, every method called in every round for 150 s: a peak of 38,311 KiB.
- 128 loaders: 44,367 KiB, 90.3%.
- 128 loaders, with 4,096 methods of distinct signatures linked at the plateau (4,096 new adapters): 44,254 KiB, and no fill.

C1-codecache's measured cold peaks of the tool are the same 90.1% (`fixtures build` 44,281 KiB, the smoke differential 44,263).
So the cache sits at a plateau, and a fill is a race of compilation and adapter allocation against the collector's unloading.
Nothing a case controls orders it. A rule under which a fill makes a line fail would make a pass require that race not to
happen, the eighteenth note's class.

**p, the plants** (part p). They are applied to the prototype on the record's own bytes:
- *Removed:* p1 (the record), p2 (the block between two report rows) and p3 (after the last line). In each case 35 report
  lines are read.
- *Nothing removed, the line marked:* p4 (`size=49153Kb`), p5 (a line missing), p6 (two swapped), p7 (twice), p8 (mid-line),
  p9 (a row inside it), p11 (the message alone) and p12 (two times unequal). KRows would stop as today.
- *Not marked:* p10 (an extra line without the message) and p15 (a segmented heap's line). Each is as today.
- *stdout's block removed, stderr's lines left as they are:* p13 (stderr's pair split by a protocol line) and p14 (no stderr pair).
- *Marked, nothing removed, stdout read as today:* p16 (the message on stderr only).

Ч2's table, as the probe prints it: a passing reading is a pass, recorded where either side is filled. A reading that does not
pass is inconclusive where either side is filled, and red on the rerun. With neither side filled, it is as today.

## 4. The rules

Ч1 to Ч8 and their rows are in `plan/M5-tasks.md`, the twenty-third note. In short:
- **Ч1:** one recognition before every reader. It removes only the exact block (and stderr's pair, where that is exact) and
  records it. A line is *filled* when either stream holds the message anywhere.
- **Ч2:**
  - (a) A filled line passes when its reading and its comparisons pass, the fill recorded.
  - (b) Anything else is inconclusive, never a pass and never red.
  - (c) A line with no side filled is judged as today.
- **Ч3:** the rerun is N47's `--rerun`. On it, a filled line that does not pass is red and goes under "Blockers".
- **Ч4:** step 4's lines and the deep line start with none of the four JVM option variables set.
- **Ч5:** a Gradle measurement that does not pass and whose log holds the message starts again from its beginning, once.
- **Ч6:** base T is an unfilled run.
- **Ч7 and Ч8:** NOT CLAIMED, each with its cost.

**Why a filled line that passes is a pass.** The fill changes how one JVM ran the code. Its errors are VM errors like a
`StackOverflowError`, which every pass without a fill already relies on the tool to report as a non-pass:
- the memo keeps only successful compiles;
- `fixtures build` exits 1 on any compile error (`FixturesCommand.java`:213);
- the differential exits 1 when the generated programs do not compile (`DiffUnits.java`:453);
- the lifter's VM errors are typed crashes (M5-F3b-f3);
- E1.

Every output a passing line leaves is one its computations made and its reading passed. So the store walks are judged as now.

The one gap is Ч8: an untrusted site that turns a `Throwable` into a value equal to the other side's. Decision "C1-codecache"
says those sites are not audited (kotlinc's catch is one, and C1-codecache-f1 takes it away). The gap is the same for every VM
error with or without a fill. Failing every filled line instead would not close it. It would only make the pass wait on the race.

## 5. The sweep

Every reader of a listed JVM's stdout or stderr in f2, at `272566f0`, with what the block does to it today:

| reader | place | today | under Ч |
|---|---|---|---|
| KRows, `diff` and `conformance` | `mutation/KRows.java`:30 to :101 (:71) | stops at the first unknown line (the stop) | Ч1 first; Ч2 |
| KRows, evidence | `KRows.java`:103 | lenient: reads its two summaries and skips other lines, so a filled evidence line passes unrecorded | Ч1 records; Ч2 |
| KReads | `mutation/KReads.java`:41 | skips lines that are not protocol lines; stderr's pair is skipped, but a pair split around a protocol line drops a record: red ("result not shown read") | Ч1; the mark makes that red inconclusive |
| K (d)'s closing reader | `KSteps.java`:72 | the closing record must be the last line: a block after it is a stop | Ч1 removes the block first |
| the pass's closing reader | `KPass.java`:114 | the same | the same |
| RunCatalog's `closing`, through `captured` | `RunCatalog.java`:4985 | the same, as a harness error | the same where K (d) or the pass reads it; elsewhere Ч4 or Ч7 |
| Ш2's `mask` and `sameLines` | `KSteps.java`:149, :159 | compares whole streams: a block on one side is red | Ч1 removes it on both sides; Ч2 |
| `readingExit` and E1's exit check | `KSteps.java`:146, :98 | a stop | Ч2 (b) where filled |
| lines judged by exit only (build, golden, N59's list line, the self-test, `near-miss`) | `KSteps.command` | the streams are not read: a fill is invisible, and an exit 1 by the fill is red | Ч1 records; Ч2 |
| `sameRows` (K2, K4, A's second K1) | `KSteps.java`:137 | red on any difference | Ч2 (b) where either side is filled |
| the rows files | `KSteps.command`, after KRows | written from the report | written from the reading |
| K5's last line, `has(…)` and the witness judgment lines | `mutation/K5.java`:58, :85, :102, :103, :130 | E_D, outside the class | Ч1 applies, finding nothing |
| the pass's control lines | `KPass.java`:73, :91 to :105 | E_D, outside the class | Ч1 applies |
| the pass's acceptance line | `KPass.java`:125 to :129 | the caller's environment; `mutation-snapshot` rows read by prefix | Ч4's check first |
| T's model | `mutation/TestReads.java`:17 | reads only `ACHATES_GRADLE_READ` rows: a split row is a stop, a lost one adds red, never a pass | Ч5, Ч6 |
| T's exit | `TestReads.java`:163 | a failed forced run is a stop | Ч5 |
| CompareTestReads | `mutation/CompareTestReads.java` | Z4 | Ч6 (base T unfilled) |
| S's judge | the builder's `S-bindings/run.sh`:29 to :35 | anchored `> Task` lines and `BUILD SUCCESSFUL`: a split task line fails the row | Ч5 |
| I6's reader | the builder's driver, the XML | counts failures, errors and skips (a `<skipped/>` by the fill fails it) | Ч5 |
| RunCatalog's readers in the self-test's children | `RunCatalog.java`:1051, :2350, :4985 | a child's fill can fail a check; the self-test then exits 1 | Ч7 (NOT CLAIMED as a fill unless the line's own streams carry the message) |
| RunCatalog's readers in step 4's lines and the deep line | the same | an `Error` root is F4, never a catch | Ч4 keeps them outside |

**Checked, not members:**
- `TraceRecord` and `TraceKinds` read the tracer's own record files.
- K0's listings, `GateListing` and `RouteComparison` read the gate's own scripts and printed tables, not a JVM's report.
- MutationAcceptance reads the runner's JSON files.
- `key-check.sh` and step 2's checks run without the short flags.
- K (d)'s own stdout and stderr (`KRun`) are K's records, not a listed line's.

## 6. Where K (d) starts again

K (d) starts again from K0, in a new scratch, and does not resume at K4.
- The existing rule "never resume a stopped series" applies. K4 compares B's lines with K1's baseline and K4's store with
  `S_A`. A resumed K4 would read both as state another process made, under a script without Ч (P42).
- The head moves. Ч is a change of `mutation/` and of the CLI's tests, which R1 declares as the tests' inputs. So the acceptance
  runs again from its step 1 on the commit holding Ч, as after Ш and Ю.
- The stopped K (d) is not Ч's first run. Under Ч its K4 line 4 is read, and passes (section 3, r).

## 7. C1-codecache-f1's order (the person's), not asked

C1-codecache-f1 is built and approved (`C1-codecache-f1`, `20eb0c66`). It merges after C1's step 3, and step 3 starts after
f2's merge (`plan/C1.md`, "Amended at M5-F3b-f3").

**What moving it before f2 would save.** Under Ч a fill costs nothing unless it meets a line that does not pass.
- In f2's records, one of the five did: the stopped base in `j10-X`, which failed for a cause of its own. Under Ч5 it would have
  been inconclusive, and the run again would have shown that cause. The other four would pass, recorded.
- Elsewhere, two of the three recorded CLI fills did: M6-P1-f1's t0, and the twenty-first note's b. The third, that note's dump
  line, did not.
- The cold short-flag lines of one K (d) met one fill in two smoke differentials here.
- So an inconclusive K (d), and one more K (d) (here 5,125 s to K4 alone, on four cores), is likely in a minority of
  acceptances. A red needs two in a row.

**What moving it would cost.** It would come before C1's step 3, which decision "C1-codecache", item 3 ruled out. Its diff
changes `frontend/fixture` and the CLI's `Main`. Whether that moves a result key step 3 reads from step 2's store is not
measured: f1's notes record compile keys only. And f2's merge base and A would move.

The saving is small, and the cost reaches the person's order of step 3, so it is not asked. If Ч3's red happens, its entry
under "Blockers" puts the order to the person with that measurement.

## 8. Runs

- The probe, in three forms, under `env -i`, each in a new scratch beneath `/var/tmp`, removed. The first two printed the
  host's 20 CPUs where the container has 4, and gave two plants (p10, p15) the record's stderr, whose pair marked them. The
  third is `probe.out`.
- Four stand-in forms, scratch beneath `/var/tmp`, removed, output not kept:
  - methods called once (about 6 min, ended by its own print mode's 2 GB per stream);
  - 64 loaders (150.6 s, peak 38,311 KiB);
  - 128 loaders (151.0 s, peak 44,367 KiB);
  - 128 loaders with the adapter phase (75.1 s, peak 44,254 KiB).
- A comparison of K4's line-4 report, the block removed, with K1's by KRows, in a scratch beneath `/var/tmp`: equal. This is
  the probe's part r.
- No achates command, no Gradle, no store; no gate; `main` not merged. The hook's `make t0` ran with the container's own
  `ACHATES_CACHE`.
