status: reviewed, round 19 (promise package v4 after round 19's limited revision at `a6bcb585`. The reviewer neither approves nor rejects. My round-18 F1 and O1 to O3 are answered as section 25 says. **Two findings, neither a soundness gap; no execution moves across A.** **F1, in the promise:** round 19 rewrote the thread-stack sentence: the pinned JVM gives a thread "the stack that it asks for, up to what the system lets its process map, which is its address space and, for a mapping of that size, the system's rule on committing memory". That is false on the two Windows builds of `21.0.12.1+1`, each the pinned JDK by *The JVM*. There the JVM's own `os::create_thread` passes the size to `_beginthreadex` as `(unsigned)stack_size`, which is 32 bits. So a thread asked for 2^32 bytes gets the launcher's default of 1 MiB, and one asked for 2^32 + 2^30 gets 1 GiB (the release's own source; not measured). The bound there is the JVM's, below 4 GiB, not the system's. The sentence's conclusion stands, and it names no place. B12 says the same. **F2, in the note:** 25.4 says that R2 makes "a line that one of the child's own writers adds (its standard error, merged in) … an error, never a pass and never part of a key", and it says this of the Lean identity too. At `b41dd0fd` the identity's reader checks only status 0 and a nonblank last line, and returns the whole output into the key. Measured with the branch's own `Fingerprints.leanIdentity`: a line on the child's standard error, before or after lake's version line, is taken into the identity. The census's identity row, which 25.4 then says holds, says exactly that. Decision item 4 and 24.9's round-19 mark repeat the error. Nothing for the runner task. **Held:** a place of the second kind on every build (twelve builds, each 64-bit, read from the release's own list); the first kind under every setting; the recursion sentence; 25.4's account of what R2 does not establish; the census's marked rows; P6(c)'s marks (the order is the test's, and `p.L` and `p.C` are both green at `b41dd0fd` under every order, measured); nothing that M6-P1-f1 builds or tests changes; C12, C17, C18 and D5; the rest of 25.5 word for word. Two observations.)

# Promise package v4, round 19: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 19's revision, `a6bcb585`; round 18 read `2edf7408` at `0fccceb5`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

No `achates` process ran in my probes. The JVMs of the probes, and the Gradle build of the scratch copy, ran with `ACHATES_CACHE` set to `build/p1-r19-review/scratch/cache`. The `JvmRunner` probe used a fresh store for each scenario, under `build/p1-r19-review/nl/`. The hook's `make t0` runs with the container's own `ACHATES_CACHE`; I did not override it. I changed nothing on any branch. I read `M6-P1-f1` at `b41dd0fd` (its head), and ran it only as a `git archive` copy under `build/p1-r19-review/f1`, of which I built three jars.

**Read:**
- my round 18 (`docs/reviews/promise-v4-r18.md`);
- round 19's change to the promise, word by word (`git diff e62b8270 HEAD -- docs/promise/`): one passage, `assumptions.md` section 3, *Another JVM*, *What they rest on, and what they cover* (the second kind, the recursion sentence, the thread-stack sentence);
- `docs/notes/promise-v4-summary.md` section 25 with its appendix, and round 19's marks in 24.2 (row 1), 24.6 (superseded) and 24.9;
- decision "M6-P1, round 19", and its marks on round 18's item 3 and on three of round 18's other forms;
- `plan/M6-tasks.md`, "M6-P1-f1, amended at round 17: part 7b": the round-19 marks on the census's vectors and identity rows and on P6(c);
- the second opinion's round-18 N41 (`docs/reviews/promise-v4-second-r18.md`, its section 3), to check 25.4's account of it.

**Read on the branches and in the JDK's source, not changed:**
- `M6-P1-f1` at `b41dd0fd`:
  - `ChildOutput`;
  - `Harness`: `leanIdentity`, `capture`, `runVectors`, `vectorsClosing`;
  - `Fingerprints`;
  - `MissingSuperclassPayloadTest`;
  - the census note (`docs/notes/m6-p1-f1-launchers.md`): its R2 paragraph and FR4;
  - `git diff --stat e22e5c9b b41dd0fd`.
