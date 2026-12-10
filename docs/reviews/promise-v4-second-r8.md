status: findings for the person (promise v4, round 8, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 8

2026-10-14. Reviewed `581fc93b`. Requested ranges: `git diff 168e144e HEAD -- docs/promise/` and `git diff main...HEAD -- docs/promise/`. Read my rounds 1–7, the promise documents, summary section 14 before section 13, decisions **M6-P1, round 7, the person's answers** and **M6-P1, round 8**, the M6 plan and M6-P1-f1's original and amended tasks, PLAN §9 and its promise/claim rules, and the ownership value/call rules. This reviews the promise and the runner amendment **as planned**, not an implementation of that amendment.

**Independence.** No other promise review file, other reviewer's probe source, or commit subject was read. History printed hashes and dates. STATUS output was restricted to the prescribed anchored architect/second-opinion lines and Needs-a-human entries. Summary §14 was the route to the other review's round-7 topics: native effects and the missing pointer, alternate images and version-label keys, the execution domain, the withdrawn recursion example, inspection/choice qualifications, and the class-path property. Section 13, the required decisions/status entries and my earlier opinions supplied the older topics and their recorded independence limitations. I read no other round-8 result. New sources below are mine; the native control reuses my own round-7 probe.

**Property.** Every execution in A must agree with its accepted method's model under the complete outcome relation. Statements about coverage, image identity and what the evidence construction establishes must follow from the stated conditions and construction, including across successive launches and cache hits.

**Result.** S9, S10 and N16–N18 are answered at their intended semantic boundaries. I found no new execution inside A with a wrong model result. **S11** is a measured gap in the once-per-process image-check plan: a byte-identical writable copy is admitted, but its launcher can change afterwards. **S12** demonstrates that the cross-revision replay plant can turn green with main's unchanged key bug. **N19** keeps the initializer census distinct from disabling attach. **N20** supplies a concrete input-domain scenario to qualify the categorical “means, not scope” sentence. These are findings for the person, neither approval nor rejection.

## 1. Round-7 disposition

| Item | Round-8 assessment |
|---|---|
| S9: a native's extra write escapes the three-part comparison | Repaired. *A native method* explicitly compares all changes, including unrelated statics, on the pin and another JVM. The second way, *One condition for every step*, soundness 3.1 and section 5 item 2 carry it. Repeating my 7-to-99 probe under the proposed flags still changes the result, but the new condition explicitly excludes it. |
| S10: `-Xmx512m` changes an initializer's `maxMemory()` | Answered by an explicit choice of reference. The reference now takes that exact option/value when present in the run; it no longer compares this read against the default heap. This is a promise decision, not a conclusion from environment clearing. A different heap value remains subject to the default-behaviour test. The `-Duser.language` example now depends on the actual default, as it should. |
| N16: one load log is not every execution's classes | Repaired for that quantifier. One log covers only that run; generated code and effective definitions remain obligations. Comparing an image is sufficient for its stored class contents, not proof that every runtime definition came from them. The paragraph's explicit generated-code and redefinition qualifications must accompany its shorthand about a whole image. |
| N17: what counts as another JVM and as an execution | Answered. Earlier versions and implementations not conforming globally are named; the execution itself must still take SE-21-allowed steps, apart from the stated class-version exception. A compensating wrong `iadd`/`ireturn` trace stays outside the domain even if it returns 6. Item 5 distinguishes the old SE-21 whole-implementation test from the old later-version per-activation test. |
| N18: recording condition on the actual execution | Repaired. *The Flight Recorder*, *Its own conditions*, the final definition of satisfies A and soundness 3.1 bind this execution under both ways. A scalar call with preloaded classes is excluded during a recording too. I propose no carve-out from the person's decision. |

The earlier variant-field reach, exact-variant construction, loader/signature qualifications and effective-platform-definition repairs remain. Round 8 adds no manifest word and changes no equality row. The deferred initializer census and the separate question about the tool JVM are not established by this review.

## 2. S11 — An initial byte check does not make an admitted copy immutable

**Where:** assumptions section 5, *The controlled launch*; M6-P1-f1's amendment, *What is checked*, *When*, *The keys* and the per-route plants.

The plan accepts the home selected through `java.home` or `--jdk` when its entries have the pinned bytes. It checks once per tool process and retains that result for the process's life. Its reason is that the JDK files belong to root and are read-only to the session user. That is true of `/opt/java/openjdk`; it is not true of every **copy equal byte for byte** that the promise explicitly allows. The comparison specifies paths and contents, not an immutable installation or protection of the directories, links and targets through which those contents are read.

Fresh accepted program, compiled against the pinned library:

```java
public static int param(int x) {
    int[] b = null;
    kotlin.jvm.internal.Intrinsics.checkNotNullParameter(b, "b");
    return x;
}
```

Extraction/checking accept `P#param(I)I`; the unedited IR checks the null local and its model throws NPE. The source is the established stack-trace discriminator, freshly compiled here.

The probe copies the installed home into its own `build/` directory. Before launching, an independent path/content tree comparison, excluding `*.jsa`, reports:

```text
pin:  451 entries, 279554136 bytes
copy: 451 entries, 279554136 bytes
hash equal: true
```

This is an independent implementation of the specified comparison, **not the future builder's canonical pin encoding**. Equal paths and equal entry contents imply equal hashes under that encoding too. No installed JDK file is changed.

One controller process then:

1. sets its `java.home` to that initially identical copy;
2. creates a `JvmRunner(null)`, runs `param(1)`, and closes it;
3. replaces only the copy's `bin/java`, by renaming a scratch file into that path;
4. creates a second `JvmRunner(null)` and runs the same call.

The replacement is:

```sh
#!/bin/sh
exec /opt/java/openjdk/bin/java -XX:MaxJavaStackTraceDepth=4 "$@"
```

Results from the **actual main runner** (its source equals this branch's runner):

```text
first:  throw java.lang.NullPointerException
second: throw java.lang.ArrayIndexOutOfBoundsException
```

Both are uncached; each creates a worker. There is no concurrent race: the replacement is deliberately between launches in one process. A second controller using an absolute launcher path, exactly round 8's proposed worker flags, and an environment containing only `LANG=C.UTF-8` and `TZ=UTC` gives the same NPE/AIOOBE pair. This second controller is a simulation of the planned launch construction, not a run of unimplemented M6-P1-f1 code. Rehashing afterwards detects the changed bytes; the plan says not to do that check again.

Thus an implementation can perform every specified initial byte check and still launch nonchecked bytes later, retaining the initial identity for its results. Disabling sharing and attach and clearing the environment do not stop pathname replacement. Making leaf files non-writable alone is insufficient when their containing directory, a symlink or an ancestor can be replaced. This does not require changing the root-owned installed JDK.

**Needed:** state and establish the stability of the selected image/path for the lifetime in which its check is reused, or revise the reuse/launch construction so it actually supplies checked bytes. A genuinely protected installation or protected snapshot is one possible boundary. Merely asserting that all selected copies are root-owned is not a check. Add a sequential two-launch plant with an initially matching writable home (and, for a proposed permission check, a replaceable path to read-only contents). Also keep a cached result from bypassing image validation when the selected image is no longer valid.

The altered `param` execution is **outside A** under standing condition 2; S11 refutes the evidence-construction claim, not the model theorem. PLAN §9's normal runs on the protected installed home do not exercise this accepted alternate-home history.

## 3. S12 — The replay plant does not isolate the new JDK identity

**Where:** M6-P1-f1 amendment, *The keys* and *A test per route*, the store bullet; summary 14.3's statement that the changed code already moves every key.

The plant seeds an incorrect result using **main's runner**, then expects the new branch's runner on the pin to compute NPE instead of replaying AIOOBE. That can pass solely because the runner-code fingerprint changed. It does not demonstrate that the `jdk` field stopped naming version labels.

I reproduced that false green with a scratch copy of main's `jvmrun` jar. Every existing entry and every existing class file is byte-identical. The only addition is an unused, unreferenced class:

```java
public final class UnusedMarker {}
```

There is no image check, key fix or changed runner instruction in this jar. The actual `HeapMonitor.codeHash()` includes its classes, so the added class changes the worker-code portion of the key. The scratch Replay driver calls the actual `JvmRunner` with a `MemoCache` explicitly rooted under this probe's `build/` directory. The selected changed home is S11's wrapper; the parent JVM/version strings remain the pin's.

| Run | Runner | Home | Cache hit | Result |
|---|---|---|---|---|
| Seed cache 1 | main | wrapper | no | AIOOBE |
| Red control, cache 1 | main | pin | yes, zero workers | AIOOBE |
| The proposed cross-build comparison, cache 1 | main plus unused class | pin | no | **NPE** |
| Seed cache 2 | main plus unused class | wrapper | no | AIOOBE |
| Same-build control, cache 2 | main plus unused class | pin | yes, zero workers | **AIOOBE** |

The third row is the plant's expected green with the old bug fully intact, as the last row establishes. A prior control adding only a text resource did **not** change the key: `codeHash()` hashes class entries, not arbitrary jar resources. The successful experiment adds a class precisely for that reason. The jars and both stores are isolated scratch; no installed jar, shared store or product source was edited.

**Needed:** retain the migration/replay check for its useful purpose, and add a check that isolates the identity at fixed runner code. For example, inspect the actual key's JDK component against the checked image hash and require a plant that restores only the old label-based component to fail. Test all five named consumers, not just `JvmRunner`. A rejected image must also be refused before any old-key cache hit can return a result. Since production accepts just one pin, do not invent a second accepted production image merely to make the test possible; key-construction tests can supply controlled identities at that boundary.

The named census covers `JvmRunner`, `DiffUnits`, `DiffCommand`, `EvidenceJudge` and `Harness`; `ExtractionMemo` is explicitly and separately deferred. I found no additional product evidence-JVM launcher in the prescribed source search: Worker and the conformance batches remain the two. The finding is about the acceptance plant's discriminating power, not a claim that the builder has already failed to change those consumers.

## 4. The semantic attacks and the plain coverage account

### Native effects, options and the first way

My round-7 native driver, under the proposed `-Xshare:off`/disable-attach worker flags, still prints:

```text
before=7
entry=7
after=99
resource-same=true
```

It binds `Throwable.fillInStackTrace(int)` to the previous wrapper that calls the pinned native and additionally writes the extracted table. Round 8 now excludes exactly that additional change, irrespective of class-file equality. The argument works on an alternative JVM's own native body too: extra writes, initialization-state changes, or a differing overlap copy fail the whole-effect comparison. The reference must mean the pinned native's implementation, not the current rebound binding; the explicit example makes that reading clear. No new in-A native mismatch was found.

The evidence-option exception is confined to the listed options **with their listed values**, not all heaps, collectors or compiler settings. No modeled operation reading one of those settings was found. Arbitrary initializer reads still have the explicit reference and their other effect constraints; the admitted `maxMemory()` example is now consistent with section 5. This is not a claim that a launch configuration establishes every initializer's behaviour.

For the first way, fix the model outcome `F(v)`. Its pinned witness agrees with `F(v)`, and the premise requires both executions to agree with exactly the same model outcomes. Hence the other execution agrees with `F(v)`. Actual ownership/run words and the recording condition are additional premises. Equal returned scalars with different shape, aliased throwing inputs, compensating non-JVMS instruction errors and timeout-as-divergence do not evade those premises. No alternate JVM was installed or claimed tested.

### N19 — Disabling attach does not establish the deferred initializer census

Fresh accepted source:

```java
class RecEntry {
    public static int f(int x) { return RecH.inc(x); }
}
class RecH {
    static {
        jdk.jfr.Recording r = new jdk.jfr.Recording();
        r.start();
        // Probe reports r.getState() to stderr.
    }
    public static int inc(int x) { return x + 1; }
}
```

Both lifted methods are accepted. A clean direct launch with **exactly the proposed worker options**, including `-XX:+DisableAttachMechanism`, prints `recording=RUNNING` and `f=6`. The recording begins inside f's activation. The model's increment still agrees, but *The Flight Recorder* puts that run outside A.

The [Recording API](https://docs.oracle.com/en/java/javase/21/docs/api/jdk.jfr/jdk/jfr/Recording.html#start()) starts an in-process recording; the [launcher option](https://docs.oracle.com/en/java/javase/21/docs/specs/man/java.html#advanced-serviceability-options-for-java) controls the separate attach mechanism. My native control likewise loads/rebinds code without attaching. These controls do not reopen S9 or N18: they demonstrate why summary 14.9 correctly retains the initializer census. Section 5's construction and section 7's “no test meets” list need that premise established for the actual fixture population before acceptance. A scan of property writes in harness code alone is not that census. I have not found or alleged an existing gate fixture that starts a recording.

### Item 14.7: the seven changes

The seven classes are accounted for: changed executed platform definitions, stale/custom archives, load-time/patch/search-path definitions, consulted-only platform classes, other JVMs, configuration-dependent calls, and native whole effects. Item 1 now also explicitly removes harmless recording activations. Item 6 correctly excepts the specified evidence settings from round 7's narrowing. Item 7 reaches the pinned native-binding simulation as well as alternative implementations.

Read items 1–4, 6 and 7 together with item 5: on another JVM the **first** way can still admit an agreeing execution whose witness alone meets one of those standing conditions. For example, an earlier JVM's differing platform definition can remain covered when its execution agrees with the pinned witness and its own conditions hold. The recording ban is different: it binds that actual execution. Thus “v4 puts each outside A” in 14.7's introduction is not an unconditional statement about every other-JVM instance of each row. Item 5(ii) supplies the exception. This qualification should travel with a shortened account given to the person.

I found no eighth independent class of v2 correction in the round-8 diff. The old deep-recursion example is properly withdrawn; a single thread's measured stack cap did not establish absence of every pinned witness. The protection and test issues S11/S12 are evidence-construction obligations, not new assumption words.

### N20 — Input representability can distinguish the two ways

The proof in *What they rest on, and what they cover* is valid **conditional on a pinned execution in A existing on the abstracted values**. Agreement with one model outcome determines the same outcome-equivalence class under the exact value/shape relation. It does not prove that every input of another JVM can be built on the pin. “No such execution is known” and the final categorical “a means, not scope” should not be interchangeable.

Concrete accepted shape:

```java
public static int len(byte[] a) { return a.length; }
// aload_0; arraylength; ireturn
```

Consider another JVM with the compared platform class contents and SE-21 instruction semantics that can hold a byte array of length `Integer.MAX_VALUE`, allocated **before** this activation. Call len on that fresh unshared array. The activation allocates nothing, calls no method, starts no initializer, and returns 2147483647. Its model does too. On the reading that the second way's choice clause concerns the activation's specified steps and class generation concerns class contents, this meets the second way. Its `[B` class is ordinary; an array instance's length does not change that class's members or code. The reference native-effect requirement has no native invocation here.

The first way asks for arguments **built on the pinned JVM** with the same abstracted array length and contents. HotSpot imposes an array-size ceiling below this length. Measured on this installation with only `-Xmx64m`, so no huge allocation or enlarged resource budget:

```text
small=2
java.lang.OutOfMemoryError: Requested array size exceeds VM limit
```

The failure is before entry of the large len call; it is not an in-A pinned activation returning the wrong answer. Extraction/checking accept len independently. [OpenJDK 21u's array ceiling](https://raw.githubusercontent.com/openjdk/jdk21u/master/src/hotspot/share/oops/arrayOop.hpp) deducts header words and alignment from the maximum int; [its primitive-array allocation](https://raw.githubusercontent.com/openjdk/jdk21u/master/src/hotspot/share/oops/typeArrayKlass.cpp) checks that ceiling before allocation. These implementation restrictions differ from [the JVMS array-allocation semantics](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.newarray). The upstream source explains the observed implementation limit; it is not a byte audit of every build carrying the pin's version label.

This is a **specification scenario, not a measured execution on an installed alternative JVM**, and I do not claim an exhaustive proof against every conceivable corrupted/native-created HotSpot state. It is nevertheless a concrete missing argument in the assertion of equal scope. If “as the pinned version makes it” or “a choice ... the pinned JVM can make” is intended to require pinned **input-instance representability**, including allocations before entry, state that additional restriction. Their present subjects are generated classes and activation steps. Otherwise describe the second way as potentially adding this input-domain coverage, even though no released alternative has been measured here. No large array, deep recursion, enlarged stack, or increased test count is needed to ask or resolve that textual question.

## 5. Evidence, limits and handoff

Scratch: `build/review-probes/promise-v4-second-r8/`, including `probes.py`, `cache_probe.py`, `array_probe.py`, the drivers, byte-identical initial image copy, jar copy, two kinds of control stores, unedited IR/manifests and `results.json`. This review retains the reproducible source shapes, operations and outputs; no fixture marker or review set was added, as the brief directs. API/spec observations are kept here within the reviewer's allowed paths.

Every achates probe process set `ACHATES_CACHE` to that scratch directory. The only CLI probe commands were extraction/check, which take no cache-mode option here. Worker probes used `JvmRunner(null)`; replay probes explicitly constructed `MemoCache` at scratch paths. No shared store, evidence publication, gate, T1/T2 suite, product source, golden, promise file or lock was changed. The installed JDK and jars were never edited. No new Lean execution is claimed; model outcomes follow from the unedited accepted IR.

All completed subprocesses took less than one second. Representative wall/child CPU seconds: compile 0.605/1.071; extraction/check 0.208–0.255/0.347–0.422; two main workers in one controller 0.207/0.339; proposed-flags controller 0.106/0.148; in-process recording 0.141/0.219; native control 0.039/0.043; replay runs 0.116–0.179/0.180–0.290; array-limit probe 0.041/0.052. Copying the JDK took 0.092 wall s; the independent hashes took 0.204–0.206 wall s each.

Scratch corrections: the first generated Repeat source had a quoting error, fixed by copying a separately written wrapper file; the native driver first used the wrong class-output directory; one Python helper initially resolved its scratch root against stdin and failed before a JVM ran. The text-resource cache control stayed red; the subsequent unused-class control is the recorded false green. No product rule or expected verdict was altered to obtain these results.

This second-opinion step is complete. Parent M6-P1 remains in progress for disposition, any architect revision, the person's approval/choices, the runner amendment's merge and post-approval acceptance. The specific **no gate** instruction governs this step. No trusted implementation path was edited, so no implementation review request is created. Nothing is pushed.

Validation: `git diff --check` passed. `make check-promise` fails exactly the three unapproved draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`). Required foreground `make t0` passed: wall 4.2/180 s, judged CPU 4.6/120 s, f1.00, Q2/1; all steps ok, Gradle memoized, no affected fixture or differential result. The ordinary pre-commit hook enforces T0 again. No gate or T1/T2 run.
