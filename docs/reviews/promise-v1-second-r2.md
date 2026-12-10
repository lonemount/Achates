status: findings for the person (neither approved nor rejected; PLAN §11.7)

# Promise package v1: second opinion, round 2 (M3-T9c)

**Role:** promise-second-opinion, with the reviewer prompt (`agents/models.toml`). 2026-10-03, branch `M3-T9c` at `e56bbc2`. Round 1 is `docs/reviews/promise-v1-second.md`. The revision note numbers its 19 findings S1 to S19, and this file does too. New findings continue the numbering at S20.

**Read:**
- `docs/promise/{soundness,assumptions,same-behavior,licenses,proof-templates}.md` as revised, and `git diff --stat main...M3-T9c`;
- my round-1 file;
- `docs/notes/promise-v1-revision.md`: the header, section 2 (my findings) and section 3 (the PLAN edits). Not section 1, which quotes the first review;
- decision "M3-T9c"; the "Carried from M3-T9c" sections of `plan/M4.md` to `plan/M7.md`; the M3-T3a, M3-T3c and M3-T9c parts of `plan/M3-tasks.md`;
- `docs/ir-spec.md` 0, 2.1, L12 ("The verifier comes first"), L19, 7.1 and A1.

**Not read:** `docs/reviews/promise-v1.md`, `docs/reviews/promise-v1-r2.md`, `build/promise-diff.txt`, and the first reviewer's probes under `build/review-probes/`.

**What this round read of the first review:**
- `plan/M3-tasks.md` (M3-T9c) says that the second opinion does not read the revision note, because the note quotes the first review. The person's prompt for this step asked me to use the note. I read only the parts listed above.
- `STATUS.md`, which every session reads first, has a one-line summary of the reviewer's round 2: findings N1 to N6, one sentence each. I read that line before reading the package. Where my reading touches one of those six, the section "Where this meets the reviewer's round 2" says so, and I do not count it as my finding.

**Severity**, as in round 1:
- **A**: a state that A allows, on which the claim is false or has no fixed meaning.
- **B**: a term that is undefined or defined twice, or a rule that a later milestone needs and the lock would freeze.
- **C**: clarity, or a limit of the evidence that the text should state.

## Summary

The revision is thorough:
- The text closes 18 of the 19 round-1 findings.
- It closes half of S2. A missing class is now outside A; a missing method is not.
- The four files now state the claim per execution throughout. The new terms (execution, anchor, analysed classes, entry and run conditions) are used the same way everywhere.

Reading the revised text afresh, I found five new points. Two of them are graded A, and a probe on the pinned JDK backs each of those two. Both are of the same kind as round 1's S2 and S8: a class that the activation needs cannot be used, and yet every word of A holds.
- **S20.** A class whose initialization failed *before* entry. The activation throws `NoClassDefFoundError` without starting an initializer, so `clinit_ok` holds.
- **S21.** Verifying a callee's class loads classes that no lifted method names. Under the definition of "analysed classes", those classes are covered by nothing.

Each of the two A findings is fixed by one or two sentences in `assumptions.md`. Neither needs a PLAN edit.

### Round-1 findings

| # | Sev | Round-1 finding | Round 2 |
|---|---|---|---|
| S1 | A | "Satisfies A" is about a state; five words are about a run | Closed |
| S2 | A | Classes neither analysed nor the JDK's (Kotlin's `Intrinsics`) | **Partly closed.** A missing class is outside A. A missing *method* is still inside A (P2b) |
| S3 | A | The same bytes in two loaders | Closed |
| S4 | A | `extracted_constants` inside initializers, and the method's own writes | Closed |
| S5 | A | JDK models against the API specification | Closed |
| S6 | A | Java `null` has no row | Closed |
| S7 | B | A result that aliases a static | Closed |
| S8 | B | The initializer of `m`'s own class | Closed (S20 is a related case) |
| S9 | B | "Accepted" not tied to the checked document | Closed (S23 is the step before it) |
| S10 | B | Equality defined twice; unsigned types | Closed |
| S11 | B | No Lean-side condition; Lean's core library | Closed |
| S12 | B | 6.4's reason holds only for the project's programs | Closed |
| S13 | C | `writes` against `returns.updated`; a constructor's receiver | Closed |
| S14 | C | "The analysed class path" undefined | Closed (S21 is what the definition leaves out) |
| S15 | C | Code shapes the three compilers do not write | Closed |
| S16 | C | Narrow fields asserted, not cited | Closed, by recording HotSpot's behaviour |
| S17 | C | Continuity | Closed |
| S18 | C | Three narrowings listed; there are five | Closed |
| S19 | C | `licenses.md` terms | Closed (S22 is new) |

