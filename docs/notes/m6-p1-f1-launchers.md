# M6-P1-f1: evidence JVM launch census and construction

Builder, 2026-10-14, lane S, worktree `M6-P1-f1`. Task text:
`git show M6-P1:plan/M6-tasks.md`, M6-P1-f1; decision
`M6-P1, round 7`, item 5; `promise-v4-summary.md`, section 13.4, on that
branch. Baseline main is `4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a`;
the claim is `63060007`. No gate, full quick-profile comparison, fixture/golden
edit, trusted edit, promise edit or push on this lane.

## Current output census: sixth-round scope and limits (2026-10-15)

The person's answer, 2026-10-14 about 19:03 through the operator after
review round 5 at `e1f08d60`, is **“6th round: one-line fix, then guard by
construction later”** (PLAN §11.8), including the offered no-superclass guard.
This section states the current `OutputConstructionTest` mechanism;
the earlier launch searches and acceptance records below are historical.
The census alone does not close FR3's class.

The test uses the pinned JDK's `JavacTask.parse`, without type attribution,
on every Java main source in `frontend/{jvmrun,conformance,diff,verify}`.
Missing/unparseable inputs fail. EvidenceChannel must be declared as a
class with no explicit superclass: records expose fields through implicit
accessors and toString; a superclass could hold state outside the field
inventory below. The two declaration guards reject those forms outright,
without resolving inherited members. It checks the following syntax by name:

| Parsed API form | Restriction and named helper patterns |
|---|---|
| `getInputStream`, `getErrorStream`, `inputReader`, `errorReader` | Qualified direct calls, including charset overloads, are checked by name; bare calls and method references are refused. Raw stdout belongs to `ChildLines(Process)` or `ChildOutput.drain(Process)`. `EvidenceChannel.connect(Process,long)` must pass each accessor directly to `drains.add(drainDiagnostics(...))`. BatchProcess's Lean `attempt` may drain stderr in the lambda assigned to thread `drain`; its first statement must dispatch JVM work to `attemptJvm`. LeanRunClient's reader/drain thread lambdas are allowed in the explicit `request(Path,String[])` and `request(Path,long,String[])` signatures (varargs parse as arrays). Narrow exceptions cover `jar.getInputStream(e)` in `HeapMonitor.computeCodeHash()` and `zip.getInputStream(e)` in `Hashes.jarContents(Path)`. |
| `redirectOutput`, `redirectError`, `redirectErrorStream` | Direct DISCARD/INHERIT constants and their explicit static imports are allowed, subject to the same-unit shadow-name checks. Redirect variables/getters and other targets are refused. Stream merging requires literal false, or literal true in the named Lean whole-output methods. Deferred references are refused. |
| One-argument `to` and `appendTo` | Refused regardless of receiver, as are their method references and static imports from Redirect except DISCARD/INHERIT. The existing two-argument `ObjectValues.to` is outside this signature. |
| `ChildLines`, `ChildOutput`, `EvidenceChannel`, `EvidenceFrames`, `SocketChannel`, `ServerSocketChannel`, `Socket`, `ServerSocket`, `Channels` | Identifiers and qualified member names are checked in every scanned module. Static imports of their members are refused. ChildLines belongs to BatchProcess's Lean attempt. ChildOutput belongs to `Harness.capture`, `buildRunner`, `runVectors`, `Fingerprints.capture` and its own read/drain methods. EvidenceChannel construction belongs to Worker's two-parameter constructor or BatchProcess.attemptJvm; EvidenceFrames construction belongs to EvidenceChannel.connect, WorkerMain.main or JvmBatch.main. ServerSocketChannel is confined to EvidenceChannel's constructor. Worker's uninitialized channel/frames fields and EvidenceChannel's uninitialized connection/listener fields only declare storage. |
| `openSocketChannel`, `openServerSocketChannel` | Direct calls and method references are refused by name, including `SelectorProvider.provider()` factories whose results use `var`. No type inference is needed to see those factory names. |
| `startPipeline` | All direct calls (qualified or unqualified) and method references are refused, regardless of receiver or result names. This covers the ProcessBuilder pipeline into `tee` without depending on the command or file name. |
| Every field declared directly in EvidenceChannel | Fields must be private. Their names are collected from the parsed declaration, including added/renamed fields; identifiers and member selections may occur only in the explicit constructor/connect/await/drainDiagnostics/diagnostics/joinDrains/close signatures. A second constructor, getter, nested helper or field-initializer alias cannot access them. This covers sockets, drained text and other state independently of today's `connection`, `listener`, `tail` names. Calls named read in this file belong only to connect or drainDiagnostics. |
| `diagnostics()` | Calls are confined to Worker.request and BatchProcess.attemptJvm, the existing error/report sites; method references are refused. This is a site check, not a proof of how an allowed method uses the returned text. |
| ChildOutput's unqualified `drain` and `read` | Calls within ChildOutput.java are confined to its named read method. This catches the added nested `Whole` helper even when another file uses the ordinary import `ChildOutput.Whole` and calls `Whole.of(worker)`. Ordinary imports themselves only name types and are skipped. |
| Literal descriptor-path component `fd` | String literals matching `(^|/)fd(/|$)` are refused throughout the census, independent of the opening API. This reserves `/proc/<pid>/fd/<n>`, `/proc/self/fd/<n>`, `/dev/fd/<n>`, format templates, and separate `Path.of`/`resolve` components, including intermediate constants. The rule intentionally also refuses such literal components when no file is opened. |

The parser follows direct calls and qualified syntax even when a receiver
or result is declared with `var`. It decodes Unicode escapes, recognizes
comments between tokens, traverses ordinary lambda bodies and recognizes
method references and constructor references. Comments are ignored; string
literals are checked only for the descriptor-path rule. Named exceptions
require the full package and top-level declaring type, module/source-path
suffix, and exact parsed parameter-type list recorded in the test's `SITES`
map (plus the two explicit LeanRunClient signatures). Parameter names do
not select a role; generic arguments and arrays do. Fully qualifying a
parameter type requires a corresponding inventory update; there is no
type attribution. Each constructor/overload is judged separately, so the
genuine signature may coexist with a harmless overload without granting
that overload the role. Nested/anonymous/local classes and added methods
do not inherit exceptions. The named thread lambdas and direct diagnostic
drain expression above are the other followed helper patterns.

Limits of this finite syntax inventory, by form:

- No general type attribution or data flow: aliases across files, inherited
  APIs, cross-file shadow types/constants, and a different spelling that
  hides the listed names are not resolved. Same-unit shadow names for
  DISCARD/INHERIT are checked. Ordinary imports only name a type; they
  establish no provenance for later unlisted calls.
- A descriptor path built without any literal `fd` component is outside
  the path check: character arrays, encoded/computed string fragments,
  environment/file input, or an alternate procfs mount path without that
  component. Direct literals, concatenations containing that component,
  templates and separate path components are checked regardless of the
  opening API; this is not general path or filesystem resolution.
- Reflection/MethodHandle lookups and dynamic linkage that hide the listed
  names, native code and runtime-generated code are outside the parser's
  visibility. Ordinary Java lambdas and named method references are parsed.
- External commands, including shell pipelines and descriptor reopening,
  are outside the Java API census. Unlisted JDK/library acquisition APIs
  are outside it whether they exist today or are added later; this is not
  a complete enumeration of Java I/O or command semantics. The listed
  ProcessBuilder pipeline API is checked.
- The bodies/arguments/helpers of allowed signatures are not proved to
  preserve their roles: a named Lean reader given a JVM command, a changed
  permitted drain/thread lambda, or state copied out inside an approved
  EvidenceChannel method needs behavioral review/plants. Site matching
  and the direct drain/discard shapes do not prove those semantics.

The inventory needs maintenance when APIs or helper patterns change.
It is not a proof that every possible Java program routes child output
through the construction.

FR3's class is also guarded by the **framed replies and the private socket
by construction**, and by **plants P1 to P10 run against the real runner**.
Those plants exercise actual acceptance, framing, replay/cut handling and
channel isolation; their saved red/green results appear below. The
reviewer's unchanged whole 53-check set checks the real worker/batch/cut
behavior and the compiled census plants C0–C25 plus legitimate L1/L2.
The sixth-round test-only repair changes no runtime or earlier plant
verdict. Its new acceptance record follows at the end of this note.

## Census

Searched every `frontend/*/src/main`, `generator/src/main`, `mutation/`
and `scripts/*.java` for `ProcessBuilder`, `Runtime` and `exec`, then read
the commands and their callers. The original search is
`m6-p1-f1-data/launch-search.txt`. There are 15 original `new ProcessBuilder`
expressions, in the following sites. No `Runtime.exec` launcher occurs.
`Compilers`' `K2JVMCompiler.exec` is an in-process compiler API, not a process.

| Site (paths below `src/main/java` unless stated) | What starts; class |
|---|---|
| `frontend/jvmrun`, `achates/jvmrun/Worker` | The evidence worker (`WorkerMain`), with pinned `java`, fixed options and its explicit classpath |
| `frontend/conformance`, `achates/conformance/BatchProcess.attempt` | The interpreted/compiled evidence JVM (`Harness.jvmCommand`, `JvmBatch`), or a Lean executable; the caller chooses the side |
| `frontend/conformance`, `Harness.capture` | `lake --version`; Lean's build-tool identity |
| `frontend/conformance`, `Harness.buildRunner` | The configured Lean build command, default `lake build`; build tool |
| `frontend/conformance`, `Harness.vectors` | Compiled Lean conformance runner; Lean program |
| `frontend/cli`, `achates/cli/LeanBuild.prepare` | Compiled generated Lean runner with `--list`; Lean program |
| `frontend/cli`, `LeanBuild.lake` | `lake build`; build tool |
| `frontend/cli`, `RunCommand.servable` | Compiled generated Lean runner with `--list`; Lean program |
| `frontend/cli`, `MutateCommand.call` | Pinned tool JVM source-launching `mutation/RunCatalog.java`; mutation harness's own process |
| `frontend/affected`, `achates/affected/Git.process` | Git (`show`, `cat-file --batch`, and other repository reads); the three `.start()` callers share this builder |
| `frontend/adapter`, `achates/adapt/Upstream.commit` | `git rev-parse`; Git |
| `frontend/adapter`, `Upstream.git` | `git ls-tree` and repository reads; Git |
| `frontend/diff`, `achates/diff/Fingerprints.capture` | `lake --version`; build-tool identity |
| `mutation/RunCatalog.java`, `run` | Mutation harness's processes: Git, copies (`cp`), Gradle/build scripts, `lake`, `bin/achates`, and its own Java self-test launcher; evidence requests go through the product runners |
| `scripts/GateSupervisor.java`, `main` | The supervised gate shell, which starts builds, commands and reviewer scripts; gate's own process |

The two evidence routes are exhaustive in these sources. `JvmRunCommand`
uses `JvmRunner`; `diff` uses `Sides.Real`'s thread-local `JvmRunner`;
`EvidenceJudge` uses those sides and `MonitorRun`. Object generation and
heap monitoring use the same `Worker` (`generate`, `shape`, `prepare`,
`call`/`check`). The generator builds a unit and asks the differential
harness to run it. The mutation harness runs product `diff`, `evidence`
and `conformance` commands: their child JVMs reach these same routes.

The tool JVM started by `bin/achates` is separate: L38.4 checks that JVM's
arguments during lifting. The mutation source launcher is also a tool JVM.
Reviewers' `run.sh` scripts may start their own judge JVMs; those remain
reviewer processes. A script invoking the product's `jvm-run`, `diff` or
`evidence` reaches the controlled worker.

`frontend/verify` now also participates in the census: `EvidenceJvm` is
the shared construction, not a third evidence caller. It builds the
absolute pinned executable path and a `ProcessBuilder` whose inherited
map is cleared before installing exactly `LANG=C.UTF-8`, `TZ=UTC`.
`Worker` uses it directly. Both `Harness` JVM batches use `runJvm`, which
uses it for every attempt/restart. `BatchProcess.run` retains the model
side's environment. A capped JVM names `/bin/sh` absolutely, and removes
the shell's computed/exported `PWD` before `exec`, so Java still receives
exactly the two constants. The capped restart test checks the complete
Java environment and forces a crash followed by two successful rows.

`LaunchConstructionTest` scans the declared main-source inputs of
`jvmrun`, `conformance`, and `verify`, rejecting Java executable literals
outside `EvidenceJvm`, including both old spellings (`"bin", "java"` and
`"bin/java"`). It also checks the worker's delegation and both harness
JVM call sites. The executable is absolute; no `PATH` or caller `JAVA_HOME`
selects it. The test reads are Gradle inputs, declared with relative path
sensitivity; each bounded source location is passed via `PathProperties`
(the lane S repair is recorded in `m6-p1-f1-gradle-reads.md`). The shared
plant sources under `tests/launch/java` are compilation inputs of both
modules and are included in the gate's existing Gradle tree key.

## Variable plants and native observations

The pinned JDK is `/opt/java/openjdk`. Read its `man/man1/java.1` and used
`strings` on `bin/java`, `lib/libjli.so`, `lib/server/libjvm.so` and
`lib/libjava.so`; the environment-shaped names retained from that inspection
are in `m6-p1-f1-data/jdk-env-names.txt`. A binary string alone does not
establish a `getenv` read. The construction excludes every caller variable
regardless; these names expand the requested plants rather than define a
filter. Native/JDK observations here use the installed pin, not a later
manual or a different JDK.

Its release identifies Eclipse Adoptium Temurin `21.0.12.1+1-LTS`, GNU libc,
Linux. The observations of defaults are for that installed platform build.

`LaunchPlants.plants` has 58 cases. The three option variables each get
both `-XX:MaxJavaStackTraceDepth=4` and
`-XX:-StackTraceInThrowable -Dachates.plant=1`. The remaining requested
names get deliberately different values, including a nonexistent library
path, `C` locales and `Pacific/Honolulu`. Added names from `libjava` and
`java(1)` include the other locale categories, `HOME`, `PATH`, `TMP`,
`TMPDIR`, `TEMP`, Darwin/AIX loader names, malloc environment names,
`HOSTTYPE`, `MACHTYPE`, `OSTYPE`, `USERNAME`, and `JAVAHEAP`. Two invented
names check exclusion independently of documented/binary names.

Each case starts a separate parent JVM with the variable in its actual
process environment. That parent invokes the real worker, or a batch in
both interpreted and compiled modes. The worker's `p.K` initializer, or
the batch observer's `main`, writes the complete `System.getenv()` map,
`RuntimeMXBean.getInputArguments()`, and eight requested default properties
to a literal path stored in the class or its command-line arguments. No
variable supplies that path. Assertions compare the complete map with the
two constants, arguments with the explicit JVM options, and every property
with fixture-format 6.3. The batch also emits `éπ` on stdout twice and the
UTF-8 protocol reader must retain it exactly.

Two native-launch details mattered:

- `_JAVA_VERSION_SET` disappears in the launcher before `System.getenv()`
  can observe it. The first complete run with no companion marker failed
  56 of 57 cases per module; this one passed. An accompanying, distinct
  `ACHATES_PLANT_WITNESS=<variable>=<value>` now makes inheritance observable
  even for a consumed variable. This case's red is from the complete-map
  assertion on that marker, not a claim that Java observes the consumed
  variable. A separate construction test checks the entire builder map
  **before** native launch, including `_JAVA_VERSION_SET`'s absence.
- `JDK_ALTERNATE_VM` with a nonexistent path initially ended the test
  parent before it called the runner. The parent now has `-server`, which
  selects its own VM while leaving the variable in its environment for
  the runner to inherit on main. The evidence command has no added
  `-server`. On main the corrected plant ends the worker instead; the
  branch's worker and both batch modes complete normally. A separate
  main CLI control records the worker failure, exit 2, in
  `main-red-alternate-vm.log`.

## Red and green runs

First, with production code unchanged from main, ran:

```
./gradlew :frontend:jvmrun:test :frontend:conformance:test \
  --tests '*EnvironmentTest' -Pachates.t0=true --continue
```

`main-red.log` records 58/58 failures in each module. Earlier unmarked
runs and the first green diagnostic are retained beside it. All six
worker option plants give `ArrayIndexOutOfBoundsException` instead of
`NullPointerException` on main. The green diagnostic found only the
`JDK_ALTERNATE_VM` parent-start issue above; no production comparison was
relaxed.

To rerun the **final** plant tests with the corrected `-server` parent
against main, saved the original installed main CLI jars in
`build/m6-p1-f1/main-cli/lib` before rebuilding the CLI. An init script
prepends main's `jvmrun`/`conformance` jars to the tests' runtime classpath.
Main's `BatchProcess` source is compiled with one API adapter,
`runJvm(...){ return run(...); }`, solely so the final test parent can
invoke the old API under its new name; the old `run`, `capped`, and
`attempt` bodies are unchanged. No source in the production checkout is
restored, hidden or moved, and this overlay is used only for the isolated
red plant run, never for T0 or a hook. The adapter does not clear an
environment. These scratch files are under `build/`, not a new worktree.

That corrected main run (`main-final-plants.log`) fails **58/58 worker and
58/58 batch cases**, with zero skips. Its `JDK_ALTERNATE_VM` failures now
come from the evidence child, as intended. The final branch run restores
the ordinary classpath and passes **58/58 in each module**, including both
batch modes (`branch-worker.xml`, `branch-batches.xml`).

The branch's complete module acceptance command is:

```
./gradlew :frontend:jvmrun:test :frontend:conformance:test
```

Results and timings are in `m6-p1-f1-data/acceptance.*`; this includes the
source/construction guard, the capped restart, and the existing tests and
gate-tagged module tests. The conformance tests' printed `quick` and `deep`
case labels describe their unit-test input checks, not a `make gate` or
`make deep` run. No tier record is claimed from these module runs.

The CLI control uses this source without the observer initializer:

```java
package p;
public final class K {
  public static int param(int x) {
    int[] b = null;
    kotlin.jvm.internal.Intrinsics.checkNotNullParameter(b, "b");
    return x;
  }
}
```

Compile with pinned `javac --release 21 -g`, against pinned
`kotlin-stdlib-2.4.20.jar`, into `build/m6-p1-f1/classes`. Input file
`build/m6-p1-f1/inputs.ndjson` holds
`{"v":"achates-value/0.1","args":[1]}`. For each of
`JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`:

```
env <variable>=-XX:MaxJavaStackTraceDepth=4 bin/achates jvm-run \
  --no-cache --heap-check \
  --classpath build/m6-p1-f1/classes:build/m6-p1-f1/main-cli/lib/kotlin-stdlib-2.4.20.jar \
  --method 'p.K#param(I)I' --inputs build/m6-p1-f1/inputs.ndjson
```

Main controls use the saved main CLI jars via absolute `java -server -cp`;
all three print `throw java.lang.ArrayIndexOutOfBoundsException`, exit 0
(`main-cli-<variable>.log`). Branch results are recorded separately.

All three branch CLI commands print `throw java.lang.NullPointerException`,
exit 0 (`branch-cli-<variable>.log`). `extract` followed by `check --out`
confirms that this plain `p.K#param(I)I` is accepted with `clinit_ok`,
`no_stack_overflow`, `no_oom` (`param-extract.log`, `param-check.log`).

| Run | Wall seconds | Container CPU seconds | Exit / result |
|---|---:|---:|---|
| Main original plants, 58 per module | 29.038 | 50.860556 | 1, expected red |
| Main final plants, corrected parent | 29.805 | 52.144517 | 1, 58/58 red per module |
| Full branch module acceptance after capped restart | 119.375 | 192.878972 | 0, passed |
| Restore ordinary branch tests and install CLI | 13.050 | 16.011781 | 0, module tests from local content cache, CLI rebuilt |

