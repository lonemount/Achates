status: reviewed, round 20 (promise package v4 after round 20's revision at `bebe3c3d`, the person's answer that the pinned JDK is one build. The reviewer neither approves nor rejects. My round-19 F1, F2, O1 and O2 are answered as section 26 says. **Two findings, neither a soundness gap in the text; no execution moves across A in the unsound direction by the text.** **F1, in the promise (*The JVM*), with B13 and C2:** the definition says that the pinned JDK is "the image for Linux on x64 of the release … whose bytes `[java]`'s `image` pins". The release's own image for Linux on x64 does not have those bytes. I took its JDK archive as the release publishes it (its checksum matches the release's own) and hashed it with the runner's own code (`JdkImage` at `b41dd0fd`): `41a7f4f4…`, against the pin `f1926dd8…`. The archive holds `lib/src.zip`, the JDK's sources, which the container's install removed and no JVM reads. Without that file the archive hashes to the pin exactly. So, by the bullet's own last sentence, the release's own Linux x64 image is another JVM, while its first sentence names it as the pinned JDK. The two readings differ on executions there (the bytes reading is wider, by the first way) and on documents written there (the bytes reading gives them no claim). Both are sound. After the runner task, `achates` refuses that image. **F2, in the list (B13):** B13's "in practice" says that on Windows an accepted method's execution is inside A when the pinned JVM agrees with it, or when that build's classes are the pinned build's by content and its native methods do what the pinned build's do. That drops B5's own conditions from both ways, and the other standing conditions from the second. Read alone, it puts inside A an execution during which a debugger writes a frame and the result disagrees with the model; the text puts it outside. **Held:** the places that stay (re-measured on the pinned build); nothing removed carried a claim that the text still needs; no JVM is left that is neither the pinned one nor another; 26.4 for the vectors and the identity (read at `b41dd0fd`); nothing that M6-P1-f1 builds or tests changes; B13's "Corrects v2, both ways" (each direction sound; v2's words read on `main`); B5, B8, B9, B12, C2, D4 and D5 as changed, the rest word for word. Three observations.)

# Promise package v4, round 20: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 20's revision, `bebe3c3d`; round 19 read `a6bcb585` at `13c7899c`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

No `achates` process ran, and no probe used a store. The probe JVMs ran with `ACHATES_CACHE` set to `build/p1-r20-review/scratch/cache`. The hook's `make t0` runs with the container's own `ACHATES_CACHE`; I did not override it. I changed nothing on any branch, and nothing in the installed image. I read `M6-P1-f1` at `b41dd0fd`; its head `dfcb3b6d` adds only gate records (`git diff --stat`). I ran only `b41dd0fd`'s `JdkImage`, from round 19's `git archive` copy under `build/p1-r19-review/f1`.

**Read:**
- my round 19 (`docs/reviews/promise-v4-r19.md`);
- round 20's change to the promise, word by word (`git diff --word-diff 70dea42d HEAD -- docs/promise/`):
  - `assumptions.md` section 3: *The JVM*; *Another JVM*'s first sentence; the first kind's parenthesis, the second kind and the thread-stack sentence in *What they rest on, and what they cover*;
  - `soundness.md` section 1 (*The JVM that `achates extract` runs on*) and section 7 (*What no run exercises*);
- `docs/notes/promise-v4-summary.md`:
  - section 26 with its appendix;
  - the round-20 marks in 12.8, 13.6, 20.5, 24.9 and 25.2 to 25.5;
  - section 7's round-20 lines;
- decision "M6-P1, round 20", and its marks on decision "M6-P1, round 7" (item 7) and on decision "M6-P1, round 19" (items 1, 3 and 4, and one of its other forms);
- `plan/M6-tasks.md`, "M6-P1-f1, amended at round 8", *The pin*, with its round-20 mark;
- on `main`: v2's *The JVM* and standing condition 2, and `versions.toml`'s `[java]` (`jdk`, `vendor`);
- the rest of standing condition 2 as it stands (*With the default options and system properties*), for what still reads the pinned JDK as more than one build.

**Read on the runner task's branch, not changed** (`b41dd0fd`):
- `versions.toml`'s `[java]` (`image = "f1926dd8…"`, one value);
- `JdkImage`: `hash`, `hashLeaves`, `collect`, `checkedTool` and `pin` ("the sole pin");
- `ChildOutput.read`;
- `conformance.Harness`: `leanIdentity`, `capture`, `runVectors`, `vectorsClosing`.

**Read in the JDK's source** (the release's tag `jdk-21.0.12.1+1` of `adoptium/jdk21u`): `src/java.base/unix/native/libjava/java_props_md.c` and `jdk/internal/util/SystemProps.java`.

