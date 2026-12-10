status: reviewed, round 16 (promise package v4 after round 16's revision at `7d8279d2`. The reviewer neither approves nor rejects. My round-15 F1 to F5 and O1 to O3 are answered or placed as section 22 says. **Four findings, none a soundness gap; no execution moves across A.** **F1, in the promise:** *Another JVM* now says that two places are known where the pinned JVM has no execution in A, that "no other place is known", and that a recursion deeper than one thread's stack is not one, "since the pinned JVM gives a thread made with a larger stack the stack that it asks for". That holds only up to what its process can map. No thread of it holds 2^47 bytes of stack on this platform (measured: refused), and a level of an accepted `depth(long n)` takes 16 bytes (measured), so on n = 2^43 the pinned JVM has no execution in A. The same goes for an allocation larger than any heap that it can reserve (an accepted `grid(int n)`). **F2, part 7:** R1 judges a line by its `\n` alone, but a reply of the worker can hold a `\n`. Its error reply carries a `Throwable`'s text as it is, for example when an accepted method's class has an initializer that throws an `Error` with a newline in its message (measured: `p.E2#g(I)I` is accepted). The runner then takes each piece as a reply, and every later reply on that worker shifts. In the differential run as it calls the runner today, the rest of the unit ends in errors. A second run of a method on that runner stores other calls' outcomes (measured). No plant covers it, and C17 says that a record is taken only once its end has come. The JVM's own warnings, which it writes to standard output by default (measured), shift the replies in the same way. **F3, part 7's census:** M5-T7d rewrites three of the four members (both readers of the Lean identity, and the vectors' run), and R3's test would fail on its readers. 22.3 and the plan's "Merges beside it" name only `BatchProcess`. The branch's forms hold. **F4, the list 22.4:** B5's "exactly when" drops the second way's third clause for this JVM, how it stores a `byte`, `short` or `char` field; three smaller items. **Held:** the signal sentence for the fixed runner, but for F2's shift; N31's second place, which meets the second way; the census on `main`; the stored results and the route; and the rest of 22.4 against the text. Four observations)

# Promise package v4, round 16: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 16's revision, `7d8279d2`; round 15 read `634e31d0` at `fa50d446`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

Every `achates` process of a probe ran with `ACHATES_CACHE` set to a scratch directory under `build/p1-r16-review/scratch/`. `extract` and `check` take no store option. Each `JvmRunner` of a probe had its own fresh store there. No probe used the shared store or changed the installed image. I changed nothing on any branch. I read `M6-P1-f1` at `5595469b`, and ran it only as a `git archive` copy under `build/`.

**Read:**
- my round 15 (`docs/reviews/promise-v4-r15.md`);
- round 16's change to the promise, word by word (`git diff df1af390 HEAD -- docs/promise/`): `assumptions.md` section 5's signal sentence, and section 3's *Another JVM*, *What they rest on, and what they cover*;
- `docs/notes/promise-v4-summary.md` section 22 with its appendix, and round 16's marks in 21.2, 21.3, 21.4, 21.6 and 21.8;
- decision "M6-P1, round 16", with its marks on round 15's items 1 and 8;
- `plan/M6-tasks.md`, "M6-P1-f1, amended at round 16: part 7", and the three lines that it adds to "Commands";
- for 22.4, the text that it shortens: `assumptions.md` sections 1, 2 (`in_range`), 3, 5 and 6, and `soundness.md` sections 1, 5, 6.1 and 7.