CPU values are the differences of cgroup `usage_usec` before and after
the foreground command, with raw snapshots beside each log. Shell `time`
user/system alone excludes Gradle's daemon; it is retained as raw output
and is not substituted for the container's CPU. These are module timings,
not judged tier timings.

The first foreground implementation T0 reached its fixed 180-second wall
limit during the smoke differential after all earlier steps passed. Raw
table: `t0-implementation.log`, W180.0 s, C616.9 s, factor 1.00,
Q4, share 240.0 CPU s; the differential used 348.3 CPU s in its remaining
92.2 seconds before termination. The host load reported by the supervisor
was 6.56. This was **failed T0**, not a passing gate or a completed
differential. An unchanged retry started immediately, as the person's
lane-S brief explicitly says not to wait for host load. No budget, share,
limit, input count, source or comparison was changed for the retry.

The first unchanged retry also reached the same wall limit while the
smoke differential continued preparing model packages. Raw table:
`t0-retry.log`, W180.1 s, C674.8 s, factor 1.00, Q4, share 240.0 CPU s;
the differential used 660.9 CPU s in 172.1 seconds. Reported host load
7.07. This remains a failed T0. The next unchanged T0 keeps the same
inputs and limits and can reuse the content-keyed results/builds that
finished before termination.

The second unchanged retry (`t0-retry2.log`) likewise reached the wall
limit: W180.4 s, C662.4 s, factor 1.00, Q4, share 240.0 CPU s; the
differential used 648.3 CPU s in 171.7 seconds, reported host load 6.84.
Reading `Diff.runMethod` and `DiffUnits.fixtures` confirmed that completed
method results are written immediately to their content keys and model
packages are prepared lazily; `LeanPackage.writeIfChanged` preserves
unchanged modules. The next unchanged run resumes that completed work;
these limits have not been counted as successful T0.

The third unchanged retry (`t0-retry3.log`) reached the wall limit after
model preparation had advanced through Kotlin's tricky fixtures:
W180.1 s, C665.1 s, factor 1.00, Q4, share 240.0 CPU s; the differential
used 651.3 CPU s in 172.2 seconds, reported host load 6.26. All earlier
check rows passed. The next run remains unchanged; the progress observed
was fresh package compilation, not a stopped step.

The fourth unchanged retry (`t0-retry4.log`) advanced into the M4 reviewer
fixture packages before the wall limit: W180.4 s, C630.8 s, factor 1.00,
Q4, share 240.0 CPU s; the differential used 617.3 CPU s in 172.1 seconds,
reported host load 6.61. Earlier rows passed. Its completed content-keyed
work remains available to the next unchanged run; no failed T0 counts.

The fifth unchanged retry (`t0-retry5.log`) **completed** the smoke
differential: **14,157/14,157 methods pass**, 678,126 rows, zero mismatches,
errors, timeouts, crashes, unrun model rows or stopped batches. 9,947
methods were memoized and 4,210 ran. Every check row passed, but the
tier failed over its budget: W113.5 s, C409.2 s, factor 1.00, Q4,
share 240.0 CPU s; differential W105.1 s, C396.6 s. This budget-only
failure did not count as passing T0 and was retried unchanged.

The final foreground T0 (`t0-pass.log`) **passes**, exit 0: W30.2/180 s,
C87.5 s, factor 1.00, Q4, share 240.0 CPU s. The completed method results
are reused under their content keys, with the same selections and inputs.
Thus the final passing T0 is distinct from every earlier limit/budget
failure. The ordinary commit hook still runs T0; it is never bypassed.

## Keys and lane T handoff

Every differential key moves: `Diff.toolHash` includes the whole
`JvmRunner`/`Verdict` code locations and `verify` (via `InputGenerator`).
Worker ground-truth keys include the worker's complete code location and
`verify` (via `ScalarType`) in `HeapMonitor.codeHash`. Conformance keys
include `Harness`'s complete code location; this change also explicitly
includes `EvidenceJvm`'s code location in `harnessCode`, so a later change
in the shared construction cannot reuse an old conformance result.

The map/defaults are recorded in fixture-format 6.3. No `-D` option is
added to an evidence command. No fixture verdict or stored expected result
is changed. This lane cannot establish the task's store-wide comparison:
one gate on lane T must recompute differential/conformance results and
record any changed line and its cause. The task stays in progress until
that gate and its reviewer step; merge remains after C1 closes and before
M6-P1's acceptance gate.

## Second part: the image checked by its bytes

Builder, 2026-10-14, lane S, on top of `555ac559`. Read the round-8
amendment and decision on `M6-P1`; the operator corrected the summary
reference to **14.3**, which is the section implemented here (14.2 concerns
native methods). This lane still runs no gate and writes no Done line or
review request.

`versions.toml [java] image` is
`f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e`.
Its comment gives the command using the check's own code:

```
java frontend/verify/src/main/java/achates/verify/JdkImage.java /opt/java/openjdk
```

The installed Linux home has **451 included entries, 279,554,136 bytes**;
the two excluded archives make 453 entries. One default-tiered measurement
of the actual check was **362.991 ms wall, 315.430 ms thread CPU**
(`second-image-measure.log`). The encoding is a four-byte big-endian UTF-8
relative-path length, the path bytes, then the 32-byte content SHA-256,
for every leaf entry in unsigned UTF-8 path order, hashed together with
SHA-256. Directories are traversed, including directory links; file links
are read through their paths; dangling links contribute the UTF-8 target
text. Only names ending in `.jsa` are excluded. An unreadable entry,
including a failed walk or a link cycle, stops the tool. The unit test
checks file/link equivalence, archive exclusion, changed bytes, changed
paths and dangling links.

Gradle packages the sole pin from `versions.toml` into `verify`'s jar.
The checkout launcher watches that file when deciding whether to rebuild,
so a person changing the pin cannot leave an old installed pin in use.
There is no property or environment override for the pin. `JdkImage`
synchronizes checks and holds successful hashes by selected absolute home
for the process's life. A process using a second home must check that home
as well; repeated workers and batches on one home reuse the first check.
A mismatch raises a fatal tool exception before command construction or
an evidence cache lookup. CLI handling prints one `JDK_IMAGE_MISMATCH`
line with home, expected and actual identities and returns 2 (an unreadable
home has `actual=unreadable`). `diff` and `evidence` check before fixture
extraction can write any store entry; conformance checks its selected home
before selection/reporting. No fallback or evidence outcome is produced.

The launch census above still has exactly two evidence routes:

| Launcher / key | Home and identity in the second part |
|---|---|
| `Worker`, including replacement workers, object generation and monitor calls | Tool JVM's `java.home`; `EvidenceJvm.command` checks it before naming the executable |
| `Harness`, both interpreted and compiled batches/restarts | Explicit `--jdk`, or the tool JVM's `java.home`; `Harness.jdkIdentity` checks before either conformance cache is read; command construction repeats the held check |
| `JvmRunner`'s `jdk` field | Checked image hash, even on a result cache hit or with `--no-cache` |
| `DiffUnits`, `DiffCommand`, `EvidenceJudge` | `Fingerprints.evidenceJdkIdentity()`, the checked image hash |
| Conformance ground truth and comparison keys | `Harness.jdkIdentity`, the checked image hash, replacing release text |
| `ExtractionMemo` | `Fingerprints.jdkIdentity()`, the unchanged tool JVM label; deliberately outside this task, summary 14.9 |

The image check therefore changes the same differential/evidence/conformance
key classes as the first part. This note does not claim the store-wide
comparison before the lane T gate. No shared store is cleaned or written.

The worker's observed input arguments equal the round-8 list exactly:
`-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:off
-XX:+DisableAttachMechanism`. The conformance environment observer now
uses **Harness's actual command**, replacing only its main class/classpath
with the observer; it checks the exact base options plus `-Xint` or all
five compiled options, including both `CompileCommand` flags. The batch
command test independently checks the list. CDS archives are not opened.
The idle running worker refuses `jcmd <pid> VM.version` from the same user:
`The VM does not support the attach mechanism`.

Property-write census: **zero** calls to `System.setProperty`,
`System.setProperties`, `System.clearProperty` or `System.getProperties`
in the main sources of `jvmrun`, `value`, `verify`, or `conformance`, a
superset of the worker and `JvmBatch` code. `PropertyWritesTest` examines
compiled calls in all four modules, including static imports; obtaining
the mutable map is also refused, so an alias cannot hide a later write.
Individual property reads remain permitted. The default properties are
still the first part's table in fixture-format 6.3.

### Second-part plants: main first, then branch

The original main runner is `4927fbcd`, the first part's saved baseline.
For the CLI red run, copied the installed distribution's launch script
beside the **unchanged saved main jars** in `build/m6-p1-f1/main-cli`.
Every route is a new invocation of that `bin/achates` with its own store
below `build/`. `ACHATES_NO_REBUILD=1` prevents a planted home/property from
causing a build; it does not affect evidence selection or keys.

The final test also makes its baseline reproducible on a fresh checkout:
`git archive 4927fbcd` exports only the original untrusted evidence
modules into `build/`, where Java 21 compiles them unchanged and packages
them over a copy of the current CLI distribution. No worktree is created,
no production source is restored or moved, and no hook uses this overlay.
That baseline is used only to seed the old cache result during an ordinary
branch test. The red CLI run uses the original saved full distribution.

Each test class builds one image using the specified `jlink` module list
and `--add-options=-XX:MaxJavaStackTraceDepth=4 --no-header-files
--no-man-pages`. The input is the **plain** `p.K` from the first part,
without the observer initializer, with the same classpath and single
`{"v":"achates-value/0.1","args":[1]}` row. The changed-byte home links
every original entry except `conf/net.properties`, whose last byte is
copied and XORed with 1.

| Plant | Main's observed result (red) | Branch's required result |
|---|---|---|
| `JAVA_HOME=<image>` | ArrayIndexOutOfBoundsException, exit 0 | Image mismatch, exit 2, no stdout/store entry |
| `JAVA_HOME` absent, image first on `PATH` | Same | Same |
| `JAVA_TOOL_OPTIONS=-Djava.home=<image>` | Same | Same; the tool launcher itself also prints its native "Picked up" diagnostic |
| `JAVA_OPTS=-Djava.home=<image>` | Same | Same |
| `ACHATES_OPTS=-Djava.home=<image>` | Same | Same |
| `conformance --jdk <image> --ops jdk_math_abs_i --profile smoke` | Pass, 60 rows; no refusal | Image mismatch before any report/store entry |
| Home with one byte changed outside `lib/modules` | NPE, exit 0; no refusal | Image mismatch, exit 2, no stdout/store entry |
| Main's image result, then pinned JVM, one scratch store | Replays ArrayIndexOutOfBoundsException | NPE, since the checked image's key differs |
| Fake `sh` first on caller `PATH`, capped batch | `FAKE_SH_MARKER`, injected option, inherited map | No marker or injected variable; exact fixed map |
| Same user's `jcmd <worker pid> VM.version` | Prints JVM version, exit 0 | AttachNotSupportedException; nonzero exit |
| Label key planted with **current code hashes** and wrong `ok 99` | Replays 99 | Computes 5, starts one worker, and stores under the checked image key |

The eight CLI image/cache plants are **8/8 red on main**; the pinned plain
run is green on main as a control (`second-main-image-red.log/.xml`, nine
tests, eight failures). Both shell and attach plants are red, and the
key-specific plant is red (`second-main-*.log/.xml`). Together this is
**11/11 discriminating plants red on main**. Raw route stdout/stderr is
in `second-main-routes/`: the replay is the old stored exception, not a
fresh run. The shell parent uses only controlled plant variables, so its
failure log contains no session credentials. The saved init-script overlay
also runs unrelated worker tests in the shell/attach red invocation;
their expected inheritance failures are not additional claimed plants.

An initial branch CLI run failed in baseline setup because the Java
compiler API did not expand a wildcard classpath. Enumerating the actual
jar paths fixed the test setup. The subsequent **9/9 branch CLI tests pass**
(`second-branch-image-green-initial.log/.xml`), including the eight plants
and plain NPE control. No result comparison was weakened. Final acceptance
and T0 results follow below when complete.

### Module acceptance and final checks

The required foreground command
`./gradlew :frontend:jvmrun:test :frontend:conformance:test`, with
`ACHATES_CACHE=$PWD/build/m6-p1-f1/store-second`, **passes**, exit 0:
**380.317 s wall, 593.584567 container CPU s**. It includes each module's
ordinary and gate-tagged tests; it is not a tier gate. Both environment
sets are **58/58 green** (58 worker children, 116 batch children in their
two modes). Shell/command-list/restart checks **3/3 green**, attach **1/1
green**, and the worker's 22-test suite including the current-code label
key plant is green. XML copies and raw cgroup snapshots are in
`m6-p1-f1-data/second-branch-*.xml` and `second-acceptance.*`.

The property guard was then strengthened to check method-reference handles
as well as ordinary calls. Its follow-up full worker/verify/differential
test run passes; the same invocation's broader CLI tests found a setup
mistake: the new test-root JVM property was outside L38.4's closed list,
and **83/292 CLI tests failed**, so that invocation exits 1
(`second-supplement.*`). The property was removed, not added to the trusted
list; `ImageRoutesTest` now derives its root from the existing, allowed
`achates.lean.dir`. The follow-up CLI/verify/differential command and final
image plants are recorded separately. No trusted rule was changed.

Lane T must still run the one gate and record its count of tool processes
that checked an image and its evidence JVM starts, together with the
CPU cost of the checks and the disabled-CDS starts. The module plant
counts above are not substituted for those gate counts. The gate must
also account for every changed outcome line and its cause; this lane S
record claims no full quick-profile comparison. No budget, share, cap,
wall limit, input count or probe calibration changes, and no host-load
wait or hook bypass.

Final corrected CLI/verify/differential tests **pass**, exit 0: **43.457 s
wall, 70.024512 container CPU s** (`second-cli-final.*`), with all **292/292
CLI tests green**, including all **17 extraction-memo tests**. The
property guard's final XML and hash tests are saved separately.

The final freshly installed CLI image suite **passes 9/9**, exit 0:
**11.230 s wall, 21.259389 container CPU s** (`second-image-final.*`),
including all eight image/cache plants plus the plain NPE control.
Combined with the final worker's shell, attach and current-code key tests,
the second part's discriminating plants are **11/11 green here**.

Two additional fresh-process probes run `diff` on Arith and `evidence --all`
with `JAVA_OPTS=-Djava.home=<image>`, each with a distinct scratch store
under `build/`. Both **exit 2**, with empty stdout and exactly one
`JDK_IMAGE_MISMATCH` line. Neither scratch store directory is created:
the early checks precede even extraction cache writes. Raw `.out`, `.err`
and `.exit` files are `second-diff-stop.*` and `second-evidence-stop.*`.

Every `bin/achates` in the new tests and probes uses a store below `build/`
or `--no-cache`; every Gradle invocation and T0 also explicitly selects
`build/m6-p1-f1/store-second`. The session's shared `ACHATES_CACHE` is never
used. An absent `/usr/bin/time` was caught before the module command
started; timings use the shell's `time` and cgroup CPU deltas instead.

The first foreground second-part T0 **fails at its fixed wall limit**,
not a pass: **W180.1/180 s, C/f356.3/240 CPU s, Q4/1, f1.00**, host load
2.32 (`second-t0-1.log`). All completed checks pass; the limit ends the
fresh scratch-store fixture build while it is compiling. An immediate
unchanged retry follows the operator's explicit "do not wait for the
host's load reading" instruction. It reuses **1,497 completed compiler
results**, compiles the remaining 313, builds all **1,884 variants**,
and finds all **1,884 IR documents, 1,884 manifests and 9,732 Lean modules
equal**. Neither failed T0 nor progress alone is counted as acceptance.

The unchanged retry **fails for a real reason outside this task**, not its
budget: the tool JVM's **49,152 KiB CodeCache fills**, disables compilation,
then kotlinc reports `java.lang.VirtualMachineError: Out of space in
CodeCache for adapters` while compiling generated **G0015.kt and G0023.kt**.
The differential exits 1 before producing a result table. Full log/table:
`second-t0-2.log`; **W66.1/180 s, C/f120.9/240 CPU s, Q4/1, f1.00**.
The step is `FAILED (1)`, not a wall-limit end or budget-only failure.
All earlier checks pass and all goldens are equal as above.

**Stopped under the session's outside-task-failure rule.** No further
standalone T0, compiler flag, code-cache size, input count, governance,
budget, share or limit change. The implementation and module acceptance
are complete, but this record is not a lane T readiness line. The
operator must route the generated-compiler failure before continuing the
task; the lane T gate, its process/start/cost counts, reviewer step and
merge still remain. The required checkpoint commit uses the ordinary hook
and its T0; a hook failure must not be bypassed.

The first ordinary checkpoint commit hook does not repeat the compiler
failure: it compiles no fixtures (all **1,810 compiler results** are now
cached), finds every golden equal and selects all **14,157 methods in
1,323 units**. Its fresh smoke differential is still progressing when
the fixed wall limit ends it. **Commit not made:** `second-checkpoint-hook-1.log`,
**W180.4/180 s, C/f592.7/240 CPU s, Q4/1, f1.00**, host load 6.47.
This is a T0 limit failure, not a pass. A normal commit retry is permitted
for this budget/limit condition and keeps completed content-keyed work,
all inputs and all limits unchanged; it uses the ordinary hook, with no
standalone acceptance rerun or host-load wait.

The unchanged **ordinary checkpoint hook retry passes T0**, exit 0:
**W115.6/180 s, C/f201.2/240 CPU s, Q4/1, f1.00**. Wall time exceeds the
60-second budget but the judged CPU is below the fixed share, so this is
a pass by PLAN 10.3(8). The smoke run completes **14,157/14,157 methods in
1,323 units, 678,126 rows, zero mismatches/errors/timeouts/crashes/unrun
rows/stopped batches**, **12,189 memoized**, with all fixture goldens
equal. Raw full table: `second-checkpoint-hook-pass.log`. The normal hook
commits the implementation and stop record at **95db6067**; never
`--no-verify`, no moved/hidden hook inputs, no shared store.

This passing required hook does not erase the earlier real cold-store
compiler failure, and no feature work resumes after the stop. The final
session-record commit records both outcomes; the task stays under Tasks
in progress, stopped under the outside-task-failure instruction, for the
operator to route before continuation. No lane T gate or review request
was run on lane S, and no task was marked Done.

## Round 9 continuation: stopped at the link-mode rule

Builder, 2026-10-14, lane S, starting from `37c8f1c0`. Read the three
task sections on M6-P1, decisions "M6-P1, round 8, the operator's answers"
and "M6-P1, round 9", summary section 15, and this branch's prior records.
The CodeCache triage permits continuation; its follow-up stays on main.

The initial draft added the immutable-home rule and real-path evidence
launches in verify, the actual tool-image check in Main/verify
(`/proc/self/exe`, the mapped `libjvm.so`, agreement with `java.home`),
the tool's checked identity in Fingerprints, and that identity in all
three in-process compiler keys. The assembler stays unmemoized. It also
extended the evidence-code guard to `jdk.jfr` names and native-loading
calls. No trusted component, fixture, expected file, promise or governance
file was edited.

That draft's literal mode-bit rule **rejects the installed pinned JDK**.
Foreground command, with a scratch ACHATES_CACHE below build/:

```
./gradlew :frontend:verify:test :frontend:cli:installDist --console=plain
```

Result: **exit 1, BUILD FAILED in 13 s; 42 verify tests, 3 failures**.
The three image tests fail with the same first entry:

```
JDK_IMAGE_WRITABLE home=/opt/java/openjdk entry=/opt/java/openjdk/legal/java.compiler/ADDITIONAL_LICENSE_INFO
stat (no dereference): symbolic link 777 uid=0
readlink: ../java.base/ADDITIONAL_LICENSE_INFO
stat -L (target): regular file 444 uid=0
```

