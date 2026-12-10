status: approved

# Review: C1-codecache-f1 — kotlinc in a compile server of its own (reviewer step 2, round 1)

**Branch** `C1-codecache-f1` at `cf542c7c`, range `main...C1-codecache-f1` (base `6fa9d270`, still `main`; implementation
`c7507672`). Under review: `frontend/fixture` `Compilers.compileKotlin`, `KotlinServer`, `KotlinCompileServer`, `KotlinServerTest`,
and `frontend/cli` `Main`'s handler for `Compilers.CompileFailure`. Spec: `plan/C1-tasks.md`, C1-codecache-f1, step 1 (items 1 to 6)
and step 2; decision "C1-codecache"; `docs/notes/c1-codecache.md`, sections 3 to 6. No trusted path, golden, promise file or
`assumes` word is in the diff.

**Plainly: nothing here was broken. kotlinc now runs only in its own server JVM. It writes the same class files and the same
messages as in process. A dead or broken server stops the command with exit 2, keeps nothing, and is never reported as a compile
error. The server does not outlive its tool.** Five notes follow for the architect and the next builder. None is a defect of
the property.

**The property.** Kotlin compiles happen in the compile server's JVM and in no tool or Gradle test JVM. Each reply is kotlinc's
exit code and messages as `K2JVMCompiler.exec` printed them, and the class files are the ones kotlinc writes in process. The server's
environment and flags are its own constants; the tool JVM's guard-form class-load argument is the only thing it takes. A server
failure (it exits, cannot start, replies out of form, or kotlinc returns `INTERNAL_ERROR`/`OOM_ERROR`) is the tool's: exit 2, never
a compile problem, nothing kept. The server ends with its tool JVM.

## Fixtures filed

`tests/fixtures/review/C1-codecache-f1/` (`run.sh`, `reads`, `README.md`, `tools/SameReply.java`, `tools/cli.py`). **All ok on the
branch: 53 checks, W 20.0 s, 30.1 CPU s alone (load about 3, no throttling); `scripts/gate.sh --prove-reads C1-codecache-f1` passes**
with only what it declares (`cli`, `status milestone`, six Kotlin fixtures). No check judges wall-clock time, so the set is not
timed: check 5's 60 s bound is only there to catch a hang.
- **1, 2 (SameReply).** Nine adversarial sources, written at run time into the scratch directory, never the checkout:
  - a 240 KB error reply (1,500 errors) and a 70 KB single message line;
  - non-ASCII class, facade and file names, and supplementary characters in constants and messages;
  - lambdas, local and anonymous classes, sealed/data/value classes, `suspend`, `sequence`, `by lazy`, reified inline;
  - an empty file, a BOM with CRLF, and invalid UTF-8 in a literal.

  Each is compiled twice with `compileKotlin`'s arguments: through one `KotlinServer`, and with `K2JVMCompiler.exec` in process on
  the product's big-stack thread. The exit code, the message text and the output tree are equal (36 checks). Then
  `Compilers.compile`, on that warm server, reads the three error sources' problems as the in-process text gives them (3).
