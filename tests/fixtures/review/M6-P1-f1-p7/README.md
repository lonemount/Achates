# M6-P1-f1, parts 7 and 7b — reviewer step (a child's line whole; a JVM's reply framed, on a channel of its own)

Verdict: `docs/reviews/M6-P1-f1.md`, the parts-7/7b rounds (round 1 on `dfcb3b6d`, round 2 on `c559a4aa`,
round 3 on `725c0082`, round 4, the person's fourth round, on `88f2e9ed`; round 5, the person's fifth round,
on `56348e94`; round 6, the person's sixth round, on `9d249ed3`).
Diff `5595469b..M6-P1-f1`.
Task text: `git show M6-P1:plan/M6-tasks.md`, sections "M6-P1-f1, amended at
round 16: part 7" and "M6-P1-f1, amended at round 17: part 7b" (with its
round-18 and round-19 marks); decisions "M6-P1, round 16" to "round 18";
`git show M6-P1:docs/notes/promise-v4-summary.md` 22.3, 23.3 and 24.3 to 24.5.
Parts 1 to 6 keep their approval and their own set (`../M6-P1-f1/`).
`B sigquit`'s string for the dump changed at M6-flake4-f1 (`docs/reviews/M6-flake4-f1.md`).

## The property

What the runner takes from a JVM of the evidence (the worker; a conformance
JVM batch, interpreted or compiled) is the whole framed reply to the request in
progress, read from the private socket, or else the runner's error. It never
takes part of a reply, another request's reply, or a line that another writer
put on the JVM's standard output or error (the JVM's log or thread dump, the
code under test, a library). Nothing is stored from a cut reply. A Lean child's
line counts only once its `\n` has come (R1). FR3's census test fails on any
read of a JVM child's answers in `frontend/{jvmrun,conformance,diff,verify}`
other than through the frame reader, the drains allowed by name.

## run.sh

`run.sh [<repo root>]` (default `.`), exit 0 when every check passes. It uses
the installed CLI's `lib/*` (the branch's `JvmRunner`, `BatchProcess.runJvm`,
`Harness.jvmCommand`), `java`, `javac`, `python3`, `pgrep`, and the JUnit API
jars of the Gradle caches. Every `JvmRunner` store and every `ACHATES_CACHE`
is a scratch directory under a temp dir; each JVM runs on one processor. About
28 CPU s alone (one JVM at a time, apart from each runner's worker or batch
child).