- The release's source, at the tag `jdk-21.0.12.1+1` of `adoptium/jdk21u` (the same file at that tag of `openjdk/jdk21u`):
  - `src/hotspot/os/windows/os_windows.cpp` (`os::create_thread`, `os::current_stack_size`);
  - `src/hotspot/share/prims/jvm.cpp` (`JVM_StartThread`);
  - `src/hotspot/os/aix/os_aix.cpp` and `src/hotspot/os/bsd/os_bsd.cpp` (`os::create_thread`);
  - `src/java.base/windows/native/libjli/java_md.c`;
  - `make/autoconf/flags-ldflags.m4`.

**Probes** (`build/p1-r19-review/`, on the pinned JDK, `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, in this container: x86-64 with 48-bit virtual addresses, 64 GiB of memory, 2 GiB of swap, `vm.overcommit_memory` 0; one JVM at a time, `-XX:ActiveProcessorCount=1`):
- `adoptium-release.json` and `gh-release.json`: the release's builds, from Adoptium's API (`assets/release_name/eclipse/jdk-21.0.12.1+1`) and from the GitHub release's assets;
- `src/`: the JDK sources listed above;
- `places/`:
  - `Len.java`: `long[]` and `Object[]` of `3 · 2^29`, `MAX_VALUE - 2` and `MAX_VALUE - 1`, and `grid(3 · 2^29)`, under five settings;
  - `B5g.java`: `byte[MAX_VALUE - 2]` and `byte[MAX_VALUE - 1]` under `-Xmx5g`, with three settings;
  - `stk.log`: round 18's `Stk.java`, thread stacks of 2^30 to 2^37 bytes;
- `nl/`: round 18's P6(c) probes (`P6c` for `p.L`, `P6cC` for `p.C`), compiled against `b41dd0fd`'s jars and run in four orders each and a control, a fresh store for each;
- `id/`: `b41dd0fd`'s `Fingerprints.java`, compiled alone, run on three scratch roots, with a stand-in `lake` first on `PATH`. The stand-in runs the real `lake --version` and writes one line on its own standard error, before it, after it, or not at all.

## 1. Round 18's items, against round 19's answers

| # (round 18) | Where section 25 says it went | Checked |
|---|---|---|
| **F1** (*Another JVM*'s second kind rests on "the pinned JDK is a build for x86-64 Linux"; on s390x Linux `grid(2^27)` is within the address space) | 25.1; 25.2 row 1; 25.3; decision item 1; 25.5, B12 | **Answered.** The premise is gone. The second kind is now the platform's, "not the same on every build", and the place is `grid` on `n` = 3 · 2^29: 9 · 2^61 bytes, more than the 2^64 bytes that a 64-bit address names. **The twelve builds are right**: the release's own list has a JDK image for exactly twelve platforms, each 64-bit. They are Linux on x64, aarch64, ppc64le, s390x and riscv64; Alpine Linux on x64 and aarch64; macOS and Windows on x64 and aarch64; and AIX on ppc64. Adoptium's API and the GitHub release's assets agree. My round-18 query found eight only because it asked for three systems. **My repair's `n` was wrong, and 25.3 says why.** The pinned JVM refuses `long[MAX_VALUE - 2]` by its length under `-XX:-UseCompressedClassPointers` or `-XX:ObjectAlignmentInBytes=256` (reproduced). `long[3 · 2^29]` fails only for want of heap under the defaults, under each of those two, under both, and under `-XX:-UseCompressedOops`. So does `grid(3 · 2^29)` (§3(a)). B12 says the same as the text |
| **O1** (the thread-stack sentence, under round 18's gloss: a 2^37-byte stack is refused here) | 25.1; 25.2 row 3; 25.3; decision item 3 | **Answered for Linux.** Reproduced: 2^30, 2^32 and 2^36 bytes start; 2^37 gives `pthread_create failed (EAGAIN)`. But the new words name the system as the only bound, and on the Windows builds the bound is the JVM's own (**F1** this round) |
| **O2** ("not bounded below") | 25.1; 25.2 row 2; 25.3; decision item 2 | **Answered.** "No depth that fits in a `long` is named …, since no lower bound … is established that is large enough to name one" claims neither a bound nor its absence. It is true as worded: a level would need more than 2 bytes for a depth below 2^63 to exceed 2^64 bytes, or more than 2^-15 bytes with 48-bit addresses. The bound that I argued in round 18 (about 2^-28 bytes) is far smaller, and the measured 0.35 bytes a level is smaller than both |
| **O3** (P6(c)'s order in the plan's words; `p.L` is not accepted, `p.C` is) | 25.1; 25.2 row 5; the plan's two marks; 25.5, C18 | **Answered.** The mark names `id(10)`, `id(11)`, `id(12)` and `id(13)`, `id(15)` and `id(16)`, which is `MissingSuperclassPayloadTest`'s order at `b41dd0fd`; the class mark is right; C18 names `p.C` as accepted. **Measured at `b41dd0fd`** (`nl/`): `p.L`'s plant and `p.C`'s are green under the four orders of round 18's probe, beside its control. `p.L#f` and `p.C#f` each end with their own error, with the `\n` of `p/G\nne` inside it; no later call returns another call's values; one worker serves the whole run; a later runner replays the same values with no worker started |

## 2. The property

Round 19 keeps round 18's, read for every build of the pinned JDK:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. Where the text names places at which the pinned JVM has no execution in A, each is such a place on every build of the pinned JDK (or on the builds that the text scopes it to), by the kind that the text names; and what the text says of a recursion and of a thread's stack holds on every build. The notes say what the runner's checks establish and what they do not, no more and no less.**

For the list the person approves:

> **Each item of 25.5 says what the text says, no more and no less, keeps every qualification that limits its scope, and is marked "Corrects v2" exactly when it changes what v2 says about the methods that Achates accepts today.**

## 3. What I attacked, and what held

### (a) The passage (*Another JVM*, *What they rest on, and what they cover*)

**The builds.** "Each of its builds is a 64-bit one (the twelve of `21.0.12.1+1`, for Linux, Alpine Linux, macOS, Windows and AIX, by Adoptium's list of the release, read on 2026-10-14)" holds (`adoptium-release.json`, `gh-release.json`). No JDK image of the release is for a 32-bit architecture. A 32-bit one would not have broken the place anyway: its process maps far less. It would have made "none of its arrays has a length that the first kind refuses" false, since a 32-bit JVM's own limit on a `long[]`'s length is about 2^29 (by the same code: a `size_t` of 32 bits), below `3 · 2^29`.

**The second kind, on every build.** `n` = 3 · 2^29 = 1,610,612,736, so `n`² · 8 = 9 · 2^61 = 1.125 · 2^64 bytes of elements. A 64-bit process names at most 2^64 bytes, and each of the pinned JVM's objects has an address of its own in its heap. So no build of the pinned JVM completes `grid(3 · 2^29)`, whatever the system. The `multianewarray` makes every inner array before it returns, and the result escapes. So no compiler setting removes the allocation either.

**The first kind, under every setting.** The pinned JVM's limit on an array's length is lower under some settings (measured: `MAX_VALUE - 2` is refused by length under two of them), and never higher than `MAX_VALUE - 2`. Its own code sets the limit as `align_down(max_jint - header words, MinObjAlignment)` on a 64-bit build. So "no array of length `Integer.MAX_VALUE - 1` or more, whatever its heap" holds under every setting, and so do both places of the first kind (`len`, and `allocate` on `MAX_VALUE - 1`). On the other side, `3 · 2^29` is far below every 64-bit build's limit, so `grid`'s arrays are never refused by length (measured under five settings).

**The 48-bit place** holds on every build with 48-bit virtual addresses: 2^49 bytes is more than a 48-bit address names. The measurement of the JVM's own reservation beside it is x86-64's (O2).

**The recursion sentence** is true as worded (§1, O2). It names no place, so nothing moves.

**The thread-stack sentence** holds on the Linux builds (measured here), and is false on the Windows builds (**F1**). Its conclusion, that a recursion deeper than one thread's stack is no place while a thread with a larger stack holds it, stands on every build.

**No execution moves across A.** The second way's definition does not change; a named place is scope; v2 admitted every one of these executions.

### (b) R2, the census's marks, P6(c)'s marks, and the runner task

**What 25.4 says R2 does not establish holds.** It says R2 does not establish who wrote an output, and it carries the second opinion's N41 with its limits:
- the schedule was held open by N41's driver, and an unattended race was not measured;
- `Harness.runVectors` compares no count with the vector file's, which I read at `b41dd0fd` (`ok = status 0, bad == 0, read > 0`);
- the identity's case is by construction.

**What 25.4 says R2 establishes holds for the vectors, not for the identity (F2).** I read `runVectors` at `b41dd0fd`. Every line before the closing one counts as a failure line, and the count must equal the closing line's `<b>`. So a line that the child's own standard error adds, before the closing line, is an error. After it, the last line is no closing record, which is an error too. The identity's reader is another matter (§4).

**The census's marked rows hold.** The vectors row's "any foreign or split line" is the class's scope, and its mark says what a process of the same user does. The identity row's "a foreign line can change only the identity's text" matches `b41dd0fd`'s code exactly, as does FR4's identity cell ("a foreign line could change identity/key text, not a value"). Its mark's "can be one that another toolchain's run forms" is by construction, as it says. Such a run would need the same `lean/lean-toolchain` text, which the key also holds.

**P6(c)'s marks hold** (§1, O3).

**Round 19 changes nothing that M6-P1-f1 builds or tests.** The plan's diff is the three marks, each saying so. FR4's scope sentence above its table (`b41dd0fd`) carries N41's writer. F2's repair is in the note and the decision, not in the code: the plan's R2 asks of `lake --version` only status 0 and a whole output, and the census row describes what is built.

### (c) The list 25.5

**What changed.** Against 24.6, exactly B12, C12, C17, C18 and D5 differ. The other thirty-seven items are word for word, and so are the A to D headings (compared by script).

**Checked against the text and the code:**
- **C12** names the whole-output route for the vectors (measured by N41) and the identity, and marks its addition "from the census and that measurement". That mark matters: the text names "the Lean programs of the evidence (the model's program, the Lean conformance runner)", which takes in the vectors' run but not `lake --version`.
- **C17**'s new sentence ("whole, not who wrote it") is right for every channel it names. Under (A), another writer's whole reply is taken only with the number of the request in progress, which C18 says.
- **C18**'s new class, an accepted method whose class's initializer calls a missing class with a line's end in its name, is `p.C`. It is accepted (round 18), and at `b41dd0fd` it no longer shifts a later reply (measured, §1). That supports the "in practice".
- **D5**'s count is right: thirty-eight reviews over nineteen rounds.
- **B12** says what the passage says, but for F1 (the stack's bound), and for two short forms (O1, O2).

No item is marked "Corrects v2" wrongly: B12 is not a change of v2's meaning, and C12's and C17's additions name a route that existed under v2 (25.6). I found nothing that the person confirms that 25.5 leaves out.

## 4. The findings

**F1 (round 19; the promise, wording, not a soundness gap). The thread-stack sentence, as round 19 rewrote it, says that the pinned JVM gives a thread "the stack that it asks for, up to what the system lets its process map, which is its address space and, for a mapping of that size, the system's rule on committing memory". On the two Windows builds of `21.0.12.1+1` the pinned JVM's own code truncates the size it asks for to 32 bits. There, a thread asked for 4 GiB or more gets its request modulo 2^32, far less than the system would let the process map.**

*Where.*
- `assumptions.md` section 3, *Another JVM*, *What they rest on, and what they cover* (line 249): "the pinned JVM gives such a thread the stack that it asks for, up to what the system lets its process map, which is its address space and, for a mapping of that size, the system's rule on committing memory".
- 25.5, B12: "up to what the system lets the process map (its address space, and its rule on committing memory …)".
- 25.3, *The stack and the recursion*, and decision "M6-P1, round 19", item 3.
- Against them: the same section's *The JVM* ("its build for another platform is the pinned JDK too"), and the passage's own "each platform's build is the pinned JDK" (round 19).

*The source* (the release's tag, `jdk-21.0.12.1+1`; read, not measured: no Windows here):
- `jvm.cpp` lines 2984–2993 (`JVM_StartThread`): the `long` that `Thread`'s constructor stores becomes a `size_t`. Only a 32-bit build clamps it (`NOT_LP64`); every build here is 64-bit, so the full size reaches `os::create_thread`.
- `os_windows.cpp` lines 750–761 (`os::create_thread`): `_beginthreadex(nullptr, (unsigned)stack_size, …, CREATE_SUSPENDED | STACK_SIZE_PARAM_IS_A_RESERVATION, …)`. On Windows, `unsigned` is 32 bits on x64 and on aarch64 alike, and `_beginthreadex`'s own parameter is an `unsigned`. A size of 2^32 becomes 0, which gives the executable's default reservation.
- `flags-ldflags.m4` lines 192–196: a 64-bit Windows executable of the JDK is linked with `-stack:1048576`, so that default is 1 MiB.
- `os_windows.cpp` lines 459–465 (`os::current_stack_size`): the JVM then reads the stack that it got (`VirtualQuery`), and uses that.
- `java_md.c` (Windows) lines 705–719: the launcher's main thread is made the same way. That one changes nothing, since `-Xss` stops at 1 GiB.

*So, on the Windows builds:*
- a thread made with `new Thread(null, r, "t", 1L << 32)` gets a 1 MiB stack;
- one made with `(1L << 32) + (1L << 30)` gets a 1 GiB stack;
- no thread gets 4 GiB or more, though a 64-bit Windows process has 2^47 bytes (128 TiB) of user addresses, and the flag that the JVM passes (`STACK_SIZE_PARAM_IS_A_RESERVATION`) makes the size a reservation, which commits almost nothing.

The bound there is the JVM's, not "what the system lets its process map". The Linux builds hold as the sentence says (measured here: 2^36 bytes started, 2^37 refused by the system).

*AIX* (from the source's comment only; not pursued). `os_aix.cpp` lines 804–817 say that AIX's `pthread_attr_setstacksize` "fails with huge values", and the JVM then refuses the thread. That is a limit of the system's, but not one of the two that "which is" names.

*Not a soundness gap.* The sentence names no place. Its conclusion holds on every build: a thread with a larger stack than another's can be made there too (up to just under 4 GiB on Windows), so a recursion deeper than one thread's stack is no place while such a thread holds it. On Windows, a recursion that needs more than 4 GiB of stack on every pinned execution would be a place of a third kind, the JVM's own limit on a thread's stack. The text names no recursion, so it claims none. That is safe.

*Repair (wording), either of:*
- **(i) Scope the bound.** For example: "on the Linux builds, up to what the system lets its process map (…, measured here); on the Windows builds, below 4 GiB, since the JVM passes the size to the C library as a 32-bit number (the release's source; not measured)".
- **(ii) Drop the bound, which the conclusion does not need.** For example: "the pinned JVM gives such a thread a larger stack than its main thread's (measured: …)".

B12 should read the same.

**F2 (round 19; the note and the decision, not the text or the list; not a soundness gap). 25.4 says that R2 makes a line that the child's own writers add an error, never a pass and never part of a key, and it says this of the Lean identity as of the vectors. At `b41dd0fd` the identity's reader takes such a line into the identity, so into the key.**

*Where.*
- 25.4, *What R2 establishes*: "The runner takes a whole output of a Lean child, the value vectors' run or the Lean identity (`lake --version`), only when … its output ends in its `\n` with the record's own last line …. So a cut output, a child killed before its record, or a line that one of the child's own writers adds (its standard error, merged in) is an error, never a pass and never part of a key." The "never part of a key" can only be about the identity: the vectors' output enters no key.
- Decision "M6-P1, round 19", item 4: "… a cut output, a killed child, or a line that the child's own writers add is an error".
- 24.9's round-19 mark: "R2 makes a cut output, or a line that one of the child's own writers adds, an error", under *The vectors' run and the Lean identity*.
- Against them: 25.4's own next paragraph, which says that the census's identity row holds ("a foreign line can change only the identity's text, so a key that no other run forms, never a value"); the plan's R2, which asks of `lake --version` only "status 0"; and FR4's identity cell at `b41dd0fd`.

*The code* (`b41dd0fd`):
- `Harness.capture` and `Fingerprints.capture` each start `lake --version` with its standard error merged in. Each calls `ChildOutput.read(p, command, (status, last) -> status == 0 && !last.isBlank())`.
- `ChildOutput.read` checks the trailing `\n` and that predicate, and returns the **whole** output.
- `leanIdentity` returns `toolchain + "; " + output.strip()`, and that string goes into the conformance and differential keys.

There is no "record's own last line" for the identity: any nonblank last line will do.

*Measured* (`id/`: `b41dd0fd`'s `Fingerprints.leanIdentity`, the real `lake` behind a stand-in that writes one line on its own standard error):
```
no line:        identity taken, 1 line:  leanprover/lean4:v4.34.1; Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)
line before:    identity taken, 2 lines: leanprover/lean4:v4.34.1; warning: a line of this child's own standard error\nLake version 5.0.0-src+5045d00 (Lean version 4.34.1)
line after:     identity taken, 2 lines: leanprover/lean4:v4.34.1; Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)\nwarning: a line of this child's own standard error
```
Neither line is an error, and each is part of the key.

*What it changes.* Nothing in what a stored result can be: such a key is one that no other run forms, so a stored result is only missed and computed again, as the census row says. The promise's text says nothing of R2, and 25.5's C12 and C17 do not repeat the claim. What is wrong is the account that the person reads in 25.4 and in the decision: it says the child's own standard error cannot reach a key, and for the identity it can. Nothing for the runner task. The plan's R2 and the census describe what is built.

*Repair (wording).* In 25.4, say it of the vectors only: a line that the child's own writers add is an error there, through the count check. For the identity, say that R2 checks the status and a nonblank last line ending in `\n`, so such a line is taken into the identity's text and the key, never a value, as the census row says. The same goes for decision item 4 and 24.9's mark.

## 5. The observations (not holding the round)

- **O1. B12's measured `MAX_VALUE - 2`, without its array and its settings.** B12 says "under a 5 GB heap it makes one of `Integer.MAX_VALUE - 2` and still refuses `Integer.MAX_VALUE - 1`". The text measured a `byte[]` under the default settings; a `long[MAX_VALUE - 2]` is 16 GiB.
  - Round 19 itself found that `MAX_VALUE - 2` is refused by length under `-XX:-UseCompressedClassPointers` or `-XX:ObjectAlignmentInBytes=256`. That holds for `byte[]` too, even under `-Xmx5g` (measured, `places/b5g.log`).
  - 25.8 says that the text's measurement is under the default settings. Neither the text's parenthesis nor B12 says so, and B12 drops "`byte[]`".
  - No place depends on it, since the first kind's claim is about `MAX_VALUE - 1`. A wording fix: "under a 5 GB heap and the default settings it makes a `byte[]` of `Integer.MAX_VALUE - 2`".
- **O2. The 128 TiB reservation, now read for every 48-bit build.** Round 19 widened the 48-bit sentence from x86-64 to "at most 2^48 bytes with 48-bit virtual addresses". B12 then says "with 48-bit virtual addresses `n` = 2^23 (2^49 bytes) is enough (there the pinned JVM reserves a heap of 50 TiB and refuses one of 128 TiB, measured)".
  - "There" now reads as every build with 48-bit addresses. But the measurement is x86-64's, where a process has 2^47 bytes.
  - On arm64 Linux with 48-bit addresses, a process has 2^48 bytes, and a 128 TiB (2^47-byte) reservation is not beyond it (not measured).
  - The text's "measured there" can be read the same way, though its nearest "where" is the container.
  - The place does not depend on it, since 2^49 > 2^48. A wording fix: "in the container where the measurements ran".

## 6. For the person

- **My round-18 items are answered** as section 25 says (§1):
  - the second kind's place is now one on every build, by the release's own list of twelve 64-bit builds;
  - my `n` would have been wrong under two settings, and round 19's is right (measured);
  - the recursion is said as established;
  - P6(c)'s order is the test's, and both its class and the accepted `p.C` are green at `b41dd0fd` (measured).
- **Two findings, neither a soundness gap.** No execution moves across A.
  - **F1, in the promise:** the thread-stack sentence that round 19 rewrote names the system as the only bound on a thread's stack. On the pinned JDK's two Windows builds, the JVM's own code passes the size as 32 bits, so a thread asked for 4 GiB or more gets far less (the release's source). The sentence's conclusion holds, and it names no place. Scope the bound to the Linux builds, or drop it. B12 the same.
  - **F2, in the note:** 25.4 says that a line from the child's own standard error is never part of a key. For the Lean identity it is, as the census says and as I measured on the branch's code. Nothing to build; the account in 25.4, decision item 4 and 24.9's mark should say so.
- **What held:**
  - the twelve builds and the place on every build;
  - the first kind under every setting;
  - the recursion sentence;
  - what 25.4 says R2 does not establish;
  - the census's marked rows and P6(c)'s marks;
  - nothing for the runner task;
  - C12, C17, C18 and D5;
  - every other item of 25.5, word for word.
- **Two observations:** O1, B12's `MAX_VALUE - 2` measurement without "`byte[]`" and "the default settings"; O2, the 128 TiB reservation, measured on x86-64, now read for every 48-bit build.
- The disposition is yours. The second opinion of round 19 (`promise-v4-second-r19.md`) follows, read independently of this.

## Appendix: the probes

All under `build/p1-r19-review/` (git-ignored), on the pinned JDK, in this container, one JVM at a time.

**The builds** (`adoptium-release.json`: `https://api.adoptium.net/v3/assets/release_name/eclipse/jdk-21.0.12.1%2B1`; `gh-release.json`: the GitHub release `adoptium/temurin21-binaries` `jdk-21.0.12.1+1`, published 2026-08-19, 313 assets). JDK images for: mac aarch64, x64; alpine-linux x64, aarch64; linux x64, aarch64, ppc64le, s390x, riscv64; windows x64, aarch64; aix ppc64. Twelve, each a 64-bit architecture; the two lists agree.

**The places** (`places/`):
```
-Xmx64m -XX:+UseSerialGC            long[3*2^29]  Object[3*2^29]  [MAX-2]                                 [MAX-1]                                 grid(3*2^29)
  defaults                           heap space    heap space      heap space                              "Requested array size exceeds VM limit" heap space
  -XX:-UseCompressedClassPointers    heap space    heap space      "Requested array size exceeds VM limit" the same                                heap space
  -XX:ObjectAlignmentInBytes=256     heap space    heap space      "Requested array size exceeds VM limit" the same                                heap space
  both                               heap space    heap space      "Requested array size exceeds VM limit" the same                                heap space
  -XX:-UseCompressedOops             heap space    heap space      heap space                              "Requested array size exceeds VM limit" heap space
-Xmx5g byte[MAX-2]: defaults made; -XX:-UseCompressedClassPointers and -XX:ObjectAlignmentInBytes=256 "Requested array size exceeds VM limit"
       byte[MAX-1]: "Requested array size exceeds VM limit" under all three
thread stack (-Xmx256m): 2^30, 2^32, 2^36 started; 2^37 "pthread_create failed (EAGAIN)", "unable to create native thread"
```

**P6(c) at `b41dd0fd`** (`nl/`, round 18's `P6c` and `P6cC` against the copy's `jvmrun`, `value` and `verify` jars, a fresh store each; `p6c-b41dd0fd.log`, `p6cC-b41dd0fd.log`):
```
p.L#f / p.C#f -> ERR "class p.<L|C> failed to load or initialize: java.lang.NoClassDefFoundError: p/G\nne"   (the \n inside the one error)
orders 1,1,2,2 / 1,2,1,2 / 1,2,2 / 1,1,2,2,2,2, and the control: every id(k) -> ok k; workers started 1; later runner: cached, own values, 0 workers
no call returned another call's values, in any order, for p.L or p.C
```

**The identity** (`id/`): see F2. The stand-in `id/shim/lake` runs the real `/cache/elan/bin/lake` and writes one line on its standard error, before or after, by the root's name. The roots hold only `lean/lean-toolchain`, a copy of the worktree's.

**The source** (`src/`, from `raw.githubusercontent.com/adoptium/jdk21u/jdk-21.0.12.1%2B1/…`; `os_windows.cpp` byte for byte the same as `openjdk/jdk21u` at that tag): `os_windows.cpp` 750–761 (`(unsigned)stack_size`), 459–465 (`current_stack_size`); `jvm.cpp` 2984–2993; `flags-ldflags.m4` 192–196 (`-stack:1048576` for a 64-bit Windows executable); `os_aix.cpp` 804–817; `java_md.c` (Windows) 705–719.

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
