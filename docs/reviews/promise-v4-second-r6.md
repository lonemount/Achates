status: findings for the person (promise v4, round 6, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 6

2026-10-14. Reviewed HEAD `db6be00d`, with `3bf44e3c..db6be00d -- docs/promise/` for the requested revision and `main...db6be00d -- docs/promise/` for all v4. Read my rounds 1–5; the promise documents; summary section 12 before section 11; decisions **M6-P1, round 5, the person's answers** and **M6-P1, round 6**; the M6 plan/task instructions; PLAN §§9, 11.7–11.8 and 13; and the ownership value/call rules. This is a promise review, not a review of the pending M6 implementations.

**Independence.** I opened none of the other review's six files and no source under `build/p1-r*-review/`. History printed hashes and dates only. STATUS reads printed only the requested anchored architect/second-opinion entries and Needs-a-human entries. The permitted summary §12 supplied the other review's round-5 topics: selection, initializers, the Integer-cache measurement, the provenance explanation, and the illustrative module-access list. The required older second opinions and §11 supplied the historical topics and independence limitations recorded there. The permitted architect/status/decision material also supplied the architect's stack-trace measurement. I read no other review's round-6 result. The probes below are fresh source under my own scratch directory; the stack-trace example is corroboration of the supplied measurement, not an independent discovery of it.

**Property.** Every execution admitted by A must agree with the accepted method's model, using the complete outcome relation, including return-state shape and divergence. The text must distinguish a semantic condition from a procedure that decides it, and a reference configuration from what the test workers actually enforce.

**Result.** **S6 and N13 are answered.** I found no cross-JVM mismatch admitted by the intended outcome-transfer condition, and no pinned-JVM mismatch remaining inside the new default-behaviour condition. **S7** concerns the new claim that running the pin decides the condition and that inspection cannot establish it. **S8** is a measured contradiction of the new claim about worker settings. **N14** identifies additional coverage and an entry-condition inconsistency caused by transferring the words to the pinned witness. **N15** identifies an ordinary initializer excluded by the literal default-property reference even though its accepted result is unchanged. These are findings and choices for the person; neither approval nor rejection.

## 1. Round-5 disposition and attack (a)

| Item | Round-6 assessment |
|---|---|
| S6, another implementation of SE 21 | Answered. Every non-pinned vendor, implementation or update is expressly another JVM. A verifier result that differs from every in-A pinned execution fails the new criterion. The old version-number loophole is gone. |
| N13, generated class's named counterpart | Answered. The criterion compares executions through their outcomes, not generated names. A hidden class needs no pinned class of its runtime name. |
| S5's earlier generated-class repair | Retained on the pin: its own default archive and runtime generation remain allowed origins. |
| N10/N12, full harness census including initializers | Still deferred. This review supplies specific measurements, not that census. S8 shows a settings guarantee that cannot be inferred from the hard-coded command alone. |

For a fixed accepted method and abstracted input `v`, let its model value be `F(v)`. The intended criterion supplies a pinned execution `P` in A and requires, for every model outcome `o`, `agree(o, P)` iff `agree(o, E)` for the other execution `E`. The pinned claim gives `agree(F(v), P)`, hence `agree(F(v), E)`. This covers differing selection, initializer effects, native behaviour, verifier decisions and generated classes without enumerating them. A failure would already refute the pinned claim or this equivalence premise. It is not an independent guarantee of a later JVM's implementation.

I tried weaker readings of “ends as”: matching only the returned integer despite changed written arrays, matching a superclass of the thrown class, or treating two timeouts as divergence. The explicit pointer to `same-behavior.md` §3 and the sentence about **each** outcome rule these readings out. In particular, equal result JSON alone does not establish the return relation's unwritten-parameter and shape clauses. “On the same arguments” in the explanation must mean the same abstracted values in separately constructed pinned arguments; object identities and loader identities cannot be copied across JVMs.

No non-pinned JVM was installed or downloaded in this pass. The conclusions about another JVM are arguments about the condition, with concrete method shapes below, not claimed measurements on a later release. The prior SHA256 patch was a simulation outside A; it is not promoted to an in-A finding here.

## 2. S7 — The criterion is not decided by running the pin; inspection is not ruled out

**Where:** `assumptions.md` §3, *Another JVM*, *How a reader decides it*; summary §12.4 and decision round 6 item 4.

### Divergence and the existential witness

The fresh accepted method

```java
public static void loop() { while (true) {} }
```

compiles to `0: goto 0`. Extraction writes one method with zero refused, and checking accepts it with `clinit_ok`, `no_stack_overflow`, `no_oom`. Consider its infinite execution on a later conforming JVM and its infinite execution on the pin, with neither stopped by outside action or a VM error. They meet the outcome criterion. Running the pinned program does not finish and announce that fact. A timeout proves neither divergence nor failure of the criterion. The unchanged `same-behavior.md` §5 and `soundness.md` §7 explicitly say this already. I did not run a pointless timed spin and label it proof of divergence; the bytecode supplies the argument.

Even for a terminating other execution, the condition asks for **an** in-A pinned execution, not the first run a reader happens to obtain. A run that overflows the stack, exhausts memory, or is stopped by a timeout is not a negative answer about the existence of a suitable execution. The witness must also satisfy A: matching ends does not certify its class provenance, initializer constraints or entry conditions. The proposed differential comparison is useful positive evidence when both runs finish and the pinned witness's conditions are established. It is not a general decision procedure.

### A finite inspection establishes a useful case on a later version

The other fresh accepted method is:

```java
public static int inc(int x) { return x + 1; }
// iload_0; iconst_1; iadd; ireturn
```

For an activation already entered in this nonsynchronized method, with this code and no outside intervention or VM error, inspect these instructions: they return `x + 1` modulo 2^32. There is no call, heap access, symbolic resolution or initialization **during** the body. A pinned in-A witness exists for every int input. This establishes the outcome criterion on a later JVM implementing those instruction semantics without running the pin and without a list of JDK classes, superclass facts, methods or initializers. The later JDK's different `Object.class` version is irrelevant to those four instructions after entry. The ordinary successful loading/entry premise is explicit; this is not a claim about a run that fails before entry.

The [SE-21 instruction specification](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.iadd) and [SE-25 instruction specification](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-6.html#jvms-6.5.iadd) give the same integer addition semantics. This is a small, decidable sufficient check of a program fragment, conditional on the JVM implementing its specification, as the pinned claim is too. It is **not** a complete decision procedure for arbitrary JVMs and programs, and does not establish conformance of an arbitrary executable merely from its version string. Likewise, a checked proof certificate of the required simulation can be a sufficient inspection criterion without a finite catalogue of platform dependencies; producing such a certificate need not be decidable.

The pin's actual worker returned 6 for 5 and −2147483648 for MAX_VALUE; the unedited IR has the addition. Those measurements corroborate the example but are unnecessary to its instruction argument. No later-JVM measurement is claimed.

**What needs changing:** distinguish “no complete general inspection algorithm is supplied” from “no inspection can establish a case”; distinguish a terminating witness comparison from a decision procedure. Running code is not the only way to know its result, and running it does not decide divergence. If the requirement was a decidable admission procedure for arbitrary methods on arbitrary later JVMs, this draft has not supplied one. A conservative sufficient criterion can still admit useful later-JVM cases; it need not accept every equivalent implementation.

### What “equals the pinned-only form in content” can safely mean

The transitivity argument in section 1 is valid: the cross-JVM claim is derivable from the pinned claim **plus the equivalence premise**. No new independent runtime-correctness evidence appears. But its quantified coverage is not identical: `inc(5)` on a conforming SE-25 JVM is outside a literally pinned-only promise and inside the intended transfer promise. Its equivalence can be established by the inspection above. Describe the common logical basis and the different scope rather than telling the person that removing the paragraph changes no usable claim. N14 shows another, less obvious scope difference.

PLAN §9's finite differential checks cannot decide S7's divergence or existential claim, nor prove the asserted impossibility of inspection. Increasing inputs or waiting longer would not repair this wording.

## 3. S8 — Fixed worker arguments do not enforce default options or properties

**Where:** the new first bullet of `assumptions.md` §5; `soundness.md` §7's new entry under *What no run exercises*; summary §12.5 and §12.8's census requirement.

`frontend/jvmrun/.../Worker.java` supplies the five displayed flags and starts an ordinary `ProcessBuilder`; it does not remove option environment variables. `frontend/conformance/.../BatchProcess.java` also starts its ProcessBuilder with the inherited environment. `Harness.jvmCommand` constructs a command list, not an environment boundary. A [ProcessBuilder initially inherits its parent's environment](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ProcessBuilder.html#environment()), and the [Java launcher reads `JDK_JAVA_OPTIONS` as additional command-line options](https://docs.oracle.com/en/java/javase/21/docs/specs/man/java.html#using-the-jdk_java_options-launcher-environment-variable).

Fresh source, compiled against the actual pinned jar:

```java
public static int param(int x) {
    int[] a = null;
    kotlin.jvm.internal.Intrinsics.checkNotNullParameter(a, "a");
    return x;
}
```

Extraction/checking accept it, with exactly `clinit_ok`, `no_stack_overflow`, `no_oom`. Its unedited IR contains `check.nonnull` on the null local. L29's model outcome is NPE; I did not build a new Lean package and claim a model execution.

Each run used the actual `bin/achates jvm-run --no-cache --heap-check`, the analysed directory plus the pinned jar, and input `{"v":"achates-value/0.1","args":[5]}`. The control removes all three option environment variables in the probe's child environment only. Each attack sets just the indicated variable to `-XX:-StackTraceInThrowable -Dreview.r6=present`:

| Worker launch environment | Actual worker outcome |
|---|---|
| Clean control | `throw java.lang.NullPointerException` |
| `JAVA_TOOL_OPTIONS` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `JDK_JAVA_OPTIONS` | `throw java.lang.ArrayIndexOutOfBoundsException` |
| `_JAVA_OPTIONS` | `throw java.lang.ArrayIndexOutOfBoundsException` |

An independent observer in a class initializer wrote the worker's actual property and `RuntimeMXBean.getInputArguments()` to a scratch file. Under `JDK_JAVA_OPTIONS=-Dreview.r6=present`:

```text
present
[-Dreview.r6=present, -Xmx512m, -Xss1m, -XX:+UseSerialGC,
 -XX:TieredStopAtLevel=1, -Xshare:auto]
```

That observer's initializer runs before its entry and is only instrumentation of the worker configuration, not evidence of an accepted body calling a management API. The parent-shell environment and product code were not edited. Worker stderr is discarded by Worker, so absence of a child's option notice in the protocol is not evidence that the option was absent.

**Placement:** the bad `param` executions are **outside the revised A**, because they differ from the default NPE reference. This is not a surviving soundness counterexample. It contradicts the claim that the worker's options consist only of the fixed set and that no test encounters such a changed-behaviour setting. The architect's own supplied `JAVA_TOOL_OPTIONS` measurement already implies this; the fresh runs establish the other launch channels too.

The promise needs either a stated and established controlled-launch requirement for its evidence runs, or an explicit qualification that the displayed arguments alone do not guarantee it. A future builder can enforce/validate that launch boundary; this reviewer does not edit product or governance code. A census of Java call closures cannot show that environment options were absent. I have not asserted that a recorded milestone gate actually used a contaminated environment, and did not run conformance or write any cached evidence to investigate that separate question.

## 4. N14 — Transferring the words changes coverage, including entry conditions

**Where:** *Another JVM*'s last sentence, “The words and the other standing conditions are conditions on that execution of the pinned JVM, not on this one”; `soundness.md` §3.1's unqualified entry-state quantifier; summary §12.7's account of the changes.

Fresh accepted example:

```java
public static void boom(int[] a, int[] b) {
    throw new IllegalArgumentException();
}
```

Its manifest lists `nonnull(a)`, `nonnull(b)`, `unshared(a)`, `unshared(b)`, **`disjoint(a, b)`**, `clinit_ok`, `no_stack_overflow`, `no_oom`; reads/writes/callees/externals are empty. A direct pinned driver measured the exact same IAE for two separate `{1}` arrays and for one `{1}` array passed twice. The aliased pinned execution is outside A, since `disjoint` fails. These direct calls are not differential inputs or evidence that the harness permits aliases.

Now consider the aliased call on another JVM that throws that same class. Its two argument values both abstract to `[1]`. A pinned call on two **distinct** `{1}` arrays is an in-A witness with those abstracted values. A throw compares only its class, not post-state shape. Thus the literal transfer condition admits the other-JVM call while the pin's own words exclude it. v2's `disjoint` also excluded it on another JVM. No mismatch follows: the transfer remains sound. But the change is not solely a narrowing of the old domain, and the promise's manifest no longer states entry requirements on every execution it covers.

The same wording conflicts with reading `soundness.md` §3.1's quoted quantifier as requiring the words on the **actual** entry state in all cases. The specific override in *Another JVM* appears deliberate, and the new pointer acknowledges it, but the quoted claim and the summary of changed coverage should say which reading governs. If the intent is to retain actual entry conditions as well, that is a different, narrower criterion. If the override is intended, tell the person about the enlargement and the pinned/non-pinned asymmetry. This is a concrete coverage/consistency note, not an in-A wrong result and not a demand to loosen ownership checks.

## 5. N15 — The default-property reference also reaches arbitrary initializer calls

**Where:** *Behaviour* says **each** unread method the activation calls; activation includes its initializers. Summary §12.5's three routes and §12.8's environment discussion reason mostly about the modeled closures.

Fresh accepted pair, no Kotlin dependency:

```java
class B { public static int f(int x) { return H.inc(x); } }
class H {
    static {
        String language = System.getProperty("user.language");
        // Probe only: write language to a scratch file, with failure rethrown.
    }
    public static int inc(int x) { return x + 1; }
}
```

The measured source includes that file write so the read is observable outside the compared result. H is first initialized inside B.f. Extraction with `--closure` and checking accept both lifted methods. B.f has only `clinit_ok`, `no_stack_overflow`, `no_oom`, no reference arguments, no extracted constant and H.inc as its callee. Direct runs and fresh actual workers report:

| Setup | Property read inside activation | `B.f(5)` |
|---|---|---:|
| JVM defaults on this machine | `en` | 6 |
| `-Duser.language=tr` | `tr` | 6 |

Both initializers finish normally. The file effect is outside the promised comparison; no argument or extracted constant is changed. The reference change nonetheless appears to exclude the Turkish-language execution: `System.getProperty("user.language")`, called by the initializer, returns a different value from its default-property reference. The [System API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#getProperty(java.lang.String)) reads the runtime properties. It is not a modeled row, but it is literally a called unread method in the activation. The list of kinds of unread calls does not describe all the calls arbitrary initializers can make.

This is an ordinary configuration and a correct accepted result that the new reference conservatively removes. It is broader than excluding settings whose difference reaches the accepted method's end. If that cost is intended, state it: the modeled-code census does not show that no method **in an activation** reads a property or the environment. If the reference is intended only for dropped/modeled operations of lifted code, define that scope and explain separately how initializer effects are bounded. Do not quietly read “each method” both ways. The present broad reading is sound but costs coverage; the narrower reading is not adopted by this review.

This also supplies a concrete limit of the test description: equal final output can accompany failure of this new run condition. A normal differential comparison alone cannot establish that the reference condition held. N10/N12's deferred initializer census still matters.

## 6. Pinned settings that held, limits, and handoff

On the accepted `param` example, actual uncached workers still threw NPE under interpreted execution, disabled tiered compilation with batch compilation, Turkish locale with ASCII file encoding, and heap/stack option changes. The worker's explicit flags override some inherited heap/compiler flags; these are controls of the worker, not a claim that each inherited setting became effective. The companion `Intrinsics.checkNotNull` example is accepted and still throws NPE with stack traces disabled. The two `inc` edge values agree with its IR. No normal run was excluded merely for naming a nondefault setting whose relevant behaviour was unchanged; N15 concerns an actual changed initializer-call result.

I considered settings affecting implicit bytecode exceptions, allocation, compilation and process termination as a fourth route beyond summary §12.5's three. No changed compared result inside A was found. Allocation/stack failures are excluded by their words; a process stopped short supplies no execution; a compiler breaking specified instruction semantics fails *The JVM*. This is a bounded attack, not a proof that every pinned setting, native implementation or architecture is covered. Only the installed Temurin `21.0.12.1+1` and Kotlin 2.4.20 jar were measured. No full closure/initializer census or second architecture was tested.

Scratch: `build/review-probes/promise-v4-second-r6/`, with `probes.py`, `boundaries.py`, the source shapes above, unedited extraction/check outputs and `results.json`/`boundary-results.json`. Every completed subprocess took under one wall second: main compile 0.329 wall / 0.557 child CPU s; extraction/check 0.216–0.258 / 0.356–0.436; workers 0.234–0.740 / 0.373–0.742; boundary compile 0.349 / 0.601; direct boundary drivers 0.036 / 0.033–0.034. No divergent execution was started. Model values in this review are read from the unedited IR and its specified operations; no new Lean model execution is claimed.

The durable record is this review. No review set, fixture marker, experimental-store record, golden, product change, promise edit or lock edit. API/spec observations are recorded here within the reviewer allowlist. The specific brief says **no gate**, so the parent's acceptance/gate and approval remain pending the person's disposition. This second-opinion step is complete; parent M6-P1 stays in progress. There is no trusted implementation diff requiring `docs/reviews/M6-P1.md`. Nothing is pushed.

Validation: `git diff --check` passed. `make check-promise` fails exactly `assumptions.md`, `same-behavior.md` and `soundness.md`, as expected for the unapproved draft. Required foreground `make t0` passed: wall 4.1/180 s, judged CPU 4.5/120 s, f1.00, Q2/1; all steps ok, Gradle memoized, no affected fixture or differential result. The ordinary pre-commit hook enforces T0 again.