- **3 to 6 (cli.py), on the installed CLI with `--no-cache` or a scratch store:**
  - **3.** On a cold build, `K2JVMCompiler` loads in exactly one JVM, the server's. The CLI's JVM loads nothing from kotlinc's jar
    except, when it keys a compile, `KotlinCompilerVersion`.
  - **4.** With `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `ACHATES_OPTS` and a canary variable set, the live server's
    `/proc` environment is exactly `LANG`, `LC_ALL` and `TZ`. Its command line is `java.home`'s java, item 2's five flags, the CLI's
    own `-Xlog` argument, and `-cp` with the fixture jar and Kotlin's jars only.
  - **5.** After SIGKILL of the CLI, the server ends (9 ms).
  - **6.** After SIGKILL of the server, the CLI exits 2 with the server's failure and prints no compile problem. A second build on
    that store equals the cold build byte for byte.
- **Plants** (`run.sh --deep`, all three fail as required; 45.2 CPU s):
  - `REVIEW_PLANT=flags`: one more kotlinc flag, in process only; `Shapes.kt`'s tree differs.
  - `=text`: one changed message, in process only; 8 FAIL lines, checks 1 and 2.
  - `=tree`: one changed byte in check 6; check 6 fails, and only it.

  Run once by hand: `cli.py` against `main`'s in-process install fails checks 3 (both), 4 and 6.

## The runs the step asks for

- **The module's tests:** `./gradlew :frontend:fixture:test --rerun` gives 101 tests, 0 failures, 0 errors, 0 skipped (KotlinServerTest:
  6, 0.45 s), W 32 s.
- **One member's cold peak:** `near-miss --seed 1 --count 11` on an empty scratch store with the gate's `JAVA_OPTS`, through
  `docs/notes/c1-codecache/sample.sh`. Exit 0, 0 memoized variants, W 16.2 s.
  - Tool JVM: 18,171 of 49,152 KiB (37.0 %).
  - Server: 39,536 of 131,072 KiB (30.2 %).
  - `full_count` 0 in both, and both are under 60 %.
- **`--prove-reads` on one set: `M4`**, a `cli loaded` set that builds Kotlin fixtures. It ran on a scratch store seeded with a copy of
  this container's 52 stored loaded-world hints, so the cut/whole comparison ran instead of reporting "no stored trace". The
  declared-only run passes; the cut run and the whole run each exit 0 (W 3.2, C 5.1), with equal stdout and stderr. The set's
  own Kotlin compiles come from its store after the first run, so that cut never starts a server; the direct cut worlds below do.
- No gate: there is no finding. The set first runs in the operator's merge gate.

## What I tried that did not break it

- **Bytes and messages.** Eight of the sources above went through `Compilers.compile` in `main`'s install (in process) and in the
  branch's (server), under the tiers' `en_US.UTF-8`. Both sides give 3,005 problems and every tree, identical. Under `LC_ALL=C` the
  file names differ, and `main`'s are the wrong ones (N4).
- **K2 in a tool or test JVM.**
  - Every module's `./gradlew test` (with its `gateTest`) ran on an empty scratch store, with a class-load log on every test JVM
    (BUILD SUCCESSFUL, 51 logs).
  - None of the 40 Gradle test-worker JVMs loads `K2JVMCompiler`; two load `KotlinCompilerVersion` alone.
  - The 7 logs that load `K2JVMCompiler` are server JVMs, each also loading `KotlinCompileServer`.
  - In a CLI `fixtures build --no-cache`, the parent loads only `kotlin.Unit` from Kotlin's jars.
- **A server failure read as a compile problem, or kept.**
  - I SIGKILLed the server at 0, 0.8, 2 and 4 s into a 441-fixture Kotlin build on a scratch store. Every time: exit 2,
    `Kotlin compile server [already] failed`, no compile-problem line, 0/0/1/10 entries kept. Each rerun on that store exits 0
    and `diff -r` equals a clean `--no-cache` build.
  - The reply framing holds for 240 to 476 KB replies and a 70 KB line.
  - The catch census holds against the code: SourceSet, FixtureBuild, NearMissCommand and DiffUnits rethrow; Adapter compiles
    Java only; no catch keeps a value.
  - Only an `Error` in the tool JVM between request and reply could leave the pipe out of step, since `failed` is set on
    `IOException` only. A later compile would then read the rest of the earlier reply, which fails its header check. No path to
    a kept compile was found.
- **A server left running.**
  - SIGKILL and SIGTERM of the CLI at 0, 0.02, 0.3, 1, 2.5 and 5 s after its server appeared, during a 441-fixture build: the
    server was gone or a zombie in 9 to 50 ms (SIGKILL) and 14 to 25 ms (SIGTERM).
  - kotlinc carries IntelliJ's `ShutDownTracker` shutdown hook. It never delayed the exit.
  - The builder's 1-second test, run 3 times with 8 busy loops saturating the 4-core quota: 3/3 pass, 0.28 to 0.35 s.
- **An injected option.**
  - The environment is built from three constants, so none of the variables reaches the server (check 4).
  - A `.hotspotrc` in the working directory makes HotSpot warn on **stderr** (measured), so it cannot corrupt the reply channel.
  - The forwarding pattern accepts only a `class+load=info` file log ending in `:uptime,level,tags:filecount=0`. HotSpot splits
    `-Xlog` into at most four colon parts, so a matching argument cannot carry another option.
  - The parent's `java.class.path` order is kept; the filter adds no jar that kotlinc did not have in process.
- **A `cli loaded` world that loses a class the server loads.** I used the gate's `ReviewInstall` (index, trace, copy) on a cold
  3-fixture Kotlin build, from its full trace and from a trace without the server's log.
  - Both cut installs keep the fixture jar whole, `KotlinCompileServer` included. A project jar stays whole when any of its
    classes is traced, and the parent always loads `Compilers` from it.
  - Kotlin's jars are external, so they are copied whole.
  - Both cut worlds' cold builds equal the whole world's in stdout, stderr and tree.
- **CPU accounting.** For a one-fixture build, bash `time` reads 3.03 CPU s and the cgroup's `usage_usec` reads 3.04. The CLI reaps
  its server before it exits, so the server's CPU counts in a set's cap.

## Notes (no fixture; not defects of the property)

- **N1. Stale text.** `docs/fixture-format.md` section 5 (line 162) still says the compilers each run "in the build's own process,
  never one JVM per file", and `frontend/fixture/build.gradle.kts`' comment says "The pinned compilers run in this process". Both
  are now false for kotlinc. The task's paths did not include them; for the architect.
- **N2. The cause is not printed.** `Main` prints `CompileFailure.getMessage()` only. The cause is not printed: kotlinc's
  `INTERNAL_ERROR` text (the `IOException` message), the EOF, or the bad header.
  - With pooled compiles, the printed line is often a sibling's "already failed" (two of the four kills above, and check 6).
  - So a kotlinc `VirtualMachineError: Out of space in CodeCache` would reach no output. After the merge such a fill is a finding,
    and triage would see only "Kotlin compile server failed". The server's `warning()` copy on stderr is the one trace left.
  - Printing the first failure's cause chain would fix it. That is diagnosis only; exit 2 and nothing kept hold either way.
- **N3. Default warnings go to stdout.** HotSpot's unified logging writes warnings to stdout by default (measured: `[warning][codecache]
  CodeCache is full` and the code-cache summary on stdout; the `warning()` copy on stderr). In the server, stdout is the reply
  channel.
  - Such a warning is read as "bad reply header": a loud failure, never a kept compile or a compile problem, but it names no cause.
  - `-Xlog:all=warning:stderr` on the server would keep the channel binary. That flag is outside step 1 item 2's list: the
    architect's call.
- **N4. A non-UTF-8 caller locale.** Under `LC_ALL=C`, `main`'s in-process kotlinc wrote non-ASCII classes as `?.class`, `??.class`
  and `Facade???.class`: wrong names, which no class loader finds.
  - The server, on `C.UTF-8`, writes `Ä.class` and `日本.class`, with the same bytes; the POSIX parent then cannot name them.
  - The tiers' steps take the caller's UTF-8 locale, and no fixture has a non-ASCII class name.
  - The defect was `main`'s: its output depended on the locale, which no compile key holds. The server removes it.
- **N5. For M6, a module named `kotlin`.** If `frontend/kotlin` becomes a Gradle module:
  - its jar passes the server's `kotlin-` class-path filter (harmless);
  - `scripts/review-reads.sh` matches a module's jars by name prefix, so it would count kotlinc's jars (`kotlin-*`) as project jars,
    kept in a cut only when traced. A cut traced from a memoized run could then lack a jar that a later cold compile needs. That
    is a loud cut failure and a whole fallback, not a wrong pass. The prefix rule predates this diff.

---

The builder's request, as filed (`status: requested`):

diff range: main...C1-codecache-f1 (implementation c7507672; lane T completion records follow)
implements: plan/C1-tasks.md, section C1-codecache-f1, step 1 (acceptance (a)–(h)); decision "C1-codecache"; PLAN §10.3; docs/notes/c1-codecache.md sections 3–6; docs/notes/c1-codecache-f1.md

Kotlin compilation moves from Compilers.compileKotlin to one lazy serialized
server JVM, with measured constant flags, its own install class path and
environment, forwarded class-load tracing, and cleanup when the parent ends.
Server failures become typed tool failures (CLI exit 2), with no kept compile.

The ordered acceptance record covers all 509 sources (871 class files plus
metadata byte-equal), cold headroom, server-only K2 loads, six failure plants,
four injected-option probes, and the computed five-set reads proof. The
single lane-T gate on c7507672 passes: exit 0, W389.0/1800 s,
C/f1296.8/2400 CPU s, f1.00, all 109 rows / 86 review sets ok. Full table:
docs/runs/M5.md, “C1-codecache-f1 — lane T completion”.

Reads evidence to inspect: the regular gate has no named cut/whole equality
rows (the unchanged script emits them only in review_deep). The saved
standalone five-set proof passes, with “no stored trace for cut/whole
comparison” for M4 and M5-F4. The continuation note states this limit
explicitly; no absent comparison is claimed to have passed.

Requested step 2: try differing Kotlin bytes, an in-process K2 load, a server
failure read as a compile problem or memoized, an orphan server, injected
options, and classes lost from cli-loaded traces, as the task section specifies.
No trusted-path change or affected deep. Merge remains with the operator,
after both C1 step-3 run tables print and its merge gate passes.
