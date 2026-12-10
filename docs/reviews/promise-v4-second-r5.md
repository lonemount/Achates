status: findings for the person (promise v4, round 5, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 5

2026-10-14. Reviewed HEAD `1c8db4b0`, promise revision `3bf44e3c`. Ranges: `af4061c0..1c8db4b0 -- docs/promise/` (round 5) and `main...1c8db4b0 -- docs/promise/` (all v4). Read my rounds 1–4, the five promise documents, summary section 11 before section 10, decision **M6-P1, round 5**, the M6 plan/task instructions, PLAN §§9, 11.7–11.8 and 13, and the ownership value/call rules. This is a promise review, not a review of the pending M6 implementations.

**Independence.** No file of the other review was opened, including `promise-v4-r5.md`; no source under `build/p1-r*-review/` was read. History printed hashes and dates only. STATUS was restricted to the exact anchored grep requested and the Needs-a-human entries. I read the other review's round-4 topic through the permitted architect summary §11: a consulted platform class, and its module-access observation. Section 10 and my required earlier opinions contain older topics and independence disclosures. This pass therefore has that explicitly supplied historical information, but no other review's round-5 result. Probes below use fresh source and my own earlier probes.

**Property.** Every execution in A must agree with the accepted method's model, including when linking only consults a platform class and when an initializer executes generated code. The conditions must place ordinary platform generation and module-access changes consistently, and identify the reference for every JVM they admit.

**Result.** S5, N11 and N12 are answered as described in section 11. The pinned-JVM attacks below found no changed platform definition that the new rule admitted, and no module-access change that changed an accepted result while retaining A. **S6 is a gap in the new qualification of other JVMs:** its extra requirement is attached only to a later version, leaving a different SE-21 implementation unqualified. **N13 asks how the later-JVM requirement identifies a generated class's pinned counterpart.** S6 includes a concrete alternative-implementation scenario and a measured verifier simulation; the simulation is explicitly outside A, not a measured in-A failure of the pinned JVM. Neither item is an approval or rejection.

## 1. Round-4 items

| Item | Assessment of round 5 |
|---|---|
| S5, generated platform classes have no pinned class file | **Repaired on the pinned JVM.** The default archive and the JDK's runtime generation are now independent allowed origins. The library's qualifying lambda explicitly participates. Fresh workers exercise all three below. N13 concerns the separate new later-JVM clause. |
| N11, `redefineModule` is not replacement of class bytes | **Answered.** It leaves the replacement list; the examples are conditional on other bytes, and §6 explicitly places module access. The API and a fresh module-only agent agree with the distinction. |
| N12, initializers belong in the census | **Answered as a deferred requirement.** Summary §11.6 includes initializers that the activation starts or waits for, including one that installs an agent. It corrects the claim about absence of lambdas to the lifted closure. It does not claim to have completed the census. |
| N10, full harness evidence | **Still deferred.** These workers establish particular positive cases, not every fixture/hook/initializer. No new census or universal evidence claim is made here. |

S1–S4's earlier repairs remain in the all-v4 diff. The node-list/field closure, exact-variant input rule, signature/sealing qualification and effective-definition condition remain present. Round 5 changes no equality row or assumption word. The five corrections of v2 are identified as restrictions of A for the person's disposition; the runtime-version restriction needs the scope correction in S6.

## 2. S6 — A different SE-21 implementation escapes the new pinned-facts requirement

**Where:** `assumptions.md` §3, *The JVM* and *The platform classes*; `soundness.md` §3.1. The first sentence admits a JVM implementing the JVMS for SE 21. The next sentence attaches the new pinned-facts requirement to “A JVM for a later version”. The platform rule expressly chooses the JDK **of the JVM that runs**, rather than the pinned JDK, as its ordinary class-file reference.

A different vendor/build implementing SE 21 is neither the pinned installation nor necessarily a JVM for a later SE version. Its own unmodified implementation classes therefore satisfy the new origin rule even if their hierarchy differs. The pinned-facts clause does not explicitly cover it. A JVM specification does not prescribe the private inheritance of every JDK implementation class; using an implementation class in an **uncalled** method can nevertheless make that hierarchy decide whether a called class verifies.

### Concrete accepted shape and measured effect

The analysed directory has Entry, compiled by `javac --release 21 -g`, and an ASM-written B of class-file version 65:

```java
package p;
public class Entry {
    public static int f(int x) { return B.g(x); }
}
```

```text
p/B extends java/lang/Object
  public static g(I)I:
    iload_0; iconst_1; iadd; ireturn
  public static h(Lsun/security/provider/SHA2$SHA256;)Lsun/security/provider/DigestBase;:
    aload_0; areturn
```

No source-level access to the implementation types is needed: h is bytecode, is never called, and only makes the verifier compare the types. On the pin, SHA2$SHA256 extends SHA2, which extends DigestBase. Extraction with `--closure` writes two methods, zero refused; checking accepts both f and g. Entry's assumptions are exactly `clinit_ok`, `no_stack_overflow`, `no_oom`, with no externals and B.g as its only callee. The unedited IR computes `x + 1`.

The driver calls `Entry.f(5)` under `-Xverify:all`:

| Runtime setup | Result |
|---|---|
| Pinned JDK | `entry=6`; SHA2$SHA256 loaded from `jrt:/java.base` |
| Pinned JDK with a scratch patch making SHA2$SHA256 extend MessageDigestSpi directly | `VerifyError: Bad return type` at `p/B.h ... @1: areturn`; SHA2$SHA256 loaded from the patch |

The patch is an abstract class with that name and superclass, no code or initializer. Neither h nor any SHA256 code runs. The error escapes from `Entry.f`, so the entry activation exists. The patched run is correctly **outside A** under round 5. It establishes the verifier dependency and that this accepted shape exposes it; it does **not** establish an in-A counterexample.

The unplaced scenario is a genuine other SE-21 JDK release that supplies its own SHA2$SHA256 implementation extending MessageDigestSpi directly, while retaining DigestBase for other implementations. Its hashing implementation can implement its required methods normally; the only fact relevant here is the missing inheritance edge. These are internal implementation types, not the Java SE API inheritance of `Stack` and `Vector`. No method of either type is called by this activation. Thus the scenario changes no called external's result or argument effects, substitutes no bytes relative to **that JDK's** installation, and leaves the analysed bytes alone. Yet the same verifier dependency remains. The standing-condition example for linking already treats such verification failures as the problem to exclude; merely requiring the consulted class to be that runtime's own does not do so.

**Decision needed:** apply the pinned structural-facts requirement to every admitted non-pinned JDK, including another SE-21 implementation/update, or explicitly limit the first sentence to the pinned installation and state the eligibility of every alternative separately. Define “later” if it was intended to mean every non-identical build, including another vendor or an older SE-21 update. Do not rely on an unstated reading of that word.

**Evidence limit.** Only the pinned JDK is installed here. I neither built/downloaded another JVM nor claim that a released vendor currently has precisely this hierarchy. The alternative implementation is a specification scenario; the accepted shape and the effect of its structural change are measured. PLAN §9's tests on the pin cannot decide this quantification gap. The rule should exclude the scenario by its words, not by today's incidental sameness of vendor implementations.

The relevant distinction is between the [JVMS's implementation requirements](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.13) and [verification's assignability checks](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2). The specific inheritance and outputs above are local measurements.

## 3. N13 — A later JVM's generated class has no named pinned counterpart

The new *The JVM* sentence also asks a step reading a JDK class for what “the pinned JDK's class of that name holds”. The platform rule correctly admits generated classes, but this separate sentence supplies no correspondence for them.

Concrete scenario: run the accepted initializer in section 4 on an otherwise qualifying later JVM, where method-handle adaptation generates a hidden `java.lang.invoke.LambdaForm$MH/0x…` and executes it. The verifier, self-resolution and execution of that class are steps in the activation. There is no installed pinned class of that runtime-generated name to supply the requested superclass/member facts. Even two runs of the **pinned** worker below generate different full names. Choosing a name with its suffix stripped still does not identify one class: different adaptations generate different bodies and members under that prefix.

This is not S5 returning on the pin: the new requirement is imposed on the later JVM only. It is an undefined reference, or a conservative exclusion of ordinary later-JVM generation, that §11.8's stated preservation of later-JVM coverage does not explain. Decide which. If such generation is intended to qualify, describe its correspondence by the relevant generation/operation, or limit the named-class comparison to the classes for which it has a reference while stating the condition on generated ones. The generated-origin allowance alone does not waive an independent condition.

No later-JVM run was measured. The [hidden-class API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#defineHiddenClass(byte[],boolean,java.lang.invoke.MethodHandles.Lookup.ClassOption...)) explains the non-binary generated name and its special linkage. The differing names and ordinary use below are measurements. This is a reference/coverage note, not a claimed differing result.

## 4. What held under the platform and module attacks

### Default archive, runtime hidden classes, library lambda, copy and worker

A fresh accepted pair has `Entry.f(x) = H.f(x)` and `H.f(x) = x + 1`. H's initializer:

1. compiles `Pattern("a")` and matches `"aaa"`;
2. gets a handle to `H.plus(int)`, adapts it with `asSpreader(int[].class, 1)`, invokes it on `{5}`, and checks 6;
3. asks whether `java.lang` is open to its module and attempts `trySetAccessible` on `Integer.value`, without writing it.

Extraction/checking accept both lifted methods. The initializer runs inside Entry's activation and completes normally. The actual `jvm-run --no-cache --heap-check` worker, input `{"v":"achates-value/0.1","args":[5]}`, returns `{"v":"achates-value/0.1","ok":6,"post":[]}`. Its log includes:

```text
p.H source: file:…/classes/
java.util.regex.Pattern$$Lambda/0x800000028 source: shared objects file
java.lang.invoke.LambdaForm$MH/0x… source: __JVM_LookupDefineClass__
```

A second fresh H iterates `new kotlin.text.Regex("a").findAll("aaa", 0)` and checks three matches. Both lifted methods again accept. Workers using the original jar and a verified byte-identical copied jar both return 6; each loads `kotlin.text.Regex$$Lambda/0x… source: kotlin.text.Regex`. That lambda qualifies under (C) and the new platform rule together. Nothing in the new origins requires the copy's pathname to match.

The worker source fixes `-Xshare:auto` alongside its heap, stack, GC and tiering flags; it discards child stderr. Class-load logs were written to scratch files. Direct controls therefore separately establish the reflection observations: without opening, `MODULE-OPEN=false, REFLECTION=false`; with `--add-opens=java.base/java.lang=ALL-UNNAMED`, both true. Both direct controls and both corresponding workers still return 6. The JDK/lambda allowances repair the actual normal runs S5 asked about.

### Replacements, consulted classes and forged provenance

My round-4 transformation driver was run again in fresh processes, without modifying it:

| Route | Result | Round-5 placement |
|---|---:|---|
| Original Intrinsics | 7 | Control |
| Load-time replacement | 99 | Outside: non-pinned definition |
| Pre-entry redefinition | 99 | Outside: changed definition |
| Pre-entry retransformation | 99 | Outside: changed definition |
| Pre-entry Math redefinition | 104 | Outside: changed JDK definition |
| Consulted SHA256 hierarchy patch (section 2) | VerifyError | Outside: changed class read while linking B |

The first four changed-body cases still expose original resource bytes; a resource hash is not proof of an effective definition. The new rule constrains the execution's provenance and history, rather than proposing that inspection algorithm. The SHA256 probe is reached by its read/link closure even though no code of that class runs. I found no omitted consulted class in this attack.

My round-3 lambda driver also ran again: the genuine Regex lambda counts three matches; a direct program call to LambdaMetafactory with a Regex lookup makes a hidden class with the same package, nest host, loader and jar code source, whose result is `foreign body`. The new origin explanation does not weaken (C): this forgery remains excluded by the library-package clause. The ordinary library comparator lambda still calls two supplied program callbacks and returns −1. A callback does not change who computed the hidden class's bytes.

### Module changes

A fresh agent saves Instrumentation and installs **no transformer**. A driver calls three accepted methods, then uses `redefineModule` to open/export every `java.base` package to the program and add its module as a read edge, then calls them again with fresh arrays:

| Accepted method/input | Before and after |
|---|---|
| `Math.abs(x) + Integer.bitCount(x)`, x = MIN_VALUE | −2147483647 |
| `System.arraycopy(a, 0, b, 0, a.length)`, a = [1,2], b = [0,0] | b = [1,2] |
| `throw new IllegalArgumentException()` | exact class `java.lang.IllegalArgumentException` |

`java.lang`'s open flag changes from false to true. The initializer controls above also exercise a real access failure becoming success without changing the accepted result. A fourth exploratory method with a nullable local and `Intrinsics.checkNotNull` returned the same NPE/normal outcomes in the direct driver but was **REJECTED `NULL_ELEMENTS`** by the checker; it is not evidence about an accepted null path. No rule or verdict was changed to admit it.

I found no module-only counterexample. The [Instrumentation API](https://docs.oracle.com/en/java/javase/21/docs/api/java.instrument/java/lang/instrument/Instrumentation.html#redefineModule(java.lang.Module,java.util.Set,java.util.Map,java.util.Map,java.util.Set,java.util.Map)) supports the additive distinction. The causal reason for agreement remains the restrictions on lifted/modelled code and the conditions on initializer effects. The existence of Unsafe, by itself, would not prove that an initializer's newly reachable effects are harmless. In particular, an initializer writing a constant after its anchor or an argument is still outside A. The finite controls do not prove the universal §6 conclusion, and I did not redo the architect's entire closure census or audit every later JDK's implementation.

## 5. Evidence, limits and handoff

Fresh scratch: `build/review-probes/promise-v4-second-r5/`, with `probes.py`, `modules.py`, sources, manifests and class-load logs. `results.json` records command lines, exits, outputs and monotonic wall/child user+system CPU seconds. Every completed exploratory subprocess took less than 0.4 wall seconds. Representative wall/CPU seconds: normal extraction 0.253/0.417, worker 0.248/0.390; consulted-class extraction 0.233/0.387, check 0.223/0.363; patched verifier run 0.087/0.094; module driver 0.040/0.061. No Lean package build or model execution was needed for these probes; model values cited for the new increment example are read from its unedited accepted IR.

The retained record is this review's program shapes, distinctions and outputs. No review set, fixture marker, experimental-store record, golden, product change, promise edit or lock edit was made. API/spec observations are recorded here within the reviewer allowlist. One scratch helper invocation initially resolved `__file__` against stdin and failed before running a JVM; rerunning it with the explicit script path produced the recorded lambda result.

`make check-promise` fails exactly the three draft files, as expected pending the person's approval. This step runs **no gate**, per the specific brief. The second opinion is complete; parent M6-P1 remains in progress for the person's disposition, any revision, approval and its post-approval acceptance/gate. No trusted implementation path differs on this branch, so no implementation review request is created. Nothing is pushed.

`git diff --check` passed. Required foreground `make t0` passed: wall 4.3/180 s, judged CPU 4.7/120 s, f1.00, Q2/1; all steps ok, Gradle memoized, no affected fixtures or differential results. The ordinary pre-commit hook enforces T0 again.
