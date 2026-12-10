status: reviewed, round 18 (promise package v4 after round 18's revision at `2edf7408`. The reviewer neither approves nor rejects. My round-17 F1, F2 and O1 are answered as section 24 says. **One finding, not a soundness gap; no execution moves across A.** **F1, in the promise:** *Another JVM*'s second kind rests on "the pinned JDK is a build for x86-64 Linux". The promise's own *The JVM* says the opposite: "The pinned JDK is named by vendor and version, so its build for another platform is the pinned JDK too" (and `soundness.md` section 7 lists such a build). Temurin ships `21.0.12.1+1` for x64, aarch64, ppc64le and s390x Linux, and for x64 and aarch64 macOS and Windows (Adoptium's API, today). The second kind is the system's, so it differs by build. On s390x Linux a 64-bit process can map up to 2^64 − 4096 bytes (Linux v6.14's source), so `grid` on 2^27 (2^57 bytes) is not "more than" what that build's process can map, and the text's "so the pinned JVM has no execution in A there" does not follow from the kind it names. The pinned JVM's own flags set no cap below 2^64 on its heap (measured: a 2^57-byte `-Xmx` fails with "Could not reserve enough space", which is the system's refusal). B12 says the same. **Held:** the first kind on every build; the 2^23 place with 48-bit addresses; section 5's account of (A), no more and no less; the key's correction and its sweep, checked at `e22e5c9b` and at M1; part 7b's census and FR2's mark; P6(c) as replaced, red at `e22e5c9b` under every order of its calls (measured); the rest of 24.6. Three observations.)

# Promise package v4, round 18: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 18's revision, `2edf7408`; round 17 read `064c4875` at `bfc92ec4`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

The two `achates` processes of my probes (an `extract` and a `check` on the round-16 scratch copy) ran with `ACHATES_CACHE` set to `build/p1-r18-review/scratch/cache`. The rest are plain JVMs, plus `JvmRunner` called directly with a fresh store per scenario under `build/p1-r18-review/nl/`. The hook's `make t0` runs with the container's own `ACHATES_CACHE`; I did not override it. I changed nothing on any branch. I read `M6-P1-f1` at `e22e5c9b` and at `a9f2c1d5`, and ran it only as the `git archive` copies under `build/` from rounds 16 and 17. The branch has since moved to `aec23563` ("frame evidence replies on private sockets"). I did not read that commit: it is the runner task's reviewer's.