The full install has **205 links, all uid 0, all mode 0777**; raw inventory
is `round9-link-modes.txt`. This conflicts with a literal reading of
round 9's requirement that every link have no group or other write bit.
Its own summary appendix already counts 205 links, but its permission
probe is `find -L`, which tests their targets. The
[Linux symlink(7) manual](https://man7.org/linux/man-pages/man7/symlink.7.html)
states that ordinary symlink modes are fixed at 0777, cannot be changed,
and are unused in operations. Therefore changing a link's mode cannot
make the literal rule pass on Linux.

Proposed clarification, **not implemented**: links themselves must belong
to root; their containing directories and every directory and file along
the target's path must belong to root with no group/other write. Apply
mode checks to files/directories rather than an ordinary link's fixed
mode. This establishes the requested immutability, but the builder does
not silently substitute it for the task's explicit link-bit wording.
The question is recorded under Needs a human in STATUS; no named fallback
applies. The full parts 3/4 acceptance cannot proceed before it is resolved.

Independent draft compiler-boundary checks ran once:

```
./gradlew :frontend:fixture:test --tests '*CompileImageKeyTest' --console=plain
```

**Exit 0, BUILD SUCCESSFUL in 2 s, 3/3 pass** (javac, ecj, kotlinc).
Each holds compiler labels, source, flags, classpath and code fixed,
changes only the image identity, gets distinct keys and cannot restore
another image's seeded compile result from the same store. These are
partial draft checks only: no planted red per key, no claim of the full
round-9 acceptance, and no lane T gate. Raw logs and XML are
`round9-initial.log`, `round9-initial-image.xml`,
`round9-compile-boundary.log` and `round9-compile-boundary.xml`.

The integration is **discarded**, rather than activating a check that
refuses every run on the project's pinned JDK or weakening the rule.
`round9-blocked-draft.patch` retains the unapplied prototype for the next
session; it is incomplete and unvalidated, not a production change. It
applies to this session's starting source with `git apply`, after the
rule has been clarified. Production sources remain exactly the parts
1/2 checkpoint. The draft rollback is the final checkpoint state, not
a temporary change for a hook; no implementation is reapplied after T0.

Still required: resolve the link rule; finish the production integration;
all S11/S12 plants, one red per JDK key, option routes including
JDK_JAVA_OPTIONS and _JAVA_OPTIONS, the harness planted red, extract and
javac plants, unchanged pinned IR/control, module acceptance and
fixture-format 6.3. Then the ordinary T0 hook and lane S readiness line;
the gate and its cold recomputation/count/CPU record remain on lane T.
All new commands use scratch stores under build/; no shared store, no
host-load wait, no budget/cap/share/limit change or hook bypass.

Checkpoint foreground `make t0` **PASS, exit 0**, using the prior scratch
store `build/m6-p1-f1/store-second`: **W11.5/180 s, C/f13.4/240 CPU s,
Q4/1, f1.00**, every row ok; Gradle test content hash memoized, no affected
fixture or differential result since HEAD. This validates the documentation
checkpoint with unchanged production sources; it does not validate the
unapplied draft. Raw full table: `round9-checkpoint-t0.log`. The normal
commit hook runs T0 again and is not bypassed.

## Round 10: parts 3 and 4 implemented on lane S

Builder, 2026-10-14, resumed from `49b88b2f`. Read the M6-P1 branch's
M6-P1-f1 section and rounds 8–10 amendments, decisions “M6-P1, round 9”
and “M6-P1, round 10”, summary sections 15–16, and the retained records.
The person's continuation brief answers the link-mode question; STATUS's
Needs a human entry is marked **answered**. The unapplied draft was applied
and completed against round 10, rather than treated as validated code.
The earlier literal-link failure remains a red, and is reproduced below.

### Rule and launch boundaries

The rule is the table in `git show M6-P1:plan/M6-tasks.md`,
**M6-P1-f1, amended at round 10**, *The rule, by kind*. `JdkImage.Entry`
and `entryRule` are its common boundary for system attributes and synthetic
plants. The system provider reads each entry with `NOFOLLOW_LINKS`, requests
uid for all kinds, and requests mode only for directories and regular files.
Links' own permission bits are never requested or used. The synthetic
link-count field demonstrates that a root file of mode 0644 with two names
passes; the system provider does not request a link count.

`Rule.resolve` judges `/`, each directory, each link and its end. It follows
relative and absolute link targets step by step, without normalizing away
a directory before `..`. It rejects missing ends, directory traversal
through a file, loops or more than 40 link traversals, and all other entry
kinds. Every directory and each link's end passes `FileStore.type()`'s
non-FUSE predicate. The collector judges a directory before listing it,
follows directory links with an ancestor-cycle check, and remembers the
logical relative name and the judged real file for the bytes read. There
is one protected walk; sorting these leaves preserves part 2's hash format.
Both archives still pass their file row, though their bytes remain omitted.
The **pin is unchanged**, `f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e`.

Each uid/gid map must contain precisely the one identity range
`0 0 4294967295`; multiple ranges, a shortened range, a translated range
and even a range split across lines fail. The effective uid must be
nonzero and `CapEff` zero. Failures identify the row/entry, map or store
with `JDK_IMAGE_WRITABLE`. Content/process-image failures use
`JDK_IMAGE_MISMATCH`. Main turns either into exit 2 and one diagnostic
line before a command is parsed or its implementation loaded. No evidence,
document, manifest, package, store write or cached result is returned.
Native launcher “Picked up” diagnostics are separate and stripped only
when checking the tool's own one-line diagnostic in a planted option test.

A successful selection is bound to its real home before a key or launch
can use it. Its check and subsequent executable naming use that binding,
including when a selected link is replaced or removed. `EvidenceJvm` is
still the sole executable-name construction. Its name helper also lets
`checkedTool` compare `/proc/self/exe` with that executable without adding
a launcher outside the construction. The distinct mapped `libjvm.so` in
`/proc/self/maps` must resolve to the same home's server library, and
`java.home` must resolve to that home. That home passes the same rule and
pin. The tool's default archive and L38.4's argument check remain as before.

Main and its in-process command factory check before registration/parse;
this covers every CLI command: extraction, checking, emission, scanning,
fixture build/goldens/listing, differential, evidence, conformance,
generation, corpus evaluation, mutation and informational commands. Library
entry points in `JvmRunner.run`/`objectInput`, `Harness`, `Compilers.compile`
and `EvidenceJvm.command` also check before their class reads, compile or
launch. Compile key construction checks before a restore. Extraction's
optional memo cannot swallow an image failure as an ordinary cache miss.

The final launch and identity searches are `round10-launch-census.txt`
and `round10-jdk-key-census.txt`. No new evidence launcher was found: the
15 original expressions plus the shared `EvidenceJvm` construction retain
the classes in the first census. The generated installed start script has
an assigned, empty `DEFAULT_JVM_OPTS`; caller option variables are
`JAVA_OPTS` and `ACHATES_OPTS`, beside the JVM/launcher's
`JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS`. All five get
`-Djava.home` routes. `JAVA_HOME` and `PATH` select the actual executable.
`JdkClosureCommand`'s version text is a readiness check, not a result key;
`Compilers.version` still describes compiler versions, beside the new image
part. The mutation harness's outer job stamp describes its own process,
OS, installed distribution, modules bytes and option variables; it is
not one of the evidence/extraction/compile keys. Its product subprocesses
enter Main's check and use the eleven keys below. No mutation stamp,
generator profile or program-input count changed.

### Permission, owners, store and harness plants

`ImageRuleTest`: **19/19 pass**, including the pinned physical inventory:
**205 links (all 0777), 248 regular files, 88 directories including the
home**. Synthetic cases exercise the actual predicates: root/non-root
owners, both write bits, sticky 1777, a hard-link count of 2, protected
root-owned mode-777 links, their containing directories, an outside
writable directory before `..`, a writable end, a second non-root link,
missing ends and loops, each non-file kind, both maps, three FUSE types,
overlay/ext4, uid 0, and each of the 64 capability bits. This container
cannot grant the rights or make root-owned entries, so these are the
specified function-boundary plants, not weakened filesystem assertions.

`RulePlants.java` compiles one changed untrusted class per scratch build,
then runs this same test class. **25/25 reds**, each exit 1 with a failing
assertion (the literal-link plant fails the pinned positive check):

| Disabled refusal / restored row | Red |
|---|---|
| Directory owner; group write 0775; other write 0757; sticky 1777 | 4 |
| File owner; group write 0664; other write 0646 | 3 |
| Link owner; second link owner; outside writable directory; writable link end | 4 |
| FIFO; socket; character device; block device | 4 |
| uid map; gid map | 2 |
| `fuse`; `fuseblk`; `fuse.sshfs` | 3 |
| Effective uid 0; nonzero effective capability | 2 |
| Missing end; link loop | 2 |
| Restore the literal link-mode check (and its link-mode attribute read only) | 1 |

The last refuses the same pinned legal link as `49b88b2f`; no directory or
regular-file predicate changes in that plant. Wall time per red is in
`round10-rule-plants.log`; logs per row are in `round10-rule-reds/`.
All overlays stay in `build/m6-p1-f1/round10-rule-plants`; no product source,
tier classpath, fixture or hook is changed for a red.

The evidence-code guard now also checks raw constants for `jdk/jfr/` or
`jdk.jfr.` (including descriptors, signatures, handles and class-name
strings), and calls/bootstrapped handles to System/Runtime native loaders.
`HarnessPlant.java` compiles a scratch WorkerMain with an uncalled method
naming FlightRecorder and calling `System.loadLibrary`, and supplies a
scratch mirror of the four modules to the ordinary guard. **One red,
exit 1, both references diagnosed** (`round10-harness-red.log`). No native
library is actually loaded. The unmodified guard passes in module acceptance.

### Round 9's four process/path plants

`ImmutableRoutesTest` archives only verify/jvmrun/conformance main sources
from **`cdf3e972`**, compiles them into build/, and uses them as the part-2
baseline in fresh probe JVMs. Every store is scratch. Each test records
the old behavior before the branch behavior in one invocation; no worktree
is created and no product source is restored.

| Probe | Part 2 (red) | Parts 3/4 (green) |
|---|---|---|
| S11: tool on an equal writable copy, two starts, rename a script over `bin/java` between them | NPE then ArrayIndexOutOfBoundsException | `JDK_IMAGE_WRITABLE`, before first start, no stdout or store |
| Replace the selected link between starts with a link to that scripted copy | NPE then ArrayIndexOutOfBoundsException | Two NPEs through the bound real home |
| Select a home of links equal byte for byte | Accepted, NPE | `JDK_IMAGE_WRITABLE`, no evidence/result/store |
| Seed a pinned result, then select an equal writable copy in a fresh tool process | Cached NPE returned | `JDK_IMAGE_WRITABLE`, no stored result returned |

**4/4 pass**, with both sides' statements and raw paths in
`round10-green/TEST-achates.jvmrun.ImmutableRoutesTest.xml`. NPE means
`java.lang.NullPointerException` throughout these tables.

### Eleven keys, each at fixed code

Production takes the measured image at each construction boundary;
package-private overloads let tests vary only that identity. There is no
second production pin. Each key has two tests: the measured hash is its
JDK part and another hash gives a different key; a store seeded under the
other image cannot replay at the pinned key in the same build. The worker
actually computes NPE instead of the seeded ArrayIndexOutOfBoundsException;
DiffUnits/DiffCommand run the real differential engine with deterministic
sides; the witness, conformance and extraction key tests check their own
store lookups, and compiler tests check the actual CompileCache restore.
A control proves the seeded key is retrievable.

| Key | Boundary / tests | Own red |
|---|---|---|
| JvmRunner `jdk` | `resultKey`; jvmrun ImageKeyTest | JvmRunner |
| DiffUnits evidence identity | its `config`; CLI ImageKeyTest | DiffUnits |
| DiffCommand evidence identity | its separate `config`; CLI ImageKeyTest | DiffCommand |
| EvidenceJudge witness `jdk` | `witnessKey`; CLI ImageKeyTest | EvidenceJudge |
| Harness `conformance-result/1` | `resultKey`; conformance ImageKeyTest | Harness-result |
| Harness `ground-truth/1` | `truthKey`; conformance ImageKeyTest | Harness-truth |
| ExtractionMemo unit | `unitKey`; CLI ImageKeyTest | Extraction-unit |
| ExtractionMemo pack | `packKey`; CLI ImageKeyTest | Extraction-pack |
| javac compile | `CompileCache.key`; CompileImageKeyTest | compile-javac |
| ECJ compile | same boundary, own case | compile-ecj |
| kotlinc compile | same boundary, own case | compile-kotlinc |

**22/22 branch cases pass**. `KeyPlants.java` replaces only each named
key's JDK part with the actual same-process version/VM label (Harness's
release text), compiles a scratch overlay, and runs both tests in that
one build. **11/11 reds, both tests failing per key**, all exit 1.
The javac/ECJ/kotlinc plants change only the selected compiler's key;
the unit/pack and result/truth plants change only their selected key.
The final literal-label run is `round10-key-plants-final.log/.time`:
**W36.830 s, shell U+S41.464 s**, with one log per key in
`round10-key-reds/`. The earlier marker-label pilot was also red; only the
literal-label final is claimed here. Sources and exporter are retained in
`m6-p1-f1-tools/`, beside this note, so the isolated runs are reproducible.

### Tool-image routes, main first

The evidence route tests now include both missing option variables.
On the saved original main distribution (`build/m6-p1-f1/main-cli`):
**10/10 evidence image/cache plants fail**, with the pinned plain control
passing (11 cases, 10 failures). Both new option routes run the same-label
image and print ArrayIndexOutOfBoundsException. Raw XML is
`round10-main/TEST-achates.cli.ImageRoutesTest.xml`; the initial combined
run also exposed the scratch javac header's invalid feature token, which
was repaired before counting that compile plant.

Part 4 uses a second `jlink` image **without `--add-options`**, so it adds
no argument for L38.4 to refuse. Its main probes give:

| `achates extract` selection | Main | Branch |
|---|---|---|
| `JAVA_HOME=<image>` | Exit 0, document written | Exit 2, image stop first, no document/store/stdout |
| Image first on PATH, JAVA_HOME absent | Same | Same |
| `-Djava.home=<image>` in each of the five option variables | Existing L38.4 input-argument refusal, exit 2, no document | Image stop first, before reaching L38.4 |
| Equal writable full copy | Exit 0, document written | Exit 2, `JDK_IMAGE_WRITABLE`, no output/store |
| Full copy with one changed byte of `conf/net.properties` | Exit 0, document written | Same stop, no output/store |
| Pinned home, no plant | Exit 0 | Exit 0, **IR equal byte for byte to main** |

The javac route builds one valid scratch fixture under `JAVA_HOME=<image>`.
Main **compiles and memoizes it under its label** (red, exit 0); the branch
stops before parsing the build command, with no output directory or store.
The repaired main run is `round10-main-final.log/.time` and
`round10-main/TEST-achates.cli.ToolImageRoutesTest-final.xml`:
**W10.769 s**, all 11 probe assertions pass, four wrong-image extraction
successes and one label-keyed compile recorded. Five already-refused
option routes are not counted as new red successes. This is a probe run,
not a gate. The earlier one-byte home of links with a `-D` option met
L38.4 already; the final byte probe instead executes from the full changed
home with no option, and is red on main.

On the branch, **11/11 evidence route cases and 11/11 tool route cases
pass**, including their plain controls and empty output/store assertions.
The initial baseline overlay lacked CLI resources; the helper now retains
version/command-registration resources while recompiling only the six
untrusted modules. Its original main code is not patched. Other development
failures were the observer file accidentally changing the test classpath
hash (moved outside the classpath), the old HarnessTest expecting the
bytes stop where the new directory row stops first (now the exact writable
stop), and a try-with-resources warning in the two-start test (explicit
lifecycle now). All were corrected before the final module run; no product
comparison, golden, permission rule or budget was loosened.

### Four routes not closed: the system's

Measurements: `round10-system-measurements.log`. Both maps are the single
identity range, effective uid 1000, CapEff 0, and the JDK is on `overlay`.

| Route | This container's measurement and limit |
|---|---|
| Root changes the image during a run | **Not closed: the system's.** `/`, `/opt`, `/opt/java`, the home and its entries are root's; containing directories 0755. The session is uid 1000 with CapEff 0. Root's authority to change them is outside this check. |
| A mount the administrator lets a user remove or replace | **Not closed: the system's.** No `/dev/fuse`, `fusermount`, `fusermount3` or `udisksctl`; `/etc/fstab` says `UNCONFIGURED FSTAB FOR BASE SYSTEM`; JDK mount `overlay`. `unshare -Ur true` fails `Operation not permitted`. Kernel mount metadata does not say who the administrator allows to unmount a volume. |
| C library and dynamic linker outside the home | **Not closed: the system's.** `ldd lib/server/libjvm.so` names libdl, libpthread, librt, libm, libc and ld-linux. Their resolved `/usr/lib/x86_64-linux-gnu` files and every containing directory are uid/gid 0, no group/other write: libc/ld-linux 0755, others 0644, directories 0755. The built environment still excludes LD_PRELOAD/LD_LIBRARY_PATH; their plants pass. The image rule does not hash these system libraries. |
| A debugger writing JVM memory | **Not closed: the system's.** `kernel/yama/ptrace_scope=1`, session CapEff 0. The system restricts tracing to descendants. DisableAttachMechanism stops jcmd, not ptrace; the earlier attach plant still passes. A debugger-written execution is outside A by *Nothing outside the JVMS*. |

### Final module acceptance and lane T work

Foreground, scratch store, no profile/count/budget/share/limit change:

```
ACHATES_CACHE="$PWD/build/m6-p1-f1/store-round10-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:fixture:test :frontend:cli:test --console=plain
```

**PASS, exit 0, W406.605 s**, container CPU delta **923.386991 s**,
shell U+S1.700 s (the daemon/its workers are in the container reading).
**795 tests, no failure/error/skip**: verify 61; jvmrun 121 + 4 gate-tagged;
conformance 167 + 3; fixture 101; CLI 302 + 36. `round10-acceptance.log`,
`.time`, `.cpu-start/.cpu-end` and `-counts.log` retain the run. The printed
`deep <case>` names are the format tests' case names, not a deep-tier run.
The records in `round10-green/` are from this final implementation.

The three original direct option commands, now on all four parts, still
print exactly `throw java.lang.NullPointerException` in the value format:
`JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, each set to
`-XX:MaxJavaStackTraceDepth=4`, `bin/achates jvm-run --no-cache --heap-check`
on the tests' plain `p.K#param(I)I`, one row `{"v":"achates-value/0.1","args":[1]}`.
Their `round10-param-*.out/.err` retain stdout and the native launcher's
option notice. Each uses a scratch ACHATES_CACHE below build/.

One fresh-process check measurement, with the gate's C1 tier flag and
SerialGC, passes the unchanged pin: **W2.200343 s, current-thread CPU
2.158258 s**, one check, the 88/248/205 inventory. This is not round 8's
0.22 s warm/C2 hash measurement; it includes the new rule and the tool's
process-image check under C1. `ImageMeasurement.java` and
`round10-image-measurement.log` keep the command/result. Lane T must count
its own tool processes/checks, evidence starts, and cold compile/extraction
steps and record their CPU in its gate; these lane S module/probe counts
are not a substitute for that gate record.

**No gate on lane S.** Parts 1–4's merge still waits for C1's close; the
operator's lane T gate, reviewer step on lane L, and merge gate remain.
No trusted path, tracked fixture/golden, promise or governance file changed.
Ordinary `make t0` and the hook use this container's own ACHATES_CACHE
unchanged, with no host-load wait and no hook bypass. The T0/commit record
follows below.

