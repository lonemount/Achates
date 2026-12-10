status: findings for the person (promise v4, round 7, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 7

2026-10-14. Reviewed `c6ed4b9b`. Revision: `git diff 51500667 HEAD -- docs/promise/`; whole v4: `git diff main...HEAD -- docs/promise/`. Read my six preceding opinions, all five promise documents, summary section 13 before section 12, decisions **M6-P1, round 6, the person's answers** and **M6-P1, round 7**, M6's plan and tasks (especially M6-P1-f1), PLAN §§9, 11.7–11.8 and 13, the ownership value/call rules, and L35's exception-constructor rule. This is the promise's second opinion, not approval of an implementation or the promise.

**Independence.** No other review file or source under `build/p1-r*-review/` was opened. History printed hashes and dates only. STATUS output was limited to the prescribed anchored architect/second-opinion lines and Needs-a-human entries. The permitted architect material, especially summary §13, supplied the other review's round-6 topics: outcome/shape equivalence, the second way, inherited options, Flight Recorder instrumentation, the stack cap, defaults, platform builds and the wording observations. Section 12 and my required prior opinions supplied older topics and their recorded independence limitations. I read no other review's round-7 findings. These probes use fresh source and my own previous second-opinion examples.

**The person's latest answers.** The session supplies “keep it narrow” and “still together” (2026-10-13, about 22:21, through the operator). They settle §13.8: no recording carve-out, and v2's corrections including item 5's widening stay with M6 in one v4. The reviewed decisions/summary still contain the earlier open questions; their recording belongs to the architect's next step. This review does not ask those questions again. N18 below identifies where the literal blanket recording decision needs to be carried into the condition.

**Property.** Every execution in A must agree with the accepted method's model under the entire outcome relation, including return-state shape; every cross-JVM route must preserve that implication. The account of what an inspection or a controlled evidence launch establishes must distinguish its actual guarantees from additional run conditions.

**Result.** S7 and N14 are repaired; S8 has an explicit construction and merge dependency; N15's narrowing is named. **S9** gives a reading of the second way that admits a native side effect not constrained by class content or standing condition 2's stated result/argument comparison, supported by an accepted program and a local native-binding simulation. **S10** is a measured counterexample to the inference that the fixed launch makes *every* initializer call behave as with default options. **N16–N18** concern the inspection's scope, the scope explanation, and carrying the person's recording decision. Findings for the person; neither approval nor rejection.

## 1. My round-6 items

| Item | Round-7 assessment |
|---|---|
| S7: running the pin does not decide membership generally | Repaired for the first way. Positive terminating witnesses, no negative conclusion from a failed witness, no timeout proof of divergence, and inspection/proof as another means are now distinguished. The common basis is distinguished from quantified coverage. N16 concerns the new second-way inspection description. |
| S8: options inherited by workers | Answered as a planned construction, not implemented on this branch. M6-P1-f1 builds the environment from constants, covers both launchers, requires red/green plants, and must merge before v4's acceptance gate. Fresh worker and batch measurements below confirm the red side. S10 is a different remaining inference. |
| N14: aliased throwing call on another JVM | Repaired. `disjoint` and the other words bind the actual execution, including their run parts. `boom(a,a)` remains outside A even when its IAE matches the pinned disjoint call. `soundness.md` 3.1 and the final definition of satisfies A agree. |
| N15: initializer reading a changed property | Answered by the chosen conservative restriction. The kinds list now explicitly reaches initializer calls, and the default reference applies even when the method's final result does not change. This wider scope makes S10 consequential. |
| N10/N12: full harness census, initializers included | Still a dependency, not established by this review. A launcher census and an environment boundary do not themselves establish arbitrary initializer behaviour. |

The earlier repairs of node/variant reach, exact-variant construction, signed/sealed jar wording and effective platform definitions remain. No new manifest word appears, and no equality row changes in round 7.

## 2. The first way held

Fix the model's value `F(v)`. Its pinned witness `P` satisfies A, so the pinned claim gives `agree(F(v), P)`. The first way requires every model outcome to agree with both `P` and the other execution `E`, or neither. Consequently `agree(F(v), E)`. The execution's own words are an additional premise, not transferred to the witness. A first-way counterexample would already refute the pinned claim or violate that equivalence premise.

I tried equal scalar results with different written arrays, changed unwritten parameters, new sharing at return, an exception subclass, and aliased arguments to a throwing method. The explicit complete relation or the own-conditions premise excludes each. Matching JSON alone cannot certify the shape/history part. A timeout supplies no divergence proof. A nondefault other-JVM configuration or different analysed bytes can still qualify by the first way, but only if the full relation and its own conditions hold; §13.9 correctly identifies that deliberate scope.

The positive-check paragraph should keep the own-conditions premise visible: establishing the pinned witness's conditions and matching two throws alone does not establish the actual execution's `disjoint`. The operative definition is unambiguous; this is not N14 returning.

## 3. S9 — Native effects are not class content, and the stated Behaviour comparison does not bound all of them

**Where:** standing condition 1, *The second way*, especially “the same members, flags, attributes and code”; standing condition 2, *Behaviour*; summary §13.9's native answer.

Fresh accepted source:

```java
package p;
public class P {
    public static final int[] TABLE = {7};
    public static int nativeShape() {
        new IllegalArgumentException();
        return TABLE[0];
    }
}
```

Extraction and checking accept `p.P#nativeShape()I`. Its words are exactly `clinit_ok`, `extracted_constants`, `no_stack_overflow`, `no_oom`. No arguments, writes, callees or externals. L35 explicitly drops a constructed exception discarded by `pop`. The unedited IR reads its extracted `[7]` constant and returns element zero; its specified model value is 7. No new Lean executable run is claimed.

Consider another SE-21 JVM whose platform class files and generated classes meet the second way exactly, and whose instruction, linking and initialization semantics are SE 21's. Its built-in native implementation of `Throwable.fillInStackTrace(int)` performs the pinned native operation, then also writes `P.TABLE[0] = 99` when invoked in this program, and returns the original receiver. No class file changes. There is no agent, redefinition, asynchronous writer or native rebinding in this alternative implementation's execution; the extra write belongs to the called native body on the activation's thread.

On the explicit outcome/argument-effects reading of *Behaviour*, the condition does not exclude this:

- The constructor still returns normally, with the ordinary initialized exception. The native returns the same receiver and makes the same changes to that receiver; none of these calls receives `TABLE` as an argument.
- The additional write is outside what these calls were given. The condition's stated comparison is their outcome, exception class and values written into what they were given. It does not explicitly require equality of all other effects. Earlier rounds made the separate platform-content restriction precisely because the per-call comparison alone did not exclude such effects.
- `TABLE` is `[7]` at entry, its anchor. No initializer writes it afterwards. The native write is inside the activation and outside an initializer, so neither part 2 nor part 3 of `extracted_constants` excludes it. That word deliberately does not demand equality at every subsequent read.
- No reference-parameter word applies. The analysed bytes are unchanged. No exceptional condition occurs. The native call and ordinary array write do not require a JVM bytecode instruction to have different semantics.

The method returns 99, while the model gives 7. The first way excludes this execution, but the second admits it under that reading. Copying the pin's **class files** does not copy its native implementation. Saying that natives reach the claim through standing condition 2 (§13.9) leaves this particular effect unaccounted for.

The relevant specification boundary is concrete: a native method has no `Code` attribute ([JVMS §4.7.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.3)); the JVM specification leaves implementation details outside the instruction contract ([§2.13](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.13)). Requiring the JVMS alone does not identify the C body behind this declaration. This scenario does not claim that a released vendor intentionally supplies this behaviour.

### Local simulation, explicitly distinguished from another-JVM evidence

A scratch JNI library calls the original exported `Java_java_lang_Throwable_fillInStackTrace`, saves its result, writes 99 into a saved reference to TABLE with `SetIntArrayRegion`, then returns that original result. A separate driver initializes P, calls the control, loads this library and registers the wrapper for `(I)Ljava/lang/Throwable;` **before** the tested activation. It then invokes the unchanged accepted method:

```text
before=7
[warning][jni,resolve] Re-registering of platform native method: ...
entry=7
after=99
resource-same=true
```

The native C body is, omitting registration/error plumbing:

```c
jobject result = original(env, receiver, dummy);
jint value = 99;
(*env)->SetIntArrayRegion(env, table, 0, 1, &value);
return result;
```

This measured process uses the pinned JVM and a changed native binding. It establishes the accepted bytecode shape and that the side effect changes its returned value without changing class-file bytes; it is **not** a run on another installed JVM, nor a claim that the pinned reference incorporates a replacement native. Resource equality alone would not prove effective byte equality in a transformer experiment; here the probe installs no transformer and calls no class redefinition API. [JNI RegisterNatives](https://docs.oracle.com/en/java/javase/21/docs/specs/jni/functions.html#registernatives) changes the implementation bound to a native declaration.

**Needed:** make explicit which condition excludes the alternative native's extra effects. A requirement on full relevant native effects/implementation fidelity could do so; the present class-file comparison and the explicitly limited argument-effects comparison do not. If “behaves” is intended to compare *all* effects despite the following narrower enumeration, say so and reconcile that reading with the earlier side-effect rationale. This review does not silently strengthen that word or choose a promise change for the person.

PLAN §9's conformance on the pin cannot establish the native implementation condition on another JVM. Increasing the input count would not repair its missing scope.

## 4. S10 — The controlled launch changes a called initializer method even with a clean environment

**Where:** standing condition 2's new initializer sentence; section 5, *What the command line sets*, its conclusion “So a method that Achates did not read behaves there as with the JVM's defaults”; `soundness.md` section 7's corresponding “no test meets” claim.

Fresh accepted pair (the probe writes the observed `heap` to a scratch file):

```java
public static int f(int x) { return H.inc(x); }
// In H:
static {
    long heap = Runtime.getRuntime().maxMemory();
    // Probe only: record heap in build/; propagate an I/O failure.
}
public static int inc(int x) { return x + 1; }
```

H first initializes inside `f`. Extraction with `--closure` accepts both lifted methods; f has only `clinit_ok`, `no_stack_overflow`, `no_oom`. There are no reference arguments or extracted constants, and the initializer completes normally.

Both direct runs below start the pinned Java by absolute path with **exactly** `LANG=C.UTF-8` and `TZ=UTC`, no other environment entries:

| Options | `maxMemory()` read by H | `f(5)` |
|---|---:|---:|
| JVM defaults, no heap/collector options | 1,879,048,192 | 6 |
| Worker's fixed `-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:auto` | 518,979,584 | 6 |
| Actual uncached worker, clean option-variable environment | 518,979,584 | 6 |

No memory or stack exhaustion occurs. The [Runtime API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Runtime.html#maxMemory()) returns the VM's maximum attempted memory, so this is an expected observation of the fixed heap configuration, not a JVM defect. SerialGC's usable maximum need not equal the nominal 512 MiB; the measured numbers are the reference here.

Standing condition 2 expressly binds this initializer call, whether or not the accepted result changes. With its reference defined as **no options**, this run is outside A. Yet it uses exactly the proposed controlled launch, and its ordinary value/shape comparison passes. The exception in section 5 for *running out* of stack/heap does not cover reading the limit without exhausting it. This remains after M6-P1-f1 clears every inherited variable.

Thus S8's repair is useful but does not establish the broader conclusion now claimed. No unfixed default read by a modeled operation was found; **the newly explicit initializer scope is larger than the set of modeled operations**. The full initializer census needs to establish the remaining condition, or the evidence description must acknowledge these possibly passing out-of-A runs. A clean launch is a configuration guarantee, not a proof of all unread-method behaviour. Changing the reference to the worker's settings would be a different promise decision, not a routine runner fix.

The earlier `System.getProperty("user.language")` narrowing is likewise conditional on differing from the actual default: giving `-Duser.language=tr` on an environment whose default is already `tr` does not itself change that call's result. The formal condition says this correctly; the summary's shorthand should not make the presence of `-D` alone decisive.

## 5. N16 — A load log is one execution's set, not all executions' classes

**Where:** *What each way decides*, “for its executions at once”, followed by inspection of `-Xlog:class+load` and comparison to a class file by name.

Fresh accepted program:

```java
static int f(int x) { if (x == 0) return 0; return Later.inc(x); }
// Later's initializer constructs CRC32 and calls update(5).
static int inc(int x) { return x + 1; }
```

Two fresh direct runs with class-load logs return 0 and 2. `java.util.zip.CRC32` is absent from the log for input 0 and present for input 1. Extraction/checking accept f and inc. A changed CRC32 in another JVM therefore need not be inspected by the log of the first execution. Initializers can choose more classes dynamically, and generated classes have no installed class file under their full runtime name. Prior rounds also established that a resource read need not supply the effective redefined bytes.

The operative second-way predicate is per execution, over its dependency set and effective classes; it still excludes a differing dependency when that execution reaches it. The described log inspection does not establish it **for all executions at once**. Nor does a log give the bytes or generator correspondence. A proved closed overapproximation, or comparison of the whole relevant image plus generated-class obligations, can be a sufficient inspection in a restricted setting. State that additional premise; do not give one observed trace its universal force. This is an evidence/procedure overstatement, not a new class-content mismatch on the pin.

## 6. N17–N18 — Scope, item 5, and the recording decision

**N17: distinguish whole-implementation conformance from an allowed execution.** Item 5 correctly acknowledges that the first way can cover another JVM that the pinned-only promise does not cover. Its soundness argument is the full relation, not testing that JVM's implementation. However, the package still defines an *execution* as a run the JVMS allows, and `soundness.md` §§2 and 3.1 repeat that domain.

Two concrete readings differ. An otherwise faulty JVM runs `inc(5)` through the specified four instructions and returns 6: its execution is JVMS-allowed, even if its division implementation is wrong elsewhere. Conversely it implements `iadd` as adding one extra and `ireturn` as subtracting one, and still returns 6 here: the end agrees but those intermediate steps are not a JVMS-allowed execution of this method. The first-way paragraph by itself admits the latter; the unchanged execution definition does not. Describe the widening as applying to allowed executions of an implementation not globally conforming, or explicitly place the broader traces if intended. “Every execution of such a JVM” in §13.7 should not silently override the definition. The first way remains sound by its outcome premise on either choice; the issue is which scope is being approved together.

For a **later version**, v2 already used a per-activation test: each instruction, linking step and initialization step that the activation takes must mean what SE 21 says. A fault elsewhere in that later JVM therefore did not necessarily exclude this activation under v2. Item 5's statement that v2 excluded every execution of such a JVM needs that qualification too. This is bookkeeping of the old and new domains, not a request to revisit “still together”.

The second way's larger-stack example is an illustration conditional on its premises, not evidence from this pass: no large recursive run, increased stack test or alternative JVM was run. A 1 GB configured-stack cap alone is not a test that no permitted pinned execution can be a witness; the first way is existential and compilation affects stack use. This does not restore round 6's claim that both scopes are identical.

**N18: a blanket no-recording decision is not an own condition yet.** I read the supplied “every activation on a JVM with a recording on stays outside A” as settled, with no carve-out to propose. The current draft derives a dependency-based exclusion on the pin, rather than stating that unconditional condition. Moreover, the first way moves platform conditions to the pinned witness. `inc(5)` on **another** JVM with a recording, returning 6 with its own words met, still qualifies through a clean pinned witness. No mutable arguments or shape complication is involved. That is sound as a transfer, but is not the blanket recording exclusion in the supplied answer. Carry that answer to the actual execution under both ways if the blanket wording is intended literally; do not rely on instrumentation of a witness that need not record. Similarly, a recording begun after a scalar method's classes were loaded is not automatically excluded by the dependency explanation alone.

Measured on this pin: startup recording retransformed nine named classes, including Throwable, Error and the stream classes, and the control still returned 7 / 6. Adding `-XX:FlightRecorderOptions=retransform=false` still produced nine redefinition log entries on this installation; it did not evade the exclusion. Both JVMs finished in under 0.3 s. No carve-out follows from equal results. The data support the default-startup example, not an assertion about every recording implementation or every start time. The native and class-log findings do not change the person's “still together” decision.

## 7. Controlled-launch plan and red plants

I searched product `ProcessBuilder`/`Runtime.exec` sites in the named scope. I found no third product evidence-JVM launcher: Worker covers `jvm-run`/diff/evidence, and Harness's JVM batches reach BatchProcess. Other observed launches are git, Lean/build tools, and tool/supervisor processes. JVM conformance passes `NO_ADDRESS_SPACE_LIMIT`; BatchProcess's `sh` wrapper is for capped processes, principally Lean. The plan's absolute-shell-path requirement is prudent if that route is reused, but the present JVM route does not require that shell.

Fresh measurements of the **actual Worker**, and separately the **actual BatchProcess** invoked by a scratch observer batch with the JVM flags and `NO_ADDRESS_SPACE_LIMIT`:

| Environment plant | Worker | BatchProcess |
|---|---|---|
| No option variable | NPE | NPE |
| `JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4` | AIOOBE | AIOOBE |
| `JDK_JAVA_OPTIONS=-XX:MaxJavaStackTraceDepth=4` | AIOOBE | AIOOBE |
| `_JAVA_OPTIONS=-XX:MaxJavaStackTraceDepth=4` | AIOOBE | AIOOBE |

These directly support the planned red tests. `git diff main HEAD -- frontend/jvmrun frontend/conformance` is empty: those sources are main's runner here, without checking out or touching main. No full conformance suite or store record was run.

An additional `ACHATES_REVIEW_UNLISTED=plant` reaches both children while their compared results stay unchanged. Worker probes with `LD_PRELOAD=/nonexistent/review.so` and `LC_ALL=C` also return the control value 6; the latter changes `native.encoding` to `ANSI_X3.4-1968`. An outcome-only plant would incorrectly pass on main. **The plan already requires the observer's exact environment-map assertion**, so these do not defeat its stated acceptance: that assertion catches the inherited values, even when the launcher ignores a name or its effect is outside compared output. Preserve it, and test an arbitrary unlisted name to distinguish construction from removing a known list. Do not require a nonexistent preload path to change the method's result as proof of a useful plant.

No variable can cross the *specified* empty-map-plus-constants construction by mere inheritance; implementation remains the builder's obligation. Pin-path construction must also avoid deriving that path from an unvalidated mutable `java.home`, and the census test should observe process construction, not assume a grep for the literal string `java` proves the property. These are implementation review points, not a claim that M6-P1-f1 has failed before it is built. Its merge-before-v4-acceptance order answers the old temporal contradiction; this session does not run that gate.

## 8. Evidence, limits, and handoff

All probes are ignored scratch in `build/review-probes/promise-v4-second-r7/`: `probes.py`, `more.py`, native C/driver, batch and route drivers, unedited IR/manifests, outputs and timing JSON. The durable record is this review, including its source shapes and measurements. No fixture marker, review set, experimental-store record, golden, product edit, promise edit or lock edit. API/spec observations are recorded here within the reviewer's allowlist.

Only installed Temurin `21.0.12.1+1` and the pinned Kotlin 2.4.20 jar were used. No other JVM was downloaded. S9's alternative JVM is a specification scenario, with a pinned native-binding simulation; the simulation is not mislabeled a released-vendor in-A execution. Model results are read from unedited accepted IR and L35, not claimed new Lean runs.

Every completed exploratory subprocess took less than one second. Representative wall/child CPU seconds: compilation 0.4/0.7; extraction/checking about 0.22–0.27/0.37–0.44; workers 0.25–0.28/under 0.5; batch probes 0.11–0.12/0.19; clean JVM comparisons 0.022–0.024/0.024–0.029; native driver 0.021/0.020; recording probes 0.26–0.28/0.47–0.49. Route compiles/checks took 0.25–0.34 wall s; each route JVM took 0.016 s.

Two scratch corrections are disclosed: `extract` and `jvm-run` on this revision reject `--cache` (option errors before any run); `jvm-run` was therefore run with `--no-cache`, and **every achates probe process overrides `ACHATES_CACHE` to the scratch path under build/**. `JvmRunCommand` constructs no MemoCache under `--no-cache`; no shared store is used. The native build first lacked system C headers, and its initial `dlsym(RTLD_DEFAULT,...)` did not find libjava's local symbol. Scratch-only minimal declarations plus the bundled clang/linker and explicit `dlopen` fixed those; no installed JDK/toolchain file was edited.

The second-opinion step is complete. Parent M6-P1 stays in progress for disposition, the architect's text/decision follow-up, the person's approval, M6-P1-f1's merge and post-approval acceptance/gate. The specific brief says **no gate** and overrides the generic continuation's gate/Done request. No trusted implementation paths were edited in this session, and no implementation review request is created. Nothing is pushed.

Validation: `git diff --check` passed. `make check-promise` fails exactly `assumptions.md`, `same-behavior.md` and `soundness.md`, as expected for the unapproved draft. Required foreground `make t0` passed: wall 4.3/180 s, judged CPU 4.7/120 s, f1.00, Q2/1; all steps ok, Gradle memoized, no affected fixture or differential result. The ordinary pre-commit hook enforces T0 again. No T1/T2 or gate run.
