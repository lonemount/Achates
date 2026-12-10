status: findings for the person (promise v4, round 17, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 17

2026-10-14. Reviewed round 17 at `bfc92ec4`: `git diff 6a24a76f HEAD -- docs/promise/`, summary section 23 and its appendix, round-17 marks in 21.4/22.2/22.3/22.4/22.8, decision **M6-P1, round 17**, the plan's part 7b, part 7's amendments and the command lines. Read the governing promise/ownership contracts and PLAN §9. The runner implementation inspected and executed is **`e22e5c9b`**, not a subsequent head of M6-P1-f1. This is the promise-package review, not part 7b's implementation acceptance.

**Independence.** Read my round-16 review. Read only the authorized architect/second-opinion STATUS entries and Needs-a-human entries; history contained hashes and dates, no subjects. Summary 23 supplied the other reviewer's **round-16** topics F1–F4 and O1–O4: resource/address-space examples, shifted replies, M5-T7d's readers, approval-list qualifications, plant assertions and routing. The authorized architect entry and decision repeat those topics. I opened none of that reviewer's package reviews, read no round-17 result from that reviewer, and opened no `build/p1-r*-review/` source.

**Property.** Every execution in A must agree with its model under the complete outcome relation. Round 17 must preserve that boundary, accurately distinguish a completed reply from a reply to this request from its intended writer, and give the person an approval list with the same qualifications as the text.

**Result.** N33–N35 and O16 are answered. Four new findings below concern a false stack-space lower bound, the omitted foreign writer of Lean output, the distinction between framing and writer authentication, and B12's dropped address-width qualification. O17 records an inconsistent account of alternative B. I found no execution moved across A by the unchanged definitions of the two ways, and no new in-A model mismatch. The person decides; this review neither approves nor rejects.

## 1. Round-16 follow-through

- **N33:** the marks in 22.3 and part 7, and C17, now expressly include a batch row missing only its newline: it can pass and be stored before R1. P3 retains that cut. Answered.
- **N34:** R4/FR4 now search `scripts/**`, name `LeanRun.java`'s inner readers, distinguish checked record ends from whole-output judgments based on producer/status, and identify the judgment parsers as such. The mutation readers are classified and routed, not silently claimed repaired. Answered for the previous finding; the different foreign-writer census issue is N37 below.
- **N35:** C16 now says that refusing mode 0 still admits mode 1, where an otherwise authorized ancestor can trace; it no longer grants tracing under every Yama setting. Answered.
- **O16:** C16 separates two cost reductions from one measurement. Answered.

The specified part-7 merge provisions retain M5-T7d's structured identity and abnormal-exit accounting, retain both R2 and its store-only-pass rule for vectors, allow LeanRunClient by name, and move P4 to its actual entry point. These answer the topics supplied in section 23 without needing the other review.

## 2. N36 — the pinned JVM does not need at least 16 bytes per recursive level

The changed promise says that `depth(long n)` “takes at least 16 bytes of stack a level”, infers that `n = 2^43` needs `2^47` bytes, and repeats the multiplication for `2^60` on any 64-bit platform. B12 repeats the first inference. A measurement with one compilation configuration cannot establish that lower bound for every permitted execution of the pinned JVM.

**Measured counterexample.** On the installed pinned JDK, the exact recursive method was:

```java
static long depth(long n) { return n <= 0 ? 0 : 1 + depth(n - 1); }
```

Warm it with 20,000 calls at 100, then binary-search the largest returning input in `[0, 1000000]`, checking that the return equals the input and catching `StackOverflowError`. Run with `-Xmx64m -Xss1m -Xshare:off -XX:-TieredCompilation -Xbatch`, changing only `-XX:MaxRecursiveInlineLevel`:

| Inline level | Largest returning input | Entire nominal stack / levels | Wall seconds |
|---|---:|---:|---:|
| 1 | 59,027 | 17.76 bytes | 0.071 |
| 10 | 324,653 | 3.23 bytes | 0.111 |
| 100 | 501,737 | 2.09 bytes | 0.133 |

At level 10, 16 bytes per source-level call would require over 5 MiB, yet the computation completed on the 1 MiB stack. Recursive inlining shares a physical frame across source-level activations. The ratios include non-recursive stack overhead; they are not claims about exact frame sizes.

These are executions on the pinned JVM outside the evidence runner, whose fixed compiler options are not the limit of the promise. This method calls no unread method and reads no option or property. The promise's reference options for unread methods do not exclude this choice of compiler configuration. The [JVMS's account of stacks and implementation freedom](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.5.2) also does not supply the asserted physical-frame lower bound.