### New findings

| # | Sev | Where | Finding |
|---|---|---|---|
| S20 | A | assumptions 1 ("Entry"), 2 (`clinit_ok`), 5; same-behavior 1 | A class whose initialization failed before entry. The activation throws `NoClassDefFoundError`, no initializer runs, and every word holds (P6, P6b) |
| S21 | A | assumptions 1 ("Analysed classes"), 3 (condition 1) | Verifying a callee's class loads classes that no lifted method names (P7) |
| S22 | B | licenses 2: terms, rule 1 (from M7) | No license file covers a class file in a jar. A jar keeps its license files in `META-INF/`, beside the class directories, not above them |
| S23 | C | soundness 1, 4 | The package is tied to `achates lean`, but the IR document is not tied to `achates extract` |
| S24 | C | assumptions 1 ("Entry"); `unshared` point 3 | "While the activation runs" orders writes in time. The Java memory model orders them by happens-before |

## Round-1 findings, one by one

For each: what the text now says, and the round-1 scenario run against it.

1. **S1 (A), closed.** `soundness.md` 2 and 3.1 and `assumptions.md` 1 ("Execution") and 3 define entry conditions, run conditions, and when an execution satisfies A.
   - `d(20000)`: the execution that overflows is outside A, and the one that returns is inside.
   - 3.2's "they all end alike" now speaks of executions that satisfy A.
   - The last paragraph of `assumptions.md` 5 says that each input runs once, on one execution.
   - The reviewer's N3 is about what "never completes" admits; see "Where this meets the reviewer's round 2".
2. **S2 (A), partly closed.**
   - *What is closed.* Standing condition 1 ("The classes the code names") puts `KtLen#len` with no standard library outside A, because `Intrinsics` does not resolve. Condition 2 ties the intrinsics' behaviour to the pinned standard library.
   - *What is open.* The second half of my round-1 scenario: a standard library whose `Intrinsics` lacks the method.
     - Condition 1 asks that each *class* resolve, and `Intrinsics` does.
     - Condition 2 asks that each method "behaves ... as it does in the versions that `versions.toml` pins". An invocation that fails at method resolution (JVMS §5.4.3.3) has no method that could behave.
   - *Probe P2b.* With the pinned 2.4.20 standard library, `len(new int[3])` returns 3. With a stub `Intrinsics` that has only `checkParameterIsNotNull` (the name that older Kotlin versions used), it throws `NoSuchMethodError`. The model gives `ok 3`.
   - *To close.* Condition 1: "each symbolic reference of a lifted method resolves (JVMS §5.4.3: classes, fields and methods)". Condition 2: "and the method it resolves to behaves as the pinned version's". STATUS.md's summary of the reviewer's N2 says the same.
3. **S3 (A), closed.** The text requires one loader and one run-time module, and cites JVMS §5.3 and L19. The two-loader run of `p.A` and `p.B` is outside A.
4. **S4 (A), closed** by the anchor.
   - `Tab.SQ`: the anchor is the end of `Tab`'s initialization. `SQ` is then `{0, 1, 4, 9}`, the extracted constant. The reads inside the initializer are not the word's concern.
   - `g` and `h`: `T`'s anchor is entry, or the end of the initialization. `h`'s write is the activation's own, so the execution is inside A. The JVM's 9 against the model's 1 is then a counterexample, as it should be.
   - `$assertionsDisabled`: only reads by lifted methods count.
   - `unshared` point 2 is anchored the same way.
