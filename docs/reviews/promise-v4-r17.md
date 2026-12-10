status: reviewed, round 17 (promise package v4 after round 17's revision at `064c4875`. The reviewer neither approves nor rejects. My round-16 F1 to F4 and O1 to O4 are answered or placed as section 23 says. **Two findings, neither a soundness gap; no execution moves across A.** **F1, in the promise:** *Another JVM* now names the places where the pinned JVM has no execution in A as "all of one kind … what the pinned JVM's process cannot hold". That is false of the first place it names. An array of length `Integer.MAX_VALUE - 1` is refused by the pinned JVM's own limit on an array's length, not by what its process can hold: under `-Xmx5g` the process holds a `byte[]` of `Integer.MAX_VALUE - 2` (about 2 GiB), yet still refuses one of `Integer.MAX_VALUE - 1` with "Requested array size exceeds VM limit" (measured). So the places are of two kinds, not one: a limit on an array's length (the array place), and what the process can map (the recursion and the allocation). The text's own evidence ("a heap larger than the array", "the JVMS sets no such limit") shows it. **F2, part 7b's census and a plant:** the worker row names three payloads that can carry a `\n`. Two of the three cannot at `e22e5c9b`, and could not on `main` either: the heap-shape monitor's findings have every `\n` and `\t` replaced with a space before they reach the reply (`HeapMonitor.after`, since M3-T5), and a request's method name with a control character is refused by the runner before it starts a worker (`MethodId.parse`). Only the `!error` reply's `Throwable` text carries a `\n` (measured: the shift holds through it). So P6(c), "a method whose name holds a `\n`", cannot be red at `e22e5c9b` — it is the runner's error before any reply, the same on part 7b — and 23.3's "(i) one-line replies … Left open: … the monitor's findings; a request's method name" is false: those are already closed. **Held:** F2's shift itself (the `!error` text, a JVM warning and a direct write to standard output each shift and store later replies; the `System.out` control does not); the recommendation (A), on which a framed reply came whole and a second process got `ENXIO` on the socket through `/proc` (measured); the keys and the stored-results account; the rest of 23.3 and 23.4. One observation.)

# Promise package v4, round 17: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 17's revision, `064c4875`; round 16 read `7d8279d2` at `904133da`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

Every `achates` process of a probe would have run with `ACHATES_CACHE` set to a scratch directory under `build/p1-r17-review/scratch/`; in the event none ran (the shift probes call the branch's `JvmRunner` directly, each on its own fresh store under `build/p1-r17-review/`, and the rest are plain JVMs). The hook's `make t0` runs with the container's own `ACHATES_CACHE`; I did not override it. I changed nothing on any branch. I read `M6-P1-f1` at `e22e5c9b`, and ran it only as a `git archive` copy under `build/`.

**Read:**
- my round 16 (`docs/reviews/promise-v4-r16.md`);
- round 17's change to the promise, word by word (`git diff 6a24a76f HEAD -- docs/promise/`): `assumptions.md` section 3, *Another JVM*, *What they rest on, and what they cover* — the one passage that changed (the places, as one kind);
- `docs/notes/promise-v4-summary.md` section 23 with its appendix, and round 17's marks in 21.4, 22.2, 22.3, 22.4 and 22.8;
- decision "M6-P1, round 17" (`docs/decisions.md`), with its marks on round 16's items 1, 2, 3, 8 and 9;
- `plan/M6-tasks.md`, "M6-P1-f1, amended at round 17: part 7b", the round-17 marks in "… amended at round 16: part 7", and the lines that "Commands" adds or widens.

**Read on the branches, not changed:**
- `M6-P1-f1` at `e22e5c9b`: `ChildLines`, `ChildOutput`, `Worker`, `WorkerMain`, `JvmRunner` (its `run`, its `resultKey`, `splitLines`), `MethodId` (its `parse`), `HeapMonitor` (`after`, `inputViolations`, `statics`, the finding texts), `RunShape` (`wire`, `read`), `BatchProcess`, `JvmBatch`, `Harness` (`capture`, `runVectors`, `vectorsClosing`), `Fingerprints`, `Diff`, `Sides.Real`, `MemoCache`;
- `main`: the same writers and the two guards (`HeapMonitor` line 262, `MethodId` lines 34–35) are byte-identical, and the sanitiser is from M3-T5 (`git log -S`);
- `M5-T7d` at `0cd942df`: `LeanRunClient` (framed by length), as 22.3 and part 7's "Merges beside it" name it. I did not re-read the others.

**Probes** (`build/p1-r17-review/`, on the pinned JDK, `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, in this container: Linux 6.14, x86-64 with 48-bit virtual addresses, 64 GiB of memory, 2 GiB of swap, heuristic overcommit; one JVM at a time, `-XX:ActiveProcessorCount=1`):
- `f1/`: `git archive` of `e22e5c9b`, its jars built with `./gradlew :frontend:jvmrun:jar :frontend:verify:jar :frontend:value:jar :frontend:conformance:jar` (20 s).
- `nl/`: classes made with ASM whose names hold a `\n` (`p.N#a\nb`, a static field `p.S."s\nt"`), and `p.K`, `p.E2`, `p.W`, `p.P`; `Nl17` and `Shift17` call them through the branch's own `JvmRunner`, each on its own scratch store. For F2.
- `places/`: `byte[]` near the maximum length under four heaps; the largest thread stack; the largest reservable heap. For F1.
- `sock/`: a Unix-domain socket in a `0700` directory, a framed reply, and an attempt to re-open each socket descriptor through `/proc/<pid>/fd`. For 23.3's recommendation (A).

## 1. Round 16's items, against round 17's answers

| # (round 16) | Where section 23 says it went | Checked |
|---|---|---|
| **F1** (*Another JVM*: "two places", "No other place is known", the recursion sentence false beyond the address space) | 23.2 rows 1 and 6; decision item 9; 23.4 B12 | **Answered, and newly imperfect (F1 this round).** The passage now names the places as one kind and adds the address-space places (`depth` on 2^43, `grid` on 2^23). "No other place is known" and "two places" are gone. But "all of one kind … what the pinned JVM's process cannot hold" is false of the array place (F1 below) |
| **F2** (part 7's reader trusts every `\n`, and a reply can hold one) | 23.2 row 2; decision items 2–8; part 7b | **Closed by class, with two over-claims (F2 this round).** The class and (A) are sound; the worker's shift holds via the `!error` text (measured). But the census names two payloads that cannot carry a `\n` at `e22e5c9b`, and P6(c) cannot be red (F2 below) |
| **F3** (`M5-T7d` rewrites three of the four members; "Merges beside it" named only `BatchProcess`) | 23.2 row 3; part 7's "Merges beside it"; decision item 11 | **Placed.** The bullet now names `leanIdentity` (framed, stands at the second merge), `runVectors` (both stand), the `--list` readers, the census allowing `LeanRunClient` by name, and P4 on the entry point |
| **F4** (B5 drops the field clause; C2, A6, C12 smaller) | 23.2 rows 4 and 5; 23.4; decision item 10 | **Placed.** B5 now has "keeping the value's low-order 8 or 16 bits" (matches `assumptions.md` §3 *The JVM*, line 242, and §2 `in_range` *Fields*); C2 "both but as C5 says"; A6 "in v0.1 no model …" (matches §6, line 369); C12 the fourth-failure clause |
| **O1** (P2's cases red only if the plant asserts the cut-line error) | 23.2 rows 3 and 8; part 7b's "Part 7's P2" | **Placed.** The plan tightens P2 and re-records its red |
| **O2** (21.4's "superseded" note counts B8 among items that claimed more; B8 claimed less) | 23.2 row 9; decision item 12 | **Placed.** 21.4's note is marked; 22.1/23.1 carry it as O2 |
| **O3** (`M5-mutdeep-f2` moved to `80360f6e`) | "O3 changes nothing" | **Nothing to change.** The routed note stands |
| **O4** (after `M5-T7d`, P4 plants its entry point) | 23.2 row 3; part 7's "Merges beside it", (e) | **Placed** |

## 2. The property

Round 17 keeps round 16's, and adds what part 7b and the one-kind passage must give:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. Where the text names the places in which the second way admits what the first does not, it names them, and their kind, truly. A reply of a JVM of the evidence that answers another request, by a byte in a payload or by a second writer on the channel, is an error, never a stored result or a pass.**

For the list the person approves:

> **Each item of 23.4 says what the text says, no more and no less, keeps every qualification that limits its scope, and is marked "Corrects v2" exactly when it changes what v2 says about the methods that Achates accepts today.**

## 3. What I attacked, and what held

### (a) The promise's one passage

The change is to *Another JVM*, *What they rest on, and what they cover*. It replaces "Two places … No other place is known. A recursion deeper than one thread's stack … is not one" with "Places where it has none are known, all of one kind … what the pinned JVM's process cannot hold", keeps the two array places, and adds the address-space places (`depth(long n)` on 2^43, `grid(int n)` on 2^23). The second way's definition does not change; v2 admitted all these executions. So this is scope wording, not a soundness change — but one sentence of it is false (**F1**).

**Each named place is genuinely one where the pinned JVM has no execution in A** (measured, `places/`):
- an array of `Integer.MAX_VALUE - 1` made before the activation (`len(byte[] a)`): the pinned JVM cannot build the argument;
- `allocate(int n)` on `Integer.MAX_VALUE - 1`: `OutOfMemoryError` (`no_oom`);
- `depth(long n)` on 2^43: needs 2^47 bytes of stack, which no thread of the pinned JVM gets (measured: a thread asked for 2^47 or 2^48 bytes does not start; 2^30 and 2^36 do), so every pinned execution overflows (`no_stack_overflow`);
- `grid(int n)` on 2^23: `new long[n][n]` asks for 2^49 bytes, more than the pinned JVM reserves (`-Xmx1t`, `-Xmx50t` start; `-Xmx128t`, `-Xmx256t`, `-Xmx512t` are refused), so `OutOfMemoryError` (`no_oom`).

All four hold. **But "all of one kind … what the pinned JVM's process cannot hold" is false of the array place (F1).** Under `-Xmx5g` the pinned JVM allocates a `byte[]` of `Integer.MAX_VALUE - 2` (about 2 GiB), so the process holds that many bytes; yet it still refuses one of `Integer.MAX_VALUE - 1` with "Requested array size exceeds VM limit". The refusal is the pinned JVM's own limit on an array's length, not the process's capacity. The recursion and the allocation are "what the process can map"; the array is not. So the places are of two kinds.

**The flaky citation (observation).** The passage cites, for the heap, "`-Xmx1t` starts, `-Xmx100t` is refused". `-Xmx100t` is at the edge of user space (2^47 bytes = 128 TiB): I measured it start 1 of 10 times and be refused 9 of 10. `-Xmx128t` and above are refused every time. The conclusion (`grid` on 2^23 needs 2^49 bytes ≫ 2^47, and is refused) stands, but the cited measurement is not reproducible as a flat statement.

### (b) Part 7b, and section 23.3

**The class and the recommendation hold.** The census's member decisions are right, and (A) removes each member.
- *The worker is a member* (measured, `nl/shift17.log`). With a first call whose class's initializer throws an `Error` with a three-line message (`p.E2`), `id(15)` and `id(16)` come back as `12` and `13`, stored, and a later runner replays them from the store; the same under a JVM warning (`p.W` asks for a thread with a 2^47-byte stack) and under a direct write of a line to `FileDescriptor.out` (`p.P#print`, stored as `99` and then shifted). `System.out` in the worker is its sink (`p.P#sysout`: no shift, the control). So F2's class is real on the worker.
- *The Lean programs are not members.* Their writer is trusted code, their answers are canonical lines, and (the architect measured) a panic goes to standard error. I did not re-measure the trusted writer; the classification by producer is right.
- *The recommendation (A).* On the pinned JDK a parent and a child exchanged a length-and-serial-framed reply on a Unix-domain socket in a `0700` directory; the reply came whole (`3 5\nhello\n`, a two-line body with its `\n`). A second process of the same user that tries to re-open that socket, or any socket, through `/proc/<pid>/fd` gets `ENXIO` (errno 6, measured). So a payload's `\n`, a second writer and a foreign process are each shut out, as FR1 and FR2 say — modulo the stdin race on the secret, which the plan discloses (23.3; section 5's text under (A)).

**Two over-claims, one underlying fact (F2).** The worker row of 23.3's census (and the plan's FR-table row) names three payloads that "can hold the terminator": the `!error` text, the monitor's findings, and a request's method name. Only the first can at `e22e5c9b`:
- *The monitor's findings cannot.* `HeapMonitor.after` returns `out.stream().map(s -> s.replace('\t', ' ').replace('\n', ' ')).toList()` (line 262), so every `\n` and `\t` in a finding is a space before it reaches a `check` reply. Measured (`nl/nl17.log`): a rule-2 finding that names the static field `p.S."s\nt"` reads on the channel as "… static p.S.s t during the call" — the `\n` is a space. This sanitiser is from M3-T5 (`a5793509`), so it is on `main` too; the only other finding source, `inputViolations`, names paths (`arg0`), never a class or field name, so it carries no name's `\n` into its `!error` reply.
- *A request's method name cannot.* `MethodId.parse` refuses a class name or a method name with a control character or a space (`if (part.chars().anyMatch(c -> c <= ' ' || c == 0x7f))`), and `JvmRunner.run` parses the id before it starts a worker. Measured: `p.N#a\nb(I)I` → `JvmRunException: not a method id (control character or space): p.N#a\nb(I)I`, no worker request, no shift. This check is on `main` too.

The names do hold a `\n` as the class file spells them (measured: `p.S."s\nt"`, `p.N#"a\nb"` reflect with the `\n`); the census's premise is right. Its error is to conclude that they reach the channel. Consequences:
- **P6(c) cannot be red at `e22e5c9b`.** The plan's P6 is "each red at `e22e5c9b` as measured" (acceptance; decision item 6), and P6(c) is "a method whose name, as its class file spells it, holds a `\n` …". At `e22e5c9b` that call is the runner's error before any reply, so it stores nothing of another request — green, not red, and the same on part 7b. The appendix measures E2, the differential sequence, the warning and the write, but not the method name; it cannot be measured red. (If the plant were meant to use the monitor's finding instead, that too is sanitised, so it cannot be red either.)
- **23.3's "(i) one-line replies … Left open: the other payloads that can hold a newline (the monitor's findings; a request's method name)" is false.** Those payloads are already closed, by the two guards above, whatever (i) does. (i) still leaves P7, P8 and the match by position open — that part holds — but the "monitor's findings / method name" clause states that (i) leaves open something that is already shut.

None of this is a soundness gap, and none changes the recommendation: the worker is a member through the `!error` text, and (A) frames by length, so it does not rest on these payload routes. The repair is to the census's reason and to P6(c) and 23.3(i): name the `!error` text (a `Throwable`'s message) as the one payload that carries a `\n` at `e22e5c9b`, drop the monitor's findings and the method name from the list of open payloads (or note that each is already shut, so a plant on them is green at both ends), and make P6(c) a plant on a payload that can hold a `\n` (the `!error` text with a name embedded by a throwable the program throws, say) or drop the "red at `e22e5c9b`" for it.

**The keys and the stored-results account hold.**
- `JvmRunner.resultKey` keys a `jvm-run` result by `HeapMonitor.codeHash()` (the "worker-code" field), which hashes `frontend/jvmrun`, `frontend/value` and `frontend/verify`; part 7b changes `jvmrun` and `verify`, so a shifted `jvm-run` result's key moves.
- A shifted conformance result or its ground truth is keyed by the harness's code hash (`frontend/conformance`, `frontend/value`, `frontend/verify`); part 7b changes `conformance` and `verify`.
- A shifted differential result is shifted through its JVM side (the worker, in `frontend/jvmrun`); the differential's tool hash holds `frontend/jvmrun` and `frontend/verify`, so its key moves. The person's addition of `frontend/conformance` to that tool hash closes the separate gap that part 7's "Seen, not changed" named (a change to `BatchProcess`, the model side's reader, would otherwise move no differential key); it is not needed for the shift, and 23.3 does not say it is.
- So "every such key moves at the runner task's merge" holds, and "none stored before is read after" follows from the planned once-only recomputation. 23.3's note that `main`'s readers end a line at `\r` too (`BufferedReader.readLine`) is right — the worker's `ChildLines` at `e22e5c9b` ends only at `\n`, but on `main` the reader is `readLine`, so a `\r` in an `!error` text shifts there.

### (c) The list 23.4

**Held against the text:** A1–A6 (A6 matches §6 line 369); B0–B12 (B12 carries the same "one kind … what the pinned JVM's process cannot hold" as the passage, so it inherits F1); the B-marks ("Corrects v2" on B1–B8 and B11; A6 and B12 "not a change of v2's meaning", which 23.5 and decision item 9 confirm — the places were inside A under v2); C1–C17; D1–D5. C18 says "**not yet in the text**", pending the choice, and claims no more than 23.3's (A) and its measurements. D4 carries the person's "Yes, add it in part 7" of about 10:45 (the differential's key hashes the batch reader's jar). B5's field clause and C2/A6/C12 are as F4 asked.

**Does not hold:** B12's "what the pinned JVM's process cannot hold" (**F1**, with the passage).

## 4. The findings

**F1 (round 17; the promise, wording, not a soundness gap). *Another JVM*'s new passage says the places where the pinned JVM has no execution in A are "all of one kind … what the pinned JVM's process cannot hold". That is false of the array place. The pinned JVM refuses a `byte[]` of length `Integer.MAX_VALUE - 1` by its own limit on an array's length, not by what the process can hold: the process holds a `byte[]` of `Integer.MAX_VALUE - 2` (about 2 GiB). So the places are of two kinds — a limit on an array's length, and what the process can map.**

*Where.*
- `assumptions.md` section 3, *Another JVM*, *What they rest on, and what they cover*: "all of one kind … what the pinned JVM's process cannot hold".
- 23.4, B12 ("all of one kind … what the pinned JVM's process cannot hold"); 23.2 rows 1 and 6; decision item 9.

*Measured* (`places/Arr.java`, `-XX:+UseSerialGC`):

| length | `-Xmx64m` | `-Xmx3g` | `-Xmx5g` |
|---|---|---|---|
| `MAX_VALUE - 1` (2147483646) | Requested array size exceeds VM limit | Requested array size exceeds VM limit | **Requested array size exceeds VM limit** |
| `MAX_VALUE - 2` (2147483645) | Java heap space | Java heap space | **OK (allocated, about 2 GiB)** |
| `MAX_VALUE - 3` (2147483644) | Java heap space | Java heap space | OK |

- So under `-Xmx5g` the process holds a `byte[]` of `MAX_VALUE - 2`, and the only reason the pinned JVM refuses one of `MAX_VALUE - 1` is the array-length limit ("Requested array size exceeds VM limit"), which the JVMS does not impose (§6.5, `newarray`). "The process cannot hold" it is false: the process can, the JVM will not make it an array.
- The passage's own evidence says as much: "the first two fail the same under `-Xmx3g`, a heap larger than the array", and "the JVMS sets no such limit". The missing step — that even a heap that can hold the bytes still refuses the array — is the `-Xmx5g` row above.

*So:* the array place is one kind (a limit on an array's length), the recursion and the allocation another (what the process can map). "All of one kind … what the pinned JVM's process cannot hold" subsumes the first under the second.

*Not a soundness gap.* The second way's definition decides A and does not change. Each named place is a true no-A-execution place (measured). Only the kind-label is wrong.

*Repair (wording):* name the two kinds. For example: "Places where it has none are known, all from the JVMS and the pinned JVM's limits, not from a run of another JVM, of two kinds. One is a limit of the pinned JVM on an array's length: it makes no `byte[]` of length `Integer.MAX_VALUE - 1` or more (measured: refused with 'Requested array size exceeds VM limit' even under a heap that holds a `byte[]` of `Integer.MAX_VALUE - 2`, about 2 GiB), though the JVMS sets no such limit (§6.5, `newarray`). The other is what the pinned JVM's process cannot map, its address space (on x86-64 Linux with 48-bit virtual addresses, 2^47 bytes): a `depth(long n)` on 2^43 … a `grid(int n)` on 2^23 …". B12 would read the same, and the heap citation would name `-Xmx128t` (refused every time) rather than `-Xmx100t` (refused 9 of 10 times, measured).

**F2 (round 17; part 7b's census and a plant, not a soundness gap). The worker row of the census (23.3; the plan's FR-table) names three payloads that can carry a `\n`. Two cannot at `e22e5c9b`: the monitor's findings have every `\n` replaced with a space before a `check` reply carries them (`HeapMonitor.after`, line 262, from M3-T5), and a request's method name with a control character is refused by `MethodId.parse` before the runner starts a worker. Only the `!error` text carries a `\n` (measured). So P6(c), a method whose name holds a `\n`, cannot be red at `e22e5c9b`, and 23.3's "(i) one-line replies … Left open: the monitor's findings; a request's method name" is false.**

*Where.*
- `docs/notes/promise-v4-summary.md` 23.3, the census's worker row ("a `check` reply carries the monitor's findings … a class file's name may hold a `\n`"; "a request carries a method's name"); 23.3's "(i) one-line replies … Left open: the other payloads that can hold a newline (the monitor's findings; a request's method name)".
- `plan/M6-tasks.md`, part 7b, the FR-table's worker row and P6(c); the acceptance's "each red at `e22e5c9b`"; decision item 6.

*Measured* (`nl/`, `e22e5c9b`):
- *The `!error` text carries a `\n` and shifts* (`shift17.log`): `p.E2#g` first (its initializer throws `AssertionError("first line\nsecond line\nthird line")`) → `id(15)`, `id(16)` stored as `12`, `13`, replayed by a later runner. The same under a JVM warning (`p.W#warn`) and a direct write (`p.P#print`). `p.P#sysout` (`System.out`, the worker's sink): no shift. So the worker is a member through the `!error` text.
- *The monitor's findings do not* (`nl17.log`): a rule-2 finding naming the static field `p.S."s\nt"` reads on the channel as "rule 2: arg0 became reachable from static p.S.s t during the call" — the `\n` is a space (`HeapMonitor.after`, line 262). A record I planted that keeps the `\n` in the stored finding replays split, which shows the store, not the live channel, is where a kept `\n` would hurt; the live reply never carries it.
- *A method name does not* (`nl17.log`): `p.N#a\nb(I)I` (a method made with ASM, its name reflecting with the `\n`) → `JvmRunException: not a method id (control character or space)`, before any worker request; `id(10)`, `id(11)`, `id(12)` after it are their own outcomes (no shift).
- Both guards are on `main` (byte-identical) and predate part 7 (the sanitiser is M3-T5's `a5793509`).

*So:*
- P6(c) is the runner's error at `e22e5c9b`, the same on part 7b: green at both ends, never a stored value of another request. It cannot be red, contrary to P6's "each red at `e22e5c9b`".
- 23.3's (i) leaves open P7, P8 and the match by position (true), but not "the monitor's findings; a request's method name" (already shut).

*Not a soundness gap.* The worker is a member through the `!error` text, F2 holds, and (A) frames by length. Only the census's reason, the P6(c) red, and the (i) clause are wrong.

*Repair:* in the census's worker row, name the `!error` reply's `Throwable` text as the payload that carries a `\n` at `e22e5c9b`, and either drop the monitor's findings and the method name or mark each as already shut (`HeapMonitor.after`'s sanitiser; `MethodId.parse`'s check). Make P6(c) a plant on a payload that can hold a `\n` at `e22e5c9b` (a throwable whose message embeds a name, through the `!error` text), or drop its "red at `e22e5c9b`". In 23.3's (i), strike "the monitor's findings; a request's method name" from "Left open".

## 5. The observation (not holding the round)

- **O1. The heap citation `-Xmx100t` is not reproducible.** As above (§3(a)): started 1 of 10 times, refused 9 of 10 (`-Xmx128t` and above refused every time). The `grid` conclusion is sound; the citation should name `-Xmx128t`.

## 6. For the person

- **My round-16 items are answered or placed** as section 23 says (§1). F1's two places and the address space are in the text; F2 is closed by class, with part 7b and the recommendation (A); F3 and F4, O1 to O4, are placed.
- **Two findings, neither a soundness gap.** No execution moves across A.
  - **F1, in the promise:** the one changed passage says the places are "all of one kind … what the pinned JVM's process cannot hold". The array place is not of that kind: the process holds a 2 GiB `byte[]` (`MAX_VALUE - 2`), and the pinned JVM refuses `MAX_VALUE - 1` by its array-length limit (measured). Two kinds, not one. A wording repair; the text's own evidence shows it.
  - **F2, in part 7b:** the census names three worker payloads that can carry a `\n`; two cannot at `e22e5c9b` (the monitor's findings are sanitised; a method name with a control character is refused). So P6(c) cannot be red, and 23.3's "(i) leaves open the monitor's findings and a request's method name" is false. The class, the member, and the recommendation (A) hold; a repair to the reason, the plant and the (i) clause.
- **What held.** F2's shift through the `!error` text, a JVM warning and a direct write, with `System.out` as the control (measured). The recommendation (A): a framed reply came whole, and a second process got `ENXIO` on the socket through `/proc` (measured). The keys and the stored-results account. The rest of 23.3 and of 23.4 (A6, B5, C2, C12, C17, C18, D1–D5 checked against the text).
- **One observation:** the `-Xmx100t` citation is flaky.
- The disposition is yours. The second opinion of round 17 (`promise-v4-second-r17.md`) follows, read independently of this.

## Appendix: the probes

All under `build/p1-r17-review/` (git-ignored), on the pinned JDK, in this container, one JVM at a time.

**The array place** (`places/Arr.java`, `-XX:+UseSerialGC`):
```
Xmx64m m1/m2/m3: VM-limit / heap-space / heap-space
Xmx3g  m1/m2/m3: VM-limit / heap-space / heap-space
Xmx5g  m1/m2/m3: VM-limit / OK(2147483645) / OK(2147483644)
  (m1=MAX-1=2147483646, m2=MAX-2, m3=MAX-3; VM-limit="Requested array size exceeds VM limit")
```

**The stack and heap places** (`places/Stk.java`, `-Xmx256m`; `java -Xmx<n> -version`):
```
thread stack: 2^30 started, 2^36 started; 2^47, 2^48: "unable to create native thread"
heap: 1t, 50t start; 100t started 1 of 10, refused 9 of 10; 128t, 256t, 512t refused every time
```

**The shift** (`nl/Shift17.java`: one `JvmRunner(new MemoCache(store))` for each scenario, heap-checked calls, then a later runner on the same store; `nl/shift17.log`):
```
error text (E2):  E2.g[1] error "…AssertionError: first line"; id[10,11] error "second line"/"third line";
                  id[12..14] error "not an outcome"; id[15,16] -> ok 12, ok 13 (stored); later runner: cached
JVM warning (W):  W.warn[1] error; id[10] error "[warning][os,thread] Failed to start the native thread…";
                  id[11] error (W.warn's own ok 2); id[15,16] -> ok 12, ok 13 (stored); later runner: cached
direct stdout(P): P.print[1] -> ok 99 (stored); later calls shifted and stored; later runner: cached
control (sysout): every call its own outcome (System.out is the worker's sink)
```

**The guards** (`nl/Nl17.java`, `nl/nl17.log`):
```
method name p.N#a\nb(I)I -> JvmRunException: not a method id (control character or space): p.N#a\nb(I)I
rule-2 finding on static p.S."s\nt" -> "rule 2: arg0 became reachable from static p.S.s t during the call"  (\n -> space)
reflected names: p.S field chars [115,10,116] = "s\nt"; p.N method chars [97,10,98] = "a\nb"  (the names do hold the \n)
```

**The channel** (`sock/sock.py`): a Unix-domain socket in a `0700` directory; a framed reply `3 5\nhello\n` (serial 3, length 5, a two-line body) received whole by the legitimate client; a re-open of each socket descriptor through `/proc/<pid>/fd` → `ENXIO` (errno 6, "No such device or address").

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