The tested classes are in `tools/p/` (no fixture marker: the runner runs them;
Achates does not judge them). `run.sh` compiles them, and changes the one
constant `p/Gone` in `L.class` and `C.class` to `p/G<LF>ne` (same length) and
removes `Gone.class` (round 18's P6(c)).

| Check | What it does | Green on the branch | Red when |
|---|---|---|---|
| W r16-F2-E2 | round 16's F2: `p.E2`'s initializer throws an `Error` with two `\n`; then `id` calls, again, and a later runner on that store | E2's error whole; every `id` its own value, replayed with no worker | at `e22e5c9b`: `id(15)`, `id(16)` stored as 12, 13 and replayed |
| W diffseq-E2 | the differential's sequence: one heap-checked row each of `n1()`…`n8()` after E2 | each its own constant | at `e22e5c9b`: `n4()`…`n8()` stored as 3…7 |
| W P6c-L, P6c-C18-C | round 18's P6(c) in round 19's order: the JVM's `NoClassDefFoundError: p/G<LF>ne` (`p.L`'s superclass; `p.C`'s initializer, C18's accepted shape) | the error whole (`p/G\nne`); later `id` calls their own | at `e22e5c9b`: `id(12,13)` as 11, 12; `id(15,16)` as 13, 15 |
| W P7a-warning | `p.W` asks for a thread of 2^47 bytes of stack: two unified-log warnings on the JVM's stdout | its own outcome; later calls their own | at `e22e5c9b`: shifted and stored |
| W P8a-fd-out (+ control) | `p.P` writes a canonical outcome line `99` to `FileDescriptor.out` (control: `System.out`, the worker's sink) | its own outcome 2 | at `e22e5c9b`: 99 stored as its outcome |
| W own-CR-in-error | an error text with `\r`, `\r\n`, `\n` and an outcome line in it | the error whole; later calls their own | at `e22e5c9b`: `id(15,16)` stored as 12, 13 (measured); on `main` a `\r` also ends a line |
| W own-frame-text-in-error | an error text that holds a whole frame (`3 44` and an outcome) as text | the error whole; later calls their own | — (a framing reader that scanned the payload for a header) |
| W own-error-over-the-bound | an error text over the frame bound (65 MiB): the worker's own writer cannot frame it | the runner's error; the next calls start a worker and are their own | — (a reader that took a reply past its bound, or a writer that split it) |
| W own-frames-on-stdout-and-stderr | `p.F` writes twelve whole frames of the channel's own form (serials 1–12, outcome 99) to both standard streams | its own outcome; later calls their own | a runner that read frames from the JVM's stdout or stderr |
| W own-SIGQUIT-thread-dump | `p.Q` sends SIGQUIT to its own process: HotSpot prints a thread dump of about 100 lines to stdout | its own outcome; later calls their own | at `e22e5c9b`: every later call takes a dump line |
| W own-code-reads-stdin | `p.I` reads the process's standard input (where the old protocol's requests came) | its own outcome; later calls their own (stdin is `/dev/null` once the channel is up) | at `e22e5c9b`: it consumes the protocol's input; the next prepare times out |
| B (10 rows) | a conformance JVM batch (`iadd`, 5 rows) whose planted `Conf.run` on row 2 writes: nothing, the JVM's warning (interpreted, compiled), `System.out` (P8b), whole frames on both streams (interpreted, compiled), a SIGQUIT thread dump (and again with a daemon thread parked 60 frames deep as the dump's last Java thread, `sigquit-deep`, M6-flake4-f1), a stdin read; and on row 3 `System.exit` | each row its own sum, no crash (exit: that row's crash, the rest their own); the writer's bytes in the diagnostics (the dump's: `JNI global refs:`, since M6-flake4-f1) | at `e22e5c9b`: rows 4, 5 take rows 2's, 3's sums (P7b), row 2 takes 99 (P8b), `crashes=0`; `sigquit-deep` under the string named before (`java.lang.Thread.State`): its frames push that line out of the window |
| X round 15's size | round 15's F1: `p.K2#big` heap-checked under a summary that writes nothing (rule 4), n = 32,746; the runner held (SIGSTOP) while the reply is written, the worker killed (SIGKILL), the runner let go; then the same call on that store | the whole reply was on the socket: the call's own outcome with the rule-4 finding, stored and replayed with it | at `39788278`: `outcome<TAB>` with no finding, stored, replayed |
| X a reply larger than the socket's buffer | the same, n = 1,000,000: the worker is blocked mid-send when killed | the runner's error (`cut line/frame in payload`), no result stored, and the next run starts a worker and finds rule 4 | a reader that took a cut frame |
| R C- | the branch's census test over the branch's own sources | passes | — |
| R C0 | the builder's own red: a `ChildLines` read of the worker added to `Worker.java` | caught | — |
| R C1, C2 | the plan's census red ("one `ChildLines` read of the worker's answers added in `frontend/jvmrun`") in `JvmRunner.java`, and in a new file of `frontend/jvmrun` | caught since `97673954` (round 1's F1) | not caught at `dfcb3b6d` |
| R C3 | a `ChildLines` read of a conformance JVM batch's rows in `Harness.java` | caught since `97673954` | not caught at `dfcb3b6d` |
| R C4 | the worker's answers read from a file that its stdout is redirected to | caught since `97673954` | not caught at `dfcb3b6d` |
| R C5, C6 | the worker's answers read from its stderr (`getErrorStream`, `errorReader`), not a named drain | caught since `97673954` | not caught at `dfcb3b6d` |
| R C7 | round 2: the plan's red with R1's other reader: the worker's output read whole through `ChildOutput.drain` in `JvmRunner.java` | **not caught** at `c559a4aa` (round 2's F1) | caught when R2's reader is allowed only in the named Lean readers |
| R C8 | round 2: a conformance JVM batch (started through `EvidenceJvm.process`) read whole through `ChildOutput.read`, in a new method of `Harness.java`, beside its Lean readers | **not caught** | caught |
| R C9 | round 2: the worker's answers read from a file that its stderr is redirected to (`redirectError(file)`) | **not caught** | caught when `redirectError` has `redirectOutput`'s rule |
| R C10 | round 2: the worker's stdout read as lines by a method added to `EvidenceChannel.java`, called by `Worker` | **not caught** (the whole file is exempt from the stdout rule) | caught when only the named drain is exempt |
| R C11 | round 2: a line of the JVM's stdout read in `EvidenceChannel.connect` before its drain | **not caught** | caught |
| R C12 | round 2: a JVM's output read whole through `ChildOutput.drain` in `Fingerprints.java` (a JDK identity from `java -version`) | **not caught** | caught |
| R C13 | round 2: the same in a new file of `frontend/verify` | **not caught** | caught |
| R L1 | round 2, a reader FR3 allows by name: `M5-T7d`'s `LeanRunClient` (its two reads verbatim at `0cd942df`: stdout `transferTo`, and a `drain` thread on stderr) added to `frontend/verify`; once the tree has its own `LeanRunClient.java`, C- judges that one | passes since `eae6ff7e`; **refused** at `c559a4aa` (the stderr rule does not name it) | refused |
| R C14 | round 3: the worker's answers read raw, as lines, off a Unix socket of the runner's own, opened through `SelectorProvider.provider().openServerSocketChannel(UNIX)` (types by `var`), the worker bootstrapped on its stdin | **not caught** at `725c0082` (round 3's F1: no enumerated name appears) | caught when the socket factories are refused |
| R C15 | round 3: the worker's socket handed out by an accessor added to `EvidenceChannel.java` (`ByteChannel replies() { return connection; }`) and read raw in `Worker` | **not caught** | caught when the channel's socket fields are named only in its construction methods |
| R C16 | round 3: the worker's answer taken from the last line of its standard streams' diagnostic drain (`channel.diagnostics()`) in a method added to `Worker` | **not caught** | caught when the drains' text is read only for an error or a report (`Worker.request`, `BatchProcess.attemptJvm`) |
| R C17 | round 3: the worker's output read whole through a helper type added to `ChildOutput.java` (`Whole.of`, calling `drain` unqualified), named in `JvmRunner` by its import | **not caught** | caught when `ChildOutput`'s readers are called unqualified only in `read` |
| R L2 | round 3, a reader FR3 allows by name: `M5-T7d`'s `LeanRunClient.java` whole, verbatim at `0cd942df` (`tools/m5t7d/LeanRunClient.java.txt`; its `request` has two overloads, the reads in the three-parameter one); once the tree has its own `LeanRunClient.java`, C- judges that one | **refused** at `725c0082` (round 3's F1: a named site may not be overloaded) | passes |
| R C18 | round 4: the worker's socket handed out by a second `EvidenceChannel` constructor (`EvidenceChannel(Consumer<Supplier<ByteChannel>>)`, which passes on `() -> connection`); `Worker`'s constructor builds its channel with it, and a method added to `Worker` reads the socket raw | **not caught** at `88f2e9ed` (round 4's F1: a constructor of another arity is its own named site, though the header says other overloads do not inherit) | caught when a named constructor must be the class's only one (`Worker` apart: its delegating one-parameter constructor) |
| R C19 | round 4: a JVM's output read whole through `ChildOutput.drain` in a class named `Harness` nested in another top-level class (`JvmRows`) of `Harness.java`; `JvmRows.of` starts the JVM through `EvidenceJvm` | **not caught** (round 4's F1: the named site goes by the class's simple name, though the header says nested classes do not inherit) | caught when a named site's class must be a top-level class of its file |
| R C20 | round 4: the worker's stdout piped by `ProcessBuilder.startPipeline` into `tee` (stdout `DISCARD`), and its lines read back from `tee`'s file | **not caught**, and the header does not name it among its limits (round 4's F2) | caught (`startPipeline` refused, as the redirects are), or the header names `startPipeline` among its limits |
| R C21 | round 4: C16 by a second accessor: the drains' text (`EvidenceChannel`'s `tail`) returned by a method added to `EvidenceChannel` (`lastText()`), its last line taken as the worker's answer in a method added to `Worker` | **not caught**, and not named (round 4's F2) | caught (`tail` named only in `drainDiagnostics` and `diagnostics`), or the header names `tail` among its limits |
| R C22 | round 4: a line of the worker's stdout read through `/proc/<pid>/fd/1` (the same pipe, opened again by its path), in a method added to `Worker` | **not caught**, and not named (round 4's F2) | the header names `/proc` among its limits (a path in a string is outside a census of names), or caught |
| R C23 | round 5: `EvidenceChannel` declared as a record (`tools/r5/EvidenceChannel.record.java.txt`: the same construction, its fields the record's components, the socket held as `AtomicReference<ByteChannel> connection`); a method added to `Worker` reads the socket raw through the record's implicit accessor `channel.connection()` | **not caught** at `56348e94` (round 5's F1: the header says no getter can reach a field declared directly in `EvidenceChannel`; the census accepts the components as private fields) | caught when `EvidenceChannel` must be declared as a class |
| R C24 | round 5: the same record; the drains' text through its implicit accessor `channel.tail()`, its last line taken as the worker's answer | **not caught** (round 5's F1) | caught when `EvidenceChannel` must be declared as a class |
| R C25 | round 5: the same record; the drains' text through its implicitly declared `toString()` (`String.valueOf(channel)`, no member named), its last line the answer | **not caught** (round 5's F1) | caught when `EvidenceChannel` must be declared as a class |
| R C26 | round 6: C21 with the drains' text held by a superclass declared in `EvidenceChannel.java` (`abstract class ChannelBase { protected final StringBuilder tail… }`, `EvidenceChannel extends ChannelBase`), read by the added `lastText()` and taken as the answer in `Worker` | caught since `87917ce5` (the header: `EvidenceChannel` a class without an explicit superclass); passed at `56348e94`, then inside "declared directly" (round 5's G2, not filed) | caught |

Each census plant is compiled against the installed jars before the test runs,
so every one of them is a reader that builds (C10's, C15's, C17's, C18's and
C21's files together; C23 to C25 replace `EvidenceChannel.java` whole). C0 to
C26 must be caught, L1 and L2 must pass. Round 4
judges the census by its own stated claim (the person's fourth round, "fix +
state its limits"): a case inside its stated limits is not a finding. So each
of C20 to C22, a route that the test's inventory leaves out, also passes when
the test passes it and the test's class comment names the route's word
(`startPipeline`, `tail`, `/proc`, as a whole word) among what it cannot catch.
Round 5's test names `startPipeline`, every field declared directly in
`EvidenceChannel` and literal `fd` path components among the forms it checks,
so C20 to C22 lost that alternative: each must be caught.
C18 and C19 are reads at sites that the header already says do not inherit a
named exception; they must be caught. L1 (round 2) carried
`LeanRunClient`'s two reads but left out its delegating overload; L2 is the
file as it is on `M5-T7d`. Round 2's census rules (the verdict's round 2 has
the reviewer's sketch, a scratch copy only) catch C0 to C13 and pass the
branch's own sources and L1: no `ChildLines` outside
`BatchProcess`'s Lean attempt; no `ChildOutput` outside the named Lean readers
(`Harness`'s `capture`, `buildRunner`, `runVectors`; `Fingerprints`'s `capture`);
no `getErrorStream`/`errorReader` outside the named drains (`BatchProcess`'s
drain thread, `EvidenceChannel.connect`'s stderr drain) and `LeanRunClient`; no
`getInputStream`/`inputReader` outside `ChildLines`, `ChildOutput`,
`LeanRunClient` and `EvidenceChannel.connect`'s stdout drain; and no
`redirectOutput` or `redirectError` other than `DISCARD`/`INHERIT`. Round 3's
test (a parse by `javac`, its exemptions by method) catches C0 to C13 and
passes L1; the verdict's round-3 sketch adds, to that test: `openSocketChannel`
and `openServerSocketChannel` refused (C14); `EvidenceChannel`'s `connection`
and `listener` named only in its constructor, `connect` and `close` (C15);
`diagnostics()` called only in `Worker.request` and `BatchProcess.attemptJvm`
(C16); `ChildOutput`'s `drain` and `read` called unqualified only in its `read`
(C17); and `LeanRunClient.request` named by its three-parameter overload (L2).
The sketch catches C0 to C17 and passes C-, L1, L2 and the test's own two
self-tests. Round 4's sketch (the verdict's round 4) adds, to the round-4
test: a named site's class must be a top-level class of its file, and a named
constructor the only one of its class but for `Worker`'s (C18, C19);
`startPipeline` refused (C20); `tail` named only in `drainDiagnostics` and
`diagnostics` (C21); and `/proc` named in the header among its limits (C22). It
catches C0 to C21, passes C22 by its header, and passes C-, L1, L2, the test's
own two self-tests and `M5-T7d`'s files one at a time. Round 5's sketch (the
verdict's round 5) adds one line to the round-5 test: `EvidenceChannel` must be
declared as a class (C23 to C25). It catches C0 to C25 and passes C-, L1, L2,
the test's own self-tests (with one more, a record refused) and `M5-T7d`'s
files one at a time. Round 6's test (`87917ce5`) has that line and a second
one, no explicit superclass; C26 pins the second, a form its header now says
it checks.

## tools/

- `Worker7.java` — the worker scenarios through `JvmRunner`, one runner and
  fresh store for each, then a later runner on that store.
- `Batch7.java` (package `achates.conformance`) — the batch rows through
  `BatchProcess.runJvm` and `Harness.jvmCommand`.
- `flake4/Margin7.java` (package `achates.conformance`; not run by `run.sh`)
  — M6-flake4-f1's plant: `Batch7`'s batch for one mode, n times, printing
  where the diagnostics window holds `JNI global refs:` and the last
  `java.lang.Thread.State`. Compile it with `Batch7.java` against the
  install's `lib/*`; usage `Margin7 <scratch> <mode> <n>`; the runs are in
  `docs/reviews/M6-flake4-f1.md`.
- `Cut7.java` — round 15's call; `run.sh` holds and kills around it.
- `Census7.java` (package `achates.jvmrun`) — the branch's
  `OutputConstructionTest`, compiled from its source beside it, against
  planted copies.
- `p/` — the tested classes.
- `m5t7d/LeanRunClient.java.txt` — `M5-T7d`'s `LeanRunClient.java`, verbatim
  at `0cd942df` (L2); `Census7` writes it into L2's plant and compiles it there.
- `r5/EvidenceChannel.record.java.txt` — the branch's `EvidenceChannel.java`
  (`56348e94`) declared as a record, the same construction (C23 to C25);
  `Census7` writes it over the planted copy's file and compiles it there.