**Consequence.** The concrete `2^43` and `2^60` calculations are not established by the cited measurement. This probe does not run either enormous input, prove it completes, or refute the existence of some finite limit. The general “what the process cannot hold” account and the two ways can stay; qualify the measurement by its compilation configuration and remove the universal numerical inference unless it has a bound valid over the permitted compiler configurations. No new assumption is required.

## 3. N37 — the Lean channel has a second writer too

Part 7b's census marks the Lean programs **no** in “Another writer reaches it”; 23.3, C18 and the recommendation against G say that nothing else writes their standard output. This establishes only the absence of another writer *inside the intended Lean program*. The same-user `/proc` route already discussed for the JVM reaches the Lean pipe too. R1 admits a foreign complete line.

**Measured at `e22e5c9b`.** Built the archived branch's `AchatesExec.Bridge.Serve` and ran its actual `Bridge.serve` with a pure entry returning one canonical integer outcome per input. A test-only startup handshake holds the program before the serve loop. A separate Python process opens `/proc/<lean-pid>/fd/1`, writes one complete canonical outcome with `ok:99`, closes that descriptor and releases the loop. The branch's unmodified `BatchProcess.run` reads three rows:

| Input rows | Foreign write | Returned `ok` values | Crashes / timeouts | Batch milliseconds |
|---|---|---|---|---:|
| 10, 20, 30 | none | 10, 20, 30 | 0 / 0 | 184 |
| 10, 20, 30 | one line, 99 | 99, 10, 20 | 0 / 0 | 166 |

Every genuine answer is complete and the Lean child exits normally. The extra final genuine answer does not repair the association. This uses the pinned Lean interpreter with the actual archived bridge, not a stand-in line parser; no compiled generated model or complete differential command was run. The same pipe permission and BatchProcess reader apply to a compiled executable. Source inspection of Diff's zero-crash/zero-timeout storage conditions shows why this can supply a stored result; storage was **not** measured end to end here.

**Consequence.** The census must say which writers it excludes from its class. If the class includes foreign user processes, Lean belongs to it; if this remains a system obligation, say so in the census, 23.3 and C18 rather than claiming sole-writer construction. G's framing alone would not authenticate an intentional matching frame either (N38). The existing promise already admits interference with evidence, so this is an inaccurate new exclusion, not a discovery that the model claim depends on untrusted pipes.

## 4. N38 — a request number and length do not identify the writer

Several new statements exceed FR1/FR2's guarantees:

- 23.3 says that what reaches A's channel “by any route” is an error, never a value, and that only protocol code holds the channel.
- B, D and F say a foreign line cannot become another request's result. A valid forged reply carrying the expected serial is not a foreign line recognizable by FR1.
- The census calls the other length-framed protocols safe against *any* foreign byte. They reject malformed frames, not every possible foreign write that preserves a valid frame.

The later paragraph already acknowledges a same-user process taking the JVM's place during the secret exchange. That exception needs to survive the short forms. There is also an in-process route after that exchange.

