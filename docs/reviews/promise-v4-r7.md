status: reviewed, round 7 (promise package v4 after its revision at `HEAD`, round 7's four answers written in: the reviewer neither approves nor rejects; my round-6 **F1** to **F4** and observations **O2** to **O5** are answered as the summary's section 13 says, and my round-6 **O1** was wrong — the pinned JVM's stack is not capped at 1 GB: a thread made with a larger stack holds a deeper recursion (measured) — and round 7 built an example on it; four findings for the person: **F1** `soundness.md` 3.1 restates the second way as "the classes … are the pinned versions' by content, on a JVM whose steps mean what the JVMS for SE 21 says" without standing condition 2, and read so, an accepted `shift(int[] a)` that calls `System.arraycopy`, a native method that no class comparison and no step of the JVMS fixes, is inside A on another SE 21 implementation whose native copies otherwise, and disagrees, where `assumptions.md` keeps it out — one clause settles it, and *One condition for every step* needs the same; **F2** section 5's controlled launch fixes the child's environment but not which program the runner starts: the worker's `java` is the tool JVM's `java.home`, which `JAVA_HOME`, `PATH`, and `-Djava.home` in `JAVA_TOOL_OPTIONS`, `JAVA_OPTS` or `ACHATES_OPTS` choose; a `jlink` image of the pinned JDK reports the pinned version strings and carries an option in its image (measured: `p.K#param` gives `ArrayIndexOutOfBoundsException` through `achates jvm-run` by each route, and through a simulation of the planned construction, where the plan's own plant stays green); `sh` resolves by the caller's `PATH` though the child's environment is cleared (measured); and the store keys the worker's JDK by its version label, so a result made under such an image replays for the pinned JDK (measured in a scratch store); M6-P1-f1's `JAVA_HOME` plant would pass with the channel open; **F3** item 5 of 13.7, and 13.8's question that "still together" answered, describe the widening as "a JVM that v2 did not admit (one whose steps do not all mean what the JVMS says)", but the first way also admits an agreeing execution on a JVM of an earlier Java SE version, which v2 excluded whole and *Another JVM*'s list does not name, and, on a JVM that v2 admitted, an agreeing execution that breaks a standing condition; **F4** the different scope's example ("a recursion deeper than the pinned JVM's stack can hold (its `-Xss` stops at 1 GB) … by the second alone") and item 5's narrowing by "a deep recursion on a JVM whose classes differ" rest on my O1; held: under *The first way*'s one reading, no execution on another JVM inside A disagrees with the model; no reading of the second way's terms in `assumptions.md` admits one; the census of launchers; the working directory's settings files; no default property that a model reads)

# Promise package v4, round 7: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 7's revision; `git log --oneline -1`: `168e144e`; round 6 read `51500667` at `db6be00d`, round 5 `3bf44e3c` at `1c8db4b0`, round 4 `af4061c0` at `40629f1e`, round 3 `92a5a56d` at `3cf0ec74`, round 2 `910eba7a` at `d05b54c0`, round 1 `db9ab030` at `7db7041b`), as the promise-package section of `agents/reviewer.md` says. The reviewer neither approves nor rejects; the person decides. No fixture is filed, no review set ran as a record and `make gate` was not run (the brief: probes of seconds in `build/`). One probe wrote one entry into the shared memo store by mistake; it was removed within a minute (appendix, *The store*).

Read: `docs/reviews/promise-v4.md` and `promise-v4-r2.md` to `promise-v4-r6.md` (my rounds 1 to 6); `git diff 51500667 HEAD -- docs/promise/` (round 7's change, word by word) and `git diff main...HEAD -- docs/promise/` (all of v4), with `assumptions.md` section 3 (standing conditions 1 and 2 whole, "Two kinds of condition", "An execution satisfies A") and section 5, `soundness.md` sections 2, 3.1, 3.2 and 7, and `same-behavior.md` section 3, each read in full around the hunks; `docs/notes/promise-v4-summary.md` section 13 (13.1 to 13.10 and its appendix), then section 12; decisions "M6-P1, round 6, the person's answers" and "M6-P1, round 7" (`docs/decisions.md`); `plan/M6-tasks.md`, section *M6-P1-f1*. For section 5 and the task: `frontend/jvmrun/.../Worker.java` and `JvmRunner.java` (the worker's command and its store key), `frontend/conformance/.../Harness.java` and `BatchProcess.java`, `frontend/cli/.../ConformanceCommand.java` (`--jdk`), `bin/achates` and the installed start script, and every `ProcessBuilder` of `frontend/*/src/main`, `mutation/`, `scripts/*.java`. For the second way: `docs/ir-spec.md` L12, L32 and L38.4 (where the lifter keys on the pinned JVM's behaviour), and `frontend/ir/.../JdkModels.java` (the JDK models). Read with the person's two answers of 2026-10-13, about 22:21, which the brief reports and the architect has not yet recorded: "keep it narrow" (the Flight Recorder) and "still together".

Round 7 changed two files (`git diff --numstat 51500667 HEAD -- docs/promise/`: `assumptions.md` +18/−10, `soundness.md` +3/−3). `assumptions.md` section 3: *The JVM* gains a sentence on a build for another platform; *Another JVM* is rewritten (*Its own conditions*, *The first way*, *The second way*, *One condition for every step*, *What each way decides, and what neither does*, *What they rest on, and what they cover*); *The platform classes* names the Flight Recorder and points to the two ways; standing condition 2 gains the lead of its list, a sentence on an initializer's calls, and *With the default options* defines the defaults and names the initializer's narrowing; "An execution satisfies A" says how each way binds; section 5 gains *The controlled launch* and *What the command line sets*. `soundness.md`: 3.1's standing-conditions bullet and section 7's *What no run exercises*. `same-behavior.md` is unchanged.

Probes (the pinned JDK `21.0.12.1`, `[java] jdk = "21.0.12.1+1"`, `vendor = "Temurin"`, and the install's `kotlin-stdlib-2.4.20.jar`, under `build/p1-r7-review/`, git-ignored, seconds each, one JVM at a time with `-XX:ActiveProcessorCount=1`; output in the appendix):
- `jhome/`: a `jlink` image of the pinned JDK's own `jmods` with `--add-options=-XX:MaxJavaStackTraceDepth=4`; `achates jvm-run --no-cache` on round 6's `p.K#param(I)I` with the image chosen by each route — for F2.
- `construct/`: the planned construction simulated (the child's environment cleared, `LANG=C.UTF-8` and `TZ=UTC` put back, `Worker`'s flags; `BatchProcess.capped`'s `sh` form), under each route and the plan's own plant — for F2.
- `store1/`: a scratch store (`ACHATES_CACHE`), written under the image and read by the pinned JDK — for F2.
- `native/`: `s.S#shift([I)V`, `System.arraycopy(a, 0, a, 1, 2)`, extracted and checked — for F1.
- `xss/`: recursion depth at `-Xss1g` and on a thread made with a 1.5 GB stack; the stack that HotSpot reserves for a thread that asks for 1, 4 and 64 GB — for F4.
- `loads/`: the classes that load around one method on two inputs — observation O2.
- `version/`: a class file of version 66 on the pinned JVM — observation O1.
- `cwd/`: `.hotspotrc` and `.hotspot_compiler` in the working directory — attack (c).

## 1. Round 6's findings and observations, against the revision

All of them are answered, as the summary's section 13 says (13.1 to 13.6), checked sentence by sentence. O1 is answered too, but it was wrong (F4).

| # (round 6) | Where round 7 answers it | Checked |
|---|---|---|
| **F1** ("ends as" defined only by a "so that" clause; 3.1 and 12.2 read it as "ends alike"; `sum(x, x)` in A on another JVM) | *Its own conditions* (A's entry conditions and its words' run conditions bind this execution, "never in place of them"); *The first way* ("ends as this one does: each outcome that the model could give … agrees with both executions or with neither, as `same-behavior.md` section 3 compares …, the unwritten parameters and the shape after a return … included"); "exactly when"; 3.1 "agrees with the same outcomes of the model as this one"; 12.2's line marked superseded, 13.2's line in its place | `sum(x, x)` is out twice: `disjoint(a, b)` on its own entry state, and `ok 2` agrees with the pinned execution and not with this one by 3.1 item 4(a). The first way now has one reading, and under it the claim for this execution is the pinned claim: the pinned execution agrees with the model's one outcome on those values, and this one agrees with the same outcomes. **Answered** |
| **F2** (a comparison by content exists; "No inspection of the other JVM decides it" is false) | *The second way* (content up to the class-file version number and the constant pool's order; equal bytes on another update or vendor of SE 21; *The JVM*, *The platform classes* and standing condition 2 read for that JVM); *What each way decides*; *What they rest on*; "No inspection" removed (`grep`: no hit in `docs/promise/`); 12.4 marked superseded | **Answered.** The way is stated as sufficient, beside the first, as the person chose. Its readings: §4(a) and O1, O3 to O5 |
| **F3** (the workers inherit `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`) | Section 5, *The controlled launch* and *What the command line sets*; M6-P1-f1 | **Answered for the environment.** F2 below: the construction does not fix which `java` it starts |
| **F4** (the Flight Recorder retransforms `Throwable` and `Error`) | *The platform classes*' examples, 3.1, section 7, 13.7 item 1; measured wider (every activation of a program read from class files, under `-XX:StartFlightRecording`) | **Answered.** The wider reach follows from the rule: a stream class whose code ran to load a class in the set is in the set (its third bullet), and the analysed classes are in the set by its first. The person's "keep it narrow" matches the text |
| **O1** (the pinned JVM's `-Xss` stops at 1 GB, so v4 drops another JVM's deeper recursion) | *What they rest on*; 13.3; 13.7 item 5; decision item 4 | **Wrong, mine.** F4 |
| **O2** ("the reference is fixed") | *With the default options*: the defaults defined, "the same on every machine" for the methods that v0.1 models; "fixed" withdrawn | **Answered** |
| **O3** (a build for another platform) | *The JVM*: "its build for another platform is the pinned JDK too; … *that version's own* … is that build's"; section 7 | **Answered** |
| **O4** (which conditions move) | Each way says where the standing conditions and section 5, item 2's condition bind; "An execution satisfies A" | **Answered** |
| **O5** ("the same values") | 3.1: "the same abstracted values" | **Answered** |

## 2. The property

Round 7 states, for a JVM other than the pinned one: an execution is in A exactly when A's entry conditions and its words' run conditions hold on it, and either a pinned execution in A on the same abstracted values agrees with the same outcomes (the first way), or the other standing conditions hold on it, read for its JVM, with the platform classes the pinned ones by content and the steps those of the JVMS for SE 21 (the second). For the evidence: each JVM of a run starts by the pinned JDK's `java`, with a fixed command line, in an environment built from constants. The property both must preserve:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3; and the evidence JVM is the pinned JDK under a command line and an environment that no caller of the runner chooses.**

The first way meets the first half by construction (§4(a)). The second meets it as `assumptions.md` words it, but not as 3.1 restates it (F1). The launch meets the second half for the environment, not for the program (F2).

## 3. Findings

### F1. `soundness.md` 3.1 restates the second way without standing condition 2; read so, a native external puts a disagreeing execution inside A

**Where.** `soundness.md` 3.1, *The three standing conditions*: "On another JVM, an execution is in A exactly when A's entry conditions and the run conditions of its words hold on it, as on the pinned JVM, and one of two ways holds: the pinned JVM … has an execution in A that agrees with the same outcomes of the model as this one, **or the classes that the activation depends on are the pinned versions' by content, on a JVM whose steps mean what the JVMS for SE 21 says** (*Another JVM*)." `assumptions.md`, *Another JVM*, *The second way*: "The standing conditions but this bullet, and the condition that `soundness.md` section 5, item 2 states, hold on this execution, read for this JVM in three places … Standing condition 2: the reference stays the pinned versions run with the pinned JVM's default options and system properties." *One condition for every step*: "Whatever a step finds on the other JVM, it changes what the claim says only through how the execution ends, which the first way compares, **or through a class or a step**, which the second asks of that JVM whole: each class by its content, each step by the JVMS."

**The gap.** A native method has no code in its class file, so the comparison by content sees only its declaration, and the JVMS fixes no native's effect (§6.5 `invokestatic` invokes it; what it computes is the API's). Only standing condition 2 binds what it does. `assumptions.md` keeps that condition on this execution; 3.1, which says "exactly when", does not name it; and *One condition for every step* names a class and a step, not a method's behaviour. The summary knows this (13.9, *The second way and natives*); the text that a reader of the claim reads first does not say it.

**The program** (measured, `native/`). `s.S#shift([I)V`, `static void shift(int[] a) { System.arraycopy(a, 0, a, 1, 2); }`, is `ACCEPTED` with `nonnull(a)`, `unshared(a)`, `clinit_ok`, `no_stack_overflow`, `no_oom`; its `externals` is `java.lang.System#arraycopy(…)`, a JDK model, and `writes` is `a`. In the pinned JDK, `arraycopy` is `public static native void arraycopy(…)`. On the pinned JVM, `a = {1, 2, 3}` becomes `[1, 1, 2]`, and the model gives that. Take another implementation of SE 21 whose classes in the set are the pinned ones by content, and whose VM supplies its own natives (the way an OpenJ9 build pairs the OpenJDK class library with its own VM), with an `arraycopy` that copies an overlapping range forward: `[1, 1, 1]`.
- By 3.1's sentence: its own conditions hold, the classes are the pinned ones by content, and each step means what the JVMS says (the `invokestatic` invokes the native). **In A, and disagrees** (`same-behavior.md` 3.1 item 2).
- By `assumptions.md`: standing condition 2 fails on this execution (`arraycopy` does not behave as the pinned version does on these values). Outside A. Sound.

The same holds of an intrinsic that the other JVM compiles otherwise, and of a native that a called method or an initializer reaches.

**Repair (wording).** In 3.1: "… or the classes that the activation depends on are the pinned versions' by content, on a JVM whose steps mean what the JVMS for SE 21 says, and the other standing conditions hold on this execution, each method that Achates did not read behaving as the pinned version does (*Another JVM*)". In *One condition for every step*: "or through a class, a step or a method that Achates did not read, which the second asks of that JVM whole: each class by its content, each step by the JVMS, each such method by standing condition 2".

### F2. The controlled launch fixes the child's environment, not which program it starts

**Where.** `assumptions.md` section 5, *The controlled launch*: "The runner starts each JVM of the evidence … **by the path of the pinned JDK's `java`**, with a command line that it fixes and an environment that it builds itself from fixed values, which holds none of the variables of the process that started the runner. So no option and no system property reaches that JVM but those of its command line …". `soundness.md` section 7 counts it among what the harness meets "by construction". `plan/M6-tasks.md`, M6-P1-f1: "It names the pinned JDK's `java` by its path"; "*A command run through `sh`* … names it by its absolute path, **or the builder shows how it resolves under the construction**"; the plant for `JAVA_HOME` is "with the observer" (the child's environment, its input arguments, its default properties).

**The code.** `Worker` (line 41) starts `Path.of(System.getProperty("java.home"), "bin", "java")`: the `java` of the JVM that runs the tool. `ConformanceCommand` (line 128) gives the conformance batches `--jdk`, "default: the JDK running this command". The tool's JVM is chosen by the start script that `bin/achates` runs: `JAVA_HOME`, else `java` on `PATH`. And `java.home` is a property that `-Djava.home=…` overrides (measured), from `JAVA_TOOL_OPTIONS`, or from the start script's `JAVA_OPTS` and `ACHATES_OPTS`. Each is a variable of the process that started the runner. None is in the child's environment, so an environment built from constants does not touch it.

**What such a path can hold** (measured, `jhome/`). `jlink` from the pinned JDK's own `jmods`, with `--add-options=-XX:MaxJavaStackTraceDepth=4`, builds in 1.5 s an image whose `java -version`, `java.runtime.version`, `java.vm.version` and `java.vendor.version` are the pinned JDK's to the letter. Its JVM reads the option from its own image (`-XX:+PrintFlagsFinal`: `MaxJavaStackTraceDepth = 4 {product} {jimage}`; the pinned JDK has no `{jimage}` flag). Under `env -i`, with no variable at all, `p.K#param` throws `ArrayIndexOutOfBoundsException`. The two images differ in `lib/modules` (SHA-256 `70c5465d…` and `288dcb2f…`).

**Measured, through `achates jvm-run --no-cache --heap-check` on `p.K#param(I)I`, `{"args":[1]}`:**

| the process that starts `bin/achates` | outcome |
|---|---|
| as it is (`JAVA_HOME=/opt/java/openjdk`) | `throw java.lang.NullPointerException` |
| `JAVA_HOME=<image>` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `JAVA_HOME` unset, `PATH=<image>/bin:…` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `JAVA_TOOL_OPTIONS=-Djava.home=<image>` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `ACHATES_OPTS=-Djava.home=<image>` | `throw java.lang.ArrayIndexOutOfBoundsException` |

**Under the planned construction** (`construct/`: a launcher that starts `java.home`'s `java` with `Worker`'s flags, the child's environment cleared and `LANG=C.UTF-8`, `TZ=UTC` put back, as M6-P1-f1 words it):

| | outcome of `param` | the child's `java` |
|---|---|---|
| plain | `NullPointerException` | the pinned JDK's |
| `JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4` (the plan's plant) | `NullPointerException` (green) | the pinned JDK's |
| `JAVA_TOOL_OPTIONS=-Djava.home=<image>` (the same variable) | `ArrayIndexOutOfBoundsException` | the image's |
| the launcher run from `<image>` (as `JAVA_HOME` or `PATH` would choose it) | `ArrayIndexOutOfBoundsException` | the image's |
| `sh` form, plain | `NullPointerException` | the pinned JDK's |
| `sh` form, the caller's `PATH` with a fake `sh` first | `ArrayIndexOutOfBoundsException` ("FAKE sh from the caller's PATH", then "Picked up JAVA_TOOL_OPTIONS") | the pinned JDK's |

The JDK resolves a command name without a slash by the **caller's** `PATH`, not by the child's environment: the cleared environment did not stop the fake `sh`, which exported the variable to the `java` that it started. So the plan's second alternative for `sh`, "shows how it resolves under the construction", resolves by a variable of the caller. Only its first, an absolute path, holds.

**The store** (`store1/`, a scratch `ACHATES_CACHE`). `JvmRunner`'s key names the JDK by `Runtime.version() | java.vm.name | java.vm.version` of the tool's JVM, which the image shares. A run with `JAVA_HOME=<image>` stored `ArrayIndexOutOfBoundsException`; the next run, on the pinned JDK with the same store, printed `ArrayIndexOutOfBoundsException` from it; with `--no-cache` it printed `NullPointerException`. So a result made under another image, by any session that shares the store, is the gate's evidence later. The conformance key names the JDK by its `release` file's text, which a rebuilt image can carry too. The gate's own `jdk_closure_tree` hashes `lib/modules` because, its comment says, "a rebuilt JDK with the same label cannot replay a comparison of another image"; the evidence's keys do not.

**The plants.** M6-P1-f1's `JAVA_HOME` plant checks the child's environment. On `main` it is red, because the child inherits the variable. On the branch it is green, because the environment is built from constants. Both results hold while `JAVA_HOME` still picks the evidence JVM. `PATH`, `ACHATES_OPTS` and `-Djava.home` are not on the list. Today the gate runs with the container's `JAVA_HOME=/opt/java/openjdk`, so its evidence is the pinned JDK's. The finding is about "by construction" and the plants, not a result on record.

**Repair (routed to M6-P1-f1, or worded).** The construction takes the pinned JDK's home from a fixed source, not from the tool's JVM: `versions.toml` and a path that `make bootstrap` records, say. It checks the home by the image's bytes (`lib/modules`, `bin/java`, `lib/server/libjvm.so`, as `jdk_closure_tree` does) before it starts the JVM, and refuses otherwise. It keys the store on that hash, not on the label. It names `sh` by its absolute path. `--jdk` goes, or is checked the same way. Plants: `JAVA_HOME`, `PATH`, `JAVA_OPTS`, `ACHATES_OPTS` and `JAVA_TOOL_OPTIONS=-Djava.home=…`, each pointing at an image like `jhome/`'s (a second to build), with `p.K#param` expected to throw `NullPointerException` or the run refused; and a fake `sh` first on `PATH` for the conformance batches. Or the sentence says how the path is fixed: "by the pinned JDK's `java`, which the runner checks by its image's bytes".

### F3. Item 5's widening, which "still together" answered, is wider than item 5 says

**Where.** The summary's 13.7, item 5: "**Wider than v2** by the first way: a JVM that v2 did not admit (one whose steps do not all mean what the JVMS says) has an execution in A where it agrees with a pinned one; v2 put every execution of such a JVM outside A." 13.8: "The first way admits an agreeing execution on a JVM that v2 excluded whole." `assumptions.md`, *Another JVM*: "A JVM other than the pinned one is of a later version, of another update of SE 21, or of another vendor or implementation"; *The JVM*: "*Another JVM*, below, says when an execution on any other JVM satisfies A." v2 (`main`): "The activation runs on a JVM that implements the JVMS for Java SE 21. A JVM for a later version also qualifies, as long as …".

**What item 5 leaves out.**
- **(i) A JVM of an earlier Java SE version** (8 to 20). v2 excluded it whole: it neither implements the JVMS for SE 21 nor is a later version. v4's *The JVM* sends "any other JVM" to *Another JVM*, whose first way admits an execution that agrees with a pinned one. `static int inc(int x) { return x + 1; }`, compiled with `--release 17`, called as `inc(5)` on a JDK 17 JVM, returns 6; the pinned JVM returns 6 on 5. So it is in A, by the argument that the text gives for `inc(5)` on a later JVM. Achates reads class files below version 65 too (with type inference below 50: `docs/ir-spec.md` L38.4), and such a class runs on an earlier JVM. Yet *Another JVM*'s first sentence, which lists the kinds of other JVM, names no earlier version. A reader can take that list as exhaustive (no earlier JVM is "another JVM", and *The JVM* excludes it), or take "any other JVM" at its word (the first way admits it). These are two readings, both sound, and they differ in what the claim covers on the deployments most likely to differ from the pin.
- **(ii) On a JVM that v2 admitted, an execution that breaks a standing condition and agrees.** v2 bound every standing condition to the execution. Under the first way, the standing conditions bind only the pinned execution. So on a later JVM whose steps mean what SE 21's JVMS says, these are now in A where they agree, and were outside under v2: an analysed class run with other bytes (13.9 notes it), a JVMTI agent that writes a frame (*Nothing outside the JVMS*), a called method of the JDK that behaves otherwise (standing condition 2), and an asynchronous exception whose class happens to be the model's `throw` (standing condition 3).

Each is sound, by 13.2's one line. The finding is about what the person was shown. 13.8 asked whether item 5's widening changes "together", in item 5's words. The person answered "still together" (2026-10-13, about 22:21), and that answer covers (i) and (ii) only if the person reads them into "a JVM that v2 did not admit". 12.4's withdrawn "keeps exactly v2's coverage" stays withdrawn for (ii)'s reason, whatever F4 says.

**Repair.** Item 5 names (i) and (ii). *Another JVM*'s first sentence either names an earlier version or excludes it. "A JVM of an earlier version than the pinned one is outside A, as under v2" is a sound narrowing that keeps v2. The person says whether "still together" holds with both.

### F4. The scope that the second way adds rests on my round-6 O1, which was wrong

**Where.** `assumptions.md`, *What they rest on, and what they cover*: "a recursion deeper than the pinned JVM's stack can hold (its `-Xss` stops at 1 GB), on a JVM whose classes are the pinned ones by content, by the second alone." The summary's 13.3 (the same, citing my O1, "covered by the second alone"). 13.7, item 5: "**Narrower than v2** … or a deep recursion on a JVM whose classes differ". Decision "M6-P1, round 7", item 4.

**Measured** (`xss/`). `-Xss` stops at 1 GB, but a thread made with `new Thread(group, task, name, stackSize)` gets the stack that it asks for, with no cap. Interpreted, a plain recursion reaches 11,183,723 frames on the main thread at `-Xss1g`, and 16,776,128 on a thread made with 1,536 MB. A thread that asks for 64 GB gets a 65,535 MB reservation. Nothing in A asks which thread an activation runs on. So the pinned JVM has an execution in A for a recursion deeper than `-Xss1g` holds, as far as memory goes. My O1 drew the cap from `-Xss` alone. I withdraw it.

**Consequences.**
- The text's example is not one: the first way covers that recursion too, on any JVM.
- Item 5's narrowing "a deep recursion on a JVM whose classes differ" is not one either. The pinned JVM can match that recursion, so the first way admits it.
- What scope does the second way add, then? Only executions for which the pinned JVM has no execution in A at all on those abstracted values. If "the pinned JVM has an execution" is read on the same machine, a JVM with smaller frames reaches deeper in the same memory, and that is the example. If it is read on any machine, I know of none, except a defect of the pinned JVM that every pinned execution meets (an `InternalError`, say). The text says neither.

**Repair.** Drop the example, or give it with the reading: "on the same machine, a recursion that the pinned JVM's frames cannot hold in its memory". Strike item 5's deep-recursion clause.

## 4. What I tried that did not break it

### (a) An execution on another JVM inside A that disagrees with the model

**The first way.** With "exactly when", *Its own conditions* and *The first way*'s one reading, the definition is a theorem of the pinned claim. The pinned execution agrees with the model's one outcome on those abstracted values, and this one agrees with the same outcomes. I tried:
- *Aliased arguments* (`sum(x, x)`, `boom(x, x)`): out by `disjoint`, on the execution itself.
- *A throw after writes on shared rows*: `disjoint` on its own entry state.
- *Divergence*: `div` agrees with both or with neither.
- *An asynchronous exception or an agent on this execution*: standing condition 3 and *Nothing outside the JVMS* bind only the pinned one, and the end decides (F3 (ii) for v2).
- *Other bytes under an analysed name* (13.9).
- *A node argument whose variant class differs on that JVM*: `closed_world` binds this execution, and the comparison reads the declared class's fields.
- *"Each outcome that the model could give" read narrowly*: the actual outcome is one of them, which is all the argument needs.
- *"Built on the pinned JVM"*: any entry state with those values, as the existential allows.

I found no execution that the first way places in A and that disagrees.

**The second way, as `assumptions.md` words it.** Each term the brief names:
- *The set*, read for that JVM, is built from the steps that this JVM takes. A class that this JVM reads and the pinned JDK lacks (an interface that a later `String` implements, say) has no "pinned version's class of its name", so the way fails.
- *Up to the class-file version number* has two readings (O1). Neither admits a disagreement. The version-keyed rules of the JVMS for SE 21 (StackMapTable from 50, BootstrapMethods from 51, interface methods from 52, nest attributes from 55, Record from 60, PermittedSubclasses from 61) only enable at a higher version what 65 enables already. A lower version on a library class makes loading fail. *The classes the code names*, *The classes that linking loads* (bytes, for the library), standing condition 2 and section 5, item 2 (bytes) put that failure outside A.
- *The order of the constant pool*: no step reads an index's position but to resolve it, and `ldc` of a string gives an object whose identity is never compared.
- *A class with no class file*: an array class is fixed by the JVMS (§5.3.3), and a hidden class is made by the compared generator's code.
- *The JVMS's meaning on that JVM*: a native and an intrinsic are no step of the JVMS and have no code to compare. Standing condition 2 holds them: F1 is about the pointer that drops it. Steps that this JVM takes before the activation are not asked. They reach the claim only through statics (`extracted_constants`), class definitions (compared) and initialization states (`clinit_ok`).
- *Choices that the JVMS leaves open*: O3.

**As 3.1 restates it:** F1.

### (b) The plain statements

- *What the first way decides.* Exact. When the pinned execution is in A, "each outcome agrees with both or with neither" holds exactly when this execution agrees with the pinned one's end taken as an outcome. That is what comparing "as the differential run compares" computes. It "cannot show the opposite", and "nor … a divergence": both right.
- *What the second decides.* "For its executions at once" overstates what one record decides (O2). Its "does not decide" list is short of the other standing conditions on this execution (O4).
- *Neither is a complete procedure*: right, and none is claimed.
- *The common basis.* Right for the first. For the second, see O3.
- *The different scope.* Its example is F4.
- *13.7's item 5.* Its narrowing is F4, its widening F3. Its other narrowing examples (a selection, an initializer, a hierarchy) hold.

### (c) Section 5's launch and M6-P1-f1

- *The census.* Eleven files of `frontend/*/src/main`, `mutation/` and `scripts/*.java` start processes. Only `Worker` and the conformance batches start a test JVM. `RunCatalog`'s `java` runs are the mutation runner's own self-tests; the rest start git, `lake`, a Lean program, a tool JVM or the gate's steps. The architect's list holds. F2 is about which `java` the two launchers run, not about a third launcher.
- *The working directory* (`cwd/`). A `.hotspotrc` that sets `MaxJavaStackTraceDepth=4`, and a `.hotspot_compiler`, are ignored by the product JVM: it warns "file is present but has been ignored", and `param` still throws `NullPointerException`.
- *Default properties.* The JDK models are `Math`'s `abs`, `min` and `max`, the bit operations of `Integer` and `Long`, `Arrays.fill` and `copyOf`, and `System.arraycopy`. None reads a property, the locale, the time zone or the environment. So a default that the fixed environment leaves open (`user.country`, unset under `C.UTF-8`; `user.dir`, the caller's working directory; `user.home` and `user.name`, from the password database; `os.version`) reaches no model. `java.class.path` is O6.
- *The plants on `main`.* Each listed plant is red there, because the observer sees the inherited variable (and `_JAVA_LAUNCHER_DEBUG`, as the plan notes, also prints into the worker's protocol). None would pass on `main`. The flaw is in what the `JAVA_HOME` plant observes (F2).

## 5. Observations (nothing the claim rests on, or the text's to decide)

- **O1. "Up to its class-file version number" and *The JVM* read for that JVM.** The JVMS for SE 21 says that a JVM supports exactly versions 45 to 65 and refuses another with `UnsupportedClassVersionError` (§4.1, §5.3.5). Measured: a version-66 copy of `inc` is refused by the pinned JVM; the 65 copy prints `inc(5) = 6`. A later JVM's own classes are 66 or above. So, read literally, an activation on a later JVM that loads one of its JDK's classes takes a step that does not mean what the JVMS for SE 21 says, and the second way fails. Read with "the version aside" for the steps too, it holds. Sound both ways. But the text then answers "how many later versions the second admits" by a reading, not by a measurement. One clause settles it: "means what the JVMS for SE 21 says of the pinned class, its version number aside". I suggested "up to its version number" in round 6 without this clause.
- **O2. "For its executions at once."** The classes that a run loads depend on its inputs. Measured (`loads/`): one method that calls `checkNotNullParameter` loads 230 classes after the call starts on a non-null argument and 227 on `null`. Seven of the `null` run's, `StackTraceElement$HashedModules` and `Collections$UnmodifiableSet` among them, never load in the other run. So a record of one run decides the second way for the runs that it records. Comparing every class of the JDK and of the library would decide it for all.
- **O3. The second way rests on more of the claim than the pinned JVM shows.** The first way transfers the claim through a pinned execution. The second transfers it to executions that the pinned JVM may never produce, where the JVMS leaves a choice or the pinned JVM goes beyond it. The ir-spec closes the places found. L38.4 refuses major version 50 whole: the verifier's fail-over is a choice that the JVMS permits at 50.0, and above it "a leniency, not a permitted choice", and "Standing condition 1 carries neither divergence". L38.2 refuses a read of a final static whose class holds a `putstatic` of it in a method other than `<clinit>` (`MUTABLE_STATIC`), at every version, where the pinned JVM allows that write below version 53. And *The JVM* carries the narrow store as a condition. A choice not yet found would be a gap of the second way only, which "sound by the claim's own argument" does not show.
- **O4. What the second way does not decide.** Besides the JVMS's steps and standing condition 2, inspection does not decide the other standing conditions on this execution: the analysed classes' bytes, *Nothing outside the JVMS*, standing condition 3, section 5, item 2. They stay conditions.
- **O5. For the library, the second way asks bytes in effect.** *The classes that linking loads* asks a library class for "the same bytes as the class file … on the class path given to Achates", and section 5, item 2 asks that bytes of that class path supply each class of the library's packages. So "up to its version number and order" relaxes only the JDK's classes. Harmless (narrower), and the text could say so.
- **O6. `java.class.path` in the evidence.** Section 5 says that `-cp` sets it and "no model reads" it. An initializer that an activation starts and that calls `System.getProperty("java.class.path")` (an analysed class's, say) reads a value that is not the default ("." with no `-cp`). By the named narrowing, that execution is outside A in every evidence run. So "So a method that Achates did not read behaves there as with the JVM's defaults" holds for the models, not for that call. Harmless (narrower).
- **O7. The person's answers of 22:21.** "Keep it narrow": the text names the Flight Recorder with no carve-out, in *The platform classes*, 3.1, section 7 and 13.7 item 1. "Still together": F3.

## 6. For the person

- **Round 6's F1 to F4 and O2 to O5 are answered** (§1). The first way now has one reading, under which it is a theorem of the pinned claim. The method's own words bind the execution on every JVM, as v2 had it. The second way is stated as sufficient. The launch is stated, and the Flight Recorder is named. My O1 was wrong: F4.
- **F1 is the one finding about what the claim covers, and one clause settles it.** 3.1 restates the second way without standing condition 2. Read that way, an accepted method that calls `System.arraycopy`, a native, is inside A on an SE 21 implementation whose native copies otherwise, and disagrees. `assumptions.md` keeps it out.
- **F2 is about the evidence and M6-P1-f1.** The construction as planned fixes the child's environment but not which `java` it starts. That `java` is the tool JVM's own, which `JAVA_HOME`, `PATH` or `-Djava.home` choose. A `jlink` image of the pinned JDK passes for it by every label and carries options in its image. `sh` resolves by the caller's `PATH`. The store replays such a run's result for the pinned JDK. Each was measured. The plan's `JAVA_HOME` plant would pass with the channel open. The repair belongs to the builder's task: a fixed home checked by its bytes, the store keyed on it, `/bin/sh`, and plants for these routes.
- **F3 bears on "still together".** Item 5 describes its widening as a JVM that v2 did not admit because its steps differ from the JVMS. The first way also admits agreeing executions on JVMs of earlier Java SE versions (8 to 20), which v2 excluded whole and whose status the text leaves to a reading. On JVMs that v2 admitted, it also admits agreeing executions that break a standing condition. All of these are sound; you may want to say whether "together" covers them, and whether an earlier JVM is meant to be covered.
- **F4 corrects my own round-6 observation.** The pinned JVM's stack is not capped at 1 GB, so the text's example of what the second way alone covers, and item 5's deep-recursion narrowing, do not hold. Whether the second way adds any scope then depends on a reading that the text does not fix.
- **Held:** under the first way's one reading, no execution on another JVM inside A disagrees. No reading of the second way's terms in `assumptions.md` admits one. The census of launchers, the working directory's settings files, and the default properties (no model reads one) hold.
- As in rounds 3 to 6, nothing here makes the claim false on an execution that the words clearly place inside A on the pinned JVM. F1 is a restatement that drops a condition, F2 is about the evidence, F3 about what the person was shown, and F4 about an example. The disposition is yours.

## Appendix: the probes

`build/p1-r7-review/` (git-ignored), on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`), each JVM in about a second, one at a time (`-XX:ActiveProcessorCount=1`). `<stdlib>` is the install's `kotlin-stdlib-2.4.20.jar`; `p.K` and its input are round 6's (`build/p1-r6/cfg/`).

**`jhome/`**: `jlink --module-path /opt/java/openjdk/jmods --add-modules java.se,jdk.unsupported,jdk.management,jdk.zipfs,jdk.compiler,jdk.jfr --add-options="-XX:MaxJavaStackTraceDepth=4" --no-header-files --no-man-pages --output img1` (1.5 s).
```
img1/bin/java -version        openjdk version "21.0.12.1" 2026-08-18 LTS / Temurin-21.0.12.1+1 (build 21.0.12.1+1-LTS)   (the pinned JDK's three lines, but for "sharing": img1 has no default archive)
java.runtime.version = 21.0.12.1+1-LTS   java.vm.version = 21.0.12.1+1-LTS   java.vendor.version = Temurin-21.0.12.1+1   (both)
-XX:+PrintFlagsFinal          img1: intx MaxJavaStackTraceDepth = 4 {product} {jimage}      pinned: no {jimage} flag
sha256 lib/modules            pinned 70c5465dabf8e1bec286…   img1 288dcb2fcdd1736ccbfa…
env -i <java> -cp classes:<stdlib> p.K     pinned: param throw NullPointerException     img1: param throw ArrayIndexOutOfBoundsException
java -Djava.home=/nonexistent/x -XshowSettings:properties -version     java.home = /nonexistent/x   (likewise from JAVA_TOOL_OPTIONS)
```
`achates jvm-run --no-cache --heap-check --classpath=build/p1-r6/cfg/classes:<stdlib> --method='p.K#param(I)I' --inputs=build/p1-r6/cfg/in1`, with `ACHATES_NO_REBUILD=1`:
```
as it is                                   {"v":"achates-value/0.1","throw":"java.lang.NullPointerException"}
JAVA_HOME=img1                             {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
JAVA_HOME unset, PATH=img1/bin:…           {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
JAVA_TOOL_OPTIONS=-Djava.home=img1         {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
ACHATES_OPTS=-Djava.home=img1              {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
```

**`construct/`**: `Launch.java`: `java.home`'s `bin/java` with `-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:auto`, `-cp classes:<stdlib> p.K`; `pb.environment().clear()`, then `LANG=C.UTF-8`, `TZ=UTC`; mode `sh` prefixes `sh -c 'ulimit -v "$0" 2>/dev/null; exec "$@"' 4000000` as `BatchProcess.capped` does. `fakebin/sh`: `echo "FAKE sh from the caller's PATH"; export JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4; exec /bin/sh "$@"`.
```
java, plain                                            param throw java.lang.NullPointerException            child java = /opt/java/openjdk/bin/java
java, JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4   param throw java.lang.NullPointerException            child java = /opt/java/openjdk/bin/java
java, JAVA_TOOL_OPTIONS=-Djava.home=img1               param throw java.lang.ArrayIndexOutOfBoundsException  child java = …/jhome/img1/bin/java
java, launcher run from img1/bin/java                  param throw java.lang.ArrayIndexOutOfBoundsException  child java = …/jhome/img1/bin/java
sh, plain                                              param throw java.lang.NullPointerException            child java = /opt/java/openjdk/bin/java
sh, PATH=fakebin:…                                     FAKE sh from the caller's PATH
                                                       Picked up JAVA_TOOL_OPTIONS: -XX:MaxJavaStackTraceDepth=4
                                                       param throw java.lang.ArrayIndexOutOfBoundsException  child java = /opt/java/openjdk/bin/java
```

**`store1/`**: `ACHATES_CACHE=build/p1-r7-review/store1`, `jvm-run --heap-check` (no `--no-cache`) as above.
```
1. JAVA_HOME=img1                 {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}   (1 file written)
2. pinned JDK, same store         {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
3. pinned JDK, --no-cache         {"v":"achates-value/0.1","throw":"java.lang.NullPointerException"}
```

**`native/`**: `s/S.java`, `javac -g`; `achates extract --compiler=javac --classpath=classes --entry='s.S#shift([I)V'`, then `achates check`.
```
java s.S                     [1, 1, 2]
s.S#shift([I)V ACCEPTED ['nonnull(a)', 'unshared(a)', 'clinit_ok', 'no_stack_overflow', 'no_oom']
               externals ['java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V']   writes ['a']
javap java.lang.System       public static native void arraycopy(java.lang.Object, int, java.lang.Object, int, int);
```

**`xss/`**: `R.java`, `probe(d) { max = d; probe(d + 1); }` until `StackOverflowError`, `-Xint`; `M.java` reads `/proc/self/maps` while a thread made with a given stack size sleeps.
```
java -Xint -Xss1g R 0              depth 11183723 (main thread)        1.3 s
java -Xint R 1610612736            depth 16776128 (thread of 1536 MB)  1.9 s
java -Xss2g -version               (round 6) Invalid thread stack size: -Xss2g …
M 1 GB / 4 GB / 64 GB              largest mapping 1120 MB / 4095 MB / 65535 MB
```

**`loads/`**: `q.Q.f(int[] b, int x) { Intrinsics.checkNotNullParameter(b, "b"); return x + b.length; }`, run once on `new int[1]` and once on `null`, `Worker`'s flags and `-Xlog:class+load`, the classes counted after `main` prints a mark.
```
ok:   230 classes load after the mark        null: 227
only in the null run: LambdaForm$MH/0x…, StackTraceElement$HashedModules, Collections$UnmodifiableCollection (and $1),
                      Collections$UnmodifiableSet, HashMap$KeyIterator, HashMap$KeySet
```

**`version/`**: `v.V.inc`, `javac --release 21` (major 65), and a copy with the major version set to 66.
```
65: inc(5) = 6
66: java.lang.UnsupportedClassVersionError: v/V has been compiled by a more recent version of the Java Runtime (class file version 66.0),
    this version of the Java Runtime only recognizes class file versions up to 65.0
```

**`cwd/`**: `.hotspotrc` (`+UnlockDiagnosticVMOptions`, `MaxJavaStackTraceDepth=4`) and `.hotspot_compiler` (`quiet`) in the working directory of `java -cp … p.K`.
```
param throw java.lang.NullPointerException
OpenJDK 64-Bit Server VM warning: .hotspotrc file is present but has been ignored.  Run with -XX:Flags=.hotspotrc to load the file.
OpenJDK 64-Bit Server VM warning: .hotspot_compiler file is present but has been ignored.  Run with -XX:CompileCommandFile=.hotspot_compiler to load the file.
```

**The store.** This session's environment sets `ACHATES_CACHE=/cache/achates`. A first `jvm-run` of the `store1/` sequence ran with `--root` and without `--no-cache`, and wrote one entry, `/cache/achates/fb/fbe8145c…` (77 bytes, `{"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}`, keyed on `build/p1-r6/cfg/classes` of this worktree), at 05:39:07 UTC. I removed that file at about 05:39:30, before any other run could use its key, and repeated the sequence in `store1/`. Nothing else of mine wrote to the store: `achates extract` and `check` use none, and every other `jvm-run` used `--no-cache` or `store1/`. The files that appeared in `/cache/achates` from 05:39:58 on are another session's gate (a new `gate/install/25e8…`, generator outputs).