First ordinary T0: **FAIL at its fixed wall limit**, W180.1/180 s,
C/f408.6/240 CPU s, Q4/1/f1.00, final host load 2.32. The Gradle tests
passed (75.9 s); lint passed; fixture recompilation under the new compile
keys was making progress when its remaining 94.3 s ended. No functional
test failure or CodeCache error occurred. `round10-t0-first.log` is the
complete table. The unchanged command is retried using only its completed
memo entries, without waiting for a host-load value or moving a budget.

Second ordinary T0: **FAIL at the wall limit**, W180.4/180 s,
C/f442.7/240 s, Q4/1/f1.00, final host load 6.80. Fixture compilation
finished (35.5 s) and all goldens equaled the record; the cold smoke
comparison was still progressing when its remaining 122.2 s ended.
`round10-t0-second.log` retains the full table. Third ordinary T0:
**all steps pass but T0 FAILS over its CPU budget**, W127.2/180 s,
C/f391.5/240 s, Q4/1/f1.00. Smoke **14,157/14,157 methods**, 678,126 rows,
zero mismatch/error/timeout/crash/unrun/stopped batch; 5,028 memoized.
This is not counted as a passing T0 (`round10-t0-third.log`).

Fourth unchanged ordinary T0: **PASS, exit 0**, **W47.0/180 s,
C/f114.3/240 CPU s**, Q4/1/f1.00. Every row ok. All **1,884 IR, 1,884
manifests and 9,732 Lean modules equal**; smoke **14,157/14,157**, 678,126
rows, zero mismatches/errors/timeouts/crashes, all method results memoized.
`round10-t0-pass.log` retains the complete table. No hook bypass, shared
store cleaning or manual seeding occurred; only the ordinary tier's own
completed results warmed its store. These repeats address the unresolved
T0 limits/budget, and are not gate reruns. The person's no-host-load-wait
instruction applies to every attempt. The final source has not changed
since the passing 795-test acceptance. Pinned p.K IR SHA-256 both ways:
`3598a0a816d64f6b1e746f00659d865e4875e149c5243f7153e2dd59b61306df`
(`round10-pinned-ir-sha256.txt`).

**M6-P1-f1 · ready for its gate on lane T (parts 1 to 4).** The normal
commit hook enforces T0 once more. Done/review request/merge follow the
lane T gate, not this lane S checkpoint.

## Round 11: one store, the system's own

2026-10-14, builder, lane S (cpuset 16–19, quota four cores), continuation
of `670dc105`. The rule is read from `git show M6-P1:plan/M6-tasks.md`,
**M6-P1-f1, amended at round 11**, *One store, the system's own*, together
with round 10's in-place amendments, decision **M6-P1, round 11**, and
`git show M6-P1:docs/notes/promise-v4-summary.md`, section 17. This section
supersedes round 10's FileStore reading and its four system-route rows.
The lane T gate waits for this checkpoint; no gate runs on lane S.

### The common rule and its stop

`JdkImage.Rule` reads `/proc/self/mountinfo` once through `Access.mountinfo`
when the protected walk starts. `StoreRule` parses that snapshot and
judges each path immediately before its attributes are read by the rule
by kind. This includes regular files, links and the archives whose bytes
are excluded, every ancestor, and each component/end of a link's
resolution outside the home. The same walk collects the files the bytes
check reads; evidence selection and `checkedTool` both use it. There is
no `Files.getFileStore` or `FileStore.type()` call.

The parser reads the six fixed fields, optional fields up to `-`, and
exactly the type, source and super options after it. It decodes `\ooo` in
both the root within the store and the mount point, and compares device
numbers numerically. Unknown optional fields remain accepted. S5 reads
an exact `idmapped` token in the mount's own options, never an optional
field or the super options. Malformed numbers, paths, escapes and field
counts refuse S1. Each failure names `store=S1` through `store=S5` with
the line, root count, mount point/type or idmapped mount that failed;
newlines in a decoded path are escaped in the diagnostic. The existing
CLI/runner handling gives exit 2, no stdout, evidence start, store write,
result replay or fallback.

