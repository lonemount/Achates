# C1-codecache-f1 — builder step 1

2026-10-14, base `6fa9d270`, worktree/branch `C1-codecache-f1`, lane S,
cpuset 12–15, cgroup CPU quota four cores. Decision “C1-codecache”;
`plan/C1-tasks.md`, step 1. No gate on this lane, per the launch instruction.

## Initial claim: empty-store finding (operator correction)

The initial working-tree change was the claim in STATUS.md alone. Ran:

```sh
ACHATES_CACHE="$PWD/build/c1-codecache-f1/t0-store" make t0
```

This was an **EMPTY scratch store under the checkout**, not the container's `/cache/achates`. No tool probe
used the shared store. T0 exited 2. Its Gradle step failed on a real test
failure, before the wall limit; this is not a budget-only failure:

| Reading | Result |
|---|---|
| Gradle tests excluding deep/gate | FAILED (1), wall 170.8 s, limit 174.6 s |
| CLI tests | 292 completed, one failed |
| Lean AchatesExec | PASS, all 19 build jobs |
| Tier wall | 177.1 s / 180.0 s limit |
| CPU / factor | 510.0 / 1.00 = 510.0 CPU s |
| CPU share | 240.0 CPU s |

The failed test is
`achates.cli.MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`:

```text
FAIL F2 at the dump is a changed part and names the other component's check
FAIL F3 at the dump is never a catch
FAIL the java-patch checks ran into java.lang.NullPointerException: Cannot invoke "String.equals(Object)" because the return value of "RunCatalog.internalComponent(String)" is null
RunCatalog self-test: 3 check(s) fail
```

Full output: `c1-codecache-f1-data/claim-t0.log`. Original JUnit record:
`c1-codecache-f1-data/claim-MutateCommandTest.xml`.

This task excludes mutation changes. CLAUDE.md “Never” says:
“If it fails for a reason outside your task, record it in STATUS.md and stop.”
That first session stopped before implementation or the claim commit. A commit could not
meet the passing-T0 prerequisite, so the claim and this failure record are
left uncommitted; no hook bypass or retry was attempted.

## Implementation reading before the stop

`Compilers.compileKotlin` currently invokes `K2JVMCompiler.exec` under
`KOTLIN_LOCK`. The existing diagnostic reader turns non-OK exit codes into
compile problems, including INTERNAL_ERROR. `onBigStack` catches Throwable
to carry it across the joined thread, then rethrows RuntimeException and
Error. `SourceSet.one` stores only after `Compilers.compile` returns without
problems; its finally removes its temporary compile directory.
`FixtureBuild.compile` likewise stores only after a successful compile.
These are local-source readings, not completed catch-site acceptance.

## First-session acceptance checkpoint

At that first stop, (a) through (h) were **not started**. No server, size measurement, byte
comparison, main-trace set computation, failure plant, environment probe,
module acceptance test or gate has run. No Done line or review request.

The operator corrected the cache scope on continuation: scratch stores apply
to our probes only, never the tiers. Keep the above as a **FINDING for the
operator**, relevant to M5-mutdeep-f2 R2 (CLI tests with an empty private
store). Do not investigate it further. Run `make t0` and the commit hook with
the container's own `ACHATES_CACHE=/cache/achates`, unchanged; commit the
claim first, then implement the server and run (a) through (g) in order with
scratch stores. No waiting for host load, no gate on lane S. The handoff line
`C1-codecache-f1 · ready for its gate on lane T` is only appropriate once
those requirements pass. The gate remains for lane T.

Continuation prerequisite: normal `make t0` with the unchanged container
cache PASS, exit 0, W7.2/180 s, C/f8.2/240 CPU s, f1.00; every row ok.
Output: `c1-codecache-f1-data/claim-normal-t0.log`. The normal hook follows.

## Implementation checkpoint

The claim commit is `82e9a655` (normal hook T0 PASS W7.0, judged CPU8.0).
`Compilers.compileKotlin` uses one lazy `KotlinServer`, under the existing
lock. `KotlinCompileServer` is the only product reference to K2JVMCompiler.
The request pipe is read separately from the serialized compiler thread:
EOF calls System.exit, including while a compile runs. A shutdown hook kills
and closes the client transport; the server's hook interrupts its executor.
The process command uses java.home/bin/java, C1, 128 MiB code cache, serial
GC, no perf data, 1 GiB heap and the existing 512 MiB compile-thread stack.
Its environment is exactly LANG=C.UTF-8, LC_ALL=C.UTF-8, TZ=UTC. Only the
parent's actual guard-form class-load-log argument is forwarded.