5. **S5 (A), closed.** Standing condition 2 makes the pinned JDK the reference, and `soundness.md` 5 and 6.1 and `same-behavior.md` 2 say the same. `arraycopy`'s `ArrayIndexOutOfBoundsException` is the example in the text.
6. **S6 (A), closed.**
   - `same-behavior.md` 2, "`null`": `mk` and `clear` disagree with every model outcome, and the checker must refuse them. M3-T3a has the rule.
   - The intrinsics are no-ops only on values that `nonnull` makes non-null. `x!!` on a local is modeled or refused.
7. **S7 (B), closed.** Item 4(b) covers a static field at entry, with `table()` as the example. From M5, monitor rule (3) covers statics (`plan/M5.md`).
8. **S8 (B), closed.**
   - The initialization of `m`'s own class belongs to the caller, and `NoInitBoom#f` is never entered.
   - The runner compares only the outermost activation.
   - S20 is the same kind of problem for the *other* classes that the activation needs.
9. **S9 (B), closed.** `soundness.md` 1 ties the manifest to its document. M3-T3a records the document's digest, and M3-T3c refuses a mismatch. S23 asks the same question one step earlier.
10. **S10 (B), closed.**
    - The rows govern `docs/naming.md`.
    - Unsigned values compare by their bits at the type's width. For `id(255u)`, the JVM's `byte` −1 and the model's 255 have the same 8 bits.
11. **S11 (B), closed.**
    - `soundness.md` 1 names three things: the package as written, its toolchain, and the `AchatesExec` of the same revision.
    - 6.4 names Lean's core library, and says that nothing tests `fix`.
12. **S12 (B), closed.**
    - 6.4 says that the four parts are trusted for the claim, and that a user's method has only the validator.
    - Section 7 limits "every package" to the project's own packages.
13. **S13 (C), closed.**
    - `writes` governs, and holds reference parameters only. `returns.updated` must equal it.
    - A constructor's receiver is never in `writes`.
    - 6.1's checker row has `writes`.
14. **S14 (C), closed.** What the definition leaves out is S21: it lists the classes of the entries, of the callees and of class-hierarchy analysis, and the verifier loads others.
15. **S15 (C), closed.** `soundness.md` 6.3 and section 7's differential row both say it.
16. **S16 (C), closed** by recording the behaviour.
    - The text says that the JVMS names no narrowing for `byte`, `short` and `char` fields.
    - Condition 1 assumes that the pinned HotSpot keeps the low-order bits. In P5, 300 reads back as 44.
    - D10's case in M4 covers all four types.
17. **S17 (C), closed.** Section 7 says three things: the functionals must be continuous, the emitter's are, and nothing checks this by machine.
18. **S18 (C), closed.** 3.1 lists the five narrowings and the one widening (M6).
19. **S19 (C), closed.**
    - License files are named, and "cover" is defined.
    - Texts are matched under the SPDX matching guidelines, at a pinned version of the list.
    - Two license files in one directory apply as `AND`.
    - Rule 3's last bullet is gone.
    - The round-1 scenarios:
      - the MIT file with a title line and wrapped lines matches;
      - the Apache file without its appendix matches;
      - `LICENSE` (MIT) beside `COPYING` (GPL-3.0) is `MIT AND GPL-3.0`, so the code is skipped.
    - S22 is new.

## New findings

### S20. A class whose initialization failed before entry (A)

**Where.**
- `assumptions.md` 1, "Entry": "At entry the class of `m` is initialized, or the activation's own thread is initializing it".
- `assumptions.md` 2, `clinit_ok`: "Every static initializer that the activation starts or waits for". Also section 5.
- `same-behavior.md` 1: "a static initializer that the activation starts or waits for fails".