The parser's sources inspected for this change:
[proc_pid_mountinfo(5)](https://man7.org/linux/man-pages/man5/proc_pid_mountinfo.5.html)
(the fixed/optional fields and per-mount versus per-store options), and
[Linux v6.14 fs/proc_namespace.c](https://github.com/torvalds/linux/blob/v6.14/fs/proc_namespace.c)
(`show_mountinfo` and `show_vfsmnt_opts`: `idmapped` is a per-mount option).
The type list and its permission-code rationale remain the plan's; this
change adds no kind. The image pin stays
`f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e`.
No key construction, key part, compiler flags, profile, evidence input
count, budget, share or wall limit changes in this continuation.

### This container's table and the accepted walk

`m6-p1-f1-data/round11-mountinfo.txt` is the saved complete table;
`round11-judged-paths.txt` lists each actual judged path, its kind and
`lstat` device, produced by `StoreCensus.java` from the production walk.
`round11-census.log` records:

```text
accepted mounts=50 root_id=1044 parent=1007 type=overlay device=0:66 own_options=[rw, relatime] paths=544 rows=[S1, S2, S3, S4, S5]
root-store mounts=[/]
idmapped mounts=0
lowerdir paths=12 visible=0
upperdir paths=1 visible=0
workdir paths=1 visible=0
```

The 544 paths are the home's 541 entries (home included) and `/`, `/opt`,
`/opt/java`; each has device `0:66`. Only `/` among their mount points is
in the table. The end-to-end plant walks `/opt/java/openjdk`, asserts
S1–S5 ran, all 544 paths were judged, and precisely one mount lies on the
walk, then checks both the evidence and tool identities against the pin.
The same test gives the container's table and the actual judged paths to
`StoreRule`. Round 10's positive inventory remains 205 root links, 248
regular files and 88 directories. This container differs from the
architect's census only in its mount id/device and host snapshot paths.

### Store plants and one red per row

`ImageStoreTest` passes **35/35** cases. Its function-boundary inputs are
the table text and the judged paths; actual mounting remains impossible
here. Accepted: each root type `ext4`, `xfs`, `btrfs`, `tmpfs`, `overlay`;
an idmapped mount of another store off the way; another store mounted off
the way. Optional-field/super-option tokens named `idmapped` and an own
option named `notidmapped` do not incorrectly fire S5.

| Row | Refused plants, each asserting its own row |
|---|---|
| S1 | Unreadable table, including a provider throwing IOException; a line with no `-`; short lines, bad device number, missing post-separator fields, malformed octal escape, relative root, extra fields and an interior empty line |
| S2 | No root (empty table and a non-root mount alone); two mounts at `/` |
| S3 | CIFS with S14's options at `/opt`; separate ext4 at `/opt`, the home, `lib`, and the file `release`; mounts at an outside link-resolution directory/end; a mounted link; escaped `/opt/a\040b` on the way to `/opt/a b` |
| S4 | `fuse`, `fuseblk`, `fuse.sshfs`, `nfs`, `nfs4`, `cifs`, `smb3`, `9p`, `virtiofs`, `vfat`, `zfs`, `rootfs`, and the plan's other excluded examples `exfat`, `ntfs3`, `f2fs` |
| S5 | Idmapped root; root device idmapped at `/mnt/u`; the latter with an equivalent zero-padded device number |

The escaped-path plant also asserts decoding of space, tab, newline and
backslash in the mount root. The outside-link and mounted-link plants
use `Rule.resolve` itself, ensuring its path collection reaches S3.

`StorePlants.java` compiles a scratch `JdkImage` per row and runs that
same test class with only one row's refusal disabled. **5/5 reds**, each
child exit 1 and a failing assertion in the named row's test:
S1 skips the malformed-line refusal; S2 disables the root-count refusal;
S3 disables the judged-mount refusal; S4 disables the type refusal; S5
disables the same-device idmapped refusal. Unmodified branch tests pass.
Raw logs are `round11-store-reds/`; the driver log/timing is
`round11-store-plants.log/.time`. These scratch overlays never alter a
product source, tier classpath or hook. The S1 red exercises a malformed
line with an otherwise valid root, so it cannot be caught accidentally
by S2. The S2 red reaches the two-root case first: with only S2 disabled,
the remaining S3 refuses the second root at `/`, and the assertion
catches that wrong stop row. It therefore does not depend on the later
missing-root lookup crashing.

Round 9's process/path plants, round 10's CLI route/key/harness plants,
and `RulePlants.java` keep their code. `ImageRuleTest.World` adapts its
synthetic store map to the mount-table provider; its existing FUSE plants
now reach S3 for a mount on the way, and an added direct assertion keeps
the root-type S4 refusal discriminating for the unchanged red driver.
The entry, rights, map, resolution and key predicates are unchanged.

### Five routes not closed: the system's

Measurements: `round11-system-measurements.log`, the saved mount table
and `round11-census.log`. Each row remains **not closed: the system's**.

| Route | This container's measurement and limit |
|---|---|
| Root changes the image during a run | `/`, `/opt`, `/opt/java` and the home are uid/gid 0, mode 0755; the pinned inventory passes its owner/mode rows. The session is uid/gid 1000 with CapEff 0 and both identity maps. Root's authority to change the image remains the system's. |
| The administrator's grants beyond the owners, modes and mounts read | `mount` and `umount` are root's 4755; `/etc/fstab` is unconfigured. `sudo`, `fusermount`, `fusermount3`, `pmount` and `udisksctl` are absent, as are `/dev/fuse` and `/dev/loop*`. The session's sole group is 1000. `unshare -U` and `unshare -m` each fail Operation not permitted. A mount on the way at this check is refused; grants to make a later mount or change the image through a privileged helper are system configuration. |
| What the root's store rests on | One overlay root, own options `rw,relatime`, device `0:66`. Its twelve lower layers, upper and work directory are `/var/lib/containerd/.../snapshots/<n>/...` paths chosen by the runtime; none exists in this view. Their backing stores or writers cannot be judged here. |
| C library and dynamic linker outside the home | `ldd lib/server/libjvm.so` resolves libdl, libpthread, librt, libm, libc and ld-linux into `/usr/lib/x86_64-linux-gnu`. The files and every containing directory are uid/gid 0 with no group/other write: libc/ld-linux 0755, the others 0644, directories 0755. Their bytes are outside the image hash. The constructed environment still omits LD_PRELOAD/LD_LIBRARY_PATH, covered by the retained plants. |
| A debugger writing a frame or the heap during the activation | `kernel/yama/ptrace_scope=1`, session CapEff 0. Descendant-only tracing still permits the runner's caller or a debugger that started it to trace evidence. DisableAttachMechanism keeps out jcmd, not ptrace. An execution during whose activation a debugger writes a frame or the heap is outside A by Nothing outside the JVMS; merely reading is not that exclusion. |

### Earlier scratch-home stops, before and after

The original plants' code and assertions are retained. The "before"
side is round 10's final 795-test acceptance, identified by its saved XML
scratch names; those raw scratch stderr/stdout files are still present.
The "after" side is this continuation's passing five-module acceptance.
`RouteStops.java` reads those two records and preserves all their raw
stderr/stdout in `round11-route-stops/`, with exact before/after diagnostics
in `round11-route-stops.log`. It runs no tool process and changes no
plant. DIRECTORY below names `/home/wenye/projects/codetrans/achates`;
S3 names the ext4 mount at that same path, which contains every build
scratch home. MISMATCH below means `actual=process-image-inconsistent`.

| Original plant / raw stderr stem | Round 10 stop | Round 11 stop |
|---|---|---|
| S11 two starts, `two-branch` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Home of links, `links-branch` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Stored result under writable copy, `stored-false` | WRITABLE, DIRECTORY | WRITABLE, store=S3; no result returned |
| Replaced selection, `link-false` | No stop; two NPEs via bound pinned home | Same |
| Evidence image, `JAVA_HOME` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Evidence image, `PATH` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Evidence image, `JAVA_TOOL_OPTIONS` | MISMATCH | Same |
| Evidence image, `JDK_JAVA_OPTIONS` | MISMATCH | Same |
| Evidence image, `_JAVA_OPTIONS` | MISMATCH | Same |
| Evidence image, `JAVA_OPTS` | MISMATCH | Same |
| Evidence image, `ACHATES_OPTS` | MISMATCH | Same |
| Conformance explicit home, `conformance` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Evidence byte home, `one-byte` | MISMATCH | Same |
| Tool extraction, `tool-JAVA_HOME` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Tool extraction, `tool-PATH` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Tool extraction, `tool-JAVA_TOOL_OPTIONS` | MISMATCH | Same |
| Tool extraction, `tool-JDK_JAVA_OPTIONS` | MISMATCH | Same |
| Tool extraction, `tool-_JAVA_OPTIONS` | MISMATCH | Same |
| Tool extraction, `tool-JAVA_OPTS` | MISMATCH | Same |
| Tool extraction, `tool-ACHATES_OPTS` | MISMATCH | Same |
| Tool extraction writable copy, `tool-copy` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| Tool extraction changed byte, `tool-byte` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |
| javac compile under another image, `tool-javac` | WRITABLE, DIRECTORY | WRITABLE, store=S3 |

Every scratch-image refusal still exits 2 with empty stdout, no output
file and no new stored entry, as the unchanged tests assert. In the five
option routes and the evidence byte route, the actual executable is
pinned but `java.home` is redirected; the process-image mismatch precedes
the store walk. Pinned controls, replay separation, and main/branch IR
equality continue to pass. The old part-2/main reds remain the records
above; no new red on main is required by this store-only continuation.

### Module acceptance on lane S

Foreground command, its own scratch store, unchanged profiles/counts:

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/round11/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:fixture:test :frontend:cli:test --console=plain
```

**PASS, exit 0, 830 tests, no failure/error/skip**: verify 96;
jvmrun 121 normal + 4 gate-tagged; conformance 167 + 3; fixture 101;
CLI 302 + 36. **W406.783 s, observed whole-container CPU delta
926.115699 s**, shell U+S1.723 s; this is untimed lane S acceptance, not
a tier or cap judgment. The short census and route-record helpers also
ran during this observation. `round11-acceptance.log/.time/.cpu-start/
.cpu-end` and `round11-acceptance-counts.log` retain the record. Printed
`deep <case>` names are format-test case names, not a deep-tier run.

Afterward the S2 test's two-root assertion was placed before its
missing-root assertions, so its red checks the required S2 diagnostic before the
missing-root lookup can crash. No assertion or input changed; final
`:frontend:verify:test` passes all 96 cases (`round11-verify-final.*`).
The final StorePlants run uses that ordering and the final production
source; every row is caught by its own assertion. The rest of the
five-module acceptance is unchanged, with all process/CLI/key plants
passing; none of their code changed in this continuation.

Final store-row red driver: **5/5, exit 0**, W14.888 s, shell U+S17.445 s;
each child exits 1 (`round11-store-plants.*`, `round11-store-reds/`).
The unchanged round-10 `RulePlants.java` also ran on the final code:
**25/25 reds, driver exit 0**, W69.461 s, shell U+S79.511 s, each child
exit 1. `round11-rule-plants.*` and `round11-rule-reds/` retain that run,
including the three FUSE root-type cases and the literal link-mode plant.
The unchanged eleven per-key red records above remain applicable: no
key code changed; their 22 positive fixed-code/replay tests pass again in
the five-module acceptance. The harness-code guard and attach/environment
plants also pass unchanged there. Final verify-only acceptance takes
W6.981 s, shell U+S1.137 s. No gate or deep run occurred on lane S.

The single fresh-process `ImageMeasurement.java` check uses the same
C1/SerialGC flags as round 10 and exercises `checkedTool`, including the
store rule; the exact timing and unchanged inventory are retained in
`round11-image-measurement.log`. Lane T still must count its own checks,
evidence starts and cold compile/extraction work in the gate. Every tool
probe/test uses its own scratch ACHATES_CACHE under build/ or --no-cache.
Ordinary T0 and the hook keep this container's ACHATES_CACHE=/cache/achates
unchanged, with no load wait, cache cleaning/seeding or hook bypass.

First ordinary T0: **FAIL at its fixed wall limit**, W180.0/180 s,
C/f565.8/240 CPU s, Q4/1/f1.00, final host load 5.49. Gradle tests,
installation, lint, fixture build/list, golden check and Lean build all
passed. The smoke differential consumed 286.0 CPU s in its remaining
85.7 s and was still doing work when the limit ended it; no functional
failure was reported. `round11-t0-first.log` retains the complete output
and table. It is not a passing T0. The ordinary command is retried with
only its own completed memo results, immediately, without waiting for a
host-load reading. Before the retry the escaped-mount test was made to
pass `/opt/a b` explicitly as the selected home as well as the judged
path, asserting that home in the S3 diagnostic; the same 35 cases and
all production code are retained. The retry's normal Gradle task checks
this final test source.

Second ordinary T0: **every step passed, but T0 FAILED over its CPU
budget**, W128.9/180 s, C/f383.5/240 CPU s, Q4/1/f1.00. The smoke
comparison completed all 14,157 methods and 678,126 rows without a
mismatch/error/timeout/crash; its own step used 352.0 CPU s in 103.4 s.
This is not counted as a passing T0. The complete table/output is
`round11-t0-second.log`; the same command is immediately retried with
its completed memo results and no host-load wait or change of any
budget, share, limit or input. The final test source passed in its normal
Gradle step, including the explicit spaced-home diagnostic.

Third unchanged ordinary T0: **PASS, exit 0**, W45.2/180 s,
C/f109.6/240 CPU s, Q4/1/f1.00; every row ok. Smoke passes all
14,157 methods and 678,126 rows, all 14,157 results memoized, zero
mismatches/errors/timeouts/crashes/unrun rows/stopped batches. All 1,810
memoized compiles are reused, no fresh compile, and no affected golden
moves. `round11-t0-third.log` retains the complete output/table. No T0
budget-only failure is counted as a pass; the two earlier attempts remain
recorded. The ordinary commit hook enforces T0 again without a bypass.

Fresh-process check observation: **W2.146509 s, current-thread CPU
2.145438 s**, one checkedTool check, inventory 88/248/205, unchanged pin.
The same five store-row reds are recorded once more against the explicitly
selected spaced-home test source (`round11-store-plants-explicit-home.*`);
that diagnostic-only test refinement changes no production rule or count.

**M6-P1-f1 · ready for its gate on lane T (parts 1 to 4, with round 11's store rule).**
The task stays under Tasks in progress; no lane S gate, Done line or review
request. The reviewer step on lane L and the operator's merge gate follow
the lane T gate. No trusted path, tracked fixture/golden, promise package
or governance file changed in this continuation.

Explicit-spaced-home red record: **5/5, driver exit 0**, every child
exit 1, W14.984 s, shell U+S17.520 s. Individual logs:
`round11-store-reds-explicit-home/`. The earlier S2-ordering red record
above remains retained separately.

## Round 13: the bytes once for each image state

Continued from `4356d2b8`, lane S, cpuset `16-19`, four-core quota,
2026-10-14. Read the amended part 6 and decision “M6-P1, round 13”
on `M6-P1`, and section 19 of that branch's `promise-v4-summary.md`.
The earlier cap rise belongs to this branch's image hashing, not to the
unchanged reviewer set. No gate, cap, budget, share, limit, fixture,
golden, trusted path, promise or governance file changes here.

`checked` now judges process rights and maps, captures the full image
walk, then builds the state key before opening image content. The key
contains `jdk-image-check/1`, the whole checking jar or class directory's
hash, the packaged pin, real home, every captured path in unsigned UTF-8
order, its entire no-follow unix view except last access time, link text,
mountinfo as read and boot id. The walk supplies both the key's view and
the resolved leaves used for hashing; hashing does not walk again.
Only an exact pin-valued record replaces hashing, and only an equal hash
is written atomically through `MemoCache`. The record has its own
`jdk-image-check/` namespace in the command's selected store. The early
CLI option reader selects `--cache`, `ACHATES_CACHE` or the default,
including `--root` and argument files; `--no-cache` disables records.
An unavailable or unwritable store falls back to hashing. No result is
read before the check. The process's checked-home bindings remain.

**Unix-view observation.** The installed Java 21 provider returns 20
names from `Files.readAttributes(path, "unix:*", NOFOLLOW_LINKS)`:
`creationTime`, `ctime`, `dev`, `fileKey`, `gid`, `group`, `ino`,
`isDirectory`, `isOther`, `isRegularFile`, `isSymbolicLink`,
`lastAccessTime`, `lastModifiedTime`, `mode`, `nlink`, `owner`,
`permissions`, `rdev`, `size`, `uid`. Production retains that entire
map rather than a typed list; the attribute plants enumerate the map's
own names. Permission values are sets, so their encoding sorts members
instead of relying on iteration order across JVM processes. Link mode
is captured in that map but still judges nothing. The production census
retains all 544 judged paths and 205 link texts. Mountinfo and boot id
equal the snapshots read by the pass.

**New plants, green.** `ImageRecordTest` passes 7/7. Its fresh processes
report `hashes=1 bytes=279554136`, then `hashes=0 bytes=0`, then under
`--no-cache` `hashes=1 bytes=279554136`; the store holds exactly one
pin record. All 60 generated attribute plants (directory, file, link)
pass: each non-access-time field alone misses and hashes; access time
alone finds. Home, path, link text, mount table, boot, pin and code
plants pass, as does canonical path ordering. Wrong hashes, malformed
bytes and a pin with an extra newline hash; a mismatching image writes
no record. S1–S5 each refuse with a record already present; a refusal
does not even open the supplied store or read the checking code for
the key.

`ImageRecordCopyTest` passes 1/1: `/bin/cp -a --reflink=auto` copies the
entire home into the module's `build/`, and the unchanged tree hash equals
the pin. Its own attributes and link texts determine the planted key.
Only during capture are the rule's uid/mode and mount view synthetic,
since this container cannot make those scratch paths root's or remove
the checkout's mount; the key retains the real attribute and mount
snapshots. The real pass refuses `JDK_IMAGE_WRITABLE`, `store=S3` at
the checkout mount, before reading the planted record. The function
plants separately exercise the directory row.

`ImageStoreOptionsTest` passes 1/1, including explicit cache precedence,
`--no-cache`, `--no-cache=false` and an argument file, without opening
a store. `ImageStoreProcessTest` passes 1/1 in the isolated judge:
fresh actual CLI processes write one record in the explicit store,
reuse it, and under `--no-cache` create neither the explicit store nor
the environment store. Every child uses scratch `ACHATES_CACHE` under
`build/`.

**Reds and retained plants.** `RecordPlants.java` compiles two scratch
overlays, never changing product sources: a found record bypasses the
rule; the key omits attributes. Both child judges exit 1 with their own
assertion failures; the driver exits 0. The corresponding tests pass on
the branch. Unchanged `RulePlants.java`: 25/25 reds caught, including
the literal link-mode refusal. Unchanged `StorePlants.java`: 5/5 own-row
reds caught. Existing fixed-code checked-image key tests retain their
code and pass in the completed fast-module run; no result-key
construction changes. Raw records: `m6-p1-f1-data/round13/`.

**Unchanged review/M5-T2c, scratch cold then warm.** `ProbeReview.sh`
uses the branch's actual installed CLI and the unchanged reviewer set.
A scratch root under `build/` links to this checkout's trees; only its
launcher wrapper records each invocation before execing the real
launcher. Both runs use the same initially empty scratch store, never
the shared store. Bash's foreground `time` measures user plus system
CPU of the set and its children; these are lane S observations, not a
cap judgment or lane T's required row.

| Store | Wall s | User CPU s | System CPU s | Total CPU s | Tool processes | New image records / full hashes |
|---|---:|---:|---:|---:|---:|---:|
| cold | 30.959 | 41.815 | 3.855 | 45.670 | 42 | 1 |
| warm | 29.631 | 40.168 | 3.720 | 43.888 | 42 | 0 |

Both runs exit 0, all 272 checks pass. One pin-valued image record
exists after each run. The hash count follows from those new records
in this writable, initially empty store and the tested exact-hit path;
the fresh-process function plant independently counts the hashing
callback. No reviewer input, script or cap changes. An initial probe
attempt did not start a tool because `/usr/bin/time` is unavailable;
the helper uses Bash's existing `time` instead. The resulting store was
still empty before the cold run.

**Acceptance stop: preserved earlier zero-store-files assertions.**
The full verify/CLI run fails one unchanged assertion in
`ImageRoutesTest.conformanceChecksItsExplicitHomeBeforeRunning`:
the valid tool image writes its permitted image record, then the
different selected evidence home is refused; the helper demands zero
files anywhere in the store (expected 0, actual 1). A subsequent module
run, without repeating that known CLI gate failure, finds the same
conflict in unchanged
`ImmutableRoutesTest.aHomeOfLinksIsRefused`. Both still exit 2 with
empty stdout and the required image diagnostic; no evidence/result
entry is returned or written. The only new file is the successfully
checked tool image's pin record. Part 6 permits that record, while the
brief explicitly retains the earlier plants' code. Both assertions are
left unchanged; neither comparison is loosened. The requested direction
is whether those tests may validate this one record while still requiring
zero result entries, or whether the architect must revise the order.
The failures and exact XML are retained separately in the data directory.

The five-module **fast** run (`-Pachates.t0=true`) passes: 795 cases,
zero failure/error/skip, Gradle W85 s. This excludes gate-tagged cases
and is not full acceptance. Existing gate records include the two real
failures above; the new CLI process test's separate passing judge does
not replace them. No ready/Done line, review request or lane S gate.
Ordinary T0 and the hook retain `ACHATES_CACHE=/cache/achates`, with no
host-load wait, cleaning, seeding or hook bypass. T0/commit outcome follows.

First ordinary T0 reaches its fixed wall limit: **FAIL**, W180.4/180 s,
C/f597.1/240 CPU s, Q4/1/f1.00, final host load 7.87. All earlier rows
pass; the fresh smoke differential is ended after W97.8 s and C333.2 s,
still using CPU, with no functional failure reported. This is not a
passing T0. The unchanged ordinary command is retried immediately with
only its completed memo results, without waiting for a load reading.
Raw output/table: `round13/t0-first.log`.

Second ordinary T0 completes every step but **FAILS over its CPU
budget**, W99.3/180 s, C/f325.9/240 CPU s, Q4/1/f1.00. Smoke passes
14,157/14,157 methods and 678,126 rows, zero
mismatches/errors/timeouts/crashes; its step takes W90.4/C311.8 s.
This is not counted as a pass. The unchanged command is immediately
retried with its completed memo results, without any cache or budget
change or host-load wait. Raw output/table: `round13/t0-second.log`.

Third unchanged ordinary T0: **PASS, exit 0**, W33.2/180 s,
C/f98.1/240 CPU s, Q4/1/f1.00, every row ok. Smoke passes all
14,157 methods and 678,126 rows, all memoized, zero
mismatches/errors/timeouts/crashes. Raw output/table:
`round13/t0-third.log`. The two earlier failures remain recorded and
are not counted as passes. The normal commit hook enforces T0 again.
This passing fast tier does not resolve the two preserved gate-tagged
assertion failures; the task is committed stopped under Tasks in progress.

## Round 14: a refused run retains only the tool's own record

2026-10-14, builder on lane S, from `dfba59a6`. Read `M6-P1`'s
part-6 plant bullet *A refused run's store*, the round-14 marks on the
round-8 and part-4 stops, decision “M6-P1, round 14” (items 9 and 10),
and `promise-v4-summary.md` 20.4. That answer permits the record of the
tool image whose check passed, before the later selected-home refusal.
The earlier conflict and failures above are historical, now answered.

Only `ImageRoutesTest.conformanceChecksItsExplicitHomeBeforeRunning`
and `ImmutableRoutesTest.aHomeOfLinksIsRefused` change their store
assertion. Each runs a fresh tool-only reference first, in a separate
scratch store chosen by the same mechanism and in the same environment.
The CLI uses the same launcher with `--version`; the library uses the
same executable, options, classpath and parent, with a `tool-check` mode
that calls only `JdkImage.checkedTool()`. Neither reference selects or
checks the refused home. Each reference must contain exactly one file,
whose bytes equal the packaged pin without a newline. After the refused
run, the complete sorted list of relative file paths must equal that
reference, and the bytes of each corresponding file must equal it too.
The references are generated independently; no key or hash is typed
into the assertion. The existing exit 2, empty stdout and image-stop
assertions remain. No product code, other plant, stop, key, pin,
reviewer set or acceptance limit changes.

### Sweep of every assertion on store files after a run

Scope: all test sources of `frontend/{verify,jvmrun,conformance,fixture,cli,diff}`,
including gate-tagged cases, rather than only this branch's new tests.
Searches covered `Files.walk/list/exists/notExists/isDirectory/isRegularFile`,
`toFile().exists`, store/count/entry helpers, `MemoCache.get/entry`, and
absence wording. Each file-count, existence, path or stored-byte assertion
is listed below. A member is an absence assertion broader than its
refusal rule because an earlier tool check can write into that same
store. “No” retains its code; “Yes” takes the reference form above.

| Test and assertions | Member? Can an earlier image check write into the asserted store? Why / disposition |
|---|---|
| `cli/ImageRoutesTest.conformanceChecksItsExplicitHomeBeforeRunning`: formerly zero regular files | **Yes**. Pinned tool check succeeds in the environment-selected store before the explicit evidence home is refused. Same-launcher `--version` reference, exactly one pin-valued file, all paths and bytes equal. |
| `jvmrun/ImmutableRoutesTest.aHomeOfLinksIsRefused`: formerly zero regular files through `refused` | **Yes**. Pinned parent checks its own image before `EvidenceJvm.command` refuses the links home. Same-parent `tool-check` reference, exactly one pin-valued file, all paths and bytes equal. |
| `cli/ImageRoutesTest.aSameLabelImageIsRefusedByEveryWorkerRoute` (all seven routes), `aOneByteChangeOutsideTheModulesIsRefused`: zero regular files through the original `refused` | No. The tool's own image or process-image consistency check refuses; worker arguments also specify `--no-cache`. No prior successful check can write. Original helper and callers stay. |
| `cli/ToolImageRoutesTest.extractChecksActualProcessImageBeforeReadingClasses` (all nine routes): zero files through `ImageRoutesTest.refused` | No. The actual tool image or its consistency check refuses first. No earlier image record. Document absence also stays (output, not store). |
| `cli/ToolImageRoutesTest.javacCannotCompileOrMemoizeUnderAnotherToolImage`: branch zero files; main `compile` directory presence | No. Branch tool image refuses first. The main-side control has no image-record code and deliberately stores its compile. Both stay. |
| `jvmrun/ImmutableRoutesTest.s11TwoStarts`: zero files through the original `refused` | No. The parent executable itself is the writable copy, so its own check refuses without a record. Helper and plant stay. |
| `verify/MemoCacheTest.missThenHit`, `entriesAreImmutable`, `getOrComputeComputesOnce`: per-key absent/present bytes; `concurrentWritesOfOneKeyLeaveOneWholeEntryAndNoTempFiles`: whole stored value and sole entry path; `achatesCacheIsHonoured`: entry existence/path and repository absence | No. Direct cache operations, no image check or launcher. Each checks its own entries or store selection. All stay. |
| `verify/ImageRecordTest.foundAndNoCacheAndUnavailableStore`: per-key pin bytes; `wrongAndMalformedRecordsHashAndMismatchIsNeverWritten`: absent mismatching record; `ruleBeforeRecordForWritableCopyAndAllStoreRows`: unopened-store absence; `twoFreshProcessesHashOnceAndNoCacheHashesAgain`: one file in `jdk-image-check` | No. These are direct record-function assertions. A successful synthetic/actual check writes exactly the record they name; mismatch writes none, the refused rule does not open that store, and the fresh-process count already permits the record. No earlier tool check writes an unrelated record there. All stay. |
| `conformance/HarnessTest.aModelThatAgreesPasses`: result-cache existence; `aModelThatDoesNotAnswerInTimeIsNeverAPass`: one file; `aKeyThatCannotBeComputedIsAMissAndNothingIsStored`: one file | No. The explicit `Config.cache` is the result store, separate from the environment-selected image-record store. The one allowed file is JVM ground truth; model timeout/key failure adds no result. All stay. |
| `conformance/HarnessTest.aSubstitutedJvmIsRefusedBeforeTheHarnessCanRunOrStore`: explicit result-cache absence | No. The tool check can pass, but its record uses the environment-selected store, not this `Config.cache`. The selected-home refusal precedes opening the asserted result store. Stays. |
| `diff/DiffTest.aKeyThatCannotBeComputedIsAMissAndNothingIsStored`: no file in explicit cache | No. Fake execution sides and explicit broken result keys; no image check or launcher. Stays. |
| `cli/ExtractionMemoTest.aDamagedEntryIsMadeAgainNotRead`: one entry under `store/extract`; `theCommandsThatMustMakeEveryUnitKeepNothing`: cache absence, `extract` presence, `--no-cache` store absence | No. Direct `Main.commandLine().execute` bypasses `Main.main`'s early store selection; the tool-only check uses the environment store, while the asserted stores are explicit extraction stores. The damaged-entry count is restricted to `extract`; `--no-cache` writes no extraction entry. All stay. |
| `cli/EvidenceJudgeTest.theWitnessRunIsMemoized`: one entry, count unchanged on replay; `staticReadChecksTheReadersOwnBytesAndDeclaredFieldsWithoutRunningAnInitializer`: zero entries; `staticWritesAreJudgedAndMemoized`: one entry before/after replay; `sharedVsCopiedNeedsDifferentValuesAndAnActivationInBothMemoizedRuns`: two/two/four entries; `theMonitorUsesCheckerOwnershipAndItsMemoIncludesTheClassification`: one/two entries | No. Every count restricts the explicit store to `cache/evidence`. An image check may pass in the environment store; no image record is under `evidence`. All counts stay. |
| `cli/ImageStoreOptionsTest.selectedStoreNoCacheAndArgumentFile`: store absence after selection | No. Selection alone never checks an image or opens a store. Stays. |
| `cli/ImageStoreProcessTest.actualProcessesUseSelectedStoreAndNoCacheLeavesBothStoresUntouched`: exactly one selected-store file, namespace and pin bytes (three iterations); environment-store absence (each); no-cache selected/environment-store absence | No. The positive assertion already permits and names the successful tool check's sole record. `--cache` diverts records away from the environment store; `--no-cache` disables them. All stay. |
| `cli/ImageKeyTest.fixedCodeKeysCarryTheMeasuredImage` and `conformance/ImageKeyTest.fixedCodeKeysCarryTheMeasuredImage`: planted wrong-result key present, measured-result key absent | No. Per-result-key assertions, not whole-store absence; any image check uses the separate environment store. No image record shares either result key. All stay. |

`fixture` has no assertion on store files after a run. Its compile-key
plants check restore results and output class bytes; these are not store
file assertions. Likewise replay flags (`cached`, memo hits, compiled
counts), output documents/packages/goldens, mount counts and image
inventory counts are not store file assertions. `ImageRecordCopyTest`
plants a record and asserts the rule's refusal but makes no assertion on
store files afterward. No additional member was found.

### Selected-home extra-entry red, and green acceptance

`StoreRefusalPlants.java` compiles the branch's `JdkImage` into a scratch
overlay. Its only fault catches the selected home's image refusal,
writes one `MemoCache` entry into the selected record store, then
rethrows the identical failure. It leaves successful tool-only checks
untouched. The CLI uses a scratch copy of the installed distribution
with that class overlay in the verify jar; the library uses the same
overlay before its existing classpath. Product sources are never edited.
The same amended method alone runs in each isolated JUnit judge.

**Both reds caught, driver exit 0**: each child exits 1, exactly one test
found and failed, specifically “refused run must leave exactly the
tool-only reference paths”. Its prior exit, output and diagnostic
assertions pass, as do the one-file/pin reference assertions. Each
expected path is the tool's own `jdk-image-check` key; the actual store
adds one regular entry outside that namespace. Raw child failures,
driver log and timing: `m6-p1-f1-data/round14/{cli-red.log,jvmrun-red.log,refusal-plants.log,refusal-plants.time}`.
Driver W17.563 s, shell U+S23.069 s; untimed lane S observation.

Full acceptance, unchanged profiles and input counts, gate-tagged cases
included, foreground:

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/round14/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:fixture:test :frontend:cli:test \
  :frontend:diff:test --console=plain
```

**PASS, exit 0: 891 cases, zero failures/errors/skips**. Verify 103+1 gate;
jvmrun 121+4 gate; conformance 167+3 gate; fixture 101; CLI 303+37 gate;
diff 51 (its gate task has no source). The five image/CLI modules total
840. Both amended classes execute and pass: CLI 11/11, library 4/4.
Unchanged module tasks reuse Gradle's valid up-to-date results; 9 tasks
execute and 112 are up to date. W142.961 s, shell U+S1.668 s (Gradle
daemon work is not included in those shell CPU numbers); no tier/cap
judgment is inferred. `acceptance.log/.time`, `counts.log`,
`diff-counts.log` and the two passing class XMLs retain this run.
Round 13's remaining plant/red and cold/warm reviewer-probe records
stay applicable: their product code and other plants are unchanged.

No gate on lane S, Done line, review request or new trusted-path review
file. Every test/probe process uses a scratch `ACHATES_CACHE` under
`build/` or `--no-cache`. Ordinary `make t0` and the hook retain this
container's own `ACHATES_CACHE=/cache/achates`, with no load wait,
cleaning, seeding, budget change or hook bypass. T0 and commit outcomes
follow below; the next step is the lane T gate of parts 1 to 6, including
the unchanged acceptance's 48 judged CPU seconds for `review/M5-T2c`.

Ordinary foreground `make t0`: **PASS, exit 0**, W11.6/180 s,
C/f13.9/240 CPU s, Q4/1, f1.00, every row ok. Fixture lint finds
1,227/1,227 valid, zero errors; affected build/differential select no
changed result input, correctly, because round 14 changes only the two
gate-tagged assertions and documentation. Full module acceptance above
checks those assertions. `round14/t0-first.log` retains the whole table;
no retry or host-load wait. The ordinary commit hook enforces T0 again
with this container's unchanged cache, without bypass.

**M6-P1-f1 · ready for its gate on lane T (parts 1 to 6).** The task stays
under Tasks in progress; no Done or review request on lane S. Round 14
answers the Needs a human entry on the plants. The prior lane T gate
stops remain historical records, superseded for readiness only; the next
lane T gate must satisfy part 6's unchanged 48-second acceptance and
record its totals and image records, before the reviewer/merge steps.

## Part 7

Builder, 2026-10-14, lane S, from `5595469b`. Read the round-16 part-7
section of `git show M6-P1:plan/M6-tasks.md`, decision “M6-P1, round 16”,
summary 22.3 and its appendix, and the round-15 reviewer's F1 and appendix.
Parts 1–6 retain their approval at `489874c4`. This step runs no gate and
requests no review; lane T's gate and the limited part-7 review follow.

### R1–R3: the construction

`frontend/verify/ChildLines` reads a child's stdout as UTF-8 in buffered
chunks. Only LF ends a line; CR is data. EOF between lines returns null;
EOF with an unfinished fragment throws `EOFException` naming a cut line,
without returning its bytes. `Worker.pump` posts a separate cut marker
before its end marker. `Worker.request` kills that worker and throws
`JvmRunException` naming the cut; `JvmRunner` and `Diff` already propagate
that error without storing a result. `BatchProcess` ends the attempt at
the fragment, so its existing loop assigns the crash to that same row,
counts it even on the last row, and restarts for subsequent rows within
the unchanged cap. Complete lines preceding a cut remain complete.

`frontend/verify/ChildOutput.read` drains the output, waits for the exit,
and checks LF and a caller-supplied predicate on the status and final
line. Both Lean-identity readers require status 0 and a nonblank final
line; their thrown diagnostic includes the command and actual status.
The vectors predicate requires the actual runner's count line as its
last line, status 0 or 1, and status 0 exactly when the failure count is
zero. The harness also checks that the declared count of failures equals
its diagnostic-line count and rejects repeated closing lines. Incomplete
vectors return ERROR and store nothing. Whole passes and whole failures
retain their old result and replay behavior. An empty, complete vector
run retains the old FAIL behavior; the record check does not impose a
new positive-read condition. Vector output is drained concurrently with
the existing timeout wait so a pipe full of diagnostics cannot block
the child before it exits. `ChildOutput.drain` handles build diagnostics,
whose caller still decides solely from the exit status.

The worker has a package-local command overload for P2's stand-in child;
it uses precisely the production `EvidenceJvm.process(EvidenceJvm.command(...))`
construction. Its default command, flags, environment and worker protocol
are unchanged. The earlier harness key test's stand-in now writes the
real `vectors: 1 read, 0 failed` closing line rather than `vectors: 1`.
No fixture, verdict, existing failure cap or timeout changes.

`OutputConstructionTest` scans every main Java source of `jvmrun`,
`conformance`, `diff` and `verify` for stdout access, including
`Process.inputReader` and method references, outside the two readers.
The two exact named jar-entry reads (`HeapMonitor`'s `jar.getInputStream(e)`
and `Hashes`'s `zip.getInputStream(e)`) are file reads, not Process reads.
`BatchProcess`'s named `drain` reads only stderr. The four source directories
are declared Gradle inputs with relative path sensitivity; the path
properties use `PathProperties`, so configuration caching remains valid.

### R4: every child-output reader

Search scope: all `frontend/*/src/main`, `mutation/`, `scripts/*.java`.
`m6-p1-f1-data/part7/output-census-search.txt` retains the stdout and launch
search. Read each match and its use, not only the evidence launch sites.
`getInputStream` on a zip/jar entry is not a child's stream. No
`Runtime.exec` child-output reader was found.

| Reader | Class and why |
|---|---|
| `jvmrun/Worker.pump` | Member, R1: every `shape`, `prepare`, `generate`, `call`, `check` reply goes through `ChildLines`; no EOF fragment reaches the request as a reply. |
| `conformance/BatchProcess.attempt`, stdout `reader` | Member, R1: both JVM modes, Lean conformance, `Sides.Real.model` and `achates run` share `ChildLines`; the cut row is a counted crash. |
| `conformance/BatchProcess.attempt`, stderr `drain` | Diagnostic tail only, never an outcome or a record; its name and stderr stream are retained. |
| `conformance/Harness.capture` | Member, R2: `lake --version` must end in LF and exit 0 before the constructor forms any result key. |
| `diff/Fingerprints.capture` | Member, R2: the same check before a Lean identity can enter any key. |
| `conformance/Harness.runVectors` | Member, R2: status, terminating LF and the real final count line must agree; otherwise ERROR and no vector result entry. |
| `conformance/Harness.buildRunner` | Holds: build output is a diagnostic, exit 0 decides success; now drained inside `ChildOutput` to keep stdout access in the construction. |
| `cli/LeanBuild.prepare` | Holds: `--list` output is used only when the process exits 0. |
| `cli/RunCommand.servable` | Holds: the same exit-0 check before the registry is used. |
| `cli/LeanBuild.lake` | Holds: build log is diagnostic; exit status decides success. |
| `affected/Git.batchShow` | Holds: header requires LF; the body is read by the declared length and followed by LF; any EOF inside either stops the batch and falls back. |
| `affected/Git.show`, `Git.run` | Holds: complete whole output is used only on exit 0; other statuses produce absence or a Git failure. |
| `adapter/Upstream.commit`, `Upstream.git` | Holds: exit 0 before output is used (`commit` also checks the full 40-digit hash). |
| `cli/MutateCommand.call`'s output `forward` | Output is forwarded unparsed, never taken as an evidence record. |
| `mutation/RunCatalog.run` | Whole suite output plus status; suite judgments require status 0 or 1, exactly one matching closing summary, and counts agreeing with that status; timeout returns a harness error. Proof builds use exit 0. C1's frozen code, unchanged. |
| `scripts/GateSupervisor` | Inherits output, reads no record. `ReviewInstall` reads jar entries, not process output. |
| `jvmrun/WorkerMain`, `conformance/JvmBatch`, Lean runners | Incoming requests from the runner, not the runner reading a child. The runner writes complete LF-ended requests; its own end during a write has no later reply reader, and another process writing the pipe is already the promise's separate case. |
| `verify/ChildLines`, `verify/ChildOutput` | The two constructions above; the only runner-module stdout access. |

Compared with `main` at `311e68ef`, the four old reading implementations
in this branch at `5595469b` have the defect identified by summary 22.3.
The original readers are retained by the baseline archive used below.
The branch census also retains the summary's classification, checked
against the named code (no other worktree was touched):

| Branch / reader | Class and disposition |
|---|---|
| `C1-codecache-f1` at `20eb0c66`, `KotlinServer` / `KotlinCompileServer` | Length-framed replies: `readInt`, `readUTF` and the exact `readNBytes(size)` check refuse EOF inside a field. Failure is the tool's, never a compile problem. Holds; the earlier O1 launch-routing merge item remains. |
| `M5-T7d` at `0cd942df`, `BatchProcess` | Shares the old cut-line defect, and also counts abnormal exit after a complete last row. Whichever merges second must retain both rules. Part 7 leaves this branch's existing exit-after-last-row behavior unchanged. |
| `M5-T7d`, `verify/LeanRunClient` | Status-matched, length-framed response with exact body length and trailing-byte rejection; EOF inside a field is an error. Holds. |
| `M4-T10`, `BatchProcess` / listing reader | Same old batch reader, reached by this repair on merge; listing requires exit 0. |
| `M5-mutdeep-f2` at `ba68962f`, `RunCatalog.run` / `closing` | Suite status and final closing record agree; killed suite never matches. Holds; unchanged, C1's code. |
| `M5-mutdeep-f2`, `TraceRecord.read` | Reads a tracer file, not runner stdout. Its final end row can be taken without LF, but judgments read the complete preceding rows, not its cut status field. Summary 22.8 routes this and `DomainPlatform` / `NativeTraceProbe` readiness-line readers to that task's reviewer step; no change here. |

No additional branch reader changes the runner's classification. Outputs
used solely as diagnostics, forwarded output, and incoming requests are
listed explicitly rather than omitted.

### P1–P5: baseline red, then repaired green

All probes and judges use separate scratch `ACHATES_CACHE` under
`build/m6-p1-f1/part7`; explicitly selected result stores also live there.
The normal tier and hook retain the container's `ACHATES_CACHE` unchanged.
No probe reads or writes the shared store.

Commands from the worktree root:

```sh
mkdir -p build/m6-p1-f1/part7/baseline
git archive 5595469b frontend/jvmrun/src/main/java \
  frontend/conformance/src/main/java frontend/diff/src/main/java \
  frontend/verify/src/main/java versions.toml | \
  tar -x -C build/m6-p1-f1/part7/baseline
ACHATES_CACHE="$PWD/build/m6-p1-f1/part7/store-compile" \
  ./gradlew :frontend:jvmrun:testClasses :frontend:conformance:testClasses \
  :frontend:diff:testClasses :frontend:verify:jar :frontend:jvmrun:jar \
  :frontend:conformance:jar :frontend:diff:jar \
  :frontend:jvmrun:imagePlantClasspath :frontend:conformance:imagePlantClasspath \
  :frontend:diff:imagePlantClasspath \
  --init-script docs/notes/m6-p1-f1-tools/classpaths.init.gradle \
  --no-configuration-cache --console=plain
cp=$(cat build/m6-p1-f1/diff-test-classpath.txt)
ACHATES_CACHE="$PWD/build/m6-p1-f1/part7/driver-image-store" \
  java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$cp" \
  docs/notes/m6-p1-f1-tools/Part7Plants.java "$PWD"
```

`Part7Plants` compiles the archived main sources of all four modules into
a scratch overlay, before the current dependencies and new tests. The
sole baseline instrumentation is the worker's package-local command
overload, matching the new test seam, with its old pump and request code
unchanged. `baseline-worker-seam.txt` preserves that entire source; no
production source is hidden or replaced. P1 uses the actual archived
worker, not a stand-in. P3 overlays only a test JVM entry (including the
unchanged `axisTypes` helper); the harness, readers, comparison and store
are the real ones. The entire baseline pass runs before the repaired pass.

| Plant / selected class | Baseline at `5595469b` | Part 7 |
|---|---|---|
| P1, `CutCallTest`, 4 cases | After-tab case fails: `cached=false violations=0 workers=1 length=65535`, then `cached=true violations=0 workers=0`. Inside-outcome error and both controls pass. | 4/4 pass: cut-line error and zero result files, then fresh worker with the rule-4 finding; controls store/replay the finding. |
| P2, `CutReplyTest`, 25 cases | 24 cut replies incorrectly returned; complete-line control passes. | 25/25 pass: all five reply kinds, inside text and missing only LF, plus after-tab/inside-findings check cuts, by exit and SIGKILL, all reject. |
| P3, `CutBatchTest`, 4 cases | All 4 fail: last/middle row and missing-only-LF are taken as replies or put the crash on the next row. | 4/4 pass: cut row is crash, counted; after a middle cut a fresh process answers the next row. |
| P3, `CutHarnessTest`, 2 cases | Both fail: last-row missing LF passes and is replayed; JVM cut stores both truth and result, model cut stores its result. | 2/2 pass: JVM cut stores neither truth nor result; model cut stores only the whole JVM truth, never its result. |
| P3, `CutModelTest`, 2 cases | Both fail: cut model row is stored (a complete value missing LF even passes). | 2/2 pass: counted crash, no method result, second attempt uncached. |
| P4, `CutIdentityTest`, 4 cases | Both harnesses take cut/exit-1 identities and store a result under them. | 4/4 pass: command/status diagnostic, no result key formed or entry stored. |
| P5, `CutVectorsTest`, 8 cases | Six invalid records stored; whole-pass and whole-fail controls pass. | 8/8 pass: cuts before/inside count, missing LF, both status/count disagreements and absent failure diagnostics are ERROR and unstored; controls replay. |
| P5 control, `RealVectorFailureTest`, 1 case | Passes, real Lean failure stored and replayed. | Passes, real Lean failure with its count line still stored/replayed. The existing real-runner smoke test also checks the real 185-vector pass and its replay. |
| R3, `OutputConstructionTest`, 1 case | Fails on stdout outside the construction in the old main source. | Passes. A scratch copy with `p.inputReader().readLine()` in `conformance/Bypass.java` fails, exit 1. |

Baseline: **51 cases, 44 expected failures and 7 controls pass**. Repaired:
**51/51 pass**, plus the census bypass's expected failure. The final
baseline logs are `red-*.log`; final repaired logs are `green-*.log`,
including `green-plants.log` and `green-plants.time` (driver exit 0,
W33.551 s, shell U+S40.605 s). The standalone reader's two additional
module tests exercise buffer boundaries, LF versus CR, UTF-8, and EOF
after complete lines and inside a fragment.

**Plant development and repaired diagnostic.** The first P1 wait looked
only at the JVM launcher's `wchan` and timed out: the Java writer is a
different thread. The wait now inspects all worker tasks for `pipe_write`.
Its first return-array sizing was one byte short of the exact tab boundary;
setting its first element to the supplied `k = 10` yields the reviewer's
65,535-byte outcome at `n = 32,746`, followed by the tab filling the
65,536-byte pipe. At `n = 32,760` the cut is inside the outcome. These
are test construction corrections, not altered product output. Initial
logs are retained under `initial-plants/` and `initial-p1-wait.*` and are
not counted as valid P1 evidence. The initial P3 JVM stand-in lacked the
helper the parent needs; its helper now delegates to `Op.axisTypes` so
the old reader reaches and stores the cut. The first repaired identity
error omitted its status at the outer exception; both capture functions
now retain the cause's message there. The vectors' new failure-count
parse initially selected `failed` rather than the numeric field: caught
by the whole-record controls and fixed to the actual numeric field.
`initial-vector-parse/` retains that failed pass. All baseline reds then
stand; the repaired pass alone was rerun with:

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/part7/driver-image-store" \
  java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$cp" \
  docs/notes/m6-p1-f1-tools/Part7Plants.java "$PWD" green
```

The classpath helper requires `--no-configuration-cache`; its first call
without that flag was refused while storing the configuration, before
any plant judgment. Ordinary module tests use the normal configuration
cache. No failure is reclassified as a passing plant.

The final red-log audit found a further P3 test construction error: its
JVM stand-in's module path contained the entry but not `Op`, named in
the parent's `axisTypes` helper's signature. The child therefore died
while loading, rather than after writing its cut. The scratch overlay
now preserves the original module beside the substituted child entry;
the test also refuses class-loading diagnostics. Rerun that pair only,
baseline first and repaired second: both baseline cases fail with
`rows=1 crashes=0 cached=true` and two stored entries (truth and result),
then both repaired cases pass, with a counted crash and zero entries for
the JVM cut (only whole JVM truth for the model cut). Commands:

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/part7/driver-image-store" \
  java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$cp" \
  docs/notes/m6-p1-f1-tools/Part7Plants.java "$PWD" red conformance.CutHarnessTest
ACHATES_CACHE="$PWD/build/m6-p1-f1/part7/driver-image-store" \
  java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$cp" \
  docs/notes/m6-p1-f1-tools/Part7Plants.java "$PWD" green conformance.CutHarnessTest
```

`jvm-entry-plants.log/.time` retains the final pair, driver exits 0,
W7.593/7.657 s, shell U+S9.394/9.521 s. Its original false-positive
JVM-crash logs and the first module acceptance are preserved under
`initial-jvm-entry/`; they do not establish the JVM cut. The final
`red-conformance.CutHarnessTest.log` and its green replace those judge
records. Full module acceptance is rerun after this test repair; unchanged
modules keep their valid results. The production readers are unchanged.

### Keys, old records and the next lane

The existing whole-module hashes move the worker, differential, evidence,
conformance, ground-truth, vectors and extraction keys with part 7. No
protocol version, pin, manual cache clear, new key field or store setting
is needed. As round 16 records, a result made before the fix can contain
a cut row on main or a branch, and no entry marks that fact. The already
planned runner-task merge recomputes these results once; part 7 adds no
extra merge recomputation. The separately recorded gap that a change of
`conformance` alone is absent from the differential tool hash is outside
this class; `verify`, `jvmrun` and `diff` all change here and move that key.

Full module acceptance and ordinary T0 outcomes follow below. Lane S
does not run the gate, change the approved review or mark part 7 Done.
When acceptance and the hook pass, the task is **M6-P1-f1 · part 7 ready
for its gate on lane T**. Lane T runs one plain gate with every row ok
and `review/M5-T2c` at most 48 judged CPU seconds, records its table in
`docs/runs/M6.md`, then requests the review limited to
`5595469b..M6-P1-f1`, preserving the approval of parts 1–6 below it.

### Full module acceptance, lane S

Foreground, with gate-tagged cases included and a scratch store:

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/part7/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test --console=plain
java docs/notes/m6-p1-f1-tools/ResultCounts.java "$PWD" \
  verify jvmrun conformance diff cli
java docs/notes/m6-p1-f1-tools/Part7Samples.java "$PWD"
```

**PASS, exit 0: 843 tests, zero failures/errors/skips**. Verify 105+1
gate; jvmrun 147+8 gate; conformance 181+4 gate; diff 57+0 gate;
CLI 303+37 gate. All earlier parts' module plants remain green and
unchanged; the sole earlier test edit is the vectors key test's stand-in
count line described above. Final revalidated run after the P3 stand-in
repair: Gradle W151.267 s, 3 executed / 109 up to date. Shell U+S1.395 s
excludes Gradle daemon CPU, so it is not a tier
budget measurement. `acceptance.log`, `acceptance.time` and `counts.log`
retain the output and the ordinary XML counts. `p1-samples.log` and the
16 `p1-*-call.log` / `p1-*-replay.log` files retain every final P1 call
and replay (no rerun to collect them). Full run/timing record:
`docs/runs/M6.md`, “M6-P1-f1 — part 7, lane S”. Ordinary T0 follows;
lane T's gate remains outstanding.

First unchanged ordinary `make t0`: **FAIL at its wall limit**,
W180.1/180 s, C/f597.0/240 CPU s, Q4/1/f1.00, host load 7.19.
Every completed row passes; smoke differential is ended after
W85.2 s / C285.2 s, still using CPU, with no functional failure.
The Gradle row completed in W85.7 s; its daemon CPU is included in
the tier's total. This is not a passing T0. `t0-first.log` retains
the complete table. The same ordinary command is immediately retried,
without a host-load wait, store change, cleaning, seeding or hook bypass.

Second unchanged ordinary `make t0`: every step completes and passes,
but **FAIL over the CPU budget**, W112.4/180 s, C/f370.5/240 CPU s,
Q4/1/f1.00. Smoke passes all 14,157 methods / 678,126 rows, zero
mismatches/errors/timeouts/crashes, 5,090 memoized. Its complete table is
`t0-second.log`. It is not counted as a pass. After the P3 test repair
and its renewed module acceptance, ordinary T0 is rerun with the same
container cache and unchanged limits; no host-load wait.

Third unchanged ordinary `make t0`, after the corrected P3 pair and
renewed full acceptance: **PASS, exit 0**, W33.8/180 s,
C/f98.5/240 CPU s, Q4/1/f1.00, every row ok. Smoke passes all 14,157
methods / 678,126 rows, all memoized, zero mismatches/errors/timeouts/
crashes. `t0-third.log` retains the table. No store reset, changed
selection, host-load wait, budget/share/limit change or hook bypass.
The normal commit hook enforces T0 again with this container's own cache.

**M6-P1-f1 · part 7 ready for its gate on lane T.** No lane S gate,
Done line or review request; the parts 1–6 approval is unchanged.

## Part 7b

### Historical stop at the required key plant (round 17)

2026-10-14, builder, lane S, starting at `e22e5c9b`. The person chose
(A), private socket with numbered, sized messages, at about 11:42.
No alternative to (A) is built. The brief explicitly says: "If something
in the section cannot be built as written, stop and write it under Tasks
in progress; do not build an alternative."

**Blocker:** the plan's key plant requires that changing only
`frontend/conformance`'s jar leave the differential's key unchanged at
`e22e5c9b` (red), then move it in part 7b (green). That prerequisite is
false on the specified baseline. The existing tool hash includes
`achates.conformance.Verdict.class`. `Hashes.code` hashes the **entire**
jar or main classes directory from which each named class was loaded,
not just that class. `Verdict` and `BatchProcess` are in the same module.
`Diff` puts this tool hash in its `diff-result/5` key as `tool`, so the
key already depends on the conformance jar. Adding `BatchProcess.class`
would hash the same module a second time; it cannot supply the required
red measurement on the unchanged baseline.

Sources inspected at `e22e5c9b`:

- `frontend/diff/src/main/java/achates/diff/Diff.java`: import of
  `achates.conformance.Verdict`, the `toolHash` initializer, and the key's
  `.string("tool", toolHash)`.
- `frontend/conformance/src/main/java/achates/conformance/Hashes.java`:
  `code` gets each class's code-source location, walks all files of a
  directory, or calls `jarContents` for the complete jar. `jarContents`
  hashes every entry's name and bytes, sorted, with the jar's name.
- `Verdict.java` and `BatchProcess.java` belong to
  `frontend/conformance/src/main/java` and its single main artifact.

### Baseline measurement

`ConformanceKeyTest` creates two jars with the **same basename**
`conformance.jar`, identical entries except the one-byte `key-plant`
resource. Separate class loaders use each changed jar first, with the
same remaining module locations. The test verifies that both `Verdict`
and `BatchProcess` came from that jar and that `Diff` came from the
unchanged differential module. It instantiates the real `Diff` and reads
its actual `toolHash`; it does not substitute the hash implementation or
construct an imitation of the key. No evidence JVM or `achates` command
is needed for this check.

First, on the unchanged production classes from this head, the plant
**passes**, exit 0, 1/1 tests, no failures/errors/skips. Tool hashes:

```
94ed293e620707f39db51593d80129647552b81851b4d61decc8eb3947ba943f
88d93c614467b9c9c1f197d698ab5933102f64ccda3bc1953f43f615cd903d13
```

Then compile the four main source trees archived from `e22e5c9b`, into
**separate module directories**, and run the same test with those four
locations before the current test dependencies. The test again
**passes**, exit 0, 1/1 tests, no failures/errors/skips, 116 ms JUnit wall.
Only the conformance jar varies within this pair; all the other archived
modules are fixed. Tool hashes:

```
7240dead7f3bc8642c5e5a770dacd2f5a8045ed591a3a250cabdad7bc425b835
43be83eab7d7b84c2f61da245847ae07235d0da896754d886364abf39ba5b9d8
```

Reproduction, from this worktree, without another checkout or worktree:

```sh
bash docs/notes/m6-p1-f1-tools/part7b-key-baseline.sh
```

The script archives the baseline into `build/m6-p1-f1/part7b/baseline`,
builds the test classpath, compiles the four baseline modules with Java
21, then invokes the existing JUnit judge. Compilation and the judge
have scratch `ACHATES_CACHE` under `build/m6-p1-f1/part7b`. Raw logs:
`m6-p1-f1-data/part7b/compile.log`, `key-compile.log`,
`baseline-key.log`, `archive-baseline-key.log`. The initial archived
judge command had an unsupported `java -nowarn` option and ran no test;
its diagnostic is retained as `archive-baseline-key-initial-option.log`.
The corrected command is the successful archived measurement above.
The 73 source-launcher annotation warnings in the successful logs are
from compiling the existing JUnit judge and do not skip a test.

### Exact stop and continuation

Stopped before FR1–FR4 implementation and before any P6–P10 acceptance
run. Initial, unrun P6–P8 test scaffolding was discarded when this stop
condition was confirmed; no results from it are claimed. Production
sources, command lines, protocol, cache implementation, image pin,
fixtures and comparisons remain unchanged. The new passing key
regression test and this reproducible baseline evidence are retained.

Part 7's built P2 already requires `JvmRunException` and a message
containing `cut line` for every cut; it does not assert only an error
(`CutReplyTest.everyReplyKindRequiresItsNewlineEvenWhenTheTextIsComplete`).
No new P2 red is claimed. Parts 1–6 keep their approval and part 7's
previous 843-test acceptance remains its saved record; neither amounts
to part 7b acceptance. The full module acceptance, FR4 census and
P1–P10 green runs for the combined implementation remain outstanding.
No lane S gate, review request, Done or ready-for-gate claim.

The plan owner needs to reconcile the key plant's stated baseline red
with the existing whole-module dependency before this session can
continue as written. This builder has not changed the plan or chosen a
replacement acceptance criterion. Ordinary `make t0` and the commit
hook retain this container's own `ACHATES_CACHE`, unchanged; no host-load
wait or hook bypass.

**Ordinary T0 before the stop commit: PASS, exit 0**, W23.8/180 s,
C/f30.3/240 CPU s, Q4/1, f1.00, every row ok. Gradle's non-gate tests
pass; no product result is affected by this test/docs-only change, so
the affected smoke selection is empty. `m6-p1-f1-data/part7b/t0.log`
retains the full table. No retry, host-load wait, cache override, budget
change or hook bypass. The normal commit hook enforces T0 again.

### Operator continuation: part 7b built (round-17 record)

2026-10-14, builder on lane S, resuming from a9f2c1d5. The operator
explicitly released the stop above: the key dependency already exists
on e22e5c9b, the passing regression stays, and its impossible baseline-red
requirement went to the plan owner at round 18, which confirms there is
nothing to build for the key; ConformanceKeyTest stays as its regression.
No artificial red, second hash of the same jar, or plan edit is made.
The person chose (A), confirmed by round 18 at about 11:42.
The following completes the framing work independently of that item.

### FR1–FR3: numbered, sized messages on the private socket

EvidenceChannel in frontend/verify is the single parent construction.
It binds a Unix-domain socket in a fresh 0700 directory, gives the child
the path and a 16-byte SecureRandom secret encoded as 32 hex digits over
stdin, takes one connection and checks that exact secret. An absent,
cut or wrong secret fails startup. It closes the listener, removes the
socket path and directory, and closes the parent's stdin pipe before
returning the connection. The child connects and sends the secret before
loading tested classes, then closes its stdin. Both standard streams
are drained concurrently, retaining a bounded 4000-character tail as
diagnostics. Neither can supply an evidence frame.

EvidenceFrames is the shared child-end wire code in frontend/value,
the explicit FR3 exception: the conformance child's existing classpath
contains conformance, value and ASM, but no verify jar. The parent
construction delegates to the same code, so there is one frame parser
and writer, with no copied protocol implementation and no command-line
change. Verify declares its value dependency. The existing worker
classpath already holds verify and value; the batch classpath and all
fixed flags and environments stay byte for byte as constructed before.

Every request and response is ASCII serial, space, byte length, LF,
the exact UTF-8 bytes, then LF. Serial starts at 1 in each process.
The fixed payload bound is 64 MiB, checked before allocating a received
body or writing a message. Header syntax, decimal overflow, serial,
complete body, closing LF and strict UTF-8 are checked. Newlines and
carriage returns inside payloads are data. The worker also rejects a
reply serial for which it has not sent a request. A malformed/cut reply
kills that worker and throws JvmRunException; the existing JvmRunner
and Diff error paths store nothing. Batch JVMs use the same construction;
Lean batches keep ChildLines. The JVM batch rejects bytes after its
last reply, assigning their crash to that last row. Later rows retain
the existing failure counter/restart policy. Startup spent authenticating
is charged against the first reply's existing wait; no timeout constant,
failure cap, tier budget, CPU share or wall limit is raised.

JvmBatch retains the existing evaluator through framed input/output
adapters; its direct evaluator unit tests remain valid. Its production
main uses the socket before warmup or any tested class. WorkerMain keeps
the existing payload handler and heap monitor, including whole error
text. Launch observer and shell/environment stand-ins now speak the
same framed protocol; their flags, environment and result assertions
are retained. The compilation-log tests send their measured row on the
socket and check that reply while preserving their C2/intrinsic/trap
checks.

API facts checked by the plants: Unix socket streams support independent
reads/writes and half-close. The implementation calls SocketChannel
read/write directly, since the Channels stream adapters share the
blocking-mode lock and cannot be used by concurrent blocking reader and
writer threads here. Closing the parent's stdin pipe produces EOF in
the child; closing the child's descriptor precedes tested code. An
secret-checked connection survives unlinking its path and directory.
Payload sizes are bytes, with strict UTF-8 decoding, not character counts.

OutputConstructionTest still scans every main source of jvmrun,
conformance, diff and verify. It additionally refuses any ChildLines
use in Worker or in the JVM-specific batch attempt, and requires the
frame reader there. EvidenceChannel's named diagnostic drains are
allowed; LeanRunClient is allowed by name for the planned second merge
because its reply is length-framed, status-matched and rejects trailing
bytes. All four source directories remain declared Gradle inputs.
FramingHarnessTest also declares the exact JvmBatch source it compiles
as a scratch overlay, using PathProperties and relative path sensitivity.

### FR4: channel census by the three members

Each cell below is read against the round-18 amended plan, decision
"M6-P1, round 18", summary 24.3–24.5 and its appendix, and the production
writers. The class includes any writer; this repair covers the writers
that the child's own run brings (payloads, JVM, library, tested code).
A process of the same user remains section 5's C12 route and can also
write the store (C7). The two JVM channels receive FR1/FR2; the Lean
channels retain R1 and the same-user route described below.

| Channel | Payload can contain its terminator | A third writer reaches it | Matched by position | Evidence and disposition |
|---|---|---|---|---|
| Worker, before part 7b | Yes: an !error reply's Throwable text (including a missing superclass with LF), and a heap-monitor finding whose first changed char cell is U+000D. HeapMonitor.after replaces LF and tab with spaces (since M3-T5), but preserves CR, which also terminates BufferedReader.readLine. MethodId.parse refuses control characters in request method names before a worker starts. | Yes: unified-log warnings, SIGQUIT, native/FileDescriptor.out output; ordinary System.out is a sink; a same-user process through /proc/pid/fd/1 (C12) | Yes | P6a/b reproduce multiline errors and the differential sequence; round-18 P6c changes one byte of javac's p/L.class to name missing superclass p/G<LF>ne, whose NoClassDefFoundError crosses prepare. M6-G9 adds the CR char[] rule-4 finding plant, including consecutive calls, stored differential replay, evidence JSON and mutation records. P7 produces actual huge-thread-stack warnings; P8 writes to FileDescriptor.out, with System.out as control. Member. Frames now carry exact byte lengths and request serials on the socket. |
| Interpreted/compiled conformance JVM batch, before part 7b | No: ValueCodec's canonical outcome | Yes: JVM log, Conf.run's System.out/native output; CompileCommand quiet remains set | Yes | P7b/P8b plant Conf.run's second invocation, with five measured rows; end-to-end Harness plants inspect stored truth. Member. Its own framed socket now separates diagnostics. |
| Model program Bridge.serve, Sides.Real.model, achates run; Lean conformance run | No: canonical value lines, names checked as ASCII | No writer inside the program except the trusted IO loop: models have no IO, runtime diagnostics use stderr. Yes from a same-user process through /proc/pid/fd/1 (C12). | Yes, with exactly one answer per input or process end internally | Read Serve/Json and Conformance/Main; summary 23 appendix's panic goes to stderr. Summary 24.5 cites N37's archived Bridge.serve/BatchProcess measurement: inputs 10,20,30 answer 99,10,20, no crash after an external write. No internal writer is a member; the external route remains C12. R1 remains. Replacing the JDK process pipe needs a trusted socket-joining change after C1's close or native runner code; neither is part of this task. |
| Vectors | File-owned vector names can contain line breaks | stderr is merged | No, one output with a final count | R2 checks closing LF, unique count, counts and exit status; split/foreign lines cannot supply a value. P5 remains green. Not a member. |
| Lean identity | No payload protocol delimiter | stderr is merged | No, one whole identity output | R2 checks exit 0 and final nonblank LF-ended line before a key; a foreign line could change identity/key text, not a value. P4 remains green. M5-T7d's framed identity replaces it at the second merge. |
| LeanRunClient on M5-T7d | No: length frame | A foreign byte that breaks the frame is an error; a whole valid frame from another writer is not distinguished | No: one process per request | Read M5-T7d's client and round-17 merge note: exact length, status match and no trailing bytes. Not a member by its framing; allowed by name. |
| Kotlin compile server on C1-codecache-f1 | No: length/magic/code frame | A foreign byte that breaks the frame is an error; a whole valid frame from another writer is not distinguished | Ordered but checked as the frame in progress | Read the branch's framing and summary 23.3: bad frame is tool failure, never compile evidence. Not a member by its framing; O1 now routes its checked launch through EvidenceJvm (2026-10-19 merge-window note). |

FR1 establishes framing and correlation; FR2 keeps writes to stdout and
stderr off the socket. Neither identifies who wrote a valid frame.
Code inside the JVM (tested code, an initializer, a native library)
holds the socket's descriptor as protocol code does; summary 24.5 cites
N38's JNI construction writing a valid frame that an independent reader
accepts, without trailing bytes. A same-user process during startup can
read the secret first through /proc/pid/fd/0 and connect, or substitute
a path and relay. A tracer allowed by the system, and root, can write too.
The 0700 directory excludes other users except root; after startup the
removed path and ENXIO on reopening a socket through /proc exclude a
new same-user connection. These are the construction's limits.

No peer-credential check is added. On the pinned JDK, SO_PEERCRED gives
UnixDomainPrincipal's user and group, with no process id (summary 24's
appendix); the directory already limits those users. Checking a process
id needs native code (the JDK 21 foreign-function API is preview), would
still admit code inside that JVM, and changes nothing that a stored
result can be: the same user can write the store directly (C7). P10
checks the secret, path and input lifecycle, and claims no writer identity.

The recursive search includes frontend/*/src/main, mutation/ and
scripts/**. Raw matches are output-census-search.txt; shell-output-
census-search.txt also records command substitutions and shell reads.
File/zip entry reads in ClassPath, ExtractionMemo, Hashes, HeapMonitor,
RunCatalog and ReviewInstall are files, not child answers. Shell read
loops over manifests, tables, status/control files or process substitution
of find/git are metadata readers, not evidence protocols. Commands whose
stdout is inherited or redirected to an output/log file are forwarded or
drained; their caller's exit-status judgment is distinct from parsing an
evidence reply. No additional evidence protocol was found in scripts.

The completed Java census uses exactly the four FR4 classes:

| Reader | Class | Why |
|---|---|---|
| Worker.pump; EvidenceChannel/EvidenceFrames; WorkerMain | Record checked for its end | Private frames, serial and length, complete closing LF; child input has the same check. |
| BatchProcess.attemptJvm; JvmBatch | Record checked for its end | Same frame reader/writer, plus EOF/no bytes after final batch reply. |
| BatchProcess.attempt for Lean; ChildLines | Record checked for its end | LF required, no EOF fragment. |
| Harness.capture; Fingerprints.capture; Harness.runVectors; ChildOutput.read | Record checked for its end | R2's final LF/count/status predicates; no failed identity used in a key. |
| Git.batchShow | Record checked for its end | LF header, exact declared body length and LF; fallback on an incomplete record. |
| LeanBuild.prepare and RunCommand.servable, --list | Whole output judged by producer and status | Read only on producer exit 0; the registry producer writes its complete output before clean exit. This is not a terminator check. |
| LeanBuild.lake, failureKind and lakeRefused | Whole output judged by producer and status | Build judgment uses exit status and the completed producer's log. Abnormal status is L2; the L1 refusal classifier uses the completed build's failure record. No claimed LF check. |
| Harness.buildRunner / ChildOutput.drain | Whole output judged by producer and status | Build success is producer exit 0; log otherwise supplies a failure diagnostic. |
| Git.show/run; Upstream.commit/git | Whole output judged by producer and status | Output used only on the named successful Git status; commit also checks the full hash. |
| RunCatalog.run, suiteOutcome and lakeRefused | Whole output judged by producer and status | Suite summary/count and status judgment, or completed build failure classifier. Not a terminator check. Frozen C1 code, classified only. |
| MutateCommand.forward | Output forwarded unparsed | Writes child stdout/stderr to the caller's streams, never takes it as an evidence result. |
| BatchProcess's named stderr drain; EvidenceChannel.drainDiagnostics | Drain | Bounded diagnostic tails; neither parses evidence records. |
| GateSupervisor, inherited command output | Output forwarded unparsed | inheritIO; accounting reads proc/control files, not stdout answers. |
| Recursive scripts Java sites | As above / no child output | GateSupervisor forwards; ReviewInstall reads zip/files; probe programs compute and print their own readings, with no child-answer reader. |
| M5-T7d LeanRunClient | Record checked for its end | Length-framed status-matched one-request reply, no trailing bytes. |
| M5-T7d scripts/lean-runner/LeanRun.java capture, execute, probe (including boot capture) | Whole output judged by producer and status | capture/boot require clean successful producer status; execute/probe preserve and check the native launcher's named status. Their whole outputs are judged as produced records, not LF-framed evidence replies. |

For the shell-search matches: bootstrap/check/approve/declared-cli,
gradle-env, memo, jar-complete, fetch-sv-benchmarks and exec-keywords
capture paths, versions, hashes or command judgments from their named
producers; measure-*, gate-budget/probe/table/supervise, review-*,
deep-verdict/prove-*, gen-step, determinism and build-generated forward
the invoked program's output, drain it to a log or read their own
metadata/control files for the producer/status judgment. None takes a
JVM row by position. This list does not claim that every shell capture
checks LF; it completes the search and states what they read.

At M5-T7d's second merge, keep its framed identity entry point, route
vectors through R2 while storing only passes, keep its framed exit-0
listing, and retain both batch rules (cut/invalid frames, and abnormal
exit after a complete last row). Its LeanRun.java readers above are
included recursively. Parts 1–6 approval and O1 remain unchanged.

### P6–P10, P2 and the census: red then green

The baseline is the separately compiled, archived e22e5c9b modules from
the saved key-baseline reproduction, ahead of current test dependencies.
No other worktree is touched. Each test/probe sets its own scratch
ACHATES_CACHE below build/m6-p1-f1/part7b, or constructs MemoCache there.
The shared store is never used by these probes. Red means a real
misframed/shifted value or stored truth, not a changed expectation.

Commands (from the worktree root):

    bash docs/notes/m6-p1-f1-tools/part7b-key-baseline.sh
    # retained passing baseline from a9f2c1d5; round 18 asks no red
    # compile new test classes and materialize their classpaths:
    ACHATES_CACHE="$PWD/build/m6-p1-f1/part7b/store-compile" ./gradlew :frontend:jvmrun:testClasses :frontend:conformance:testClasses :frontend:jvmrun:imagePlantClasspath :frontend:conformance:imagePlantClasspath --init-script docs/notes/m6-p1-f1-tools/classpaths.init.gradle --no-configuration-cache --console=plain
    bash docs/notes/m6-p1-f1-tools/part7b-payload-baseline.sh
    bash docs/notes/m6-p1-f1-tools/part7b-census-red.sh

The scripts' judges exit 1 for the intended plants and the scripts exit
0 only when those reds occur. Tests are first run against baseline code,
then against the repaired code; the full acceptance below includes all
green cases.

| Plant | Baseline e22e5c9b | Part 7b |
|---|---|---|
| P6a, multiline Error, later id calls/replay | Red: error cut at first LF; id15/id16 wrong, retained and replayed | Whole error; every later and replayed id returns its own value |
| P6b, one heap-checked row each of n1–n8 immediately after E2 | Red: n4–n8 stored/replayed as 3–7 | Own constants 1–8, also replayed by a later runner |
| P6c, missing superclass p/G<LF>ne in javac's p/L.class | Round-18 MissingSuperclassPayloadTest: cut JVM-made prepare error; id[12,13] stored as 11,12 and id[15,16] as 13,15; later runner replays both with zero workers | Whole NoClassDefFoundError text; every later id call and cached replay has its own outcome |
| P7a, huge-thread-stack JVM warning | Red: warnings consume replies; id15/id16 wrong and replayed | Own outcomes; warnings on diagnostic stdout only |
| P7b, Conf.run warning on row 2 | Red: rows contain warnings and earlier sums, crashes=0 | All five sums correct in interpreted/compiled runs; warning diagnostic retained |
| P7b end to end, Harness truth | Red: actual stored truth contains two warnings and shifted rows | Stored truth equals all 25 actual curated inputs' own sums; later Harness replay agrees |
| P8a, FileDescriptor.out foreign canonical outcome | Red: 99 stored as print's value, later id values shifted and replayed | print returns 2 and all id calls/replays their own values |
| P8a control, worker System.out | Green on baseline and here | Sink does not shift any outcome |
| P8b, Conf.run System.out on row 2 | Red: printed 99 used as row 2, later sums shifted | All five own sums; print retained only in diagnostics |
| P8b end to end, Harness truth | Red: stored 99 and shifted sums | Stored truth equals own sums; cached replay agrees |
| P9, wrong/stale/duplicate serial, short body, missing/wrong closing LF, foreign prefix, bad header, oversized length; exit and SIGKILL | No red asked | Worker seam errors and kills; JVM batch seam counts the same row's crash; no stand-in reply used as an outcome |
| P9, bytes after last JVM batch frame; exit and SIGKILL | No red asked | Last row is a counted crash, not stored evidence |
| P9, actual worker receives a cut request | No red asked | Child exits without any reply/outcome |
| P10, absent/wrong secret | No red asked | Worker startup error; batch first-row crash |
| P10, lifecycle and command census | No red asked | 0700 and 128 bits; path/directory absent before first request, child stdin EOF, parent stdin stream closed; fixed commands unchanged |
| P2 | Prior saved baseline red retained; already requires “cut line” | All 24 cut-kind cases retain that exact error assertion, now for a cut frame |
| Census scratch copy, new ChildLines worker read | Not an e22 baseline plant | Red with “JVM worker replies must use frames”; unmodified construction green |
| Key jar-only change | Already green, recorded at a9f2c1d5; round 18 confirms no red required | Passing regression retained; Diff's hash unchanged |

The saved round-17 baseline-jvmrun-payload.log has six tests: four red
(error/diffseq/warning/fdout), two controls green (the now-replaced
newline-name's permitted refusal, System.out). Round 18's separate logs
below replace that obsolete control with the required P6(c) red/green.
baseline-conformance-payload.log: two red. baseline-harness-payload.log:
two red, each showing the actual wrong stored truth. census-red.log:
one red for the planted ChildLines read. focused-green.log and
harness-green.log retain the repaired focused passes; acceptance.log
and acceptance-summary.txt are the final complete acceptance.

P1's old 65,536-byte pipe size no longer blocks the socket. Its four
modes now use a one-million-element result and observe the socket send
wait as well as the former pipe wait, still with the existing 60-second
limits. Both killed cases fail as a cut frame and store no result; both
controls preserve the finding and replay it. The exact after-tab cut is
also still planted deterministically by P2's check-kind frame fragment.
This changes only the probe's transport hold, not its verdict, monitor
comparison, number of cases, fixture or any budget. P3–P5's Lean line,
identity and vectors tests remain unchanged; P3's JVM stand-in now
sends the secret and emits a cut frame instead of a stdout fragment.

### Final module acceptance, lane S (no gate)

    ACHATES_CACHE="$PWD/build/m6-p1-f1/part7b/store-acceptance" ./gradlew :frontend:verify:test :frontend:jvmrun:test :frontend:conformance:test :frontend:diff:test :frontend:cli:test :frontend:value:test --console=plain

PASS, exit 0; Gradle wall 3m 23s, 120 tasks (28 executed, 92 up-to-date).
The named five-module acceptance has 900 passing tests; the additional
touched value module has 48, for 948 total. Gate-tagged cases included;
zero failures, errors or skips. P1–P10, ConformanceKeyTest, launch/image/
store tests and the census are green. XML totals and summed suite wall
times (not CPU and not additive command wall) are in acceptance-summary.txt.
No gate or re-review is requested on lane S. The combined lane T gate
must still satisfy every check row and review/M5-T2c <=48 judged CPU s,
followed by the limited parts-7/7b review. Round 18 confirms the key
needs no change; its regression stays. All touched paths are untrusted; no promise,
governance, frozen trusted code, fixture or golden is changed.

First ordinary continuation T0: **FAIL at its wall limit**, not counted
as a pass. W180.1/180 s, C/f604.3/240 CPU s, Q4/1/f1.00; host load 8.78.
All completed rows pass. Gradle completed in W85.1 s; the fresh smoke
differential was ended at W85.9 s / C296.4 s. Complete table:
continuation-t0.log. The operator explicitly says not to wait for the
host's load; the identical ordinary command is immediately retried
against the same container cache, with no reset, seeding, selection,
budget/share/limit change or hook bypass.

Second unchanged ordinary T0: every check finished and passed, but
**FAIL over the CPU budget**, not counted as a pass. W138.5/180 s,
C/f469.9/240 CPU s, Q4/1/f1.00. Smoke: 14,157/14,157 methods,
678,126 rows, zero mismatches/errors/timeouts/crashes; 4,567 memoized.
Table: continuation-t0-retry.log. A third identical ordinary T0 follows
immediately on the populated container cache; no host-load wait or
other intervention.

Third unchanged ordinary T0: **PASS, exit 0**, W37.5/180 s,
C/f114.9/240 CPU s, Q4/1/f1.00; every check row ok. Smoke passes all
14,157 methods / 678,126 rows, all memoized, zero mismatches/errors/
timeouts/crashes. Table: continuation-t0-warm.log. The normal commit
hook enforces T0 again with the same container cache. No gate on lane S.

The round-17 handoff above awaited the key's reconciliation. Round 18
answers it without a code change; the continuation below supersedes it.

### Round 18: amended P6(c), census corrections and acceptance

Continued on lane S from aec23563. Read M6-P1's amended part-7b section,
decision "M6-P1, round 18", summary 24.3–24.5 and its round-24 appendix.
Choice (A) stands. FR1–FR3, P1–P5 and P7–P10 already match; this round
changes P6(c) and the FR4 table and FR2 limits beside it. The replacement
is MissingSuperclassPayloadTest; the old newline-method control is
removed from FramingPayloadTest. MethodId.parse refused that control
before any worker, so it could never satisfy P6(c)'s required red.

The new test compiles p.Gone, p.L extends Gone (f returns x+1), and p.K.id
with javac 21, changes exactly one byte in L.class's constant p/Gone to
p/G<LF>ne, and removes Gone.class. Its prepare fails with the JVM's
NoClassDefFoundError carrying that name. It checks the entire error
text, absence of a stored failed prepare, two one-row id calls, two
two-row runs, same-runner cached repeats and a later runner's cached
replay with zero workers started. The test retains every actual result
in stdout and accumulates assertion failures so the baseline reaches
the replay measurement too.

The archived e22e5c9b main classes from the preceding baseline build
remain first on the isolated judges' classpaths; no other checkout or
worktree is used. All probes and module tests use scratch ACHATES_CACHE
under build/m6-p1-f1/part7b; their JvmRunner/Harness results have separate
fresh MemoCache roots there too. The container cache is unchanged for
ordinary T0 and its hook.

After compiling current tests and classpath files as in the commands
above, the baseline command is:

    bash docs/notes/m6-p1-f1-tools/part7b-round18-baseline.sh

All four judges exit 1 as required; the script exits 0. Logs under
docs/notes/m6-p1-f1-data/part7b/round18/ retain their complete output:

| Judge | e22e5c9b result |
|---|---|
| FramingPayloadTest, P6a/b, P7a, P8a | Four intended failures; System.out control passes |
| MissingSuperclassPayloadTest, P6c | Own error cut at p/G; id10 takes ne, id11 takes a stray ok; id[12,13] stores 11,12 and id[15,16] stores 13,15; repeats and later runner replay those wrong rows, zero workers started |
| FramingBatchTest, P7b/P8b | Both fail on the actual warning/printed line and shifted rows, no crash |
| FramingHarnessTest, P7b/P8b stored truth | Both fail on actual retained ground truth: warnings/shifted rows or printed 99/shifted rows |

P6(c)'s isolated green command (after its recorded red):

    cp=$(cat build/m6-p1-f1/jvmrun-test-classpath.txt)
    ACHATES_CACHE="$PWD/build/m6-p1-f1/part7b/round18-store-green-missing-super" java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$cp" docs/notes/m6-p1-f1-tools/PlantJudge.java achates.jvmrun.MissingSuperclassPayloadTest

Exit 0, one test passes. green-missing-super.log shows the entire
NoClassDefFoundError name, correct id values 10–13/15–16, cached repeats,
and later replay with zero workers. The complete module acceptance
below also includes the replacement test and the existing green plants.
The separately recorded red-missing-super.log is its first baseline
run; red-jvmrun.MissingSuperclassPayloadTest.log is the all-plants script's
same measurement.

Re-ran part7b-census-red.sh against the scratch Worker copy containing
one ChildLines read: one intended failure, “JVM worker replies must use
frames”; logs census-red.log and census-summary.log in round18/. The
unchanged real census is included in full acceptance. The key's already
green baseline at a9f2c1d5 and P2's cut-line assertion remain the amended
plan's evidence; no new red or code change is asked for either.

Full module acceptance, gate-tagged cases included (plus the touched
value module), forced fresh once:

    ACHATES_CACHE="$PWD/build/m6-p1-f1/part7b/round18-store-acceptance" ./gradlew :frontend:verify:test :frontend:jvmrun:test :frontend:conformance:test :frontend:diff:test :frontend:cli:test :frontend:value:test --rerun-tasks --console=plain

The shell's time keyword captures command wall and shell child CPU in
round18/acceptance.time; it is not the tier's cgroup CPU/probe accounting.
The initial /usr/bin/time wrapper was unavailable (exit 127, no Gradle
or test ran), so the command uses the shell keyword with no product or
test change.

Fresh acceptance PASS, exit 0: 116 tasks executed, Gradle wall 3m 29s,
shell wall 209.460 s. The named five modules have 900 passing tests;
value adds 48, total 948, no failures, errors or skips. Gate-tagged
counts: verify 1, jvmrun 8, conformance 4, cli 37; diff/value have none.
All P1–P10, the key regression, census and earlier launch/image/store
plants remain green. acceptance.log and acceptance-summary.txt retain
the complete output and per-task XML counts/summed suite wall times.
The shell child CPU (1.432 user + 0.159 system seconds) excludes the
Gradle daemon and is not acceptance CPU accounting. No tier or set cap
is judged by it. Ordinary T0 follows with the container's own unchanged
ACHATES_CACHE; no host-load wait, gate, Done line or review request on
lane S. The combined gate and limited parts-7/7b review remain on lane T.

Ordinary `make t0` **PASS first run, exit 0**, W36.6/180 s,
C/f62.7/240 CPU s, Q4/1/f1.00, every check row ok. Full table is
round18/t0.log and docs/runs/M6.md. The normal commit hook runs the same
T0 with this container's own ACHATES_CACHE, unchanged. No host-load
wait, hook bypass, budget/share/limit change, fixture, promise,
governance or trusted-path edit. Diff's key remains unchanged; the
branch still causes the planned single merge recomputation through its
existing jar changes. No new recomputation is introduced by round 18.

**M6-P1-f1 · parts 7 and 7b ready for their gate on lane T.**

## Fourth round: fix + state its limits (2026-10-14)

Starting head `2613f98b`, on lane S (slow cores 12–15, untimed), under
the person's answer recorded in the current scope section above. Applied
the reviewer's round-3 test-only repair: socket factory names, socket
field access sites, diagnostics call sites, ChildOutput's unqualified
reader calls inside added helpers, and the real LeanRunClient.request
overload. The test header and current scope section list the finite
syntax inventory and limits. Runtime unchanged since `b41dd0fd`; earlier
plant results and reviewer verdicts are preserved.

Unchanged reviewer whole-set command:

```sh
bash tests/fixtures/review/M6-P1-f1-p7/run.sh .
```

**PASS, exit 0: 45 ok, 0 failed**, including C-; all compiled C0–C17
caught by their intended policy diagnostic; legitimate L1 and L2 pass.
The real worker, batch and held/killed reply checks pass. Output:
`m6-p1-f1-data/census-round4/reviewer.log`. The script uses scratch stores;
this untimed acceptance does not establish a review-set cap measurement.

Full module acceptance command (fresh tasks; gate-tagged cases included):

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/census-round4/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test \
  :frontend:value:test --rerun-tasks --console=plain
```

**PASS, exit 0: 950/950 tests**, zero failures/errors/skips, including all
50 gate-tagged cases. Gradle 3m28s, all 116 tasks executed. Normal/gate
counts: verify 105/1, jvmrun 177/8, conformance 209/4, diff 58/0,
CLI 303/37, value 48/0. Output and XML totals:
`m6-p1-f1-data/census-round4/acceptance.log` and `acceptance-summary.txt`.
Both the hook and ordinary T0 use this container's own unchanged
ACHATES_CACHE=/cache/achates.
The lane-T gate and Done transition remain for the operator's continuation;
this lane-S session neither requests another review nor changes the
existing rejected review header. No trusted/review-trigger path differs
from main, so the task's conditional new review request does not apply.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W11.8/180 s, C/f14.1/240 CPU s, Q4/1/f1.00. Complete table:
`m6-p1-f1-data/census-round4/t0.log`. No host-load wait, hook bypass,
budget/share/limit/cache change, or fixture/trusted/governance/promise edit.
The normal commit hook enforces T0 again with the same container cache.

**M6-P1-f1 · ready for its gate on lane T**.

## Fifth round: fix C18–C22 (2026-10-15)

Starting head `bee20230`, lane S (cpuset 12–15, cpu.max 400000/100000,
untimed), under the person's answer of 2026-10-14 about 18:04 through
the operator: **“5th round, fix C18-C22”**. The current scope section
above replaces the fourth-round description; all prior runs and verdicts
remain historical. Only the census test and builder records change.

- C18/C19: each exception selects the full package/top-level declaring
  type and module/source-path suffix plus the exact parsed parameter types.
  Every constructor and overload is judged on its own signature. There
  is no same-arity or simple-class-name exception. Harmless overloads can
  coexist without inheriting the genuine constructor's role.
- C20: qualified/unqualified `startPipeline` calls and method references
  are refused independently of the pipeline's commands or output names.
- C21 (and C15/C18): the parser collects every field of EvidenceChannel,
  requires private visibility, and confines identifier/member-selection
  accesses to the explicit existing member signatures. This includes
  renamed fields and added alias fields; no added constructor, getter,
  nested helper or field initializer can hand out sockets or drained text.
- C22: the literal path component `fd` is reserved throughout these main
  sources, regardless of opening API or descriptor number. This covers
  literal/concatenated `/proc/<pid>/fd` paths, format templates and separate
  path components. It intentionally rejects the literal component even
  without an open. Computed/encoded paths without such a literal component
  are explicitly outside this syntactic rule; see the full limits above.

API observations from the pinned parser: `JavacTask.parse` exposes the
package and direct top-level `ClassTree` identity without attribution;
the parameter `Tree.toString()` preserves generic arguments and represents
varargs as arrays. The legitimate M5-T7d reader has explicit
`request(Path,String[])` and `request(Path,long,String[])` signatures.
Those two are allowed individually. No return/argument/body semantics
are proved by matching a Java method signature.

Acceptance, foreground (scratch stores; no fixture edits):

```sh
bash tests/fixtures/review/M6-P1-f1-p7/run.sh .
ACHATES_CACHE="$PWD/build/m6-p1-f1/census-round5/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test \
  :frontend:value:test --rerun-tasks --console=plain
```

Unchanged reviewer whole set **PASS, exit 0: 50 ok, 0 failed**. C- and
legitimate L1/L2 pass; every compiled C0–C22 is caught by the census's
policy diagnostic, including all five repairs, without relying on a
stated-limit fallback. Worker, batch and held/killed reply checks pass.
Output: `m6-p1-f1-data/census-round5/reviewer-first.log`. This is untimed
acceptance on S, not a set-cap measurement. The scanner was unchanged
after that pass; the subsequent two module regression tests cover exact
signatures/types, renamed fields and alternate pipeline/path forms.

Fresh module acceptance **PASS, exit 0: 952/952 tests**, no failures,
errors or skips, including all 50 gate-tagged cases. Gradle 3m29s, all
116 tasks executed. Normal/gate counts: verify 105/1, jvmrun 179/8,
conformance 209/4, diff 58/0, CLI 303/37, value 48/0. All five census
tests pass. Full output and XML-derived counts:
`census-round5/acceptance.log` and `acceptance-summary.txt` under the
data directory. These are not tier CPU/probe measurements.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W11.8/180 s, C/f14.1/240 CPU s, Q4/1/f1.00. Complete table:
`m6-p1-f1-data/census-round5/t0.log`. It and the normal commit hook use
this container's unchanged ACHATES_CACHE=/cache/achates. No host-load
wait, hook bypass, budget/share/limit/cache-setting change, runtime change,
fixture edit or trusted/governance/promise/key edit. No review-trigger
path differs from main, so the conditional review-file rewrite does not
apply. The existing rejected review is preserved; lane T must run its
gate, record its table, move the task to Done and handle a review request.

**M6-P1-f1 · ready for its gate on lane T**. No gate or Done declaration
on lane S.

## Sixth round: one-line fix, then guard by construction later (2026-10-15)

Continued from `e1f08d60` on lane S (cores 12–15, untimed), on the
person's answer of 2026-10-14 about 19:03 through the operator:
**“6th round: one-line fix, then guard by construction later.”**

Applied the reviewer's one-line `ClassTree.getKind() == Tree.Kind.CLASS`
guard while collecting EvidenceChannel's fields. The pinned Java parser
exposes record components as private fields, while Java also declares
accessors and toString implicitly; the field-access walk cannot see
those generated bodies. Rejecting the record declaration closes C23–C25.
Applied the offered second line, `getExtendsClause() == null`, to reject
state moved into a same-file superclass without adding inheritance
resolution. A regression checks a one-component record and the offered
ChannelBase/tail/lastText shape, with an ordinary class as control.
Runtime, keys, fixtures and existing limits remain unchanged.

The person's follow-up is for **after this task merges**: a small task
gives a JVM's answer a type that only the framed reader can create, so
the compiler enforces that only framed replies become stored results.
There is no code for that follow-up here. The census becomes a tripwire
with its finite syntax inventory and limits stated, not a proof of
complete acquisition-path coverage. The current inventory and limits at
the top of this note apply; the declaration guards do not add general
type attribution, data flow, inherited API resolution or a proof of
allowed helpers' semantics.

Foreground acceptance, with scratch stores and no fixture changes:

```sh
bash tests/fixtures/review/M6-P1-f1-p7/run.sh .
ACHATES_CACHE="$PWD/build/m6-p1-f1/census-round6/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test \
  :frontend:value:test --rerun-tasks --console=plain
```

Unchanged reviewer whole set **PASS, exit 0: 53 ok, 0 failed**. C- and
legitimate L1/L2 pass; all compiled C0–C25 are caught by policy
diagnostics. Worker, batch and held/killed reply checks pass. Output:
`m6-p1-f1-data/census-round6/reviewer.log`. This acceptance on S does not
establish a review-set cap measurement.

Fresh module acceptance **PASS, exit 0: 953/953 tests**, no failures,
errors or skips, including all 50 gate-tagged cases. Gradle 3m31s,
116 tasks executed. Normal/gate counts: verify 105/1, jvmrun 180/8,
conformance 209/4, diff 58/0, CLI 303/37, value 48/0. All six census
tests pass, including the new record/superclass regression. Output and
XML-derived counts: `census-round6/acceptance.log` and
`acceptance-summary.txt` in the data directory. These times are not tier
CPU/probe measurements.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W12.0/180 s, C/f14.2/240 CPU s, Q4/1/f1.00. Complete table:
`m6-p1-f1-data/census-round6/t0.log`. It and the normal commit hook use
this container's unchanged ACHATES_CACHE=/cache/achates. No host-load
wait, hook bypass, budget/share/limit/cache-setting change, fixture edit
or trusted/governance/promise/key edit. No review-trigger path differs
from main, so the conditional review-file rewrite does not apply. The
existing rejected review is preserved. Lane T must run the gate, record
its table, move the task to Done and handle the limited sixth-round
review request; the operator's merge gate remains required.

**M6-P1-f1 · ready for its gate on lane T**. No gate or Done declaration
on lane S.
