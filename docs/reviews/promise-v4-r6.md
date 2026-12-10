status: reviewed, round 6 (promise package v4 after its revision at `HEAD`, round 6's criterion and reference written in: the reviewer neither approves nor rejects; my round-5 **F1** (the later-JVM clause's list missed method selection and a triggered initializer) and my two **observations** (the reader's test; section 6 step 2's list) are answered as the summary's section 12 says — *Another JVM* compares ends and needs no list, "the condition is how the class was made, not where it was found", and step 2 reads "for example" with `getResourceAsStream`; four findings for the person: **F1** *Another JVM*'s "ends as" is defined only by a "so that" clause, and the two other places that state the criterion (soundness 3.1's pointer, the summary's one-line soundness argument) use it as "ends alike"; read that way, because the words now bind only the pinned execution, an accepted `sum(int[] a, int[] b)` called as `sum(x, x)` on any other JVM is inside A and disagrees with the model by `same-behavior.md` 3.1 item 4(a), though `disjoint(a, b)` keeps that call out of A on the pinned JVM itself — one wording settles it; **F2** the promise's sentence "No inspection of the other JVM decides it" (and 12.4's three ways, "none works") misses a comparison by **content** — each class of the same domain, as the JVM uses it, the pinned class up to its class-file version number and constant-pool order — which is no list, is decided by inspecting the other JVM, is not defeated by `java.lang.Object`'s version number and reaches each item of 12.3, so the person's choice is among three forms, not two; and for another update or vendor of SE 21 even the bytes decide it where the domain is unchanged; **F3** section 5's new sentence ("Its JVM sets no system property, and its options set only the heap, the stack, …") describes the worker's command line, not its JVM: the worker and the conformance batches inherit `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS`, measured through `achates jvm-run` (each one turns `p.K#param`'s `NullPointerException` into `ArrayIndexOutOfBoundsException`), the route that the summary's own 11.4 and 12.5 measurements took; **F4** (sound direction) on the pinned JDK the Flight Recorder (`-XX:StartFlightRecording`, or `jcmd … JFR.start`) retransforms `java.lang.Throwable` and `java.lang.Error` with other bytes, so *The platform classes* puts every execution that throws outside A on a recording JVM, though the outcome is the same (measured); held: no setting of the pinned JVM in a sweep of sixteen changes an accepted method's end inside the new reference, and no route beyond 12.5's three and the JVMS's own was found)

# Promise package v4, round 6: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 6's revision; `git log --oneline -1`: `51500667`; round 5 read `3bf44e3c` at `1c8db4b0`, round 4 `af4061c0` at `40629f1e`, round 3 `92a5a56d` at `3cf0ec74`, round 2 `910eba7a` at `d05b54c0`, round 1 `db9ab030` at `7db7041b`), as the promise-package section of `agents/reviewer.md` says. The reviewer neither approves nor rejects; the person decides. No fixture is filed, no review set ran as a record, no store was touched and `make gate` was not run (the brief: probes of seconds in `build/`).

Read: `docs/reviews/promise-v4.md`, `promise-v4-r2.md` to `promise-v4-r5.md` (my rounds 1 to 5); `git diff 3bf44e3c HEAD -- docs/promise/` (round 6's change, word by word) and `git diff main...HEAD -- docs/promise/` (all of v4), with `assumptions.md` section 3 (standing conditions 1 and 2, all of them), section 4, section 5 and section 6, `soundness.md` 3.1, section 5 item 2 and section 7, and `same-behavior.md` sections 1 to 4, each read in full around the hunks; `docs/notes/promise-v4-summary.md` section 12 (12.1 to 12.9 and its appendix), then section 11; decisions "M6-P1, round 5, the person's answers" and "M6-P1, round 6" (`docs/decisions.md`). The runner's code for section 5's sentence: `frontend/jvmrun/.../Worker.java` (the worker's command) and `frontend/conformance/.../Harness.java`, `BatchProcess.java` (the conformance batches' command and process).

Round 6 changed two files (`git diff --stat 3bf44e3c HEAD`: `assumptions.md` +15/-8, `soundness.md` 3 lines). `assumptions.md` section 3: *The JVM* names the pinned JVM by vendor and version; *Another JVM* is new (the criterion, *One condition for every step*, *How a reader decides it*); *The platform classes*' "that version's own" is the pinned version's for the JDK too, its reader's test reworded, the ahead-of-time cache moved to *Another JVM*; standing condition 2's *Behaviour* gains "run with the JVM's default options and system properties" and a paragraph on it; "An execution satisfies A" points to *Another JVM*; section 5's standing-conditions bullet says how the tests meet the reference; section 6's *Module access*, step 2 "for example" and `getResourceAsStream`, step 5 reordered. `soundness.md`: 3.1's standing-conditions bullet, section 5 item 2's sentence on standing condition 2, section 7's list of what no run exercises. `same-behavior.md` is unchanged.

Probes (the pinned JDK `21.0.12.1`, `[java] jdk = "21.0.12.1+1"`, `vendor = "Temurin"`, and the install's `kotlin-stdlib-2.4.20.jar`, under `build/p1-r6-review/`, git-ignored, seconds each, one JVM at a time with `-XX:ActiveProcessorCount=1`; output in the appendix):
- `alias/`: `q.S#sum([I[I)I` (`return a[0] + b[0];`), extracted and checked (accepted, with `disjoint(a, b)`), run as `sum(x, x)` and `sum(x, y)` — for F1.
- `env/`: the architect's `p.K#param(I)I` (`build/p1-r6/cfg/`) through `achates jvm-run --no-cache --heap-check`, once with each of the three option variables set to `-XX:MaxJavaStackTraceDepth=4` — for F3.
- `jfr/`: a program whose call ends in an implicit `ArithmeticException`, with and without `-XX:StartFlightRecording`, under `-Xlog:redefine+class*` — for F4.
- `settings/`: `p.K`'s three null paths under sixteen settings of the pinned JVM — attack (c).
- `domain/`: the classes that load around `p.K`'s activation under the worker's flags — for F2's caveat and observation O3.
- `xss/`: the pinned JVM's limit on `-Xss` — observation O1.

## 1. Round 5's finding and observations, against the revision

All three are answered, as the summary's section 12 (12.2, 12.3, 12.6) says.

| # (round 5) | Where round 6 answers it | Checked |
|---|---|---|
| **F1 (round 5)** (the later-JVM clause pinned "superclass, interfaces, a member a resolution looks up", and missed method selection (§5.4.6) picking a later-added override and a triggered `<clinit>`, which is part of the activation and not a method it calls; a later-added override has no pinned counterpart for standing condition 2) | `assumptions.md` §3, *Another JVM*: on any JVM other than the pinned one, an execution satisfies A only when the pinned JVM, on arguments with the same abstracted values, has an execution in A that ends as this one does; "The words and the other standing conditions are conditions on that execution of the pinned JVM, not on this one." Round 5's list is removed | Selection and an initializer now reach the claim only through the end, which the criterion compares; no list remains to be short. The seam I named (standing condition 2 has no pinned referent for a later-added override) is gone with it: standing condition 2 binds the pinned execution, where that override does not exist. S6 (another SE 21 implementation) and N13 (a generated class) fall to the same criterion, as 12.3's table says. **Answered** — under the reading of "ends as" that F1 below asks the text to fix |
| **Observation 1** (the reader's test "by where its bytes come from" is positional; the formal condition does not rest on it) | *The platform classes*: "The condition is how the class was made, not where it was found. … The place alone does not settle it: a default archive dumped again at its default path, or a run-time image patched in place, sits where the JDK's own would and is not the JDK's own." | The two cases I gave are now the text's own examples, and the test is placed as how a reader checks the condition, not what it means. **Answered** |
| **Observation 2** (section 6 step 2's channel list reads as complete; `getResourceAsStream` is a fourth effect of opens) | §6 step 2: "(for example `Module.isExported`, `isOpen`, `canRead` or `canUse`, or `Class.getResourceAsStream` for a resource of a package that is not open)" | **Answered.** Step 5 now gives the bounds (`clinit_ok`, `extracted_constants`, `unshared(p)`, the standing conditions) as the reason and `Unsafe` only as "the reach is not new" — the second opinion's remark, consistent with my round-5 `c_mod/` |

My round-5 note that byte fidelity does not pin behaviour (`d_env/`, the `Integer` cache under a property) became 12.5's question asked of the pinned JVM, and item 6 of 12.7: standing condition 2's reference is now the pinned versions with the JVM's default options and system properties, closed by class. I attack that in §4(c) and F3, F4.

## 2. The property

Round 6 states two things. On the pinned JVM, standing condition 2's reference is fixed: each method that the activation calls and that Achates did not read behaves as the pinned version does **with the JVM's defaults**, so a setting that changes such a method's behaviour puts the execution outside A. On any other JVM, A is defined by the pinned JVM: an execution is in A when a pinned execution in A on arguments with the same abstracted values ends as it does. The property both must preserve, and the one the criterion is built to make trivially true:

> **Every execution that the text places inside A — on the pinned JVM under whatever settings the run has, or on any other JVM — agrees with the model's outcome by `same-behavior.md` section 3: result, written and unwritten parameters, and the shape rule.**

On another JVM this holds exactly when "ends as" means "agrees with the same model outcomes" (F1). On the pinned JVM it holds for every setting I tried (§4(c)).

## 3. Findings

### F1. "Ends as" is defined only by a "so that" clause; read as "ends alike", the criterion admits an execution that disagrees with the model

**Where.** `assumptions.md` §3, *Another JVM*: "the pinned JVM has an execution that satisfies A and ends as this one does, **so that** each outcome that the model could give (an `ok`, a `throw` or `div`) agrees with both executions or with neither (`same-behavior.md` section 3)." `soundness.md` 3.1: "on another JVM, an execution is in A only when the pinned JVM, on arguments with the same values, has an execution in A **that ends as it does** (*Another JVM*)." The summary, 12.2, "Why it is sound, in one line": "… and **the two executions end alike**. So this one agrees with the model too."

**Two readings.** (R1) "Ends as" *is* the clause: the two executions agree with exactly the same model outcomes. (R2) "Ends as" has its ordinary sense — the same kind of end with equal values: the same result, each parameter's value after the call the same — and the "so that" clause states what follows. The main sentence admits R1; 3.1's pointer, which drops the clause, and 12.2's one-line argument, which infers agreement from "end alike", read as R2. R2's inference is false, and the counterexample needs no difference between the JVMs at all.

**The program** (measured, `alias/`). `q.S#sum([I[I)I`, `static int sum(int[] a, int[] b) { return a[0] + b[0]; }`, is `ACCEPTED` with `nonnull(a)`, `nonnull(b)`, `unshared(a)`, `unshared(b)`, `disjoint(a, b)`, `clinit_ok`, `no_stack_overflow`, `no_oom`. On any JVM other than the pinned one — Temurin 21.0.13, say; the JVMS fixes what `sum` does, and the pinned JVM shows it — call `sum(x, x)` with `x = {1}`: it returns 2 and leaves `x` as `[1]`. The pinned JVM, on two distinct arrays `[1]` and `[1]` (the same abstracted values; `disjoint` holds), has an execution in A that returns 2 and leaves both `[1]`.
- Under R2 the two end alike, so `sum(x, x)` is **inside A**. The model's `ok 2` does not agree with it: `same-behavior.md` 3.1 item 4(a) asks that "the footprints of the arguments and of the result are trees, and pairwise disjoint", and `a` and `b` both reach `x`. **In A, and disagrees.**
- Under R1, `ok 2` agrees with the pinned execution and not with this one, so the clause fails and the execution is outside A. Sound.

**Why it appears now.** On the pinned JVM, `disjoint(a, b)` keeps `sum(x, x)` out of A at entry, so there an end's values and agreement never part. *Another JVM* moves every word to the pinned execution ("not on this one"), so on another JVM nothing keeps the arguments apart except the comparison, and the abstracted values never see sharing (`same-behavior.md` §2: "Identity is never compared"). Sharing shows only in the shape rule (3.1 item 4), which is not a value of the end. So R2 makes A on another JVM *wider* than A on the pinned JVM, by entry states that the pinned JVM's own words exclude. The same holds for 4(b) and 4(c) where the other JVM's JDK keeps an array in a static: an `Arrays.copyOf(a, 0)` (a modeled method) that returns a shared empty array ends alike by value, and its result was reachable from a static at entry.

**Repair (wording).** Make R1 the only reading: "… and ends as this one does: each outcome that the model could give agrees with both executions or with neither, as `same-behavior.md` section 3 compares them, the shape rule (3.1, item 4) included"; write "satisfies A exactly when" for "only when", which leaves the converse implied; in 3.1, "that ends as it does, as the model's outcomes see it (*Another JVM*)"; in 12.2, "the two executions agree with the same model outcomes". It may also help to say plainly that on another JVM the arguments meet no entry condition of their own, so they may share.

### F2. "No inspection of the other JVM decides it" misses a comparison by content

**Where.** `assumptions.md` §3, *Another JVM*, *How a reader decides it*: "No inspection of the other JVM decides it: its classes would have to be compared with the pinned JDK's by their bytes, which every later version's differ in, by a list of what a step reads, which is never complete, or by what their code computes, which only running it shows … So the claim gives, for another JVM, what the pinned JVM's agreement gives, and no more." The summary's 12.4 ("none works"; "Both forms are sound, and they give a reader the same claim") and the decision's *Bytes for every JVM* ("no later version qualifies (`java.lang.Object`)").

**The criterion the three ways miss.** *By content*: on another JVM, an execution satisfies A when the words and the standing conditions hold on it as on the pinned JVM, where (i) each class in *The platform classes*' domain (the same closure, no list) is, as the JVM uses it, the pinned JDK's or library's class of its name **up to its class-file version number and the order of its constant pool**: the same members, flags, attributes and code; a class with no file is made by the JVM or by such classes' code; (ii) standing condition 2's reference stays the pinned versions with the defaults; (iii) each instruction and step of linking and initialization means what the JVMS for SE 21 says (v2's sentence).
- *No list.* It compares whole classes, over a domain defined by closure, as *The platform classes* already does.
- *Decided by inspecting the other JVM.* The domain from its class-load log (a superset); each class in a canonical form (constant-pool indices resolved) compared with the pinned class file. (ii) is decided as on the pinned JVM, by the conformance cases of each called method, and (iii) is assumed as it is for the pinned JVM. Neither needs a run of the pinned JVM on the execution's arguments.
- *Not defeated by `java.lang.Object`.* The version number, 12.4's reason, is exactly what it ignores.
- *It reaches each item of 12.3.* A later-added override that selection picks changes the content of a domain class. A later initializer is code, so it is content. S6's hierarchy is content. N13's generated class is made by the compared generator's code. A native whose result depends on an option, read back by library code (12.1's "no aspect of a class file holds that"), is held by (ii), as on the pinned JVM: that is how 12.5 closes it there.
- *Sound by the pinned claim's own argument.* The pinned claim rests on these conditions, not on which JVM it is.

It is not equal in content to the pinned-only form: it carries the claim to a later JVM by the argument, not by a pinned run.

For **another update of SE 21** and **another vendor's build of 21.0.12**, which *Another JVM*'s first sentence names beside "a later version", even the bytes comparison decides positively wherever the domain's classes are byte-identical, since their class-file version is 65 throughout. The sentence's reason ("which every later version's differ in") speaks of later versions only, so "No inspection of the other JVM decides it" does not follow for the other two kinds.

**What it would admit in practice** I cannot measure: only the pinned JDK is installed here. The domain is broad. `domain/` shows that loading `kotlin.jvm.internal.Intrinsics` from the stdlib jar runs the app loader's path: `java.util.jar.*`, `java.util.zip.*`, `jdk.internal.loader.*`, the file-system classes. `Throwable` is in the domain of every execution that throws. Classes an update may change. So in practice the obstacle is the domain's breadth, not `Object`'s version number, and *by content* may admit few later versions. That is a fact to measure, not "no inspection decides it".

**For the person.** The criterion of the draft is sound (under F1's R1), and the pinned-only form is too. The finding is that the text presents a choice as a necessity. There is a third form: it gives a later JVM a claim of its own, decided without running the pinned JVM, at the cost of one definition ("up to its version number and constant-pool order") and v2's assumption that the later JVM's steps mean what SE 21's JVMS says. Repair: either drop the impossibility ("This draft decides it by running the pinned JVM", and stop there), or name *by content* among the forms that 12.4 sets before the person.

### F3. Section 5's sentence describes the worker's command line, not its JVM: the option variables of the environment reach it

**Where.** `assumptions.md` §5, the standing-conditions bullet (new in round 6): "Its JVM sets no system property, and its options set only the heap, the stack, the collector, the compiler and the default class-data sharing (`-Xshare:auto`), so a method that Achates did not read behaves there as with the JVM's defaults (standing condition 2) …". The summary, 12.5: "Section 5 says how the tests meet it: the workers set no system property, and their options set only …".

**The code.** `Worker.java` lines 41 to 47 build `java -Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:auto -cp … WorkerMain …` and start it with `new ProcessBuilder(command)`, which hands the child the CLI's whole environment. `BatchProcess.java` line 142 starts the conformance batches the same way, through `sh -c 'ulimit -v …; exec "$@"'`, which keeps the environment too. The JVM reads `JAVA_TOOL_OPTIONS` (any JVM), `JDK_JAVA_OPTIONS` (the `java` launcher) and `_JAVA_OPTIONS` (HotSpot) from its environment, and none of the three is removed.

**Measured** (`env/`). `p.K#param(I)I`, the architect's accepted method, through `achates jvm-run --no-cache --heap-check` on `{"args":[1]}`:

| environment | outcome |
|---|---|
| none of the three | `throw java.lang.NullPointerException` |
| `JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `JDK_JAVA_OPTIONS=-XX:MaxJavaStackTraceDepth=4` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `_JAVA_OPTIONS=-XX:MaxJavaStackTraceDepth=4` | `throw java.lang.ArrayIndexOutOfBoundsException` |

This is the route that the summary's own measurements took: 11.4, "The options reached the worker JVM", and 12.5's appendix, "JAVA_TOOL_OPTIONS as shown". So the sentence holds of the worker's command line, and of its JVM only in an environment that holds none of the three. Where `achates`, the gate or a test JVM runs with one set — a CI image's `JAVA_TOOL_OPTIONS=-Dfile.encoding=…`, a monitoring agent's `-javaagent:…` — any option or `-D` reaches the workers. A model written to a non-default behaviour would then pass there: exactly the class that round 6 closed in the claim, now open in the evidence. The project already treats the three variables as JVM-argument channels elsewhere: `scripts/gate.sh` poisons them for its CPU probe (line 2171), `scripts/review-loaded.sh` unsets them, and `review/M5-T1a`'s `Text1` names them. By the letter, `-cp` also sets the system property `java.class.path`, which the sentence's "sets no system property" and "only the heap, …" omit. That is harmless, since no model reads it.

**Repair.** The worker and the conformance batches remove the three variables from the child's environment (`pb.environment().remove(…)`: `frontend/jvmrun` and `frontend/conformance`, untrusted, routed to their builder), and section 5 says so. Or section 5 states the environment as a condition of the evidence. M6-T2f's conformance runs of the library rows, which 12.9 already routes, should carry the same.

### F4 (sound direction). On the pinned JDK, the Flight Recorder retransforms `Throwable` and `Error`, so a recording JVM is outside A for every execution that throws

**Where.** `assumptions.md` §3, *The platform classes*: a class is that version's own only if "its bytes have not been changed since it was made". Its examples include "the class redefined or retransformed with other bytes (`java.lang.instrument`'s `redefineClasses` or `retransformClasses`; JVMTI's `RedefineClasses` or `RetransformClasses`)". And "An execution in which the JVM has used, before the activation or during it, for a class that the activation depends on, one that is not that version's own is outside A, whatever that class then does."

**Measured** (`jfr/`). On the pinned JVM, `-XX:StartFlightRecording` logs before `main` runs: `redefined name=java.lang.Throwable, count=1` and `redefined name=java.lang.Error, count=2`, beside `FileInputStream`, `FileOutputStream`, `RandomAccessFile`, `FileChannelImpl` and the socket streams. JFR's `ThrowableTracer` is loaded. A call `1 / 0` throws `java.lang.ArithmeticException` with and without the recording. Under the recording, `p.K`'s three null paths still throw `NullPointerException` (`settings/`).

**Consequence.** Every execution that ends in a `throw` runs `Throwable`'s constructor: an implicit `ArithmeticException` or `ArrayIndexOutOfBoundsException`, a `check.nonnull`'s `NullPointerException`, a dropped constructor's exception. On a JVM that records with JFR, that constructor has JFR's bytes, so each such execution is outside A, though its outcome is the one the model gives. The same follows from `jcmd <pid> JFR.start`, with no option at start: it retransforms the same classes in a running JVM, for the rest of its life. So on a recording JVM — a common production setting — the claim says nothing about any `throw` outcome. This is sound (it narrows A). It is part of 12.7's items 1 and 3 ("retransformed before the activation"), but neither the text nor the summary names the Flight Recorder, and a person approving "together" may not know that the JDK's own recorder is one of those mechanisms.

**For the person.** Accept it, and name the Flight Recorder among the examples, so that a reader sees that a recording JVM's `throw` outcomes are not covered. Or carve out the JDK's own instrumentation, which reopens "the bytes, not the mechanism" and would need its own argument. Not a gap in soundness.

## 4. What I tried that did not break it

### (a) An execution on another JVM inside A that disagrees with the model

Under R1, the definition is a tautology over the pinned claim: the model's outcome on the arguments agrees with the pinned execution (the claim), and R1 makes this execution agree with the same outcomes. I found no execution that it places in A and that disagrees; only R2 does (F1). I also tried:
- *Arguments with no abstracted value* (a `null` row outside a `T?`; an object of a subclass of a leaf class). No pinned counterpart exists, so the execution is outside A.
- *The existential.* "Has an execution" ranges over the pinned JVM's executions on any entry state with those arguments. Since every pinned execution in A agrees with the one model outcome, the choice does not matter.
- *Settings of the pinned execution.* Its options are free, and standing condition 2 binds behaviour, not options. A deeper `-Xss` can give a pinned execution in A where the default overflows. Sound.
- *A throw after writes* (by the JVMS, not run). `sum`'s kin `a[0] / b[0]` on `(x, x)` with `x = {0}` throws `ArithmeticException` on both JVMs. The state after a throw is not compared, so R1 places it in A on another JVM with shared arguments, and the model's `throw` agrees. So A on another JVM can hold entry states that the pinned JVM's words exclude, but under R1 only where the claim holds.
- *Divergence, another thread's writes, an agent on the other JVM.* Only the end counts, and where it matches, the claim holds of it.
- *"The pinned JVM by vendor and version."* Observation O3.

### (b) 12.4's plain statement

F2: a criterion decidable by inspection, closed without a list and not defeated by `Object`'s version number exists, and for other updates and vendors of SE 21 even the bytes decide. Whether the draft's criterion equals the pinned-only form in content: **yes under R1**, where the claim on another JVM is a theorem of the pinned claim and adds no execution and no counterexample. **No under R2**, where it claims agreement for `sum(x, x)` (F1). 12.4's "The criterion keeps exactly [v2's coverage of a later JVM wherever the model is right on it]" is not exact: observation O1.

### (c) The pinned JVM's settings, the routes, and normal runs

- *Settings* (`settings/`). `p.K`'s three null paths under sixteen settings: a Turkish locale, another time zone, ISO-8859-1 encodings, another line separator, `-XX:+ShowHiddenFrames`, `-XX:-OmitStackTraceInFastThrow`, `-XX:MaxJavaStackTraceDepth` of 0, 1 and 5, `-Xint`, `-Xss256k`, `-Xshare:off`, `-esa -ea`, `-XX:-StackTraceInThrowable`, a JFR recording. Only `-XX:-StackTraceInThrowable` and `MaxJavaStackTraceDepth=1` change `param`, to `ArrayIndexOutOfBoundsException`; 0 leaves the trace whole (measured: `NullPointerException`) and 5 still reaches index 4. The new reference closes both by class. `-Dfile.separator=Y` stops the JVM at start (`InternalError: Error loading java.security file`): no activation. `bang` and `expr` throw `NullPointerException` under every setting. This also measures, for the locale, time zone, encoding and line separator, the three null paths that 12.5's census could not walk (it hit its limit).
- *Routes beyond 12.5's three.*
  - An implicit exception's constructor is run by the JVM, not called by the activation. Its class is fixed by the JVMS, and its bytes by *The platform classes* (F4 is that rule at work).
  - The class loader's code, during linking, has three results: the class is found with the right bytes, with other bytes, or not at all. All three are standing condition 1's.
  - `-ea`: an analysed class's `$assertionsDisabled` that lifted code reads is an extracted constant, so under `-ea` it differs and the execution is outside A. `-esa` on a JDK assert in a called method falls under the reference.
  - State that the program sets before the activation (`System.setProperty`, `Locale.setDefault`) would make a called method behave otherwise than the reference, which puts the execution outside A. No v0.1 model reads such state (the census and the sweep).
  - The JDK's data files (`conf/security/java.security`, `tzdb.dat`): no model reads a file. The only native that the census reaches is `fillInStackTrace`.
  - I found no route that the three routes and the JVMS do not hold.
- *Normal runs.* The worker's settings (`-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:auto`) and the conformance batches' (`-Xmx512m -XX:+UseSerialGC -Xshare:auto`, `-Xint` or C2 with `-Xbatch` and `CompileCommand`, `ulimit -v`) change no modeled method's behaviour, so they stay inside the reference, which works by effect. So do a user's heap, collector and compiler options, and `-Xshare:auto` (the default archive, round 5's `b_cds/`). The one normal run I found outside A is JFR's (F4), and *The platform classes* puts it there, not the reference.

## 5. Observations (nothing the claim rests on, or the text's to decide)

- **O1. v4 also drops another JVM's execution that the pinned JVM cannot match at all.** 12.4 says the criterion "keeps exactly" v2's coverage of a later JVM "wherever the model is right on it", and 12.7 item 5 describes what v4 newly excludes as an execution that "ends otherwise than the pinned JVM's". Also excluded is an execution for which the pinned JVM has no execution in A at all, even where the model is right. An example is a recursion deeper than the pinned JVM's stack can hold: its `-Xss` is capped at 1 GB (`xss/`: `-Xss2g` is "Invalid thread stack size … exceeds the maximum representable size"), while another JVM, with a larger stack or smaller frames, returns the model's value. That is sound, and is what "pinned-only in content" means. For "together", item 5's row should say it.
- **O2. "The reference is fixed."** The JVM's default system properties come partly from the environment (`LANG`/`LC_ALL` → `user.language`, `TZ` → `user.timezone`) and from the platform (`line.separator`, `file.separator`), so they differ from machine to machine. They are fixed in effect only because no v0.1 model reads one. 12.8 rests that on the census, which did not walk the three intrinsics' null paths. §4(c)'s sweep measures those paths directly, and they are unchanged. The promise text names no environment. "The same on every machine for the methods that v0.1 models" would be exact.
- **O3. "By vendor and version" spans several builds.** 12.8 reads a Temurin `21.0.12.1+1` build for another platform as the pinned JDK, so its classes are that version's own. Some classes in the domain are platform-specific. `domain/` shows `java.io.UnixFileSystem`, `sun.nio.fs.LinuxFileSystem` and `jdk.internal.loader.ClassLoaderHelper` on the path that loads the program's classes, where a Windows build has its own. So "that version's class file of its name" reads per build, which the promise text does not say, and the evidence runs one build. Section 7's "what no run exercises" could name "a build of the pinned JDK for another platform". Harmless in v0.1: the modeled methods are platform-independent.
- **O4. Which conditions *Another JVM* moves.** It moves "the words and the other standing conditions" to the pinned execution. The condition of `soundness.md` §5 item 2 on the library's packages is "like the standing conditions" (§3's run-conditions paragraph) but not one, so a reader may apply it to this execution as well. Both readings are sound; naming it settles it.
- **O5.** 3.1 says "the same values" and §3 "the same abstracted values". They are the same by `same-behavior.md` §2. Wording only.
- **Unchanged and still as before:** `altMetafactory`'s breadth in the lambda exception (12.8), and the deferred census, which 12.8 now extends to the workers' settings. F3 is a reason for that census's part (c) to read the workers' environment too, not only their command lines.

## 6. For the person

- **My round-5 F1 and both observations are answered** (§1). *Another JVM* compares ends, so selection, initializers, S6 and N13 need no list. The reader's test and section 6's list are now worded as I asked.
- **F1 is the one finding about soundness, and one wording settles it.** *Another JVM* is sound when "ends as" means "agrees with the same model outcomes", which its "so that" clause says. 3.1's pointer and the summary's one-line argument read it as "ends alike". Read that way, an accepted `sum(int[] a, int[] b)` called as `sum(x, x)` on any other JVM is inside A, because the words now bind only the pinned execution, and it disagrees with the model by the shape rule. On the pinned JVM itself, `disjoint(a, b)` keeps that call out of A.
- **F2 bears on your choice in 12.4.** The draft's criterion and the pinned-only form are not the only two forms. A comparison by content, up to the class-file version number, over the same domain, is closed without a list, decided by inspecting the other JVM, and gives a later JVM a claim of its own. Whether it admits many later versions is not measured; the domain is broad. For another update or vendor of SE 21, even the bytes decide.
- **F3 is about the evidence.** Section 5's new sentence holds of the workers' command lines, but the workers inherit `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS` (measured, the summary's own route). The repair is a small runner change, routed to its builder, or a stated condition.
- **F4 is a narrowing to know before "together".** On the pinned JDK, a JFR recording retransforms `Throwable` and `Error`, so every execution that throws is outside A on a recording JVM, though its outcome is unchanged (measured). Accept it and name it, or carve it out.
- **Held:** no setting of the pinned JVM in a sweep of sixteen changes an accepted method's end inside the new reference; no route beyond 12.5's three and the JVMS; the workers' and conformance settings, a user's heap, collector and compiler options, and `-Xshare:auto` stay inside A. Under F1's sound reading, no execution on another JVM inside A disagrees with the model.
- As in rounds 3 to 5, nothing here makes the claim false on an execution that the words clearly place inside A on the **pinned** JVM. F1 is a reading of another JVM's clause, F2 and F4 are about what the text says and covers, and F3 is about the evidence. The disposition is yours.

## Appendix: the probes

`build/p1-r6-review/` (git-ignored), on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`), each JVM in about a second, one at a time (`-XX:ActiveProcessorCount=1`). The `achates` runs use the install's `kotlin-stdlib-2.4.20.jar`.

**`alias/`**: `q/S.java`, `javac -g`; `achates extract --compiler=javac --entry='q.S#sum([I[I)I'`, then `achates check`.
```
sum(x, x) = 2, x after = [1], a == b: true
sum(x, y) = 2, x after = [1], y after = [1], a == b: false
q.S#sum([I[I)I ACCEPTED ['nonnull(a)', 'nonnull(b)', 'unshared(a)', 'unshared(b)', 'disjoint(a, b)', 'clinit_ok', 'no_stack_overflow', 'no_oom']
```

**`env/`**: `achates jvm-run --no-cache --heap-check --classpath=build/p1-r6/cfg/classes:<stdlib> --method='p.K#param(I)I' --inputs=build/p1-r6/cfg/in1`; the first line under `env -u` of all three variables.
```
none               -XX:MaxJavaStackTraceDepth=4   {"v":"achates-value/0.1","throw":"java.lang.NullPointerException"}
JAVA_TOOL_OPTIONS  -XX:MaxJavaStackTraceDepth=4   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
JDK_JAVA_OPTIONS   -XX:MaxJavaStackTraceDepth=4   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
_JAVA_OPTIONS      -XX:MaxJavaStackTraceDepth=4   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
```

**`jfr/`**: `j.Main` calls `div(1, 0)`. Run with and without `-XX:StartFlightRecording:filename=…`, under `-Xlog:redefine+class*=info` (addresses and memory masked).
```
no JFR:   div(1,0) throws java.lang.ArithmeticException      (no redefine lines)
with JFR: [redefine,class,load] redefined name=java.io.FileInputStream, count=1
          … java.io.FileOutputStream, java.io.RandomAccessFile, sun.nio.ch.FileChannelImpl,
            java.net.Socket$SocketInputStream, java.net.Socket$SocketOutputStream, sun.nio.ch.SocketChannelImpl
          [redefine,class,load] redefined name=java.lang.Throwable, count=1
          [redefine,class,load] redefined name=java.lang.Error, count=2
          [class,load] jdk.jfr.internal.instrument.ThrowableTracer source: jrt:/jdk.jfr
          div(1,0) throws java.lang.ArithmeticException
```
`ThrowableTracer` also loads in a run that throws nothing, so it is loaded at the recording's start. The redefinition lines are the evidence.

**`settings/`**: `java <setting> -cp build/p1-r6/cfg/classes:<stdlib> p.K` (each line: `param`, `bang`, `expr`).
```
(default), -Duser.language=tr -Duser.country=TR, -Duser.timezone=Pacific/Kiritimati,
-Dfile.encoding=ISO-8859-1 -Dsun.jnu.encoding=ISO-8859-1, -Dline.separator=X,
-XX:+UnlockDiagnosticVMOptions -XX:+ShowHiddenFrames, -XX:-OmitStackTraceInFastThrow,
-XX:MaxJavaStackTraceDepth=5, -XX:MaxJavaStackTraceDepth=0, -Xint, -Xss256k, -Xshare:off,
-esa -ea, -XX:StartFlightRecording            NPE  NPE  NPE
-XX:MaxJavaStackTraceDepth=1, -XX:-StackTraceInThrowable   AIOOBE  NPE  NPE
-Dfile.separator=Y                             no main: InternalError: Error loading java.security file
```

**`domain/`**: `p.K` under the worker's flags with `-Xlog:class+load`. 692 classes in all. From `p.K` on, 260, of which 256 are the JDK's (`java.lang` 81, `java.util` 63, `jdk.internal` 49, `java.nio` 27, `sun.nio` 22, …) and 3 are the library's (`Intrinsics`, and `KotlinNullPointerException` and `UninitializedPropertyAccessException`, which the verifier loads). On the path that reads the jar: `java.util.jar.{JarFile, Manifest, Attributes, …}`, `java.util.zip.{ZipFile, ZipFile$Source, Inflater, CRC32, …}`, `jdk.internal.loader.{BuiltinClassLoader, ClassLoaders$AppClassLoader, ClassLoaderHelper, …}`, `java.io.UnixFileSystem`, `sun.nio.fs.{LinuxFileSystem, UnixPath, UnixNativeDispatcher, …}` (from the default archive).

**`xss/`**: `java -Xss1g -version` starts. `java -Xss2g -version`: "Invalid thread stack size: -Xss2g. The specified size exceeds the maximum representable size."