**Problem.** When a class's initializer throws, the JVM marks the class erroneous (JVMS §5.5, step 12). After that, any `invokestatic` of the class throws `NoClassDefFoundError` at once (step 5); so do `new` from M4 and `getstatic` from M5. No initializer starts, and none is waited for. As a result:
- `clinit_ok` holds, since it speaks only of initializers that run;
- nothing else in A speaks of the class's state:
  - the class resolves, so condition 1 holds;
  - `NoClassDefFoundError` is not a `VirtualMachineError`, so condition 3 holds;
- the model calls the callee's model and returns.

A class can be erroneous at entry whenever the program called it earlier and that call failed: an earlier call of `m` or of another method, or the caller's own code.

**Scenario** (probe P6).
```java
public class Boom { static { if (true) throw new RuntimeException("boom"); } public static int twice(int x) { return 2 * x; } }
public class U { public static int m(int x) { return Boom.twice(x) + 1; } }
```
- In a fresh JVM, `U.m(3)` throws `ExceptionInInitializerError`. The activation started `Boom`'s initializer, and the initializer threw. The text puts this execution outside A.
- After an earlier call `Boom.twice(1)` that threw (the caller caught it), `U.m(3)` throws `NoClassDefFoundError: Could not initialize class Boom`. No initializer ran, every word holds, and the model gives `ok 7`.

By section 8 of `soundness.md`, that is a counterexample. It is a gap, not a bug. No model of `m` could agree with both runs, because the two entry states differ only in whether `Boom`'s initialization failed.

**From M4, the "Entry" sentence is false** (probe P6b).
- `invokevirtual` does not initialize a class. Suppose `C`'s initializer stores `new C()` in a static field of another class, and then throws.
- The leaked instance's method `f` is then entered while `C` is erroneous. `f` calls the static method `C.g`, which throws `NoClassDefFoundError` from inside `f` (`at C.f(C.java:3)`).
- The same can happen with an instance leaked while another thread is still initializing `C`. Then `f` is entered while `C` is neither initialized nor being initialized by `f`'s own thread.

**The tests cannot see it.** The harness runs each input in a fresh loader (`assumptions.md` 5), so no class is ever erroneous at entry.

**What would close it.**
- Give `clinit_ok` an entry part: at entry, no class that the activation needs initialized (JVMS §5.5) is in the erroneous state. Its kind becomes "entry and run", and section 3 lists it under both. The harness meets the entry part through its fresh loader.
- Change "Entry" in one of two ways. Either drop the sentence about the class of `m`. Or keep it for static methods, and add that from M4 an instance method can be entered while its class is erroneous or being initialized by another thread; `clinit_ok` then covers that case.
- Say it in `same-behavior.md` 1 too, and add it to `clinit_ok`'s narrowing in `soundness.md` 3.1.

### S21. Verifying a callee's class loads classes that no lifted method names (A)

**Where.**
- `assumptions.md` 1, "Analysed classes": "the classes of the entries and of their callees ..., and from M4 the classes that class-hierarchy analysis read".
- `assumptions.md` 3, condition 1: "The analysed classes" and "The classes the code names".
- `docs/ir-spec.md` L12, "The verifier comes first".

**Problem.** The JVM verifies a class before it initializes it, and it verifies every method of the class, not only the one that is called. Some checks need other classes loaded. Example: to accept a value of class `D` where class `B` is expected (in a return, an argument or a field store), the verifier loads `D` (JVMS §4.10.1.2). So the first call into a callee's class can fail on a class that only an unlifted method of that class names.
- L12 runs the pinned JVM's verifier over the class, in a scratch loader on Achates's class path. So the class verifies *there*.
- At run time, condition 1 asks for two things:
  - the same bytes for each analysed class;
  - that each class *named by a lifted method* resolves.

  A class that the verifier loads for an unlifted method is neither, under the definition's list of analysed classes.