**Read:**
- my round 17 (`docs/reviews/promise-v4-r17.md`);
- round 18's change to the promise, word by word (`git diff d1a749d5 HEAD -- docs/promise/`). It touches two passages of `assumptions.md`: section 3, *Another JVM*, *What they rest on, and what they cover* (the places, now of two kinds), and section 5, *The controlled launch* (the socket of (A), what it does not establish, the Lean programs' output, the signal sentence, code in the JVM, and what the tests find);
- `docs/notes/promise-v4-summary.md` section 24 with its appendix, and round 18's marks in 22.3, 22.7, 22.8, 23, 23.1, 23.3, 23.4 and 23.8;
- decision "M6-P1, round 18", with its marks on rounds 16's and 17's items;
- `plan/M6-tasks.md`: "M6-P1-f1, amended at round 17: part 7b" with its round-18 marks, the round-18 mark in "… amended at round 16: part 7", and the lines that round 18 adds or changes in "Commands" (the builder's continue line, the reviewer line).

**Read on the branches, not changed:**
- `M6-P1-f1` at `e22e5c9b`: `Hashes` (`code`, `jarContents`), `Diff` (its tool hash and its key), `HeapMonitor` (`codeHash`, `computeCodeHash`, `read`, `statics`), `Harness`'s code hash, `JvmRunner` (`run`, `resultKey`, `worker`), `WorkerMain` (`handle`, `target`), `JvmBatch`, `ValueCodec` and `Outcome` (`isClassName`), `Sides` (one `JvmRunner` per thread), and every `ProcessBuilder` and `EvidenceJvm` in `frontend/*/src/main`;
- `M6-P1-f1` at `a9f2c1d5`: `ConformanceKeyTest` and the diff from `e22e5c9b`;
- `main`: `git log -S` on the tool hash's line, and `05a21fca`'s `Diff`;
- `M5-T7d` at `0cd942df`: `LeanRunClient` (one process for each request, through `scripts/lean-run`). It is not the model's program's line protocol.

**Probes** (`build/p1-r18-review/`, on the pinned JDK, `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, in this container: Linux 6.14, x86-64 with 48-bit virtual addresses and no `la57`, 64 GiB of memory, 2 GiB of swap, `vm.overcommit_memory` 0, a cgroup memory limit of 7 GiB; one JVM at a time, `-XX:ActiveProcessorCount=1`):
- `nl/`: P6(c) as round 18 replaces it (`p.L extends p/G\nne`, one byte of a `javac` class file changed). It runs through `e22e5c9b`'s own `JvmRunner`, in four orders of the calls that follow, with a control. The same with `p.C`, whose initializer calls the missing class.
- `accept/`: `achates extract` and `check` on `p.L#f(I)I` and `p.C#f(I)I`, run with the round-16 copy's CLI (`5595469b`; part 7 does not change the lifter).
- `places/`: array lengths by element type; heap reservations; thread stacks from 2^30 to 2^47 bytes; `depth` under four inlining settings; the compiler's flag ranges.
- `ksrc/`: Linux v6.14's address-space limits for x86-64, arm64, powerpc and s390.
- `adoptium-21.txt`: Adoptium's API, `assets/latest/21/hotspot` by architecture and OS.

## 1. Round 17's items, against round 18's answers

| # (round 17) | Where section 24 says it went | Checked |
|---|---|---|
| **F1** (*Another JVM*: "all of one kind … what the process cannot hold" is false of the array place) | 24.1; 24.2 row 1; decision item 3; 24.6 B12 | **Answered, and newly imperfect (F1 this round).** The text now names two kinds. The first is the pinned JVM's own limit on an array's length, "whatever its heap", with the `-Xmx5g` row I measured. The second is what its process can map. The array place is no longer called something the process cannot hold. But the second kind's premise, "the pinned JDK is a build for x86-64 Linux", contradicts *The JVM* (F1 below) |
| **F2** (the census names three worker payloads that can carry a `\n`; only the `!error` text can; P6(c) cannot be red; 23.3's (i) is false) | 24.1; 24.2 row 4; 24.4; decision item 4; part 7b's census and P6(c); 23.3 marked | **Answered.** The worker's payload cell names the `!error` text as the one payload, with both guards (`HeapMonitor.after`, `MethodId.parse`) named and dated to M3-T5 and `main`. P6(c) is replaced by a JVM-made error text, and it is red at `e22e5c9b`: I reproduced the plan's values exactly (§3(b)). 23.3's (i) mark says it leaves open "only the writers and the match by position", which is right |
| **O1** (`-Xmx100t` is flaky) | 24.1; 24.2 row 1 | **Answered.** The text now says the JVM "reserves a heap under `-Xmx1t` and `-Xmx50t`, and refuses one under `-Xmx128t` or more every time". Measured again: 3 of 3 each way |

## 2. The property

Round 18 keeps round 17's, and adds what (A) must give in the text:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. Where the text names places at which the pinned JVM has no execution in A, each is such a place on every machine that a build of the pinned JDK runs on, by the kind the text names. Section 5 says what (A) establishes about a reply (its framing, its number, the writers kept off its channel) and what it does not (who wrote it), no more and no less.**

For the list the person approves:

> **Each item of 24.6 says what the text says, no more and no less, keeps every qualification that limits its scope, and is marked "Corrects v2" exactly when it changes what v2 says about the methods that Achates accepts today.**

## 3. What I attacked, and what held

### (a) The promise's two passages

**Section 3, *Another JVM*: the places, of two kinds.**

*The first kind holds on every build* (measured, `places/Arr.java`, `-Xmx64m`). `byte[]`, `long[]` and `Object[]` of length `Integer.MAX_VALUE` and of `MAX_VALUE - 1` each fail with "Requested array size exceeds VM limit". Of `MAX_VALUE - 2` each fails with "Java heap space", so only the heap is short. Under `-Xmx5g` the text's `byte[MAX_VALUE - 2]` is made, as round 17 measured. The limit comes from HotSpot code that every build shares (an array's header is at least two words on a 64-bit port), so `MAX_VALUE - 1` is refused on each platform's build, whatever its heap. Both places of this kind (`len` on an argument that the pinned JVM cannot build, `allocate` on `MAX_VALUE - 1`) hold on every machine.

*The second kind does not hold as stated on every build* (**F1**). The passage says that "the pinned JDK is a build for x86-64 Linux". By section 3's *The JVM*, the pinned JDK is every build of Temurin `21.0.12.1+1`, and Adoptium ships one for s390x Linux, where a process can map up to 2^64 − 4096 bytes. So `grid` on 2^27 is beyond what the process can map only on some of the pinned JDK's builds.

*The 48-bit place holds.* With 48-bit virtual addresses, `grid` on 2^23 asks for 2^49 bytes. That is more than x86-64 gives (2^47) and more than arm64 gives (2^48, by Linux's `memory.rst`). The text scopes that place to 48-bit addresses, so it holds on each build that has them.

*"A recursion is not named among them"* holds as a conclusion. The measurements reproduce exactly (`places/Depth.java`, under the text's options): 59,021 levels on 1 MiB with `-XX:MaxRecursiveInlineLevel=1`, and 324,620 with `10`. With `-XX:MaxRecursiveInlineLevel=200 -XX:MaxInlineLevel=300 -XX:-ClipInlining`, 2,984,009 levels fit, about 0.35 bytes a level. But "not bounded below" is literally false (O2).

*The unchanged thread-stack sentence* reads differently under round 18's gloss "what its process can map, its address space" (O1).

*No execution moves across A.* The second way's definition does not change, and v2 admitted every one of these executions.

**Section 5, the socket of (A): no more and no less.** I read each new sentence against `e22e5c9b` and against what the plan's FR1 and FR2 build:

- *Which JVMs.* "Each JVM of the evidence (the worker, and a conformance batch's JVM)". At `e22e5c9b` these are exactly the two children that `EvidenceJvm.process` starts (`Worker`; `BatchProcess` with `evidenceJvm`). Every other `ProcessBuilder` in `frontend/*/src/main` runs `git`, `lake`, a Lean program or the mutation harness.
- *The secret and the path.* The secret goes over standard input and not on the command line, which any user can read through `/proc/<pid>/cmdline`. The only reader besides the JVM is a process of the same user, through `/proc/<pid>/fd/0`, and the text names that route ("while the JVM starts … or put itself between the two").
- *After the start.* "It cannot open the socket" holds:
  - the path is gone, and a socket opened through `/proc/<pid>/fd` gives `ENXIO` (measured in round 17);
  - `pidfd_getfd`, `/proc/<pid>/mem` and `process_vm_writev` each need the right to trace, which is the text's "a process that the system lets trace the JVM";
  - the JDK's process launcher closes every descriptor above 2 in a child, so no child of the runner inherits the listening socket.
- *Other writers.* "What the JVM writes to its own output and error … does not reach the socket" holds: HotSpot writes its warnings, its thread dump and an `hs_err` file to standard output, standard error or a file, never to a descriptor that it did not open.
- *Code in the JVM.* "Code that runs in the JVM itself holds the socket as the protocol's code does" holds, and is if anything modest. The worker loads the code under test in a loader whose parent is the platform loader, but `ClassLoader.getSystemClassLoader()` still reaches the worker's own classes. Those sit in an unnamed module, so plain Java code, with no native library, can take the protocol's objects by reflection.
- *The peer's credentials.* `jdk.net.UnixDomainPrincipal` is a record of `user()` and `group()` only (`javap`). I found no JDK API that gives a peer's process id without native code: `/proc/net/unix` does not list a socket's peer. So 24.5's "needs native code in the runner" holds.
- *The Lean programs' output.* The route is stated as the second opinion measured it. Round 18 adds nothing for it to build.

Section 5 says less than (A) only where it should: it names no authentication. It says no more anywhere: "a reply is taken only as the whole reply to the request in progress" is a statement about the frame, and the next sentence says the frame does not tell who wrote it.

### (b) The key, and part 7b as amended

**The key's correction (24.3) holds.** I checked each named class against the jar it comes from, at `e22e5c9b`:
- `Hashes.code` hashes, for each named class, its whole code source: a jar's entries by name and bytes, or each file of a classes directory.
- `Diff`'s tool hash names `Diff`, `Verdict`, `ValueCodec`, `JvmRunner`, `HeapMonitor` and `InputGenerator`. Those come from `frontend/diff`, `frontend/conformance`, `frontend/value`, `frontend/jvmrun` (both `JvmRunner` and `HeapMonitor`) and `frontend/verify`.
- `HeapMonitor.computeCodeHash` hashes the `.class` entries behind `HeapMonitor`, `ValueCodec` and `ScalarType`: `frontend/jvmrun`, `frontend/value`, `frontend/verify`.
- `Harness`'s code hash names `Harness`, `ValueCodec`, ASM's `ClassWriter` and `EvidenceJvm`: `frontend/conformance`, `frontend/value`, ASM's jar, `frontend/verify`.
- At M1 (`05a21fca`), `Diff`'s tool hash was `Hashes.code(Diff.class, Verdict.class, ValueCodec.class)`, and `Verdict` and `BatchProcess` were in `frontend/conformance` from the harness's commit (`027603f4`).

So `BatchProcess` has been in the differential's key since M1. The builder's `ConformanceKeyTest` builds two conformance jars that differ in one entry, loads `Diff` over each, and compares the real `toolHash`, so it tests exactly that. The sweep's "every such key moves at the merge" holds, since part 7b changes `frontend/jvmrun`, `frontend/conformance` and `frontend/verify`.

**The census, cell by cell, holds at `e22e5c9b`.** Beyond F2's two guards (round 17), I looked for any other worker payload that could carry a `\n`:
- a thrown exception's class name: `WorkerMain` line 272 and `JvmBatch` check it with `isClassName`, so a bad name becomes `BAD_CLASS_NAME`;
- object values and field names: they are ASCII identifiers (`Datum`);
- `generate` replies: `ValueCodec.encodeInput`;
- a request's input lines: the runner decodes and re-encodes them before it sends them, so a worker-side decode error cannot echo a raw `\n`.

The worker's own texts that name a field as its class file spells it (`HeapMonitor`'s "cannot snapshot …" and "cannot read static …") need `setAccessible` or `get` to fail on a class of an unnamed module, and I found no way to make them fail. The conformance row's "no" holds as well: `JvmBatch` writes only `ValueCodec` outcome lines to standard output, and its errors go to standard error. So "the `!error` text is the one payload that can hold a `\n`" stands.

**P6(c), as replaced, is red at `e22e5c9b`** (measured, `nl/p6c.log`). In the appendix's order, `p.L#f` is followed by one row, one row, two rows and two rows. That stores `id(12)`, `id(13)` as 11, 12 and `id(15)`, `id(16)` as 13, 15, and a later runner replays all four with no worker started. These are the plan's values exactly; the control is clean. The plant is red under every other order I tried too, with other stored values (O3).

**No route under (A) by which a reply of another request is stored is missing from 24.5.** I tried:
- *Concurrency.* `Sides.Real` gives each thread its own `JvmRunner` ("it is not thread-safe"), so no two threads send to one worker, and the serial need only order one thread's requests.
- *A late reply after a timeout, or a reply from a killed worker.* A timeout or any frame error kills the worker (FR1), and a new worker has a new socket.
- *Stray frames between requests.* One that does not carry the serial in progress is the next call's error. One that does can only be written by code in the JVM, a process that took its place, a tracer or root: 24.5's four.
- *Renumbering.* A process in the middle can relay the JVM's reply to one request as the reply to another. That is "put itself between the two", which 24.5 and section 5 both name.
- *The directory's parent* (argued; not measured, since this container has one user). Suppose another user could rename entries in the parent of the fresh `0700` directory: a parent that user can write, without the sticky bit. That user could swap in a directory of their own before the JVM connects, and so talk to the JVM. They still could not enter the runner's `0700` directory to reach the runner's socket. The runner would get no connection, the start would fail, and no reply would reach it. Where FR2 makes the directory is the runner task's (`/tmp`'s sticky bit closes even the swap); it is not a promise question.

**What 24.5 says of the directory, the `/proc` refusal and the peer's credentials holds.** The `0700` directory keeps out every user but the runner's own and root. After the start, `/proc` gives `ENXIO` and the path is gone. `SO_PEERCRED` gives the user and the group only (`javap`). A check of the peer's process id would close the start's window against another process: that process's id is not the JVM's, and it holds whether it took the JVM's place or relays. It would not close code in the JVM. And a process of the same user can write the store anyway (C7).

### (c) The list 24.6

**Checked against the text:** B12 (except F1's premise and O2's "no lower bound"), C12, C13, C16's two new options, C17, C18, D1, D4, D5 and the B and C marks.
- C18's "no reply is taken for another request's" is the frame's property. Its next sentence ("What it does not do is tell who wrote a reply") carries the limit, and C12 carries "or put itself between the two".
- C18's "in practice", "an accepted method … whose class names a missing class with a line's end in its name", has a real instance, though not the plant's (O3). `p.C#f(I)I`, whose initializer calls the missing `p/G\nne`, is accepted (`assumes: clinit_ok, no_stack_overflow, no_oom`). At `e22e5c9b` its `prepare` error shifts the same way as `p.L`'s.
- D5's count is right: thirty-six reviews over eighteen rounds.
- No item is marked "Corrects v2" wrongly: B12 is not a change of v2's meaning, and C12 and C13 name routes that existed under v2 (24.7).

**Does not hold:** B12's "the pinned JDK is a build for x86-64 Linux" (**F1**, with the passage). Through B12, the person would confirm the opposite of *The JVM*, which no item of the list states and which the person has not been asked to change.

## 4. The finding

**F1 (round 18; the promise, scope wording, not a soundness gap). *Another JVM*'s second kind rests on "the pinned JDK is a build for x86-64 Linux". By the promise's own *The JVM*, the pinned JDK is every build of Temurin `21.0.12.1+1`, and on one of them, s390x Linux, a process can map up to 2^64 − 4096 bytes. So `grid` on 2^27 (2^57 bytes) is not "more than" what the pinned JVM's process can map on every build, and "so the pinned JVM has no execution in A there" does not follow from the kind that the text names.**

*Where.*
- `assumptions.md` section 3, *Another JVM*, *What they rest on, and what they cover*: "the pinned JDK is a build for x86-64 Linux, where a process maps at most 2^56 bytes …; … on `n` = 2^27 asks for 2^57 bytes of arrays, more than either, so the pinned JVM has no execution in A there (`no_oom`)".
- The same section, *The JVM* (line 242, from round 7): "The pinned JDK is named by vendor and version, so its build for another platform is the pinned JDK too".
- `soundness.md` section 7 (line 268), among what no run exercises: "a build of the pinned JDK for another platform".
- The summary, 13 (O3, round 7): "A build of Temurin `21.0.12.1+1` for another platform is the pinned JDK".
- 24.6, B12 ("the pinned JDK is a build for x86-64 Linux"); 24.2 row 1; decision "M6-P1, round 18", item 3 ("the pinned JDK is an x86-64 Linux build").

*The builds* (`adoptium-21.txt`; Adoptium's API, `assets/latest/21/hotspot`, today). `21.0.12.1+1-LTS` is published for:
- Linux: x64, aarch64, ppc64le, s390x;
- macOS: x64, aarch64;
- Windows: x64, aarch64.

*What a process of each can map* (Linux v6.14's source, `ksrc/`; not measured here):

| Build | What a process can map |
|---|---|
| x86-64 Linux | about 2^47 bytes with four-level paging; about 2^56 with five (`mm.rst`) |
| arm64 Linux | 2^48 bytes with 48-bit addresses; 2^52 with 52-bit (`memory.rst`) |
| ppc64le Linux | 2^52 bytes (`TASK_SIZE_USER64 = TASK_SIZE_4PB`) |
| **s390x Linux** | **up to 2^64 − 4096 bytes**: `TASK_SIZE_MAX` is `-PAGE_SIZE` (`asm/processor.h`), and `crst_table_upgrade` raises a process's tables to five levels on demand, setting `asce_limit = TASK_SIZE_MAX` (`mm/pgalloc.c`) |

*The JVM sets no lower cap* (measured on the pinned JVM). `MaxHeapSize`'s range runs to 2^64 − 1. With `-XX:+UseParallelGC`, each of `-Xmx131072t` (2^57 bytes), `-Xmx1048576t` and `-Xmx16777215t` fails with "Could not reserve enough space for … object heap". That is the system's refusal, not "Invalid maximum heap size". So on s390x only the address space and the memory stand between the pinned JVM and `grid(2^27)`, and the address space does not.

*So:*
- On the s390x build, `grid(2^27)`'s 2^57 bytes are within what the process can map. The text's reason, the second kind, does not make it a place there. It is a place there only by memory, since no machine holds 2^57 bytes, and the text does not give that reason.
- "The pinned JDK is a build for x86-64 Linux" is false by *The JVM*. The evidence's build is one, and C2's image hash will pin it, but the pinned JDK of the claim is all of them.
- The 48-bit sentence is scoped by its width and holds on x86-64 (2^47) and on arm64 (2^48) alike.
- The first kind holds on every build (§3(a)).

*Not a soundness gap.* The second way's definition decides A and does not change. A named place is scope, and on s390x `grid(2^27)` still has no pinned execution on any machine that exists. Only the kind, and the premise that names one build, are wrong.

*Repair (wording), either of:*
- **(i) Pick an `n` beyond every 64-bit address space.** `n`² × 8 > 2^64 needs `n` ≥ 1,518,500,250. For example, `grid` on `n` = `Integer.MAX_VALUE - 2`, the longest array that the first kind allows: each `long[n]` is 16 GiB, and the whole is about 2^65 bytes, "more than any 64-bit process can map". (That the pinned JVM makes a `long[MAX_VALUE - 2]` under a heap above 16 GiB follows from the first kind's limit. It is not measured here, since this container's memory limit is 7 GiB.)
- **(ii) Scope the second kind to the builds whose address space the text bounds** (x86-64, aarch64 and ppc64le Linux, and macOS and Windows: at most 2^56 bytes), and say that on the s390x Linux build the place rests on memory alone.

In either case, replace "the pinned JDK is a build for x86-64 Linux" with what the text means: the pinned JDK's builds for x86-64 Linux (the evidence's), or the builds that the argument covers. B12 should read the same. The second kind is "what … the system sets, not the JVM", which is exactly why it differs from build to build.

## 5. The observations (not holding the round)

- **O1. The thread-stack sentence, under round 18's gloss.** The sentence is unchanged: "the pinned JVM gives such a thread the stack that it asks for, up to what its process can map". But round 18 now says, two sentences earlier, that the second kind is "what the pinned JVM's process can map, its address space". Read with that gloss, the sentence says a thread gets any stack up to 2^47 bytes here. Measured (`places/Stk.java`, `-Xmx256m`): 2^30 and 2^36 bytes start; 2^37, 2^38, 2^40, 2^44, 2^46 and 2^47 each give "unable to create native thread". The bound here is the system's overcommit (`vm.overcommit_memory` 0, 64 GiB of memory and 2 GiB of swap), not the address space. Round 17's text carried "nor, with 64 GiB of memory, one of 2^37", which round 18 removed with the depth example. The sentence's conclusion ("not such a place while a thread made with a larger stack holds it") stands. Its reason should say "up to what the system lets its process map" or name the memory. It names no place.
- **O2. "Not bounded below."** The text gives the reason for naming no recursion as "how much stack a level takes is not bounded below under every setting of the pinned JVM's compilers"; B12 says "has no lower bound". There is one, though it is tiny. The pinned JVM caps what one compiled frame can hold: `MaxNodeLimit` is at most 715,827,882 (`-XX:+PrintFlagsRanges`), and `ReservedCodeCacheSize` at most 2048M ("Must be at most 2048M", measured). Each inlined level adds at least one instruction, and a frame holds at least its 8-byte return address, so a level takes at least about 2^-28 bytes. That bound names no depth within a `long`: at `n` = 2^63 − 1 it gives 2^35 bytes, under 2^47. So the conclusion, that no depth is known, holds, and the measured 0.35 bytes a level (§3(a)) shows how far below 3.2 the real floor sits. A wording fix: "no lower bound is known that names a depth".
- **O3. P6(c)'s order, and its class.** Both are for the runner task; neither changes the promise.
  - *The order.* The plan words the calls as "(one row, then two rows, twice)". The red values that it records (11, 12; 13, 15) come from the appendix's order: one row, one row, two rows, two rows. The plant is red under every order I tried (`nl/p6c.log`), with other stored values:
    - one row, two rows, one row, two rows: `id(11)` stored as 12, and `id(15)`, `id(16)` as 11, 15;
    - one row, two rows, two rows: `id(15)`, `id(16)` as 12, 15;
    - a longer run: `id(20)`, `id(21)` as 16, 20, and `id(22)`, `id(23)` as 21, 22.

    So it cannot fail to be red. The words and the recorded values should name the same order.
  - *The class.* `p.L#f(I)I` is not one that Achates accepts. `achates extract` stops with "the class p.L cannot be linked on this JVM … NoClassDefFoundError: p/G" and then "ne" on its own line. That is harmless for a channel plant run through `JvmRunner`, and C18's "accepted method … whose class names a missing class" has an accepted instance in `p.C` (§3(c)).

## 6. For the person

- **My round-17 items are answered** as section 24 says (§1). The places are of two kinds. The census names the one payload. P6(c) is red at `e22e5c9b` (reproduced exactly). The heap citation is `-Xmx128t`.
- **One finding, not a soundness gap.** No execution moves across A.
  - **F1, in the promise:** the second kind rests on "the pinned JDK is a build for x86-64 Linux". The text's own *The JVM* says that every platform's build of Temurin `21.0.12.1+1` is the pinned JDK. One of those builds, for s390x Linux, lets a process map up to 2^64 − 4096 bytes. So `grid` on 2^27 is not beyond its address space; it holds there only because no machine has 2^57 bytes of memory. Either name a `grid` beyond every 64-bit address space (`n` = `Integer.MAX_VALUE - 2`, about 2^65 bytes), or scope the second kind to the builds it covers. B12 the same.
- **What held:**
  - section 5's account of (A): what it establishes, what it does not, and the routes it leaves, each checked against `e22e5c9b` and the plan;
  - the key's correction, checked class by class to the jar at `e22e5c9b` and back to M1;
  - part 7b's census cells, FR2's mark, and P6(c)'s red;
  - 24.5 on the directory, the `/proc` refusal and the peer's credentials;
  - the rest of 24.6.
- **Three observations:** O1, the thread-stack sentence under the new gloss (a 2^37-byte stack is refused here); O2, "not bounded below" (a bound exists, but it names no depth); O3, P6(c)'s order and its class.
- The disposition is yours. The second opinion of round 18 (`promise-v4-second-r18.md`) follows, read independently of this.

## Appendix: the probes

All under `build/p1-r18-review/` (git-ignored), on the pinned JDK, in this container, one JVM at a time.

**P6(c)** (`nl/P6c.java`: `e22e5c9b`'s `JvmRunner`, a fresh store for each scenario, heap-checked calls of `p.K#id(I)I` after `p.L#f(I)I`, then a later runner on the same store; `nl/p6c.log`):
```
control:          id[10],[11],[12,13],[15,16] -> own; later runner: cached own
L, 1,1,2,2:       L.f -> ERR "class p.L failed to load or initialize: java.lang.NoClassDefFoundError: p/G"; id[10] -> ERR "ne";
                  id[11] -> ERR "not an outcome"; id[12,13] -> ok 11, ok 12; id[15,16] -> ok 13, ok 15; later runner: cached, 0 workers
L, 1,2,1,2:       id[10] ERR "ne"; id[12,13] ERR; id[11] -> ok 12; id[15,16] -> ok 11, ok 15; later: those two cached
L, 1,2,2:         id[10] ERR "ne"; id[12,13] ERR; id[15,16] -> ok 12, ok 15; later: cached
L, 1,1,2,2,2,2:   ... id[20,21] -> ok 16, ok 20; id[22,23] -> ok 21, ok 22; later: all cached, 0 workers
C (initializer):  p.C#f -> ERR "class p.C failed to load or initialize: java.lang.NoClassDefFoundError: p/G"; then as "L, 1,1,2,2"
```

**Acceptance** (`accept/`, the round-16 copy's `bin/achates`, `ACHATES_CACHE` scratch):
```
p.L#f(I)I  extract: LiftFailure "the class p.L cannot be linked on this JVM (... not initialized): java.lang.NoClassDefFoundError: p/G\nne"
p.C#f(I)I  extract: 1 method, 0 refused; check: 1 accepted, assumes [clinit_ok, no_stack_overflow, no_oom]
```

**The places** (`places/`):
```
-Xmx64m, SerialGC: byte/long/Object [MAX], [MAX-1] -> "Requested array size exceeds VM limit"; [MAX-2] -> "Java heap space"
java -Xmx<n> -version: 1t ok x3; 50t ok x3; 128t refused x3
-XX:+UseParallelGC -Xmx131072t / 1048576t / 16777215t -> "Could not reserve enough space for ... object heap"
MaxHeapSize range [0 ... 2^64-1]; MaxNodeLimit [1000 ... 715827882]; -XX:ReservedCodeCacheSize=3g -> "Must be at most 2048M"
thread stack: 2^30, 2^36 started; 2^37, 2^38, 2^40, 2^44, 2^46, 2^47 -> "unable to create native thread"
  (vm.overcommit_memory 0; MemTotal 64 GiB; SwapTotal 2 GiB; memory.max 7 GiB; "48 bits virtual"; no la57)
depth, -Xmx64m -Xss1m -Xshare:off -XX:-TieredCompilation -Xbatch:
  MaxRecursiveInlineLevel=1: 59,021 (17.8 B/level); =10: 324,620 (3.23); =40 MaxInlineLevel=60: 1,204,702 (0.87);
  =200 MaxInlineLevel=300 -ClipInlining: 2,984,009 (0.35)
```

**The builds and their address spaces:** `adoptium-21.txt` (`21.0.12.1+1-LTS` for s390x/aarch64/ppc64le/x64 Linux, aarch64/x64 macOS, aarch64/x64 Windows); `ksrc/` at v6.14: `arch/s390/include/asm/processor.h` (`TASK_SIZE_MAX (-PAGE_SIZE)`), `arch/s390/mm/pgalloc.c` (`crst_table_upgrade`, `asce_limit = TASK_SIZE_MAX`), `Documentation/arch/arm64/memory.rst` (256TB with 48-bit), `Documentation/arch/x86/x86_64/mm.rst` (~128 TB, ~64 PB), `arch/powerpc/include/asm/task_size_64.h` (`TASK_SIZE_4PB`).

**The peer's credentials:** `javap jdk.net.UnixDomainPrincipal`, a record of `user()` and `group()` only; `ExtendedSocketOptions.SO_PEERCRED` is a `SocketOption<UnixDomainPrincipal>`.

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