**Read on the branches, not changed:**
- `M6-P1-f1` at `5595469b`: `Worker`, `WorkerMain`, `JvmRunner`, `ObjectValues`, `BatchProcess`, `JvmBatch`, `Harness` (`leanIdentity`, `capture`, `runOperation`'s two stores, `runVectors`, `harnessCode`), `Fingerprints`, `Diff` (`runUnit`, `runMethod`, the store rule, `FIRST_BATCH`), `Sides.Real`, `EvidenceJudge`, `MemoCache`, `Git.run`, and `lean/Conformance/Main.lean` (`vectors`);
- every other branch: each source that it changes and that starts or reads a child (`git diff <merge base> <branch>`). On `M5-T7d` (`0cd942df`): `Harness`, `Fingerprints`, `LeanRunClient`, `LeanBuild`, `RunCommand`, `scripts/lean-runner/LeanRun.java` and `launcher.c`. On `M4-T10`: `Listing`, `RuntimeKey`, `Git`. On `M5-mutdeep-f2` (now `80360f6e`): what changed since `ba68962f`.

**Probes** ran on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`) in this container: Linux 6.14, x86-64 with 48-bit virtual addresses, 2 processors, 64 GiB of memory and 2 GiB of swap, the kernel's heuristic overcommit (`vm.overcommit_memory` 0). All are under `build/p1-r16-review/`:
- `f1/`: `git archive` of `5595469b`, built with `./gradlew :frontend:cli:installDist` (35 s).
- `accept/`: the copy's `achates extract` and `achates check` on five methods. For F1 and F2.
- `frame/`: `Frame16` and `Frame16b`, which make calls through one `JvmRunner` of the copy, on one store. For F2.
- `places/`: arrays at `Integer.MAX_VALUE - 1` and `- 2` for six element types, the largest thread stack and heap that the pinned JVM gets, and the bytes that a level of `depth` takes. For F1.
- `ul/`: where the pinned JVM writes a warning of its own under the evidence's flags. For F2.

## 1. Round 15's items, against round 16's answers

| # (round 15) | Where section 22 says it went | Checked against the text |
|---|---|---|
| **F1** (the cut line) | 22.2 row 1 and row 3; 22.3; the person's "Fix the runner" | **Answered by the fix.** The signal sentence now states what the fixed runner does, and part 7 is its route (§3(a), §3(b)). The runner's tests are to cut "at each place": P1 and P2 do. Round 15's sentence is marked in 21.2, 21.3 and 21.8, and decision round 15, item 1 is marked |
| **F2** (four items claim more) | 22.2 rows 4 to 7 | **Placed.** C2 and D1 have "but as C5 says". C5 is my repair, with "any change reaches the process that hashed it for the rest of its run". B5 has the choice clause and A3's condition in both ways. C12 keeps the signal apart. B5 still drops a third clause (**F4**), and C2's second clause has no qualification (**F4**) |
| **F3** (B8 claims less) | 22.2 row 8 | **Placed.** B8: "a document that such an Achates extracted on the pinned JDK keeps it". That matches `soundness.md` section 1, which binds the claim to "`achates extract`", not to a build, and "Every method that Achates accepts, at every milestone". 21.4's "superseded" note counts B8 among the items that "claimed more" (O2) |
| **F4** (the marks) | 22.2 row 9 | **Placed.** A3 and B11 are marked "corrects v2, narrower". B0 reaches A3's condition, and B9 names A3 and B11 |
| **F5** (three statements with no item) | 22.2 row 10 | **Placed** as A4, A5 and A6. Each matches its text (§3(c)) |
| **O1** (a shell's limits) | 22.2 row 14; 22.8 | **Placed in the list.** C1 and C14 say what reaches the worker, and C14 says which words are the census's. The text is unchanged, and 22.8 asks the person |
| **O2** (`ACHATES_CACHE`) | 22.2 row 14 | **Placed.** C6 has "whichever directory `ACHATES_CACHE` named for a process (the shared store is one)", and C4 has the order `--cache`, `ACHATES_CACHE`, the default (`MemoCache`, lines 17 to 35) |
| **O3** (the branch moved) | 22.2, after the table | Nothing to change. This round reads `5595469b` |

## 2. The property

Round 16 keeps round 15's property, and adds what part 7 must give:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. Where the text names the places in which the second way admits what the first does not, it names them truly. The evidence runner takes, for each request or row, the child's whole answer to it and nothing else. An answer that is cut, or that is not the answer to that request, is an error: never a pass, never a stored result.**

For the list that the person approves:

> **Each item of 22.4 says what the text says, no more and no less. It keeps every qualification that limits its scope, and it is marked "Corrects v2" exactly when it changes what v2 says about the methods that Achates accepts today.**

## 3. What I attacked, and what held

### (a) The two passages of the promise

**The signal sentence: holds for the fixed runner, but for F2's shift.**
- *A cut during a call.* Under R1 the worker's cut reply is the runner's error. `JvmRunner.run` then stores nothing: it stores only after every row and only when each is an `Ok` or a `Threw` (lines 151 to 171). `Diff` records `MethodResult.error`, which it does not store (lines 201 to 216). A batch's cut row is a crash under R1, and `Harness` stores no result with a crash in it (line 34, "never stored"; lines 207 and 208). It stores no ground truth with one either (lines 271 and 272). So "neither stores a result for it" is what the fixed runner does.
- *The places of the cut.* "Inside the outcome, or after it and before the heap-shape monitor's findings" are examples ("wherever the signal cuts it"). P2 also cuts inside the findings, and cuts only the `\n`.
- *The fourth failure.* "A conformance batch makes none after its fourth failure: it marks the rows left as not run". This is `BatchProcess.run`'s `failures > maxFailures` with `MAX_FAILURES` = 3, so the fourth failure stops the batch, and the rows left get `NOT_RUN`.
- *"A call that the runner makes after it runs in another JVM".* R1 treats a cut as the worker's death, and the plan has a later call start another worker "as after a death now". Today `Worker.request` kills the worker on `END`, so `JvmRunner.worker` starts another even where the process still lives (a worker whose standard output code in it closed).
- *Other consumers.* The evidence judge's witness runs are in the tool's own JVM (`MonitorRun`, `WitnessRunner`: no child). So the sentence's two consumers, and `jvm-run`, which stores only through `JvmRunner`, are all the consumers.
- *But:* once a worker's replies are shifted (**F2**), a call takes a line that is already queued. A signal during that call then cannot make it "no outcome": the call already has another call's.

**The second place: true, and it meets the second way.**
- `p.A#allocate(I)[B` (`iload_0`, `newarray byte`, `areturn`) is `ACCEPTED` by the branch's own `extract` and `check`, with `clinit_ok`, `no_stack_overflow` and `no_oom`.
- The model gives the fresh array for any `n` ≥ 0 (`lean/AchatesExec/Java/Array.lean`, `newarrayB`, `JArray.filled`).
- The pinned JVM refuses `Integer.MAX_VALUE - 1`. I measured it again under `-Xmx64m` for `byte`, `boolean`, `char`, `int`, `long` and `Object`: each type gives "Requested array size exceeds VM limit" at `MAX_VALUE - 1` and "Java heap space" at `MAX_VALUE - 2`. So B12's "an array", wider than the text's `byte[]`, holds for every element type.
- 22.7's reading of JVMS §6.3 is the text's: a resource limit is not a choice between two meanings. So another JVM that makes the array meets *The JVM* as the second way reads it.
- **But "No other place is known" and the recursion sentence are false (F1).**

### (b) Part 7

**The census on `main` holds.** A `git grep` of every main source of `frontend`, `mutation`, `scripts` and `generator` for a read of a child's output finds exactly 22.3's table: 20 sites in 11 files, `Upstream` (2), `Git` (3), `LeanBuild` (2), `MutateCommand` (2), `RunCommand`, `BatchProcess` (2), `Harness` (3), `Fingerprints`, `Worker`, `RunCatalog` (2) and `GateSupervisor`.
- The reading code of `Worker.pump`, `Worker.request` and `BatchProcess`'s reader is the same at `5595469b` as on `main` (`git diff main 5595469b`). Only the launch construction and the key differ.
- One row is a little loose. `Git`'s "the others only on exit 0" is not so for `rev-parse` and `ls-tree`, which `Git.run` reads as empty on a failure (`failureIsEmpty`, lines 52 and 155). 22.7 records it, and it is outside the runner.

**The branches.**
- *`C1-codecache-f1`:* holds, as 22.3 says.
- *`M4-T10`:* holds. `Listing` and `RuntimeKey` decide by exit status.
- *`M5-mutdeep-f2`:* it moved from `ba68962f` to `80360f6e`. The four commits change a test and the arguments of `TestReads.judge`, and no reader (O3).
- *`M5-T7d`:* changes more members than 22.3 names (**F3**).
- *Every other branch:* changes no source that starts or reads a child.

**What the fix keys on holds.**
- `harnessCode` hashes `Harness`, `ValueCodec`, ASM and `EvidenceJvm`, which is `frontend/verify` (`Harness`, line 101). `HeapMonitor.codeHash` hashes `frontend/jvmrun`, `frontend/value` and `frontend/verify` (line 413). `Diff`'s tool hash holds `JvmRunner` and `HeapMonitor` (line 61).
- So R1's reader in `frontend/verify` moves every key whose results a cut can reach, as 22.3 says.
- `value-vectors/1` is keyed by `harnessCode` too (`Harness`, line 425).

**The plants are mostly red at `5595469b`.**
- P1 is red, as round 15 measured. P3's last-row cut and its `\n`-only cut are red. P4 is red: `Harness.capture` runs `lake` by name, so a stand-in first on the `PATH` of the harness's JVM is the one that runs. P5 is red. The real runner's count line is `vectors: {n} read, {bad} failed`, and it returns 1 exactly when `bad` > 0 (`lean/Conformance/Main.lean`, lines 586 and 587), which is R2's form.
- Some of P2's cases cannot be red unless the plant checks that the error names a cut line (O1).

**Stored results and the route hold.**
- The two senders in the tools are as 22.3 says. `MutateCommand` kills the suite's descendants before the suite (lines 115 and 116). The gate's supervisor sends `TERM`, then `KILL`.
- "A tool that is ending stores only in the moment between its child's end and its own" is what `JvmRunner` and `Harness` allow: each stores after its child's lines are read.
- No result stored before the merge is read after it, since every such key hashes a jar that part 7 changes. The route reaches `main` at the first merge after C1's close.
- **But the class has a member that R1 does not reach (F2).**

### (c) The list 22.4

**Held against the text:**
- A1, A2 and A3. A4 is `soundness.md` 6.1's paragraph. A5 is `assumptions.md` section 1's bullet: `SecurityException`, which standing condition 1 places.
- A6 is section 6's *Module access*, except that it drops "In v0.1" (**F4**).
- B0 to B4, B6 to B12 (B12 but for F1), C1, C3 to C11, C13 to C16 and D1 to D5. D5's thirty-two is rounds 1 to 16, two reviews each.
- C17 against the plan (R1 and R2), but for F2. Its "for that call or row" understates R2, under which a failed Lean identity stops the command; that is the safe direction.

**Does not hold:** B5's "exactly when" (**F4**); C2's second clause, A6 and C12 (**F4**, smaller).

## 4. The findings

**F1 (round 16; the promise, wording, not a soundness gap). *Another JVM* says that the pinned JVM's limits leave it no execution in A in two known places, that "No other place is known", and that "A recursion deeper than one thread's stack on the pinned JVM holds is not one: the pinned JVM gives a thread made with a larger stack the stack that it asks for". The pinned JVM gives a larger stack only up to what its process can map, and the same limit bounds its heap. So two more places of the second's kind are known.**

*Where.*
- `assumptions.md` section 3, *Another JVM*, *What they rest on, and what they cover*: "Two places …", "No other place is known", the recursion sentence, and "(the two places above)" in the closing sentence.
- 22.4, B12 ("Two such places are known"); 22.2 row 2; decision round 16, item 8.

*Measured* (`places/`):
- *A thread's stack.* A thread made with a stack of 2^30 bytes or 2^36 bytes starts. One of 2^37, 2^40, 2^46, 2^47 or 2^48 bytes does not ("unable to create native thread"). Here the machine's memory sets the first bound: 64 GiB and 2 GiB of swap under heuristic overcommit. The address space sets the last one whatever the memory: 2^47 bytes is all of user space on x86-64 Linux with 48-bit virtual addresses, and a kernel with five-level page tables maps below it unless a program asks for an address above.
- *A level of the recursion.* A compiled level of `depth(long n)` (`n <= 0 ? 0 : 1 + depth(n - 1)`) takes 16 bytes: 16,770,698 levels in 256 MiB. That is the least that a call can take on x86-64, a return address kept 16-byte aligned.
- *The heap.* `-Xmx1t` starts. `-Xmx100t`, `-Xmx127t`, `-Xmx128t` and `-Xmx200t` give "Could not reserve enough space for … object heap".
- *Both methods are accepted.* `p.A#depth(J)J` and `p.A#grid(I)[[J` (`new long[n][n]`, `multianewarray`) are `ACCEPTED`, with `clinit_ok`, `no_stack_overflow` and `no_oom`.

*So:*
- **`depth` on n = 2^43** needs at least 2^47 bytes of stack. No thread of the pinned JVM holds that on this platform, so every pinned execution overflows its stack, and there is none in A (`no_stack_overflow`). On every 64-bit platform there is such a depth: 2^60 levels need 2^64 bytes. The JVMS sets no limit on a stack's depth (§2.5.2).
- **`grid` on n = 2^23** asks for 2^46 `long`s, 2^49 bytes, more than any heap that the pinned JVM can reserve here. So every pinned execution throws `OutOfMemoryError`, and there is none in A (`no_oom`). Each of its arrays is one that the pinned JVM can make (length 2^23), so this is not the second place's "such an array".
- In each case another JVM with a larger address space, or with a layout of its own, that completes the activation can meet the second way, as in the second place.

*The recursion sentence's measurement* (16,776,128 frames on 1,536 MB) is true. Its "the stack that it asks for" holds up to a bound, which the sentence does not state.

*Not a soundness gap.* The second way's definition decides which executions are in A, and it does not change. These sentences describe its scope. Read literally, "No other place is known" tells the person that the second way's scope beyond the first is two families of array lengths. Its scope also covers every activation whose stack or allocation exceeds what the pinned JVM's process can map.

*Repair (wording):* "Places where it has none are known, all of one kind: what the pinned JVM's process cannot hold. They are an array longer than `Integer.MAX_VALUE - 2`, made before the activation or asked for in it, and, beyond what that process can map (its address space; on x86-64 Linux 2^47 bytes, measured), a deeper recursion or a larger allocation. An accepted `depth(long n)` takes 16 bytes a level (measured), so on n = 2^43 the pinned JVM has none. A recursion deeper than one thread's stack is not one while a thread made with a larger stack holds it (measured: …)." The closing sentence would then end "(the places above)", and B12 would say the same.

**F2 (round 16; part 7, the class; not a soundness gap). R1 decides what a line is by `\n` alone: "A line is the bytes before a `\n`". But a reply of the worker can hold a `\n`. The worker's error reply carries a `Throwable`'s text as it is. When an accepted method's class has an initializer that throws an `Error` whose message holds a newline, the runner takes each piece as a reply, and every later reply on that worker answers an earlier request. In the differential run as it calls the runner today, the rest of the unit ends in errors. At the runner, a second run of a method stores other calls' outcomes (measured). None of P1 to P5 plants it, and 22.4's C17 says that the runner takes "a line or a record … only once its end has come".**

*Where.*
- The plan's part 7: the class, R1, and the plants.
- 22.3's class ("a line or record … read without its terminator"). A reply that is read only up to a newline inside it is such a record. The class holds it, but the fix does not reach it.
- 22.4's C17 and D1 ("takes a child's line only whole").

*How* (`5595469b`):
- `WorkerMain.handle` answers a failure with `"!error\t" + e.getMessage()` or `"!error\t" + e`.
- `target` wraps whatever `Class.forName(name, true, loader)` throws as `"class " + name + " failed to load or initialize: " + t`, and `main` prints `handle(line) + "\n"`.
- An `Error` that a static initializer throws reaches `Class.forName` as it is: JVMS §5.5 wraps only what is not an `Error`. So its message reaches the reply, newlines and all. `kotlin.NotImplementedError`, which `TODO(reason)` throws, is such an `Error`.
- `Worker.pump`, under R1 as under `readLine`, queues each piece as a line. `Worker.request` takes the next queued line for each request, and "the worker's lines carry no request id" (section 5).

*Measured* (`accept/`, `frame/`, `Frame16b`).
- `p.E2#g(I)I` (`return x + 1`) is `ACCEPTED`, with `clinit_ok`, `no_stack_overflow` and `no_oom`, although its class's initializer throws `AssertionError("first line\nsecond line\nthird line")`. Its every execution is outside A by `clinit_ok`, so the claim is vacuous for it, but the differential run runs it.
- Then, through one `JvmRunner` of the copy, on one store:

| call | what the runner returned |
|---|---|
| `p.E2#g(I)I` on 1 | `JvmRunException: class p.E2 failed to load or initialize: java.lang.AssertionError: first line` |
| `p.K#id(I)I` on 10 | `JvmRunException: second line` |
| `p.K#id(I)I` on 11 | `JvmRunException: third line` |
| `p.K#id(I)I` on 12, then on 13 and 14 | the worker wrote a line that is not an outcome (it was another request's `ok`) |
| `p.K#id(I)I` on 15 and 16 | **`ok 12` and `ok 13`**, stored |
| the same, again | `ok 12`, `ok 13`, `cached: true` |
| a later runner on the same store | `ok 12`, `ok 13`, `cached: true`, no worker started |
| control: a fresh runner and store, no `E2` first | `ok 15`, `ok 16` |

*Reach in the differential run* (read, not run end to end: the model side needs a Lean build).
- `Diff.runUnit` runs a unit's methods one after another on one `JvmRunner`. `Sides.Real` keeps one for each thread and closes it at the unit's end. Each method gets one `run`: a `prepare`, then a call for each row.
- After the shift, each later method of the unit takes a stale line for its `prepare`, or the `ok` of a `prepare` for its first call. It then ends with the runner's error. That is never a pass and nothing is stored, but the evidence for the rest of the unit is lost, and its errors quote another reply.
- The stored mistake in the table needs a run that skips its `prepare`. That is `JvmRunner`'s own cache of prepared methods: a second run of the method on that runner. The differential run does not make one today, but `JvmRunner` is the class's member, and R1 is meant to hold for every caller.

*A second source of the same shift: whole lines that answer nothing.*
- The JVM writes its unified log's warnings to its standard output by default, and the evidence's fixed command lines set no `-Xlog`.
- Measured (`ul/`): under the worker's flags and a lowered process limit, which the caller's limits pass to the worker (round 15's O1), the pinned JVM wrote `[0.001s][warning][os,thread] Failed to start thread "VM Periodic Task Thread" - pthread_create failed (EAGAIN) …` to standard output.
- Under these flags it adds its second C1 compiler thread about 20 ms after it starts, before the worker's first reply (`-Xlog:jit+thread=debug`).
- A full code cache's warning goes the same way (my review of `C1-codecache-f1`).
- In a conformance batch such a line gives row 1 the warning and each later row the answer before it, with no crash. `Harness` then stores the JVM side's lines as ground truth, since it stores them when there is no timeout and no crash (line 271). I read this and did not run it.
- That line has its terminator, so it is outside the class as 22.3 draws it. It is within the person's "accepts only protocol lines".

*Not a soundness gap.* The claim does not rest on the evidence, and section 5 already says that a line can change what the evidence records.

*Repair*, the person's choice; (i) is the class's, and (ii) or (iii) would also cover the log:
- **(i)** The worker writes each reply on one line by construction: it escapes `\n` and `\r` in an error's text, or writes only the throwable's class. Part 7 gets a plant: a class whose initializer throws an `Error` whose message holds a newline, and then another method on the same worker returns its own outcome. That plant is red at `5595469b` (measured above).
- **(ii)** Each reply names its request (its kind and a serial), and the runner checks it. Then any line that answers no request is the runner's error, the JVM's log included.
- **(iii)** The JVM's log goes off the protocol's output (`-Xlog:all=warning:stderr`). That changes section 5's list of what the command line sets, and every evidence key, as part 7 does already.

**F3 (round 16; part 7's census and its merge; not a soundness gap). `M5-T7d` rewrites three of the four members of part 7's class, and 22.3 names none of them. Its own readers would fail R3's census test at whichever merge is second. The plan's "Merges beside it" names only `BatchProcess`.**

*What `M5-T7d` (`0cd942df`) changes:*
- **`Harness.leanIdentity` and `Fingerprints.leanIdentity`** no longer run `lake --version`. Each returns `LeanRunClient.checked(root, "identity")`, a structured request. Its reply is framed by length, its status must equal the process's, it may have no trailing bytes, and a failure throws.
- Its entry point, `scripts/lean-runner/LeanRun.java`, captures `lake --version` and `lean --version` only on exit 0 and hashes them. It lies outside the census's `scripts/*.java`.
- **`Harness.runVectors`** runs the vectors through the launcher's command and stores only a pass (`if (key != null && ok)`). The launcher returns 128 plus the signal for a killed program (`launcher.c`, `finish_run`). So a killed run is a `FAIL` that is not stored.
- `LeanBuild.prepare` and `RunCommand` read `--list` through the launcher, on exit 0. Its server protocol is framed by length (`LeanRun.remote`, `readResult`).
- **Each holds**, but none is R2: a cut vectors run is a `FAIL` there, not an error.

*What follows at the second merge:*
- `Harness.java` and `Fingerprints.java` conflict in the very members that R2 changes, beyond `BatchProcess`.
- R3's test fails on `LeanRunClient.request` (`p.getInputStream().transferTo`, `frontend/verify`) and on `M5-T7d`'s `runVectors` (`readAllBytes`, `frontend/conformance`). It passes only once they go through R1 or R2, or are allowed by name.
- 22.3's "No other branch changes a source that reads a child" is true only once these are counted.

*Repair:* name them in 22.3's `M5-T7d` bullet and in the plan's "Merges beside it". Say which form stands at the second merge: `M5-T7d`'s framed identity in place of R2's `lake --version`, or R2 over its reply. Say also whether R2's error or `M5-T7d`'s unstored `FAIL` stands for the vectors. And let R3's census test allow `LeanRunClient` by name, with its framing as the reason, or route it through R2.

**F4 (round 16; the list 22.4, wording). B5's "exactly when" drops one of the second way's three clauses for this JVM. Three smaller items.**
- **B5.** The text's second way reads *The JVM* for this JVM in three parts: "each instruction, … means on this JVM what the JVMS for SE 21 says, …; where that JVMS leaves the JVM a choice, this JVM makes one that the pinned JVM can make; **and it stores a `byte`, `short` or `char` field as *The JVM* says**". B5 has the first two, and "the other standing conditions" cannot hold the third, since B5 restates *The JVM* without it.
  - The clause is not idle. For such a field "the JVMS names no narrowing" (`assumptions.md` section 2, `in_range`, *Fields*). The pinned HotSpot keeps the low bits: 300 stored into a `byte` field reads back as 44.
  - So a JVM that keeps the whole `int` implements the JVMS and is inside A by B5's words, and the model's 44 disagrees with it. The text puts it outside A.
  - That is the unsafe direction for a reader of the list alone. I missed it in round 15, and 20.5's item 5, which 22.4 names as B5's detail, has the same short form.
  - *Repair:* "…, where that JVMS leaves a choice, it makes one that the pinned JVM can make, and it stores a `byte`, `short` or `char` field by keeping its low-order bits, as the pinned JVM does, …".
- **C2**, its second clause: "another image runs only after a person adds its hash". C7 lets another image run with no hash added, so the clause needs C5's qualification as much as the first does. *Repair:* "…, but as C5 says, another image runs only after a person adds its hash".
- **A6** drops the text's "In v0.1" from "no model's code meets such a check". The text bounds that claim to the models of v0.1; a later version's models are not covered by it. *Repair:* "in v0.1 no model's code meets such a check".
- **C12** leaves out the round-16 text's new clause: "a conformance batch makes none after its fourth failure: it marks the rows left as not run, which is never a pass". No item has it, though the list says it is complete. *Repair:* add it to C12, or to C17.

## 5. The observations (none holding the round)

- **O1. Some of P2's cases cannot be red at `5595469b` unless the plant checks that the error names a cut line.**
  - The old reader also ends these in an error: a `shape` or `prepare` reply cut inside "ok" (`!reply.equals("ok")`), a `generate` reply or a `call` outcome cut inside its text (not of the format), and a `check` reply cut inside its outcome (round 15's `n` = 32,760).
  - The plan's "Red where the old reader takes the cut bytes as a reply" fits all of these too: the old reader takes them, and then refuses them.
  - R1's error is "a `JvmRunException` that names a cut line". A plant that checks for that error is red in every case. One that checks for "the runner's error" is green in these cases at both ends.
- **O2. 21.4's "superseded" note** says that "C2, C5, C12, D1, B5, B8 and B12 claimed more than the text". B8 claimed less (round 15's F3). 22.1 has it right.
- **O3. `M5-mutdeep-f2` moved** from `ba68962f`, which 22.3 read, to `80360f6e`. The new commits classify the checkout's repository, `TestReads.judge` and `kind` take its two directories, and they change no reader of a child. The routed note stands.
- **O4. P4 depends on `lake` being found on the `PATH`.** On `5595469b`, `Harness.capture` and `Fingerprints.capture` run `lake` by name in the parent's environment, which is what P4's stand-in needs. After `M5-T7d`'s form (F3) there is no `lake` on the `PATH` to plant, and P4 would plant the entry point instead.

## 6. For the person

- **My round-15 items are answered or placed** as section 22 says (§1). F1 is answered by your "Fix the runner", and the signal sentence now states what the fixed runner does.
- **Four findings, none a soundness gap.** No execution moves across A.
  - **F1, in the promise:** the text says that only two places are known where the second way adds scope, and that a deep recursion is not one. But the pinned JVM's stack and heap stop where its process can map no more. An accepted `depth(long n)` on 2^43, and an accepted `grid(int n)` on 2^23, have no execution in A on the pinned JVM (measured limits). A wording repair.
  - **F2, in part 7:** the fixed reader still trusts every `\n`, and the worker's error reply can hold one. That happens for an accepted method whose class's initializer throws an `Error` with a multi-line message (measured). The worker's later replies then answer earlier requests. The differential run loses the rest of the unit's evidence to errors, and the runner can store one call's outcome for another (measured). The JVM's own warnings, which go to the same output, do the same. Three repairs; the first is the class's.
  - **F3, in part 7's census:** `M5-T7d` rewrites three of the class's four members. Its forms hold, but 22.3 and the plan's merge note name only `BatchProcess`, and part 7's census test would fail at the second merge.
  - **F4, in your list (22.4):** B5 drops the second way's clause on `byte`, `short` and `char` fields under "exactly when". Smaller: C2's second clause, A6's "In v0.1", and C12 with no fourth-failure clause.
- **What held.** The signal sentence for the fixed runner, but for F2's shift. N31's second place, which meets the second way, and B12's "an array" for every element type (measured). The census on `main`, the stored results and the route. The plants, but for O1. The rest of 22.4.
- The disposition is yours. The second opinion of round 16 (`promise-v4-second-r16.md`) follows.

## Appendix: the probes

All under `build/p1-r16-review/` (git-ignored), on the pinned JDK, in this container, one JVM at a time.

**Accepted or not** (`accept/`, the copy's `bin/achates extract --compiler=javac --classpath=fx --entry=<id>`, then `check`):
```
p.A#allocate(I)[B   ACCEPTED  [clinit_ok, no_stack_overflow, no_oom]
p.A#grid(I)[[J      ACCEPTED  [clinit_ok, no_stack_overflow, no_oom]
p.A#depth(J)J       ACCEPTED  [clinit_ok, no_stack_overflow, no_oom]
p.E#f(I)I           REJECTED  MUTABLE_STATIC (it reads the static that its initializer would set)
p.E2#g(I)I          ACCEPTED  [clinit_ok, no_stack_overflow, no_oom]
```
`E2`: `static { if (Boolean.TRUE) throw new AssertionError("first line\nsecond line\nthird line"); }  public static int g(int x) { return x + 1; }`.

**The shift** (`frame/`, `Frame16b <class dir> <store>`: one `JvmRunner(new MemoCache(store))`, heap-checked calls, timeout 20 s; then a fresh runner on the same store; then a control runner on its own store):
```
p.E2#g(I)I [1] -> JvmRunException: class p.E2 failed to load or initialize: java.lang.AssertionError: first line
p.K#id(I)I [10] -> JvmRunException: second line
p.K#id(I)I [11] -> JvmRunException: third line
p.K#id(I)I [12] -> JvmRunException: the worker wrote a line that is not an outcome of (I)I: syntax: unexpected character 'o' at column 1
p.K#id(I)I [13, 14] -> JvmRunException: the worker wrote a line that is not an outcome of (I)I: syntax: unexpected character 'o' at column 1
p.K#id(I)I [15, 16] -> [{"v":"achates-value/0.1","ok":12,"post":[]}, {"v":"achates-value/0.1","ok":13,"post":[]}] cached=false
p.K#id(I)I [15, 16] -> [ … "ok":12 …, … "ok":13 … ] cached=true
workers started: 1
a later runner on the same store: p.K#id(I)I [15, 16] -> [ … "ok":12 …, … "ok":13 … ] cached=true;  workers started: 0
control (no E2 first, own store): p.K#id(I)I [15, 16] -> [ … "ok":15 …, … "ok":16 … ] cached=false
```
(`Frame16`, the same with `p.E#f`, gives the same lines.)

**The places** (`places/`, `-XX:+UseSerialGC`):
```
Limits16 arrays (-Xmx64m): byte, boolean, char, int, long, Object:
  [MAX-1] OutOfMemoryError: Requested array size exceeds VM limit;  [MAX-2] OutOfMemoryError: Java heap space
Limits16 stack <bytes> (new Thread(null, r, "deep", bytes).start()):
  2^30 started; 2^36 started; 2^37, 2^40, 2^46, 2^47, 2^48: OutOfMemoryError: unable to create native thread
Depth16 268435456: 13013350 levels (20 bytes a level), then 16770698 levels (16 bytes a level) twice
java -Xmx<size> -version: 64g, 1t start; 100t, 127t, 128t, 200t: Could not reserve enough space for … object heap
/proc/cpuinfo: address sizes 46 bits physical, 48 bits virtual; no la57.  MemTotal 65520488 kB, SwapTotal 2097148 kB, overcommit 0
```

**The JVM's own warning** (`ul/one.sh <limit> <label>`: `ulimit -S -u <limit>; exec java -Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:off -XX:+DisableAttachMechanism -cp ul Busy > out 2> err`):
```
limit 200, 400, 800, 900 to 969: out = [0.001s][warning][os,thread] Failed to start thread "VM Periodic Task Thread" - pthread_create failed (EAGAIN) … (the JVM does not start)
limit 970 and above: out = protocol line 1|protocol line 2 1|
-Xlog:jit+thread=debug (no limit): [0.020s] Added compiler thread C1 CompilerThread1 …, before "protocol line 1"
```
In each run with a refused thread, the warning is in standard output, not in standard error.

**The census** (`git grep` of `getInputStream()`, `inputReader(`, `getErrorStream()`, `errorReader(` and `inheritIO` in every main source on `main`; and, for each branch, the files that `git diff <merge base> <branch>` changes and that start or read a child):
```
C1-codecache-f1 20eb0c66: KotlinServer (framed)
M4-T10 d12a7873: Git, BatchProcess, Harness, Listing, RuntimeKey, RunCatalog (status-gated)
M5-T7d 0cd942df: LeanBuild, MutateCommand, RunCommand, BatchProcess, Harness (leanIdentity, runVectors), Fingerprints (leanIdentity),
                 LeanRunClient, GateSupervisor, RunCatalog, scripts/lean-runner/*.java
M5-mutdeep-f2 80360f6e: LeanBuild, MutateCommand, DomainPlatform, DomainProbe, NativeTraceProbe, RunCatalog (since ba68962f: a test, TestReads)
M6-P1-f1 5595469b: BatchProcess, Harness, Fingerprints, Worker, EvidenceJvm (launch only; reading code as on main)
C1-host-depth, M5-timedcalls-f1, M6-F1, M6-F2, M6-F4, M6-F5, M6-T1a, M6-T2a, M6-T3a, M6-T4a, M6-T5: none
```

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