**Measured feasibility of the in-process route, not a run of unbuilt part 7b.** A small parent and a child JVM use the exact recommended mechanics: fresh 0700 directory, Unix-domain socket, random 128-bit secret through stdin, authenticated connection, removal of the socket path and directory, closed child stdin. After receiving the first framed request, the child loads a test JNI library. The library finds its process's connected Unix socket with `getpeername`, sends this valid FR1 reply directly on that descriptor, and exits with status 0:

```text
1 44\n{"v":"achates-value/0.1","ok":99,"post":[]}\t\n
```

The independent parent checks the expected serial, bounded length, exact body length, final newline and EOF. It receives `ok:99` with empty monitor findings, **no trailing bytes**, no stdout/stderr diagnostic, and child exit 0, in **0.049 s**. The protocol code did not write that reply. Neither reading the secret nor opening the socket through `/proc` was needed: all code in a process shares its descriptor table. Ordinary stdout writes remain isolated, as intended; this probe distinguishes that useful property from exclusive ownership by protocol code.

An accepted method's class initializer can load such a library before the method is entered; acceptance of the method is not a confinement boundary around its initializer. A native library can also write a matching numbered frame to stdout under B or F. Under D it can write the expected kind and serial. If it then exits before the real reply, duplicate/trailing-frame checks have nothing to reject. With matching expected values a comparison can pass. This is a construction against the proposed guarantee; it is **not** a measured stored result from a finished FR1 implementation.

**Consequence.** Describe FR1 as framing and correlation, and FR2 as separation from ordinary stdout/stderr writers. Preserve the already named bootstrap/debugger obligations and explicitly place deliberate same-process descriptor writes; do not promise authentication against an arbitrary writer holding that channel. If protection from that writer is intended, it needs a different trust boundary, not another length/serial check. No ordinary encoding can distinguish two identical valid byte streams by who supplied them. This changes the accuracy of the choices offered to the person; it need not change A or require turning the evidence runner into a hostile-code sandbox.

## 5. N39 — B12 drops the address-width qualification

