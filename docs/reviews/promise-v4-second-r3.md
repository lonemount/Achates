status: findings for the person (promise v4, round 3, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 3

2026-10-14. Reviewed head `3cf0ec74`; round-3 promise changes are `910eba7a..3cf0ec74 -- docs/promise/`, all v4 is `main...3cf0ec74 -- docs/promise/`. Read my first two opinions, the promise documents, the summary's section 9 before its round-3 rows in section 3, decisions **M6-P1, round 3** and **M6-P1, round 3, the person's answer**, and **M6-T2a-r3**, KU3 and KU5 on `M6-T2a`. Also read PLAN §§9, 11.7–11.8 and 13, the relevant ownership/value rules, and the JVM/API sources below. The classpath rules and M6 boundary machinery remain implementation dependencies, not implementations reviewed here.

**Independence limitation.** I opened none of `promise-v4.md`, `promise-v4-r2.md`, `promise-v4-r3.md`, or the other reviewer's probe sources. History printed hashes and dates only. I read the other review's topics as the permitted summary §9 and the requested decisions describe them, including §9.8's explicit redefinition question. However, my initial STATUS filter was defective: it exempted a line containing “second opinion”, including reviewer-step lines that mentioned a later second opinion. That broad tool result was heavily truncated; I did not reopen those entries or use them to choose probes, but cannot certify that this pass was blind to all reviewer summaries. This compounds the limitations disclosed in my earlier rounds. The probes below are fresh; the redefinition topic was supplied by the brief and §9.8, not independently discovered.

**Property.** Every execution satisfying A must agree with its accepted method's model, and the conditions must say unambiguously which library definitions and executions they exclude. The separate classpath and evidence descriptions must claim only the name/byte correspondence and tests that their mechanisms establish.

**Result.** S3 and N5–N7 are answered. S4 below is a concrete remaining gap on the definition-event reading of the new condition: a library class redefined before entry gives **JVM 99 / generated model 7**. N8–N10 concern ordinary archived classes, what library lambdas can call, and the unfinished harness census. None is an approval or rejection; the person decides the promise's meaning.

## 1. Disposition of my earlier items

| Item | Round 3's answer | Assessment |
|---|---|---|
| S3, signature/sealing overclaim | *As the JVM's class loaders read it* expressly excepts checking signatures and seals and claims the successful-definition direction only. Section 5 points to it. | Repaired. My changed signed jar and split sealed package are now described exceptions, not counterexamples to that direction. No new assumption word is needed for them. |
| N5, delegated node | *The node by its name* includes a parent's later `S` loaded by delegation and limits the sibling-loader explanation accordingly. | Repaired. My prior parent/child probe is excluded by case 3; the independent sibling hierarchy is not excluded merely by its name. |
| N6, erased variant | Section 7 limits the untagged observation to leaf types and explicitly requires the node variant from M6-T4e. | Repaired as a future harness requirement. Two empty variants, or variants with identical fields, must compare unequal. This does not require a flat encoding or claim that the bridge checks defining-loader identity. |
| N7, global behaviour versus actual calls | The old explanation is replaced. Standing condition 2 still concerns called methods on their actual arguments; the new condition independently excludes classes by origin, even if unused. | Answered by the person's deliberate narrowing, not by adopting my earlier suggestion to retain a behavioural condition alone. The difference in A must remain visible to the person. |

S1/S2's round-2 repairs remain: the named-class closure reaches through node lists and variant fields; node inputs are built and checked by their variants. No round-3 edit removes those repairs. The run-condition pointer in `assumptions.md` §3 includes the exception by pointing to the whole statement. The new §3.1 bullet has the same extraction-run frame and points to the precise exception. These places agree; the condition is additional to the three standing conditions and to the manifest's words.

## 2. S4 — Initial definition from pinned bytes does not constrain a later redefinition before entry

**Where:** `soundness.md` §5 item 2, “the JVM has defined such a class, before or during the activation”; `assumptions.md` §3, *Nothing outside the JVMS*, *Behaviour*, and the new run-condition pointer. This is the second unresolved reading explicitly routed from summary §9.8.

The ordinary JVM distinction is between creating/defining a class and replacing an existing class's definition. Round 3 constrains the former. Its lambda exception explicitly asks for bytes **as the JVM runs them**, but that qualification is absent for ordinary library classes. The existing ban on redefinition applies **while the activation runs**. These are not interchangeable conditions.

### Concrete program and transformation

The analysed directory contains just this class, compiled by pinned `javac --release 21 -g` against the pinned standard-library jar:

```java
package p;
public class Entry {
    public static final int[] TABLE = {7};
    public static int read(int[] a) {
        kotlin.jvm.internal.Intrinsics.checkNotNullParameter(a, "a");
        return TABLE[0];
    }
}
```

Extract with both that directory and the pinned jar on the classpath. The compiler label is `javac`; the explicit jar makes this a run to which the new condition applies. Check and emit the resulting document, without editing it.

In a separate JVM, a fresh `URLClassLoader` with the platform loader as parent loads that directory and the pinned jar. Initialize `Entry` and `Intrinsics` and make the control call. A Java instrumentation agent, whose `premain` merely saves its `Instrumentation`, then uses `redefineClasses` on that **same** `Intrinsics` class. Starting with the jar's original class bytes, an ASM visitor prepends only these instructions to `checkNotNullParameter(Object,String)V`, retaining its original body, fields, methods and descriptors:

```text
getstatic p/Entry.TABLE : [I
iconst_0
bipush 99
iastore
```

The redefinition finishes before the tested call. There is no transformer, agent action, concurrent writer or debugger operation during that activation. The inserted write is ordinary bytecode executed by the intrinsic on the activation's thread. It neither writes through the intrinsic's arguments nor changes its outcome on the non-null array and string it receives.

### Measurements

```text
extract: 1 method, 0 refused
check:   1 accepted, 0 rejected
control=7
same-class=true
entry-table=7
attack=99
argument-length=0, exit-table=99
```

Manifest for `p.Entry#read([I)I`:

```text
ACCEPTED
assumes = nonnull(a), unshared(a), clinit_ok, extracted_constants,
          no_stack_overflow, no_oom
reads = []; writes = []; externals = []; callees = []
```

The extracted table is `[7]`; the intrinsic is `check.nonnull`, followed by the constant-table load and index 0. `achates lean` emitted the package; its ordinary `lake build` succeeded. The generated executable, on `{"v":"achates-value/0.1","args":[[]]}`, returned:

```json
{"v":"achates-value/0.1","ok":7,"post":[]}
```

### Why the conditions do not close this reading

- The only analysed class is unchanged; the library is platform code. The runtime initially defines every Kotlin class from the actual pinned jar, under its original name. Redefinition preserves `Class` identity, its defining loader and module. No new Kotlin class is created from the replacement bytes.
- The analysed class links and the control call resolves against the original classes before redefinition. The subsequent activation has no failed resolution or verification. The linker-byte bullet must not silently be expanded into an enduring byte-identity rule for every platform method: if that is the intended answer, say so explicitly, including how it applies after a completed link.
- `a` is a fresh empty array, not reachable from the table or a static field, and is unchanged. All entry conditions hold. There is no hierarchy dispatch and no node or leaf parameter.
- The table is `[7]` at entry, its anchor. No initializer runs in the tested activation; no outside write occurs during it. The subsequent write is **inside** the activation, so `extracted_constants` parts 2 and 3 do not forbid it. The word deliberately does not demand the extracted value at every read.
- The intrinsic resolves to the same member. For these arguments it returns normally and writes nothing into either argument, exactly like the pinned implementation. The explicitly limited *Behaviour* bullet says nothing about its extra write into `TABLE`.
- No redefinition occurs while the activation runs, and there is no VM error or non-JVMS heap operation during it. The pre-entry redefinition itself does not alter the table.

Thus the definition-event reading leaves this execution inside A, and the results disagree. Reading “defined” to include every redefinition/retransformation would exclude it; that is precisely the missing specification, not evidence that the current wording unambiguously does so. Likewise, reading *Behaviour* as equality of all effects would exclude it, but contradict the limitation that task 2's decision deliberately retained. This is the supplied F5 side-effect shape via an existing class's replacement definition, not a failure of the lambda carve-out.

**Decision needed:** explicitly cover the effective definitions used by the execution, including pre-entry redefinition/retransformation, or explicitly extend the new condition's event class to those operations. Preserve the person's choice of where to put the condition; do not silently broaden standing condition 2. Requiring “no redefinition during the activation” again is insufficient. An analogous question exists for the JDK's own redefined methods, but I have not measured a JDK counterexample or claimed this pass resolves v2's whole boundary.

The [Instrumentation API](https://docs.oracle.com/en/java/javase/21/docs/api/java.instrument/java/lang/instrument/Instrumentation.html#redefineClasses(java.lang.instrument.ClassDefinition...)) specifies replacement of an existing definition, new invocations using it, and preservation of static state. [JVMS §5.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3) supplies the class-creation/loader identity distinction. The concrete outcome above is measured, rather than inferred from those APIs alone.

PLAN §9's pinned, fresh-loader conformance and differential runs do not install this history. Ordinary passing fixtures cannot establish its exclusion from A. This is a promise-boundary finding; no product or expected verdict was changed.

## 3. What the loader and library-origin attacks established

### The classpath bullet

Fresh `q.Plain.f() = 7` probes used an ordinary jar, the same zip preceded by a shell-script preamble, a jar at `META #%.jar` with an `INDEX.LIST` naming an absent jar, and a symlink to its class directory. Each extracted one method without refusal. Fresh pinned `URLClassLoader`s defined `q.Plain`, with result 7, in every case; the extracted names and constants agreed. No successful definition from an unread file or under a different name was found in these forms.

Together with my earlier signed/sealed measurements, these support the revised direction; they do not prove CP1–CP4 for every path/zip/file system. In particular, I did not treat known current multi-release/scan shortcomings as new findings against a design that already schedules their repair. The implementation order remains necessary before claiming the universal mechanism is present.

### The frame and the loss relative to v2

The frame is the extraction's classpath, not the source language and not whether the method calls a Kotlin model. A Java extraction that **explicitly includes** the pinned jar, as S4 does, is covered too. A Java extraction without it is not. A copied jar with identical bytes at another deployment path does not by itself exclude an execution: the reading is by bytes, not physical pathname.

Conversely, after a different library version defines even one class of these packages with non-pinned bytes, the framed execution is outside A regardless of whether that class is used, whether it is in another loader, or whether every called method behaves identically. For example, a scalar `f() = 7` extracted with the pinned jar is excluded after an unrelated loader has loaded a differing class from another library version; extracting the same `f` without the jar does not add this condition. A program-defined harmless hidden class in such a package is another example. These are intentional costs of the person's global origin rule. v2's per-call behaviour condition did not impose them.

Option (C) brings back the library's own newly generated lambda classes, not arbitrary dynamically defined classes and not archived lambdas. The new condition does not replace standing condition 2: identical library class bytes still do not establish identical behaviour on every later JVM/environment.

## 4. The lambda exception

### Positive, forged and callback controls

Fresh Java drivers against the pinned jar produced:

```text
own=kotlin.text.Regex$$Lambda/0x…, hidden=true
matches=3
forged=kotlin.text.Regex$$Lambda/0x…, hidden=true,
       host=class kotlin.text.Regex, source=file:…/kotlin-stdlib-2.4.20.jar
forged-result=foreign body
own-callback=kotlin.comparisons.ComparisonsKt__ComparisonsKt$$Lambda/0x…,
             hidden=true, result=-1, foreign-calls=2
```

The positive case iterates `new Regex("a").findAll("aaa", 0)` and reads the hidden object from the sequence's fields. It satisfies the precise exception. The forgery uses `privateLookupIn(Regex.class, MethodHandles.lookup())` and calls `LambdaMetafactory.metafactory` directly, with a handle to the driver's static method returning `"foreign body"`. Its visible provenance resembles the library lambda's, but it is not made while the JVM links the library's instruction. The text excludes it. A program's `defineClass` or `defineHiddenClass` likewise does not become excepted through its package or lookup.

**N9 — direct provenance is not absence of callbacks.** The third case calls `ComparisonsKt.then(first, second)` with two ordinary program-defined comparators. The hidden class is made by the pinned library's own instruction and qualifies. Its pinned static lambda body calls both comparators; the program's counter increases twice. Therefore “runs the library's own lambda body” is right for the direct target, but must not be read as “executes no program code transitively.” The summary's argument about captured values needs this qualification. This is not a counterexample to A: such callbacks are ordinary behaviour of the pinned library, and none of KU1's K closures promises these comparator operations. The exception need not prohibit arbitrary values to repair this note.

### Independent census and completeness limits

An ASM walk of actual instructions in all 994 root classes found 31 classes with 85 `invokedynamic` instructions, all naming `java/lang/invoke/LambdaMetafactory.metafactory`, and no loaded dynamic constant. All implementation handles have tag 6 (`REF_invokeStatic`) and owners in `kotlin` packages. The scan for defining/lookup/proxy APIs found no such invocation; a broad `Unsafe` substring search returned only the library's unrelated `kotlin.UnsafeLazyImpl`. This independently corroborates the summary's counts and direct-target argument. It is not a proof about arbitrary callbacks or all future JDK implementations.

I found no additional directly generated hidden class of the pinned library omitted by the exception. Restricting it to `LambdaMetafactory` costs none of these observed instructions. The API allows broader bootstrap patterns, but this jar has none. Concurrent bootstrap invocations do not require a narrower exception: each class generated by a qualifying invocation still qualifies, including an invocation whose result loses a race. The summary's “links each instruction once” should mean one installed result, not necessarily one bootstrap invocation; [JVMS §5.4.3.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.6) permits that race. No new hole in the exception follows.

## 5. N8 — An ordinary library class from CDS needs an explicit reading

A fresh driver jar and the unmodified pinned library were run with `-XX:ArchiveClassesAtExit=shared.jsa`, then with `-XX:SharedArchiveFile=shared.jsa`. The second class-load log shows:

```text
kotlin.text.Regex source: shared objects file (top)
kotlin.text.Regex$$Lambda/0x… source: shared objects file (top)
matches=3
```

The lambda is expressly outside the exception: it was retrieved, not generated in that run. This is the stated conservative choice and remains a loss from v2 even with faithful archives. I found no contradiction in that choice.

For `Regex` itself, “from bytes that an element supplies” has two readings. Actual byte-source provenance excludes an archived definition, even if its originating class file is unchanged. Class-file content identity admits a faithful cached definition but must exclude an archive containing a differing definition, irrespective of path, size, timestamp or reported code source. W3's bytes-versus-path explanation suggests the latter; the explicit archive exclusion names generated lambda classes only. State which reading is intended for ordinary library classes. The measured log establishes archive use, **not** archive/file equivalence or a stale-archive counterexample. I did not alter the installed jar or manufacture a stale archive. This is the first unresolved reading from §9.8, distinct from S4.

## 6. N10 — Harness evidence remains limited

A fresh scratch Kotlin `fun size(a: IntArray): Int = a.size`, compiled with the fixture compiler flags, was run through the actual `achates jvm-run --no-cache --heap-check` on one empty-array input. With class-load logging in scratch files, the worker returned `ok:0`, no monitor violation, and loaded exactly three Kotlin classes: `Intrinsics`, `KotlinNullPointerException`, and `UninitializedPropertyAccessException`, all from the pinned jar; none from an archive or generated in a Kotlin package.

Reading `Worker`/`WorkerMain` confirms this worker's fresh loader has the platform loader as parent, with fixed `-Xshare:auto`. That flag alone does not prove that no application archive can ever enter a run. Nor does this one probe establish what all fixture `gen` hooks do. It is positive evidence for one ordinary run, **not the full census §9.8 leaves open**. A hook could define an unused class in a library package and leave an otherwise ordinary input and output; the new origin condition would fail without forcing a mismatch. The future §5 harness account must acknowledge this additional potentially passing violation or establish its absence by the promised census/construction. It cannot inherit the general “mismatch, never a pass” explanation by default.

## 7. Evidence, validation and handoff

Scratch only: `build/review-probes/promise-v4-second-r3/`. `probe.py` contains S4; `more.py` contains the lambda/CDS controls; `Census.java` walks the pinned jar; `paths.py` covers the classpath forms; `harness.py` runs the actual uncached worker. No fixture marker, review set, store entry, golden, promise, lock or product-source change. This review is the durable record of the programs, transformations, outputs and API observations, within the reviewer allowlist.

Timings measured with Python monotonic time and child user+system CPU (seconds):

| Operation | Wall | Child CPU | Result |
|---|---:|---:|---|
| S4 analysed source compile | 0.316 | 0.518 | success |
| S4 extraction / check | 0.239 / 0.213 | 0.412 / 0.353 | one accepted |
| S4 driver compile / run | 0.372 / 0.101 | 0.640 / 0.129 | 7 then 99 |
| Lambda driver compile / run | 0.452 / 0.105 | 0.787 / 0.119 | controls above |
| CDS driver compile / jar | 0.374 / 0.052 | 0.628 / 0.079 | success |
| CDS archive / reload | 0.084 / 0.023 | 0.124 / 0.028 | shared classes observed |
| Path source / driver compile | 0.280 / 0.325 | 0.462 / 0.573 | success |
| Path JVM run | 0.070 | 0.085 | four matching definitions |
| Four path extractions, total | 0.923 | 1.513 | all documents written |
| Kotlin compile / uncached worker | 1.851 / 0.265 | 2.737 / 0.437 | `ok:0`, no violation |

The generated Lean package built successfully (47 jobs) and its executable returned 7; no tier timing claim is made for that short scratch build or the census. Initial scratch-only errors (an ASM visitor field-name collision and the guessed executable name `model` instead of `main`) were corrected before the reported results.

The second-opinion step is complete. M6-P1 remains in progress for the person's disposition, any text revision, approval of the hashes, and the post-approval acceptance/gate. The specific brief says **no gate** in this session, overriding the generic continuation's gate instruction. No implementation review request is created and no promise approval is issued. Validation results follow below.

`git diff --check` passed. `make check-promise` exited 2 with exactly the expected three mismatches (`assumptions.md`, `same-behavior.md`, `soundness.md`); no lock edit. Required foreground `make t0` **passed**: wall 4.2/180 s, judged CPU 4.6/120 s, f1.00, Q2/1; every row ok, Gradle memoized, no fixtures or differential results affected. The ordinary commit hook enforces T0 again. No T1/T2 or gate record was run.