Server death, malformed/truncated replies and INTERNAL_ERROR throw an
IllegalStateException across Compilers.compile; a failed client stays failed.
Existing diagnostic parsing and compile keys are unchanged. The class path
comes from the tool's class path and its URL loader (Gradle's worker application
loader, whose dependencies are absent from java.class.path).

Preparation tests: frontend/fixture tests PASS (initial W33, then W31 with a
real server killed during a request). Main's saved install is under build/;
no other checkout or worktree used. KotlinBytes compiled every fixture Kotlin
file plus the gate's seed1/m5/both 50 programs: 509 sources, no problems in
both installs. 871 class files and the module metadata compare byte for byte
(`diff -qr` empty). Main's in-process compile at 128 MiB took W101.850,
U108.941+S1.319=110.260 CPU s; this is preparation, not (g)'s R5a flag set.
The sampled server peaked at 59,248/131,072 KiB (45.2%), parent 3,173/49,152
(6.5%), 56/57 samples, full_count0. Only classes-6044.log loads K2JVMCompiler.
One external server heap sample read 93,427 KiB used; another read 60,867 KiB.
These are samples, not a measured heap peak; the heap-size acceptance remains
open. Logs and samples currently under build/c1-codecache-f1 and build/cc/.

Acceptance (a) is in progress: exact source bytes PASS; main-CLI warming and
the branch's whole warmed-store fixture/diff reads remain. (b)–(h) remain.
The early class logs and failure tests are preparation; their ordered
acceptance runs follow (a) and (b), respectively. No gate run on lane S.

Pinned API finding: `javap` of Kotlin 2.4.20's ExitCode lists OK,
COMPILATION_ERROR, INTERNAL_ERROR, SCRIPT_EXECUTION_ERROR and **OOM_ERROR**.
OOM_ERROR is therefore also an explicit tool failure, in both the server and
client, with a regression plant; it must not become a compile problem. UTF-8
reply decoding rejects malformed bytes instead of replacing them. Failure
printing is in a try/finally that still exits if printing itself fails.

## (a) The same bytes — PASS

509 sources (459 tracked fixtures plus 50 seed1/m5 generated Kotlin sources),
871 class files, zero differences in `diff -qr` of the per-source output trees;
metadata equal too. The generator's 100 Java/Kotlin source files also compare
equal to those produced for main's actual differential seed set. Sources and
probe code are in c1-codecache-f1-data; full output trees remain under build/.

Main's CLI warmed build/c1-codecache-f1/main-store: fixtures build 1884 parts,
1810 compiles, 0 errors. Its whole smoke differential passed all 14,157 methods,
678,126 rows, zero mismatches/errors/timeouts/crashes (0 memoized). The branch's
whole warmed fixture build: 1810 from store, **0 compiled**. Its whole warmed
smoke differential: all 50 Kotlin generated compiles from store, **0 compiled**;
14,157/14,157 methods pass, all 14,157 differential results memoized, 678,126 rows,
zero mismatches/errors/timeouts/crashes. The diff reads fixture class files made
by that warmed branch fixture build. No shared store was used by these probes.

Probe setup corrections: fixtures build requires --out; diff requires the
matching --built directory. Initial invocations omitted these and failed before
work, then were corrected. Raw main-trace discovery's first M2-T6a world lacked
its declared fixture outputs because main's build was in the separate directory;
copying the verified main output to build/fixtures supplied the helper's expected
location. The first setup failure is retained under build/, no product finding.

Warmed-store counters are explicitly observed in WarmRead.java (the diff CLI
itself prints no compile memo row): after a whole CLI execution, the lazy
Compilers.server is null; replaying all 50 generated Kotlin keys with SourceSet
reports **50 from store, 0 compiled, server started=false**. Its whole CLI run
again passes all 14,157 memoized methods and 678,126 rows. Observer output saved.

## (b) Cold headroom — PASS

Empty per-command scratch stores and the gate's short flags, unmodified
c1-codecache/sample.sh; sample-heap.sh adds external GC.heap_info and gc+heap
logging. Each run completes whole. Initial build/gen moved aside; the warmed
observer regenerated it, then it too was moved aside before the cold diff.