- The definition's lead phrase, "the classes whose class files Achates read", could be read to include the classes that the tool's verifier loaded. Only under that reading does the claim hold, and the list that follows the phrase says otherwise.

**Scenario** (probe P7).
```java
public class Base {}
public class Derived extends Base {}
public class B { public static int g(int x) { return x + 1; } public static Base h() { return new Derived(); } }
public class A { public static int m(int x) { return B.g(x) * 2; } }
```
`A.m` is the entry and `B.g` is its callee. `B.h` is never called and never lifted. Achates reads `A` and `B`, and its verifier links `B` with `Derived` present.
- With every class present, `A.m(3)` is 8.
- At run time without `Derived.class`, `A.m(3)` throws `NoClassDefFoundError: Derived` at its call of `B.g`, and the same happens under `-Xint`. A deployment that leaves out an optional dependency is the usual way this happens. Under `-Xverify:none` the call returns 8, so it is the verifier that loads `Derived`.
- With a `Derived` that no longer extends `Base`, `A.m(3)` throws `VerifyError: Bad return type`, at `B.h()`, a method that never runs.

In both failing runs every word holds, `A` and `B` are the bytes that Achates read, and every class that lifted code names resolves. The model gives `ok 8`.

**What would close it.**
- In `assumptions.md` 1, include in "Analysed classes" the classes that the tool's JVM loaded to link them (L12).
- In condition 1, make "each analysed class that the activation uses" count every class that the JVM loads during the activation, whether for linking or for a symbolic reference.

With both changes, a missing or changed `Derived` is outside A. A shorter alternative would add a condition that each analysed class the activation uses "is verified and prepared (JVMS §5.4.1, §5.4.2) without error". I do not recommend it: it would also put outside A a `VerifyError` that L12's check should have caught, so a bug in that check could not show. Neither fix should exclude resolution (§5.4.3) or access control (§5.4.4). Those are where a wrong L19 link shows, and decision "M3-T9c" item 4 rightly keeps them inside A.

### S22. `licenses.md`: no license file covers a class file in a jar (B, from M7)

**Where.** `licenses.md` 2:
- the definition: "The license files that *cover* a file are those in the file's own directory. If that directory has none, they are those in the nearest ancestor directory that has one";
- rule 1: "for a library every class file to be evaluated, is covered by at least one license file upstream".

**Problem.** An M7 library's class files come in a jar, and a Maven jar keeps its license files in `META-INF/`. That directory is beside the class directories, never above them. The source tree at the release's tag has license files above the sources, but it holds no class files. So rule 1 cannot be applied to a class file:
- either no license file covers it, and every library is skipped;
- or the matcher needs a rule that the text does not give. That is a judgment call, which section 2 forbids.

**Scenario.** Jars in this machine's Gradle cache:
- `commons-codec-1.16.1.jar` has `META-INF/LICENSE.txt` and `META-INF/NOTICE.txt`, and its classes are under `org/apache/commons/codec/`. `commons-compress-1.26.1.jar` and `commons-lang-2.6.jar` have the same layout.
- `junit-platform-commons-1.8.2.jar` has `META-INF/LICENSE.md` and `META-INF/LICENSE-notice.md`. By the hyphen-suffix rule, `LICENSE-notice.md` is a license file. Its text matches no SPDX entry, so rule 2 would skip any jar laid out this way, whatever its license.

**What would close it.** Any one of these rules for which license files cover a class file:
- **The jar's own files.** For a library evaluated from a jar, the license files at the jar's root and in its `META-INF/` cover every class file in the jar. Rule 1 applies to those files. Rule 3 adds the jar's `META-INF/MANIFEST.MF` and its `pom.xml` (under `META-INF/maven/`).
- **The source files.** A class file is covered by the license files that cover the source file it was compiled from, in the upstream tree at the commit that `realworld/libs.toml` pins.

