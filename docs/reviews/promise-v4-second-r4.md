status: findings for the person (promise v4, round 4, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 4

2026-10-14. Reviewed head `af4061c0`. Round 4: `git diff 92a5a56d HEAD -- docs/promise/`; all v4: `git diff main...HEAD -- docs/promise/`. Read my rounds 1–3, the promise texts, summary section 10 then section 9, decision **M6-P1, round 4**, PLAN §§9, 11.7–11.8 and 13, and the relevant ownership/call and initializer rules. This reviews the promise, not the implementation of the pending M6 designs.

**Independence disclosure.** I opened none of `promise-v4.md`, `promise-v4-r2.md`, `promise-v4-r3.md`, `promise-v4-r4.md`, or the other reviewer's probe sources. History printed hashes and dates only. The permitted summary §10 supplied the other review's round-3 topics, F1/F2. However, my STATUS filtering repeated the defect disclosed in round 3: looking for “second opinion” anywhere on a line also selected earlier reviewer-step entries mentioning the next second opinion. The tool output exposed the round-2 and round-3 reviewer summaries, including their findings and notes. Thus this pass cannot claim blindness to those summaries. I did not read a round-4 reviewer result. The fresh probes below use my own source and earlier second-opinion work, not the other reviewer's source. S5 arose from applying the new byte rule to generated classes.

**Property.** Every execution in A must agree with the accepted method's model; the platform-byte condition must exclude substituted effective definitions without depending on a closed list of mechanisms. It must also unambiguously place ordinary generated platform code, including code executed by an initializer inside the activation, consistently with the stated CDS and library-lambda allowances.

**Result.** S4 is repaired. N8 is answered for ordinary archived class files, N9 is answered, and N10 is acknowledged and deferred rather than established. I found no surviving execution inside A with a differing result through the four changed-definition routes measured below. **S5 is a coverage/definition finding:** the new requirement for a pinned class file under each executed platform class's name has no case for generated classes. On its literal reading it excludes a normal accepted run using the default CDS archive and the unchanged worker; on a narrower reading, its domain needs defining. N11 corrects the API/mechanism examples; N12 adds static initializers to the deferred census. The person decides; this is neither approval nor rejection.

## 1. My round-3 items against section 10

| Item | Revision and assessment |
|---|---|
| S4: Intrinsics redefined before entry | **Repaired.** Standing condition 1 now constrains the effective bytes of the platform class whose code runs, independently of its initial definition's origin. My pre-entry replacement is outside A even though its argument effects and return still match the pin. Section 5 item 2 and 3.1 point to this condition. Fresh load-time, redefinition and retransformation probes confirm that this is the relevant distinction. |
| N8: an ordinary library class from CDS | **Answered for an ordinary class with a pinned class file.** Section 5 explicitly reads the archive by content: faithful bytes are admitted, differing bytes are excluded. A faithful scratch archive actually supplied Intrinsics below. The separate exclusion of an archived Kotlin lambda remains deliberate. Generated JDK classes in the default archive expose S5, not a return of the old provenance ambiguity. |
| N9: the library's own lambda can call program callbacks | **Answered.** Section 5 now explicitly allows that body to call passed methods, including program comparators. This preserves the direct bootstrap/provenance criterion; it does not pretend captured values imply absence of transitive program code. My earlier comparator probe remains applicable. |
| N10: incomplete harness evidence | **Routed, still incomplete.** Section 10.5 adds agents, transforms, custom archives and patch/search-path changes to the census. It expressly defers the full census and the harness sentence. Neither the old single worker control nor this pass proves those properties for every fixture. N12 identifies an additional place the census must inspect. |

S1/S2's variant-field reach and exact-variant construction, S3's signature/sealing carve-out, and N5–N7's round-3 repairs remain in the all-v4 diff. Round 4 changes no comparison row or manifest word. Its platform-byte invariant is an additional standing restriction, and the summary correctly presents that as a correction affecting previously covered JDK-model executions, not merely new M6 methods.

## 2. S5 — Generated platform classes have no pinned class file under their name

**Where:** `assumptions.md` §3, *The bytes the JVM runs*; the default-archive explanation in that bullet; `soundness.md` §3.1 and §5 item 2, including the library-lambda exception.

The rule demands, for each executed JDK or pinned-library class, the bytes of “that version's class file of the class's name.” A JDK-generated hidden class need not have any such file. This is true on the pinned JVM without agents, replacements, patches or custom archives. The default archive itself contains generated JDK lambda classes.

### A normal accepted program, with no Kotlin dependency

Compile these two files with pinned `javac --release 21 -g`:

```java
// p/Entry.java
package p;
public class Entry {
    public static int f(int x) { return H.f(x); }
}
```

```java
// p/H.java
package p;
public class H {
    static {
        if (!java.util.regex.Pattern.compile("a").matcher("aaa").find())
            throw new AssertionError();
    }
    public static int f(int x) { return x + 1; }
}
```

Extract `p.Entry#f(I)I` with `--closure`, then check the unedited document. Both methods are accepted; Entry's manifest is:

```text
assumes = clinit_ok, no_stack_overflow, no_oom
reads = []; writes = []; externals = []; callees = [p.H#f(I)I]
```

`H` is not initialized at Entry's entry. Its initializer runs as part of Entry's activation, by the package's explicit definition. It completes normally, has no reference argument to modify, and performs no extracted-constant read. The regex is ordinary pinned-JDK behaviour. There is no new promise that Achates lifts the initializer: the existing promise deliberately models none.

One actual `achates jvm-run --no-cache --heap-check`, input `{"v":"achates-value/0.1","args":[5]}`, returns:

```json
{"v":"achates-value/0.1","ok":6,"post":[]}
```

With class-load logging to scratch files, the worker's log includes:

```text
java.lang.Object source: shared objects file
p.Entry source: file:…/jdk-classes/
p.H source: file:…/jdk-classes/
java.util.regex.Pattern$$Lambda/0x800000028 source: shared objects file
```

No agent or custom archive is installed in this run. The worker supplies its fixed `-Xshare:auto`; the only added JVM setting records class loads. An independent `jimage list` of the installed JDK's `lib/modules` finds `java/util/regex/Pattern.class`, but **no** `java/util/regex/Pattern$$Lambda` class file. `javap -c -p` shows `Pattern.Single(int)` constructing the predicate through `invokedynamic`, and `Pattern$BmpCharProperty.match` invoking `predicate.is(int)` when matching the character. This is executed predicate code, not merely an unrelated loaded class.

Thus the default archive cannot be described universally as holding each executed class's corresponding pinned **class-file** bytes: some of its classes were generated. They are legitimate JDK code, but their reference is not a file under their runtime name. The rule either excludes this normal run or has an unstated interpretation of “class of the JDK”/“that version's class file.” This is a loss of coverage or an undefined case, **not a measured JVM/model mismatch**.

### The library exception has the same boundary problem

A second accepted pair has the same Entry and H.f, but H's initializer iterates `new kotlin.text.Regex("a").findAll("aaa", 0)`. An observation in the initializer inspects the sequence's fields and finds:

```text
LIB-HIDDEN=kotlin.text.Regex$$Lambda/0x…; resource=null
CLINIT-MATCHES=3
answer=6
```

The jar contains `kotlin/text/Regex.class`, but no `kotlin/text/Regex$$Lambda` class file. Its actual uncached worker also returns `ok:6`; the class-load log records the generated class with `source: kotlin.text.Regex`. Direct runs under `-Xshare:auto`, `-Xshare:off`, and with a byte-identical copied jar give the same result. The own-lambda exception of §5 item 2 admits this class by precisely the construction that happens here.

That exception originally answered the origin clause. The new standing condition is independently part of every A and has no pointer exempting or giving a reference definition for generated code. Reading the exception as silently exempting the new rule leaves its reach unstated; reading it only against the origin clause puts this otherwise permitted library lambda outside A when it actually runs. Restricting “library class” to classes physically in the jar is another possible reading, but must be said, particularly beside the statement that this generated class counts as the library's code. None of these readings places the generated JDK class in the first probe.

**Repair direction for the person:** distinguish classes with pinned class files from legitimate generated platform classes, and state the provenance/fidelity requirement for the latter. Align the default-CDS explanation and the precise library-lambda exception with that requirement. Do not fix this by allowing any class with a platform package, code source, loader or a library lookup: the forgery controls in my round 3 show why those tests are insufficient. Preserve the exclusion of altered bootstrap implementations and stale/foreign generated definitions as appropriate; an unrestricted generated-class exception would reopen the very boundary under review.

The [hidden-class API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#defineHiddenClass(byte[],boolean,java.lang.invoke.MethodHandles.Lookup.ClassOption...)) describes the distinct runtime naming of hidden definitions. [LambdaMetafactory](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/LambdaMetafactory.html) describes producing implementations during linkage. Those APIs support the distinction; the archive source and missing image/jar entries above are measurements of this pinned installation.

## 3. Attempts to keep changed platform definitions inside A

Fresh scratch source, with only T on the analysed path:

```java
package p;
public class T {
    public static final int[] TABLE = {7};
    public static int read(int[] a) {
        kotlin.jvm.internal.Intrinsics.checkNotNullParameter(a, "a");
        return TABLE[0];
    }
    public static int jdk(int x) { return Math.abs(x) + TABLE[0]; }
}
```

Extraction and checking accept both. The IR records TABLE as `[7]`; its unmodified bodies specify 7 for `read([])` and 12 for `jdk(5)`. I did not build or run a new Lean package in this pass.

An instrumentation agent saves its Instrumentation in `premain`. The driver loads T in a fresh URLClassLoader over the analysed directory and the pinned jar, with the platform loader as parent. Starting from the original Intrinsics bytes, an ASM visitor inserts `getstatic p/T.TABLE; iconst_0; bipush 99; iastore` at the start of `checkNotNullParameter(Object,String)`, retaining its original body and schema. The three modes apply that replacement at load time, by `redefineClasses`, and by `retransformClasses`. Transformation/redefinition finishes and the transformer is removed before the tested activation.

For the JDK case, prepend the analogous write to `Math.abs(int)`: retrieve the table from a driver-installed `System.getProperties()` entry named `p1.table`, cast it to `int[]`, and write element zero. The driver registers that reference and redefines Math before entry. The tested method still returns the pinned absolute value; its extra write changes T's result. Each JVM uses `-Xint` to avoid confusing the probe with intrinsic compilation.

| Mode | TABLE at entry | JVM result | TABLE after | Placement by round 4 |
|---|---:|---:|---:|---|
| Original Intrinsics control | 7 | 7 | 7 | No substituted bytes |
| Load-time transform | 7 | 99 | 99 | Outside: effective Intrinsics bytes differ |
| Pre-entry redefinition | 7 | 99 | 99 | Outside: effective Intrinsics bytes differ |
| Pre-entry retransformation | 7 | 99 | 99 | Outside: effective Intrinsics bytes differ |
| Pre-entry Math redefinition, `jdk(5)` | 7 | 104 | 99 | Outside: effective Math bytes differ |
| Redefine Intrinsics with its original bytes | 7 | 7 | 7 | No differing definition supplied; see N11 |

In **every** case the class resource still returns the original bytes. This matters: a resource hash, original jar or reported code source is not proof of the effective definition. The new condition is a property of the execution, not such an inspection algorithm, so none of these observations evades it. The S4 class of attacks is closed, and the JDK correction has the same operative reason. Passing ordinary differential tests could never prove this exclusion; the text must provide it.

The [Instrumentation API](https://docs.oracle.com/en/java/javase/21/docs/api/java.instrument/java/lang/instrument/Instrumentation.html) distinguishes replacement definitions from resource bytes, permits transformed initial definitions, and says active frames can retain an old method body. The invariant must be read against the code actually executing, not merely the latest installed definition; that is consistent with its chosen “runs” wording. I did not measure an active-old-frame, native-binding or later-JVM AOT attack and claim no exhaustive enumeration.

## 4. Ordinary CDS, a copied jar, and the worker

The unchanged worker's fixed flags are read in `frontend/jvmrun/.../Worker.java`; it uses `-Xshare:auto` and a ProcessBuilder. Positive controls, all scratch:

- A byte-for-byte copy of the pinned standard-library jar has the same SHA-256. Running the accepted `T.read([])` once with the original and once with the copy in fresh uncached workers gives `ok:7`, empty post-state, no monitor violation. The workers load Intrinsics from the respective jar. The content-based rule excludes neither merely because of its pathname.
- A small driver calling Intrinsics and `Math.abs(-7)` produces 7, creates a dynamic CDS archive using `-XX:ArchiveClassesAtExit`, then runs with `-Xshare:on -XX:SharedArchiveFile`. Its log shows `Intrinsics source: shared objects file (top)`, and Object/Math from the default shared objects file. The copy is unchanged throughout. No Kotlin lambda is generated by this driver. This is the ordinary faithful-archive case N8 asked to place, now placed correctly.
- For four named JDK method-handle holder classes, reflection's live method/constructor descriptors equal the descriptors read from their image class resources both with sharing on and off: Invokers (66), DirectMethodHandle (172), DelegatingMethodHandle (152), LambdaForm (11). This found no method-set discrepancy in those classes. It is **not** a byte-equivalence proof and does not resolve S5's genuinely generated hidden classes.
- The JDK-only and Kotlin initializer workers of S5 both return 6 with ordinary default sharing. They expose the generated-code qualification that the broad “default archive is inside A” explanation lacks.

[The CDS guide](https://docs.oracle.com/en/java/javase/21/vm/class-data-sharing.html) documents the default archive and the dynamic-archive options. Whether any particular archived definition satisfies the proposed byte condition is a separate question; a successful archive load alone does not establish that fact. I made no new stale-archive counterexample and did not inspect the other reviewer's archive probe.

## 5. Notes N11 and N12

**N11 — `redefineModule` is not replacement of class bytes; examples must remain conditional.** The new bullet includes this API among class redefinition/retransformation examples, and *Nothing outside the JVMS* says the byte rule “excludes them” before and during activation. In a fresh agent process, call:

```java
inst.redefineModule(Object.class.getModule(), Set.of(), Map.of(),
    Map.of("java.lang", Set.of(Transform.class.getModule())),
    Set.of(), Map.of());
```

Measured: `open-before=false`, `open-after=true`, Math's resource unchanged, `Math.abs(-7)=7`. This expands module access, not class definitions. The API cited above explicitly defines those effects. The original-byte Intrinsics redefinition also returns 7. Resource equality alone is not the evidence of no transformed definition here: no transformer is installed for either control, and the redefinition input is explicitly the original bytes.

The invariant's conditional “bytes are made other” handles these cases. The example list and §3.1's shorthand should not be read as a blanket ban on using a mechanism even when it does not change the required bytes. Remove `redefineModule` from the byte-replacement list, or describe it separately if another condition is intended. This is an inaccurate API example/overbroad gloss, not a demonstrated unsound run or a request to relax the invariant.

**N12 — The deferred census must include initializers inside the activation.** Summary §9.8 says the activation makes no lambda because the K rows' closure has no `invokedynamic`, and consequently emphasizes hooks and harness code. The accepted S5 programs disprove that implication: an analysed callee's initializer runs arbitrary ordinary JDK/library code during the activation, without belonging to the lifted closure. Even the pure-Java program is enough; no K row or fixture hook is involved. The class-file rules already permit this, and `clinit_ok` requires its successful completion, not an initializer free of lambdas.

Expand the census/argument to the initializers the activation starts or waits for, as well as worker preparation, hooks and modeled body closures. N10's deferred status is honest, but “no agent, no custom archive” by itself cannot show the new class-file predicate: the measured ordinary worker uses generated JDK code from the default archive. This is relevant to the acceptance-domain description even when the output comparison passes. No full harness census was run here.

## 6. Evidence, validation and handoff

All probes are in `build/review-probes/promise-v4-second-r4/`, ignored scratch: `probes.py`, `followup.py`, `transforms.py`, `jdkcontrol.py`, `lastcontrols.py`, and the Java drivers. `results.json` holds command lines, exits, outputs and measured wall/child CPU seconds. Durable source shapes, arguments, results and spec/API observations are above, in the reviewer's allowed paths. No fixture marker, review set, experimental store record, product, expected output, promise or lock edit.

Each timed exploratory command took under 0.5 wall seconds. Representative wall/CPU seconds: JDK-only compile 0.318/0.542; extraction 0.240/0.398; check 0.219/0.381; worker 0.255/0.398. Transformation processes took 0.042–0.064 wall seconds. Faithful archive dump/load took 0.074/0.110 and 0.022/0.025. The initial exploratory extraction omitted `--closure` and properly refused the missing callee; the corrected extraction used `--closure` and accepted both methods. No failure was hidden by changing a rule or verdict.

`make check-promise` fails exactly the three draft files, as expected until the person approves. This second-opinion step runs **no gate**, following the explicit brief. The parent task stays in progress for the person's disposition, any revision, approval, then its post-approval acceptance and gate. No implementation review request is written because this session changes no trusted implementation. No push.

`git diff --check` passed. Required foreground `make t0` passed: W4.1/180 s, judged CPU4.5/120 s, f1.00, Q2/1; Gradle memoized, no fixture or differential result affected. The ordinary pre-commit hook enforces T0 again.