| Run | Tool max_used / size KiB | Server max_used / size KiB | Result |
|---|---:|---:|---|
| fixtures build, all | 18,630/49,152 (37.9%) | 53,538/131,072 (40.8%) | 1884 parts, 1810 cold compiles, 0 errors, W169.9 s |

Both full_count0, 82 tool / 64 server samples. The server's before-GC heap
peak in this cold build was 110,833 KiB (GC logs enabled after startup): 1 GiB
is 9.46 times this measured peak. The all-509 heap measurement follows in (g).
Data: cold-fixtures-*; full GC log remains build/cc/f1-cold-fixtures/.
Cold quick diff started with its own empty store and --built pointing at these
cold fixture outputs; that alternate output directory keeps trace-discovery
copies independent. The Gradle lift test probe uses a single-use daemon so
its worker JVMs remain descendants for the specified sampler.

Compile-exit finding and necessary untrusted path extension: the plan assumes
an exception from Compilers.compile yields CLI exit 2. A plant with a dead
server through a real one-fixture build showed the existing default picocli
handler actually returns **1**, not 2. Its unrelated-exception branch rethrows.
The failure is not memoized, but that exit fails the required tool-failure form.
Added Compilers.CompileFailure and a cause-chain lookup; Main's handler returns
2 for that type. This adds frontend/cli/src/main/java/achates/cli/Main.java to
the planned fixture-only product paths, within the builder role's allowlist
and this task's explicit forbidden-path list. No trusted-path change. The
compile arguments, successful reply path, flags and cache keys do not change.
The strengthened refused-start test requires this exact failure type and its
cannot-start message. CompileExit.java reproduces the CLI plant in a scratch
store; its initial nonexistent fixture path was corrected to spec/Arith.kt.

(b) completed: whole cold quick diff PASS, 14,157 methods, 2,797,659 rows,
zero mismatch/error/timeout/crash, W541.1. Tool 25,712/49,152 KiB **52.3%**,
server 47,315/131,072 **36.1%** (188/174 samples), all full_count0. Near-miss
seed1/count11 PASS, 33 exact-code rejections + 1,143 accepted controls/support,
zero failures; tool 16,772/49,152 **34.1%**, server 38,479/131,072 **29.4%**,
W33.5 (13/9 samples), full_count0.

The requested --rerun-tasks --no-build-cache module probes both PASS:
lift W179.4, worker peaks 8,502 and 19,433/49,152 **17.3% / 39.5%**, server
29,252/131,072 **22.3%**; structure W113.1, worker peak 22,029/49,152 **44.8%**,
server 26,934/131,072 **20.5%**. All full_count0. Single-use daemons were used
for these probes to let the prescribed descendant sampler read their workers.
Gradle probes retain the container's normal cache environment; own CLI probes
use scratch stores. No tier's environment was overridden.

A full cold ./gradlew build --rerun-tasks --no-build-cache after ./gradlew
--stop PASS: **188/188 tasks executed**, W308.5. Post-build jcmd of the fresh
daemon reads max_used **28,944/49,152 KiB (58.9%)**, full_count0. That is below
60%, so gradle.properties stays unchanged. No javac/ECJ fallback is required.
The typed CLI failure repair affects failed runs only: successful compiler
arguments/replies and measured compile work stay unchanged. Final (g) rechecks
all 509 output trees. Data: *-peaks.txt and cold-build-daemon-after.txt.

## (c) By construction — PASS

check-class-logs.sh verifies that every K2JVMCompiler log also loads
KotlinCompileServer in that same JVM; no tool/test parent log loads it.
The three CLI probes each have 2 logs: 1 server with K2, 1 parent without it.
The fixture test run (fresh --rerun-tasks --no-build-cache with a scratch Gradle
init script supplying the guard-form argument) has 9 logs: 3 server logs with
K2 and 2 parent test logs without it; the others are planted helper processes.
Gradle test JVM flags and build-logic remain unchanged. Fixture module tests
PASS, W32 s, 11 tasks executed. Evidence: class-load-check.txt and its script.

## (d) Failure plants — PASS