Either way, say whether a file that the naming rule catches but that holds a notice rather than a license, such as `LICENSE-notice.md`, counts as a license file.

### S23. The IR document is not tied to `achates extract` (C)

**Where.** `soundness.md` 1 ("A method of an IR document whose manifest `achates check` wrote from that same document") and section 4.

**Problem.**
- After round 1, the manifest is tied to its document (S9) and the function to the package that `achates lean` wrote (S11). The document itself is not tied to `achates extract`.
- Suppose a document is edited after extraction, by hand or by a user's script that merges or rewrites documents, and is then checked and emitted. Under section 1, its methods are "accepted methods". But the JVM runs the class files that Achates read, and the edited document no longer describes them.
- The validator checks the document's form. It does not check that the lifter wrote it.

**Scenario.** Extract `p.A#f(I)I`, whose body is `return x + 1`. Change `iadd` to `isub` in the JSON. Run `achates check` and `achates lean`. The manifest's digest is that of the edited document, so M3-T3c's check passes. The model gives `x - 1`, and the JVM gives `x + 1`.

**What would close it.**
- Section 1: "a method of an IR document as `achates extract` wrote it from the analysed classes".
- Section 4, beside the edited package: "an IR document edited after `achates extract` wrote it".
- The same place could say that a package does not record the Achates revision. Keeping "the same revision" of section 1 is then the user's job, and a reader cannot check it.

### S24. "While the activation runs" orders writes in time (C)

**Where.** `assumptions.md` 1 ("Entry. The JVM state when the activation starts") and `unshared(p)` point 3 ("While the activation runs, no code outside it writes an object reachable from p").

**Problem.** When several threads run, the Java memory model (JLS §17.4) has no single state at a moment. Whether a read sees another thread's write depends on happens-before, not on when the write ran.
- A write that ran before the call, with no happens-before edge to the call, can be seen by one read of the activation and missed by the next.
- Point 3 holds for such a write, because the write did not run "while the activation runs".
- The entry state is not defined at the location that the write changed.

**Scenario.** Thread T2 writes `a[0] = 5` with no synchronization. Later, T1 calls `static int d(int[] a) { return a[0] - a[0]; }`. The memory model allows the two reads to see 5 and 0 in either order, so `d` can return 5 or −5. HotSpot would rarely show this, but the model allows it. The Lean model gives 0 whichever value `a[0]` is taken to hold.

**What would close it.**
- Rewrite point 3: each write by code outside the activation to an object reachable from p happens-before the entry, or the end of the activation happens-before the write (JLS §17.4.5). A program that publishes its arrays safely, or uses one thread, meets this.
- The reviewer's N1 (another thread writes a constant table) could be closed with the same wording.

## Where this meets the reviewer's round 2