**Probes** (`build/p1-r20-review/`), on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`), in this container, one JVM at a time with `-XX:ActiveProcessorCount=1`:
- `rel/`: the release's own archives for the JDK on Linux x64, the JRE on Linux x64 and the JDK on Windows x64, each checked against the release's own `.sha256.txt`, and unpacked:
  - `cmp.py`, file by file against `/opt/java/openjdk`;
  - `hashes.txt`, the runner's tree hash of each;
  - `cmpmods.py`, the classes of `java.base` on the Linux x64 and Windows x64 builds, extracted from each `lib/modules` by the pinned `jimage`;
- `ls/`: the line separator's default under four environments;
- `places/`: round 19's `Len.java` again (`long[]` and `Object[]` of `3 · 2^29`, `MAX_VALUE - 2` and `MAX_VALUE - 1`, and `grid(3 · 2^29)`, under four settings).

## 1. Round 19's items, against round 20's answers

| # (round 19) | Where section 26 says it went | Checked |
|---|---|---|
| **F1** (the thread-stack sentence names the system as the only bound; false on the Windows builds) | 26.1; 26.2 row 4; 26.3; decision item 3; B12 | **Answered.** The sentence is gone from the text, with its measurements, and from B12. Decision round 19's item 3 and 25.3 are marked. Nothing left in the text needs it (§3(a)) |
| **F2** (25.4 says a Lean child's own standard-error line is never part of a key; for the identity it is) | 26.1; 26.2 row 6; 26.4; decision item 5; the marks on 25.4, 24.9 and decision round 19's item 4 | **Answered.** 26.4 says it of the vectors only, and says that for the identity such a line is taken into the identity and the key, a result missed, never a value. That is what `b41dd0fd` does (§3(b)). The three marks say the same |
| **O1** (B12's `MAX_VALUE - 2` without `byte[]` and the default settings) | 26.2 row 5; decision item 4; B12 | **Answered by removal**, from the text's parenthesis and from B12. The first kind keeps its refusals of `MAX_VALUE - 1` under three heaps, and the message shows they are by length (re-measured, §3(a)) |
| **O2** (the 128 TiB reservation, measured on x86-64, read for every 48-bit build) | 26.2 row 3; decision item 2; B12 | **Answered by removal**: the 48-bit place goes, with its reservation |

## 2. The property

> **"The pinned JDK" names one image, the one whose bytes the runner checks, and the text's description of it is true of that image. Every other JVM is another JVM, and no sentence still reads the pinned JDK as more than one build. Each place that the passage keeps is one where the pinned build has no execution in A, by the kind that the text names. Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. The notes say what R2 establishes, no more and no less.**

For the list the person approves:

> **Each item of 26.5 says what the text says, no more and no less, and keeps every qualification that limits its scope. It is marked "Corrects v2" exactly when it changes what v2 says about the methods that Achates accepts today, and each direction that it names is sound.**

## 3. What I attacked, and what held

### (a) The one-build definition, and the passage read for one build

**What the definition names.** The pin is one value, and the runner's check has one pin (`JdkImage.pin`, "the sole pin"). The hash covers each leaf of the home, following links, but a name that ends in `.jsa`; for each leaf, its relative path and the SHA-256 of its bytes (`hash`, `hashLeaves`). No owner, mode or time enters it. So "an image whose bytes, so hashed, differ from the pin" is decided by the files' paths and bytes alone. **The description of the image does not fit the pin (F1):**
- The release's own JDK archive for Linux on x64, unpacked as published, differs from `/opt/java/openjdk` in two files only:
  - `lib/src.zip` (53,599,217 bytes), which the archive holds and the container's install removed;
  - `lib/server/classes.jsa`, which the container dumped again (the hash skips it).
- Its tree hash is `41a7f4f4…`, not the pin. The same archive without `lib/src.zip` hashes to the pin exactly.
- The release's JRE image for Linux on x64 is a second image of the release whose `release` file names `Linux`, `x86_64` and `gnu`. It says `IMAGE_TYPE="JRE"`, and its `libjvm.so` has other bytes. Only the hash tells it from the JDK image.

**No JVM is neither the pinned one nor another.** *Another JVM*: "a JVM other than the pinned one is any other". I tried the pinned launcher with another `libjvm.so` (`-XXaltjvm`). That is another JVM by "any other". The tool's own check at `b41dd0fd` reads the mapped `libjvm.so` from `/proc/self/maps`, not only `/proc/self/exe`, and stops on a mismatch (`checkedTool`; read, not run). The one JVM that the text makes both is the release's own Linux x64 image of F1: the pinned one by the description, and another JVM by its bytes.

**No reading moves an execution across A in the unsound direction.** Where the two readings of F1 differ, both are sound (F1). Otherwise, round 20 moves the release's other builds from the pinned JVM's conditions to *Another JVM*'s:
- narrower, where a class or a native method of that build does otherwise and the end differs from every pinned execution in A;
- wider, by the first way, which v2 did not have for them.

I measured how far the builds differ in their classes. Of the 7,403 classes of `java.base` that the Linux x64 and Windows x64 builds both hold, 7,349 have the same bytes, among them `Object`, `Integer`, `Throwable`, `System` and `java.io.File`. 54 have other bytes (`DefaultFileSystem`, `ProcessImpl`, `ClassLoaderHelper`, …). 171 classes are on Linux only (`UnixFileSystem`) and 145 on Windows only (`WinNTFileSystem`). So the second way's "by content" holds there for an activation whose set avoids those classes, as the text and 26.8 expect.

**What still reads the pinned JDK as more than one build.** One parenthesis of standing condition 2 lists the line separator among the defaults that "can differ from one machine to another". On the one build it cannot (O1; harmless). Every other sentence that names a platform, a build or a machine reads for one build. That includes `soundness.md` sections 1 and 7, which round 20 changed; section 1 has a small "or" (O3).

**The places that stay**, each re-measured on the pinned build (`places/len.log`):
- *The first kind* (the pinned JVM's limit on an array's length): `long[]` and `Object[]` of `MAX_VALUE - 1` are refused by length ("Requested array size exceeds VM limit") under four settings. `len` and `allocate` on `MAX_VALUE - 1` stay places of that kind.
- *The second kind* (what the process can map): the pinned build is x86-64 (*The JVM*: `x86_64`). So its process maps at most 2^64 bytes, and `grid(3 · 2^29)` asks for 9 · 2^61. Each of its arrays is refused for want of heap ("Java heap space"), not by length, under the same four settings.

**Nothing removed carried a claim that the text still needs:**
- The 64-bit premise now rests on *The JVM*, not on the list of twelve builds.
- The first kind's parenthesis keeps the refusals' message, which shows they are by length, without the `-Xmx5g` measurement.
- The recursion sentence compares a depth with what "its process can map". That bounds every thread's stack, so "no recursion is named" holds without the thread-stack sentence. B12's short form lost that comparison (O2).
- The 48-bit place named a place only on some machines. The one that stays is a place on the pinned build on any machine.

### (b) What 26.4 says R2 establishes, and the runner task

**The vectors** (`runVectors` at `b41dd0fd`): `out.lines()` counts every line before the closing record, a blank one too, as a failure line. Their count must equal the record's `<b>`, and a second closing record is an error. A line after the record leaves `ChildOutput.read`'s literal last line without the record, and that is an error too. So a line that the child's own writers add is an error, as 26.4 says. A stray write without a newline breaks a line or the record: either an error or a failing row, never a pass.

**The identity** (`capture`): `ChildOutput.read` asks for status 0, an output ending in `\n`, and a nonblank literal last line (the text between the last two `\n`). It returns the whole output, which `leanIdentity` puts after the toolchain's text. So 26.4's "a nonblank last line" is exact, and a trailing blank line is an error. A line of the child's own standard error, before or after `lake`'s line, is taken into the identity and the key (my round-19 measurement). Since the toolchain's text and the version line stay in the identity, no added line can make one toolchain's identity equal another's. So "a stored result missed and computed again, never a value" holds.

**Nothing that M6-P1-f1 builds or tests changes.** The plan's diff is one mark on *The pin*, which already says "as the project's container installs it" and "another install has another hash". The code has one pin, and `dfcb3b6d` adds only gate records. F1's wording repair changes nothing there either. Its other repair, if the person wants the release's archive accepted, would: the hash would skip `lib/src.zip` as it skips the archives. The pin's value would stay `f1926dd8…` (measured), but it is a change of the runner task.

### (c) The list 26.5

**What changed.** Against 25.5: B13 is new, and exactly B5, B8, B9, B12, C2, D4 and D5 differ; every other item and heading is word for word (`items.py`).

**B13's "Corrects v2, both ways"** (checked on `main`). v2's *The JVM* admits "a JVM that implements the JVMS for Java SE 21". Its standing condition 2 binds each method to "the versions that `versions.toml` pins". v2's `[java]` names `jdk` and `vendor` only. So, read as rounds 6 and 7 read it, a JDK method on another build that behaved as that build's own met it.
- **Narrower**: an execution on another build whose class or native method does otherwise, so that it ends otherwise than every pinned execution in A, is now outside A. That is the safe direction. Item 9 also names "the JVM's own steps", which B13 omits (F2's last paragraph).
- **Wider**: by the first way, an execution that breaks a standing condition but agrees with a pinned execution in A is now inside A. That is sound, since that pinned execution agrees with the model.
- If v2 is read the other way (the reference as on the evidence's platform), B13 changes nothing there, which is also safe.

The mark is right.

**The other changed items:**
- **B5**, **B8** and **B9** add the builds and B13 as the text does.
- **B12** says what the passage now says, but for "runs out of stack" (O2).
- **C2** and **B13** carry F1's description: "Temurin `21.0.12.1+1`'s build for Linux on x64, whose bytes `versions.toml` pins".
- **D4** records the answer.
- **D5**'s forty reviews over twenty rounds is right.

**What the person confirms and 26.5 leaves out**, F1's consequences:
- The release's own Linux x64 archive, unpacked as published, is another image.
- An execution there is on another JVM, and a document that `achates extract` wrote there has no claim.
- `achates` refuses that image unless its `lib/src.zip` is removed.

## 4. The findings

**F1 (round 20; the promise, wording, not a soundness gap). *The JVM* names the pinned JDK as "the image for Linux on x64 of the release … whose bytes `[java]`'s `image` pins". The release's own image for Linux on x64 does not have the pinned bytes. The pinned bytes are those of the container's install, which removed the release's `lib/src.zip`. So the bullet's last sentence makes the release's own image another JVM, while its first sentence names it as the pinned JDK.**

*Where.*
- `assumptions.md` section 3, *The JVM*: "The pinned JDK is one build: the image for Linux on x64 of the release that `[java]` names by its vendor and its version (`vendor`, `jdk`; the image's `release` file names `Linux`, `x86_64` and the GNU C library), whose bytes `[java]`'s `image` pins (…)". Then: "… or of an image whose bytes, so hashed, differ from the pin, is another JVM".
- `soundness.md` section 1: "running on the pinned JDK, the one build that `assumptions.md` section 3 names".
- 26.5: B13 ("one image: Temurin `21.0.12.1+1`'s build for Linux on x64, whose bytes `versions.toml` pins and `achates` checks") and C2 ("the one build of B13").
- 26.6's item 9; 26.2's row 1; the round-20 mark in 12.8; decision round 20's item 1.
- Against them:
  - 26.3 ("Temurin `21.0.12.1+1`'s build for Linux on x64, as the project's container installs it");
  - the plan's *The pin* ("the pinned JDK's home as the project's container installs it (`/opt/java/openjdk`) … another install, has another hash");
  - the person's own words, which name the image by the runner's check ("the Linux x64 image of Temurin 21.0.12.1+1 that the runner checks by its bytes").

*Measured* (`rel/`; the release `jdk-21.0.12.1+1` of `adoptium/temurin21-binaries`):
```
OpenJDK21U-jdk_x64_linux_hotspot_21.0.12.1_1.tar.gz   sha256 ce79869e… = the release's .sha256.txt
unpacked, against /opt/java/openjdk (paths, bytes, link texts):
  only in the release's archive: lib/src.zip (53,599,217 bytes)
  other bytes:                   lib/server/classes.jsa (the container's was dumped again; the hash skips *.jsa)
  everything else the same, libjvm.so and lib/modules among it
JdkImage.hash (b41dd0fd), the runner's own code:
  /opt/java/openjdk                          f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e  = [java] image
  the release's archive, unpacked            41a7f4f466a633a541465f9e3f4ebfc5f22c00576ab208e9979059fddc9a425c
  the same without lib/src.zip               f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e
OpenJDK21U-jre_x64_linux_hotspot_21.0.12.1_1.tar.gz   release file: OS_NAME="Linux" OS_ARCH="x86_64" LIBC="gnu" IMAGE_TYPE="JRE"; libjvm.so other bytes
```
The release's Windows x64 archive holds a `lib/src.zip` too: the release ships its sources in each JDK image.

*What the two readings change.*
- *An execution on the release's own image*, unpacked as published. By the description, it runs on the pinned JVM, and each standing condition binds the execution itself. By the bytes, it runs on another JVM: its own conditions hold, and one of the two ways does. Every class and binary there has the pinned bytes, so the second way holds exactly when the standing conditions do. The first way adds an agreeing execution that breaks one of them (B0). So the bytes reading is wider by B0's widening, and both readings are sound.
- *A document written there.* By the description, the claim is about it. By the bytes, it is "a document written on another JVM", which the claim is not about (`soundness.md` section 1, B8). `main`'s Achates extracts there today, and the document equals byte for byte the one that the pinned image gives. Excluding it is safe, but neither the text nor the list says that this is excluded.
- *The tool*, from the runner task on: `achates` refuses that image (the hash differs). A person who installs "the Linux x64 image of Temurin 21.0.12.1+1" from the release is refused unless they remove `lib/src.zip`. B13's "in practice" and C2 do not say so.

*Not a soundness gap.* Both readings are sound, and the runner refuses the image either way.

*Repair (wording).* The person's answer names the image by the runner's check, so name it as the pin does. For example:
- "the release's JDK image for Linux on x64 as the project's container installs it: the release's archive unpacked, without its `lib/src.zip` (the sources, which no JVM reads), whose bytes `[java]`'s `image` pins (…)".
- Take care that "as the container installs it" does not make the container's default archive the JDK's own. That archive was dumped again, and *The platform classes* and B11 keep such an archive's generated classes out. Naming the one file of difference does that.
- The JRE image is then excluded by name ("JDK image").
- B13 and C2 should say the same, and say in practice:
  - the release's archive unpacked as published, with its `lib/src.zip`, is another image;
  - an execution there is on another JVM, where the second way holds by content;
  - a document written there has no claim;
  - `achates` refuses it.

*Or, if the person meant the release's archive as published:* the runner's hash would skip `lib/src.zip` as it skips the class-data-sharing archives. The pin's value stays `f1926dd8…` (measured), but that is a change of what the runner task builds, which round 20 does not make.

**F2 (round 20; the list, B13; not a soundness gap). B13's "in practice" states, as enough for an execution on Windows to be inside A, conditions that drop part of what B5 and the text ask. Read alone, it puts inside A an execution that the text puts outside, and one such execution disagrees with the model.**

*Where.* B13: "on Windows, say, an accepted method's execution is inside A when the pinned JVM agrees with it (B5's first way) or that build's classes are the pinned build's by content and its native methods do what the pinned build's do (the second)". Against it:
- the text's *Another JVM*: "an execution satisfies A exactly when its own conditions hold and one of two ways does"; the second way: "The standing conditions but this bullet, and the condition that `soundness.md` section 5, item 2 states, hold on this execution";
- B0, B5 ("exactly when its own conditions hold (A's words and *The Flight Recorder*)"; the second way "… and the other standing conditions and A3's condition hold on this execution");
- 26.3, which keeps them: "its steps are the JVMS's, its native methods do what the pinned build's do, and the other standing conditions hold on the execution".

*What it drops:*
- from both ways, the execution's own conditions (A's words, *The Flight Recorder*);
- from the second way:
  - each step meaning what the JVMS for SE 21 says, with the choices that the pinned JVM can make;
  - the other standing conditions on this execution;
  - A3's condition.

*Scenario.* An accepted `inc(int x)` (`iload_0`, `iconst_1`, `iadd`, `ireturn`) runs on the Windows x64 build of `21.0.12.1+1`. It calls nothing and runs no native method. `java.lang.Object`'s class file has the same bytes on that build as on the pinned one (measured, `rel/cmpmods.log`). Take an execution whose classes are the pinned build's by content, as B13's second clause asks.
- **A debugger** that the system lets attach writes 99 into `x` before the `iadd`, so `inc(5)` returns 100; the model gives `ok 6`.
  - B13's second clause holds, so B13 says the execution is inside A, which would make the claim say it agrees with `ok 6`.
  - The text puts it outside. The second way asks *Nothing outside the JVMS* of this execution, and the first fails, since no pinned execution in A returns 100.
- **A recording**: the same `inc(5)` under `-XX:StartFlightRecording` returns 6, as the pinned JVM does. B13's first clause says inside; *The Flight Recorder*, which binds on every JVM, says outside.

The text decides (26.5's preamble), so no claim changes. But an item that the person approves says more than the text, in the unsound direction.

*Also in B13.* Its *narrower* clause names "a class or a native method of the JDK … does otherwise". 26.6's item 9 also names "the JVM's own steps", where the second way asks a JVMS choice that the pinned JVM can make.

*Repair (wording).* Write B13's example as 26.3 has it: "inside A when its own conditions hold (A's words, the Flight Recorder) and one of B5's ways does: the pinned JVM agrees with it, or that build's classes are the pinned build's by content, its steps the JVMS's, its native methods do what the pinned build's do, and the other standing conditions hold on the execution". Or point to B5 without restating it. Add "or the JVM's own steps" to its narrower clause, as item 9 has it.

## 5. The observations (not holding the round)

- **O1. The line separator, read for more than one build.** Standing condition 2, *With the default options and system properties*: "It takes some of them from the run's environment and platform (a locale, a time zone, the line separator, the working directory, the processors and the memory that it may use), so they can differ from one machine to another".
  - On the one build, the line separator's default is fixed by the build's own code: `sprops.line_separator = "\n"` (`java_props_md.c` line 538, the Unix source that the Linux build compiles, at the release's tag).
  - It is the same whatever the environment: measured under four environments, `\u000a` each time, while the time zone follows `TZ` (`ls/ls.log`).
  - It differed only between builds (the Windows build's is `"\r\n"`), which were the pinned JDK until round 20. This is the one place where I found the text still reading the pinned JDK as more than one build.
  - Harmless: no v0.1 model reads it, and "the reference is the same on every machine" holds.
  - Fix: drop "the line separator" from the list, or say that on the pinned build it is `\n`.
- **O2. B12's "runs out of stack".** B12 says "no depth that fits in a `long` is named at which every pinned execution runs out of stack, since no lower bound … is established that is large enough to name one". The text says "needs more stack than its process can map".
  - The sentence that said why one thread's stack is not the measure (a thread made with a larger stack holds a deeper recursion) is gone from both. So B12's "large enough" now has no measure, and a reader may take the evidence's 1 MiB thread as one.
  - Fix: use the text's words.
- **O3. `soundness.md` section 1's new "or".** "A document written on another JVM (on the pinned release's build for another platform, or by a build of Achates from before that check, say) is not one that the claim is about".
  - The "or" makes "by a build of Achates from before that check" read as a second way of being written on another JVM. B8 says that such a build's document from the pinned JDK keeps the claim.
  - A build after the check stops on another platform's build, so the two examples are one: "on the pinned release's build for another platform, by a build of Achates from before that check, say".
  - The misreading errs in the safe direction (it drops a claim).

## 6. For the person

- **My round-19 items are answered** as section 26 says (§1):
  - the thread-stack sentence, the measured `MAX_VALUE - 2` and the 48-bit place are gone;
  - 26.4 says exactly what the runner's check of a whole output establishes for the vectors and for the Lean identity.
- **Two findings, neither a soundness gap:**
  - **F1, in the promise:** the image that the definition names, "the image for Linux on x64 of the release", is not the image whose bytes the runner pins.
    - The release's own archive holds `lib/src.zip`, which the project's container removed. The runner's hash of that archive is not the pin, and without that one file it is.
    - So that archive is the pinned JDK by one sentence and another JVM by the next.
    - Read by the bytes, an execution there is admitted more widely, a document written there has no claim, and `achates` refuses it. Neither the text nor B13 says so.
    - Name the image as the pin does (the release's JDK archive without its `lib/src.zip`), and say what happens to the archive as published. Or, if you meant the archive as published, the runner's hash would have to skip that file.
  - **F2, in the list:** B13's example of what is inside A on Windows drops the execution's own conditions and, for the second way, the other standing conditions. Read alone, it puts inside A an execution during which a debugger changes the result. The text puts it outside. Say it as 26.3 does.
- **What held:**
  - the places that stay (re-measured);
  - nothing removed that the text still needs;
  - no JVM left that is neither the pinned one nor another;
  - 26.4 for both outputs;
  - nothing for the runner task;
  - B13's "Corrects v2, both ways" (each direction sound);
  - the other changed items, and the rest of 26.5 word for word.
- **Three observations:** O1, the line separator, still read for more than one build; O2, B12's "runs out of stack"; O3, the "or" in `soundness.md` section 1.
- The disposition is yours. The second opinion of round 20 (`promise-v4-second-r20.md`) follows, read independently of this.

## Appendix: the probes

All under `build/p1-r20-review/` (git-ignored), in this container, one JVM at a time.

**The release's images** (`rel/`; `https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/…`, each checked against its `.sha256.txt`):
- `OpenJDK21U-jdk_x64_linux_hotspot_21.0.12.1_1.tar.gz` (`ce79869e…`), unpacked with `--no-same-owner`;
- `OpenJDK21U-jre_x64_linux_hotspot_21.0.12.1_1.tar.gz` (`24131497…`);
- `OpenJDK21U-jdk_x64_windows_hotspot_21.0.12.1_1.zip` (`f9d6e191…`), only `lib/modules` and `release` unpacked.

`cmp.py` walks each tree without following links (a link by its text, a file by its SHA-256). `hashes.txt` comes from `java -cp <verify, jvmrun and value jars of b41dd0fd> achates.verify.JdkImage <home>`: the pin's own command, from round 19's scratch copy, with `ACHATES_CACHE` set to the scratch directory. `cmpmods.log` comes from the pinned `jimage extract` of each `lib/modules`:
```
java.base linux 7574 windows 7548 both 7403 same bytes 7349 other bytes 54 linux only 171 windows only 145
   java/lang/Object, Integer, Throwable, System, java/io/File, FileSystem: same bytes
   linux only: UnixFileSystem, ProcessEnvironment$StringEntry…   windows only: WinNTFileSystem, ProcessEnvironment$CheckedEntry…
   other bytes: DefaultFileSystem, ProcessBuilder, ProcessEnvironment, ProcessImpl, ClassLoaderHelper, FileSystems$DefaultFileSystemHolder, …
```

**The line separator** (`ls/`, `Ls.java` under `env -i` with each environment, `-Xshare:off`):
```
LANG=C.UTF-8 TZ=UTC                                  line.separator=\u000a user.timezone=UTC
LANG=tr_TR.UTF-8 LC_ALL=tr_TR.UTF-8 TZ=Asia/Tokyo    line.separator=\u000a user.timezone=Asia/Tokyo
LANG=de_DE TZ=America/New_York                       line.separator=\u000a user.timezone=America/New_York
LANG= LC_ALL= TZ=                                    line.separator=\u000a user.timezone=Etc/UTC
```

**The places** (`places/len.log`, `-Xmx64m -XX:+UseSerialGC`):
```
                                       long[3*2^29]  Object[3*2^29]  [MAX-2]                                  [MAX-1]                                  grid(3*2^29)
defaults                               heap space    heap space      heap space                               "Requested array size exceeds VM limit"  heap space
-XX:-UseCompressedClassPointers        heap space    heap space      "Requested array size exceeds VM limit"  the same                                 heap space
-XX:ObjectAlignmentInBytes=256         heap space    heap space      "Requested array size exceeds VM limit"  the same                                 heap space
both                                   heap space    heap space      "Requested array size exceeds VM limit"  the same                                 heap space
```

**The list** (`items.py`): 26.5 against 25.5, item by item and word by word.

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