Six module regression tests pass, **0 skipped / 0 failures / 0 errors**, suite
W0.436 s (failure-tests.xml): real server killed during request 0.207 s; refused
Java start 0.002; bad reply 0.028; INTERNAL_ERROR 0.044; pinned OOM_ERROR 0.028;
parent SIGKILL while a compile request is pending **0.125 s total**, with the
server required to stop within 1 s of the kill. Linux zombie state is counted
as stopped, not executing (an adoptive parent's reap can be later).
Compile exceptions are the exact CompileFailure type; SourceSet also throws
and no compile key restores; a poisoned server cannot retry to produce a memo.
The CLI dead-server plant through an actual Arith.kt fixture returns **2**,
never a compile problem and no kept Kotlin compile. Catch census: catch-sites.md
(the new typed failure is handled by Main before its existing node handler).

Final command refinement: the class path contains the fixture server's own
code source and only the pinned Kotlin dependency jars (kotlin-*, coroutines,
annotations), selected from the tool/Gradle application class path. The tool's
other project jars and Gradle worker runtime are excluded. Failure plants add
only their own test code source. The refused-start test initializes the JDK's
process/mgmt support before changing java.home, so its plant targets the Java
executable lookup instead of JDK module-image lookup. Neither refinement
changes the compiler's own arguments or reply content. Module tests and final
all-509 byte/heap/CPU check follow on this final command shape.

## (e) Environment — PASS

Four probes of spec/Arith.kt, each with an injected JVM-changing option:
JAVA_TOOL_OPTIONS and _JAVA_OPTIONS ReservedCodeCacheSize=4m; JDK_JAVA_OPTIONS
and JAVA_OPTS -Xint; ACHATES_OPTS=-Xint in all four. jcmd VM.command_line of
each live server reads exactly its own C1 / 128m / serial / no-perf / Xmx1g
flags, with no -Xint or 4m flag. /proc/server/environ contains only LANG,
LC_ALL and TZ, and none of the five injection variables. Each complete output
tree (class + Kotlin module) equals main's Arith output. Repeated after the
final narrowed class path; same four passes. VM arguments, environments and
results saved in the data directory. No shared memo store used.

Main trace discovery complete: 61 declared CLI/fixture sets, all PASS after
the one corrected M2-T6a setup (62 rows retaining that initial failure).
The computed raw-class-log K2 set list is M3-T6, M4, M5-deeprow-f1, M5-F4,
M5-T1d-d3. The selector script and exact result/list files are saved; no list
was typed into the command. These raw traces use main's saved install,
separate per-set scratch stores and the repository's declared whole worlds.

## (f) Reads — PASS

One foreground standalone invocation, with no other probe beside it:
ACHATES_CACHE=$PWD/build/c1-codecache-f1/prove-reads-store
bash scripts/gate.sh --prove-reads followed by the contents of the computed
main-trace-selected-sets.txt (shell array, not a hand-written list). Exit **0**;
all **5/5** declarations pass: M3-T6, M4, M5-deeprow-f1, M5-F4, M5-T1d-d3.
Output saved as prove-reads.log. Cut/whole equality rows in the actual gate
remain for lane T; this standalone scratch store initially has no loaded hints.

Final fixture tests/class-load checks PASS again after the narrowed class path,
W29 s, 11 executed tasks; failure-tests-final.xml records all six plants with
zero skipped/failure/error. No test needs the old INTERNAL_ERROR behavior.

## (g) CPU and final sizes/bytes — PASS, untimed

Both final runs compile all **509** sources, zero problems; their **871** class
files and metadata compare byte for byte (final-byte-comparison.txt empty).
Main uses R5a's C1 / serial / no-perf flags, default 48 MiB cache, Xmx1g:
wall **108.767**, user **127.581** + sys **1.428** = **129.009 CPU s**;
ProcessHandle CPU sampled at work's end **128.98 s**. Final branch:
parent **0.51** + server **114.33** = **114.84 CPU s**, wall **107.7** including
external sampling. ProcessHandle.totalCpuDuration reads each process's CPU
at completion of the 509 compiles, before shutdown; no other probe beside it.
These CPU numbers are recorded, not judged or treated as fast-core timings.

Final server code-cache peak **59,515/131,072 KiB (45.4%)**, full_count0,
57 samples; parent **3,222/49,152 (6.6%)**, 58 samples. The all-509 before-GC
heap peak is **110,908 KiB** (108.31 MiB); 1 GiB is **9.45x** that measured
peak, leaving 915.69 MiB. GC logging was enabled externally after startup;
the earlier small startup collections precede this later peak. The complete
GC log is saved. The 512 MiB thread stack is reserved, not committed, as before.
Compiler arguments, versions, flags and compile keys remain byte-for-byte
unchanged from main. Server class path is its own fixture code and pinned
Kotlin dependencies only. Cold probe headroom needs neither fallback nor a
daemon flag. Gate C/f comparison against main remains for lane T.

## (h) Tiers — T0 running; gate delegated to lane T

Normal make t0 uses the unchanged container ACHATES_CACHE=/cache/achates;
no option override, no host-load wait and no hook bypass. Lane S runs no gate
under the operator's correction. Done/review-request completion waits for the
single gate on lane T, with nothing beside it. No trusted, fixture, golden,
promise, governance, gate-script, build-logic or review-script edit.

Final trace edge check: a valid class-log filename ending at %p is forwarded
(the matcher permits an empty suffix after %p). A one-source JVM probe on
that exact form records K2 in its server log; the tool has no K2 load.

Normal T0 on the implementation: all rows PASS, but first run budget-only
W122.4/180, C/f379.4/240, f1.00; immediate permitted retry PASS W18.2,
C/f33.3/240. After the final trace matcher correction, every row again PASS,
first run budget-only W113.1/180, C/f376.6/240, f1.00; immediate permitted
retry **PASS W17.7/180, C/f32.7/240, f1.00**. No test failure, no wall-limit
end, no host-load wait, no cache/flag override, no hook bypass. All 1884 IR,
1884 manifest and 9732 Lean goldens equal; affected smoke 14157/14157 methods,
678126 rows, no failures. Full tables in implementation-t0*.log and final-t0*.log.

**C1-codecache-f1 · ready for its gate on lane T.** Acceptance (a)–(g) PASS;
normal T0 PASS. Lane T must run make gate once on the shape with nothing beside
it, record its table and C/f comparison, then move the task to Done and request
review in docs/reviews/C1-codecache-f1.md. No gate or review request on lane S.

## Lane T continuation — acceptance (h) PASS

2026-10-14, NEW `wy-home-dual`, head `c7507672`. This container reads
cpuset `0,2,4,6` and cpu.max `400000 100000`: four fast cores, Q4/1.
The single foreground `make gate` used its unchanged
`ACHATES_CACHE=/cache/achates`, with nothing timed beside it. No host-load
wait, warm-up, scratch-store substitution, extra measurement or gate rerun.

**PASS, exit 0**: W389.0/1800.0 s, C/f1296.8/2400.0 CPU s, f1.00
throughout. All 109 check rows / 86 review sets ok (94 fresh rows,
15 memoized); no red row, cap failure, cancellation or wall-limit end.
The complete table and counts are in `docs/runs/M5.md`, “C1-codecache-f1 —
lane T completion”; full output is `c1-codecache-f1-data/lane-t-gate.log`.
All five trace-selected review sets ran fresh and passed.

Exact scope of the reads evidence: the regular gate emits no named
`review cut/whole equality` rows. The unchanged `scripts/gate.sh` places
those in `review_deep`, not `make gate`. Acceptance (f)'s saved standalone
run passes all five declarations, but explicitly says “no stored trace for
cut/whole comparison” for M4 and M5-F4 on that scratch store. Thus neither
record is claimed to contain those absent comparisons. This is recorded
for the requested reviewer step; no gate-script change or extra run was
made in this continuation.

The gate exposes no code-cache peak or `full_count` reading, and prints no
code-cache-full warning. Its fixture compiles were 1810 from store / zero
compiled. There is no claim of a new cold peak: the scratch cold readings
in (b)/(g) remain the measured evidence. No extra probe was run to obtain one.

For (g), the same-machine/shape main records available in
`docs/notes/host-move.md` section 5(a) are trial gates C84.4 and C57.3 s,
and the empty-store gate C4691.2 s (red on its supervisor check).
This gate's C/f1296.8 s is between those records, with a different mix of
fresh/memoized work. That is context, not a causal CPU comparison. The
OLD-host gates and lane-S measurements are not fast-core timing baselines.

Builder step 1 moves to Done with review requested in
`docs/reviews/C1-codecache-f1.md`, range `main...C1-codecache-f1`, under
`plan/C1-tasks.md`'s section and decision “C1-codecache”. The operator's
merge still waits for both C1 step-3 run tables, then its own merge gate.
No trusted, fixture, golden, promise, governance or tier-script edit.

Final lane-T foreground `make t0` before the completion commit: **PASS,
exit 0**, W4.1/180 s, C/f4.8/240 CPU s, Q4/1, f1.00, every row ok.
Normal container cache unchanged; log: `c1-codecache-f1-data/lane-t-t0.log`.
The completion commit also runs the normal pre-commit hook's T0.