`STATUS.md` names the reviewer's six round-2 findings in one line. I did not read the reviewer's file. On three of the six I have something from my own reading:
- **N2** (a method that Achates did not read must resolve to the pinned version's method). This is what remains open of S2 above. My round-1 scenario already named it, and probe P2b confirms it.
- **N3** (an execution that the JVM's exit cuts short "never completes", and is inside A).
  - The same gap admits an activation whose thread stops while the JVM runs on:
    - A debugger or JVMTI agent suspends the thread. Condition 1's "Nothing outside the JVMS" excludes an agent that *writes* a frame or the heap, not one that suspends a thread.
    - The scheduler never runs the thread again. The JVMS does not promise that a runnable thread runs.
  - The fix that STATUS.md quotes ("an execution is infinite or ends in a return or throw") closes these cases too, as long as "infinite" counts the steps of the activation's own thread, not time.
- **N1** (another thread writes a constant table after entry). S24's happens-before wording would serve there too.

I have not assessed N4 to N6.

## The proposed PLAN edits

I read P1 to P5 in section 3 of the revision note. None of them conflicts with what I found. S20 and S21 change `assumptions.md` only, and need no PLAN edit. The entry part that S20 adds to `clinit_ok` would be one more of P5's "entry conditions", and the harness already meets it through its fresh loader.

## Probes

All ran on the pinned JDK (Temurin 21.0.12.1). They are under `build/review-probes/s2r2/`, which git ignores, and are not committed. Each is a few lines of Java and can be rerun from this description.
- **P6** (S20). `Boom`, `U` and a `Main` as in S20.
  - Fresh JVM: `U.m(3)` throws `ExceptionInInitializerError`.
  - After an earlier `Boom.twice(1)` that threw: `U.m(3)` throws `NoClassDefFoundError: Could not initialize class Boom`.
- **P6b** (S20, M4). `C`'s initializer runs `Holder.h = new C()` and then throws. `C` has `int f(int x) { return g(x) + 1; }` and `static int g(int x)`.
  - `new C()` throws `ExceptionInInitializerError`.
  - `Holder.h` holds the instance.
  - `Holder.h.f(3)` throws `NoClassDefFoundError: Could not initialize class C`. The top frame is `C.f(C.java:3)`, the call of `g`.
- **P7** (S21). `Base`, `Derived`, `B`, `A` as in S21.
  - Every class present: 8.
  - Without `Derived.class`: `NoClassDefFoundError: Derived`, caused by `ClassNotFoundException`, top frame `A.m`. The same under `-Xint`.
  - Without `Derived.class`, under `-Xverify:none`: 8.
  - With `Derived` compiled as `public class Derived {}`: `VerifyError: Bad return type`, at `B.h()LBase; @7: areturn`.
- **P2b** (S2). `KtLen.len([I)I` calls `Intrinsics.checkNotNullParameter(a, "a")` and returns `a.length`. It is compiled against `kotlin-stdlib-2.4.20.jar`.
  - With that jar: 3.
  - With a stub `kotlin.jvm.internal.Intrinsics` that has only `checkParameterIsNotNull`: `NoSuchMethodError: 'void kotlin.jvm.internal.Intrinsics.checkNotNullParameter(java.lang.Object, java.lang.String)'`.
- **Jars** (S22). `unzip -l` on the four jars named in S22: their license files are only under `META-INF/`.

## Tried, and it held

- Each round-1 scenario, against the revised text (above).
- A recursive initializer: `K.T = mk()`, where `mk` calls `f` and `f` reads `T`, with `m = K.f` entered from `K`'s initializer. `T` has no anchor, so the read breaks `extracted_constants`. The text's example works once `m` is taken to be `f`, but the text does not say which method is `m`. This is clarity only.
- Two class initializations deadlocked on two threads: the initializer that the activation waits for never completes, so `clinit_ok` fails.
- An initializer that the activation starts, and that writes a static field that the activation reads later: this breaks part 2 of `extracted_constants`.
- A class in a parent loader with the same name as an analysed class (parent-first delegation): the JVM does not run the bytes Achates read, so condition 1 fails.
- An analysed class of class-file version 66, on the pinned JVM: by L12, the tool's verifier refuses to load it, so no method of it is accepted.
- Kotlin's `TODO()` throws `kotlin.NotImplementedError`, a subclass of `java.lang.Error`. From M4 the checker refuses that throw, which `assumptions.md` 5 needs.
- The per-execution reading across the four files: `soundness.md` 2, 3.1, 3.2, 4 and 8; `assumptions.md` 1, 3 and 5; `same-behavior.md` 1 and 5. "Any JVM state that satisfies A" appears only in the quote of PLAN, with its reading beside it.
- `both-diverge` and fuel: unchanged and consistent.
- The footprint borrowed whole: three places state that `h`, read through `row`, is outside the promise.

## Fixtures

None filed, as in round 1. The findings are about the promise's text, and the probes test the JVM, not Achates. No gate was run: this step changes only `docs/reviews/` and `STATUS.md` (decision "M3-T9c", item 16). The hook runs `make t0`.