The changed promise says “on x86-64 Linux **with 48-bit virtual addresses**”. B12 shortens this to “on x86-64 Linux 2^47 bytes”. Linux with five-level paging supports a 56-bit userspace address space; allocations normally stay below 47 bits, but a high hint can request the wider space. See the [Linux kernel's five-level-paging documentation](https://docs.kernel.org/arch/x86/x86_64/5level-paging.html).

**Concrete scenario.** A user reads B12 on an x86-64 LA57 machine and treats 2^47 as the process's entire available userspace. The text's qualification would not permit that conclusion. This review did not allocate a huge heap, run on another JVM, or establish that this pinned JVM uses the wider range. Restore the qualification in the approval list and keep the JVM's own reservation limits separate from an operating-system address-space bound. This is independent of N36's recursive-frame calculation.

## 6. O17 — alternative B's P7 behavior is described two ways

23.3's table correctly gives B its own outcome for P7, but the recommendation's comparison says that B gives an error; part 7b's alternative-B paragraph also calls for P7 to be green as an error. B explicitly redirects the JVM's warning away from the framed output.

Measured the P7 trigger under B's stated options, `-Xlog:disable -Xlog:all=warning:stderr -XX:+DisplayVMOutputToStderr`, and the worker's other fixed options: a failed `new Thread(..., 1L << 47).start()` caught as `OutOfMemoryError` wrote both warning lines to **stderr**, only `own-result\n` to stdout, exit 0, **0.030 s**. No protocol implementation was simulated in this measurement. With FR1, this warning alone does not corrupt a reply. Make the prose/plant agree with the table; B retains the own-output problem, as qualified in N38.

## 7. What held; keys, plants and limits

I traced A1–A6, B0–B12, C1–C18 and D1–D5 to their referenced contracts, concentrating on the round's changes. C18 explicitly says **not yet in the text**, pending the person's choice and the following textual round; it does not falsely say this has already landed. Its new substantive guarantees still need N37/N38's qualifications. B5 restores the field-narrowing clause; C2 preserves C5 in both branches; A6 preserves v0.1; C12 states the fourth-failure cap. No additional missing approval category or wrong v2-correction label was found. D1 must continue to read subject to C18's pending choice, rather than committing the person to A by its short form.

Read the named branch readers: C1-codecache-f1 at `20eb0c66` (KotlinServer's magic/code/length and producer); M5-mutdeep-f2 at `80360f6e` (RunCatalog's closing/status classification; the existing routed note); M5-T7d at `0cd942df` (LeanRunClient's structured reply and NUL command array, LeanRun's capture/execute/probe); M4-T10 at `d12a7873` (old BatchProcess). They support the terminator/status distinctions, not authentication against arbitrary matching writes. No branch or other worktree was changed.

`main` at `311e68ef` has byte-identical WorkerMain and JvmBatch writers to `e22e5c9b`; its readers additionally split at CR. The summary's account of possible pre-fix shifted results is supported by those readers and the storage predicates. In the archived branch, Diff's tool hash indeed omits the conformance jar, whereas worker and conformance hashes include their respective code and verify. Adding that jar addresses the person's key request, and the branch's changed hashed jars invalidate the old relevant keys. This establishes invalidation for the updated runner, not erasure of old stores or proof that every new result is unspoofable. No C1 rerun is requested.

FR1 closes payload delimiters and stale/wrong serials from the intended producer; FR2 separates ordinary JVM warnings and stdout writes. R1/R2 still close cut records. P6's multiline error/one-row sequence, P7's warning and P8's stdout examples have the stated old mechanisms; I found no plant group that cannot expose an old red. P6(c)'s allowed error and P8's System.out control need not individually turn red; P9/P10 explicitly require none. No green implementation of part 7b was evaluated. N36's new stack probes do not raise a tier limit, CPU share or input-set count.

## 8. Probe record and validation

All new probes are under **`build/p1-r17-second/`**. `f1/` was created with `git archive e22e5c9b`; its module jars and Bridge.Serve were built there. No installed image was changed. No `achates` process ran. The batch driver set `ACHATES_CACHE` to `build/p1-r17-second/stores/batch`; it did not instantiate a result cache. The socket and stack probes do not use Achates stores. These are scratch probes, **no fixture/review set of record and no gate**, as instructed.

Reproduction files and logs:

- `Depth.java`, `depth.log`: three Java invocations, flags and results in N36; the driver binary-searches the stated fixed interval after warming.
- `LeanProbe.lean`, `inject.py`, `BatchProbe.java`, `classpath`, `batch.log`: actual archived `Bridge.serve` and `BatchProcess`; the pure entry maps decimal input to `{"v":"achates-value/0.1","ok":<input>,"post":[]}`. The injector opens only the probe child's output descriptor and writes the N37 line.
- `SocketChild.java`, `foreign.c`, `socket_probe.py`, `socket.log`: N38's construction. Compiled the JNI library using the already installed pinned `leanc`; no system compiler or header package was installed. Its Linux ABI calls are `getpeername`, `send`, `_exit`; it scans only its own descriptors 3–127.
- `Warn.java`, `warn.log`: O17's diagnostic-channel control.

`make check-promise` reports exactly the three existing draft-file mismatches (`assumptions.md`, `same-behavior.md`, `soundness.md`); no lock was edited. The source/API facts learned in this session and the external specifications are recorded here, within the reviewer's path allowlist.

Foreground `make t0` passed with this container's own `ACHATES_CACHE`: **4.3 s wall**, **4.7 judged CPU s / 120 s share**, **f=1.00**, **Q=2/1**, every step ok. The normal commit hook runs it again. No gate or T1/T2 run, as this round's brief requires. No implementation review request is needed for these review/status-only changes.

The **round-17 second-opinion step is complete**. Parent M6-P1 remains in progress for the person's disposition and repair choice, the runner prerequisite, the subsequent text round, human approval and acceptance. Nothing is pushed.
