status: reviewed, round 2 (promise package v1 as revised by M3-T9c: findings for the person; the reviewer neither approves nor rejects; superseded for the second revision by `docs/reviews/promise-v1-r3.md`, round 3)

# Promise package v1, round 2: the reviewer's reading of the revision

**Reviewer**, 2026-10-03, on branch `M3-T9c` at `b248c2f`, as the promise-package section of `agents/reviewer.md` says. The package is the four revised drafts `docs/promise/soundness.md`, `assumptions.md`, `same-behavior.md` and `licenses.md` (`proof-templates.md` is unchanged, M8's skeleton). Read with them: `git diff main...M3-T9c -- docs/promise/`, `docs/notes/promise-v1-revision.md` and `docs/notes/promise-v1-summary.md`, my round-1 review (`docs/reviews/promise-v1.md`), the second opinion's round 1 (`docs/reviews/promise-v1-second.md`, which the revision note quotes; I did not read its round 2, which runs beside this one), decision "M3-T9c", the M3-T9c section of `plan/M3-tasks.md`, "Carried from M3-T9c" in `plan/M4.md` to `plan/M7.md`, PLAN §13 and §11.6 to §11.8, `docs/ir-spec.md` 7.1, L19, A7 and A8, `docs/naming.md` ("The check on a generated package"), `docs/fixture-format.md` 6.3, `docs/value-format.md` 7 and 8, `ops/merge` step 4, and the JVMS (§2.5.2, §2.6, §2.10, §5.3, §5.4.3, §5.5, §6.5). There is no builder session to read.

As in round 1: the code-review rule about `docs/promise/**` does not apply, and no fixture is filed, since nothing below is a claim about the tool's behaviour today. Three probes back the new findings; they ran on the pinned JDK under `build/review-probes/r2` (not committed, small enough to rerun from the text in section 4).

## 1. The property, unchanged

Take any method whose manifest says `ACCEPTED` and any execution of it that satisfies the manifest's `assumes` list A together with the standing conditions of `assumptions.md` section 3. The package must define "satisfies A" and "agree" so that, on every such execution, the three bullets of PLAN §13 are true of the JVM's activation and the generated Lean function, and so that no execution on which no model of the method could be right is left inside A. Every word must be one the checker can list from the signature and the facts of `assumptions.md` section 4, and every comparison must be one `docs/value-format.md` can implement.

## 2. The revision as a whole

- **Every round-1 finding is closed**, each as the revision note says (section 3 below). F3, F6 and F10 are closed by saying rather than by changing, which is what I recommended for F3 and what the person chose; F6 and F10 are the person's questions 3 and the `-g` note.
- **The claim is still PLAN §13 word for word**, and `soundness.md` 3.1 now says where A is narrower (five places) and, from M6, wider (a `null` argument for a `nullable` parameter). The per-execution reading is the one PLAN's "no StackOverflowError ... occurs" already allows.
- **The revision opened one gap of its own** (N1 below). Anchoring `extracted_constants` at one moment was the right change, and the text that explains it makes a false step: "After the anchor, only the activation's own code could write f's objects." Another thread can, and no word excludes it, where `unshared(p)` point 3 excludes it for an argument. From M5 that is an execution inside A on which the claim is false, with no bug anywhere. One sentence closes it.
- **Two more are worth a sentence each** (N2, N3): a method the code names that resolves its class and not its method, and an execution that the JVM's exit cuts short. Then three small ones (N4 to N6).
- The diff touches nothing beyond what `docs/notes/promise-v1-revision.md` lists. `proof-templates.md` is unchanged. No `assumes` word was added or renamed; `closed_world` and `nonnull` changed in meaning, as the note says and as the person asked.

## 3. Each round-1 finding

| # | Round 1 | Closed? | Where I checked | Remark |
|---|---|---|---|---|
| F1 | "Satisfies A" on a state, five run-conditions | **Yes.** Each condition has a kind; an execution satisfies A when the entry conditions hold on its entry state and the run conditions on it; the claim is stated per execution | `assumptions.md` 1 ("Execution"), 2 (column "Kind"), 3 ("Two kinds", the two lists); `soundness.md` 2 ("Per execution"), 3.1 (the boxed reading), 3.2; `same-behavior.md` 1; `assumptions.md` 5 last paragraph | The groups are right: `unshared` point 2 and `extracted_constants` are run conditions now that they are anchored, and the "Values" bullet is the one standing-condition clause that is about the state. One consequence to know, not a gap: an execution in which a callee catches a `StackOverflowError` (M4 handlers) and `m` returns is outside A, since the JVM "throws" one during the activation. That is the conservative side |
| F2 | A `nullable` parameter dropped the reach-past-p half of `nonnull` | **Yes.** Two parts, part 1 waived for `nullable`, listed for every reference parameter; `first(new int[1][])` is in the text; `arrayOf(null)` is said to be outside A | `assumptions.md` 2 (`nonnull`), 4, 5; `soundness.md` 3.1; `plan/M6.md` | — |
| F3 | A write to a row before it leaves the footprint | **Yes, by the person's choice** (borrowed whole, said loudly): right after the claim, in "does not cover", in the comparison rule with `h`, in "not compared", in `unshared(p)`; the monitor row of `soundness.md` 7 says the monitor does not see such an object | `soundness.md` 2, 4, 7; `same-behavior.md` 3.1, 4; `assumptions.md` 2 | — |
| F4 | `closed_world` covered call targets only | **Yes.** Widened to a class that "extends or implements a class or interface whose subclasses such a match lists", listed from M6 for a match; "analysed classes" defined; a class on the class path that Achates did not read is outside; the `tag` example is in the text | `assumptions.md` 1, 2 (`closed_world`), 4; `plan/M4.md`, `plan/M6.md` | N4: "extends" should read transitively |
| F5 | `m`'s own initializer; "never a pass" needs "no model throws an `Error`" | **Yes.** The activation excludes the initialization of `m`'s class; at entry that class is initialized or being initialized by the same thread (JVMS §5.5 step 3, cited); `NoInitBoom` corrected; the recursive `K` moved to `extracted_constants`; section 5 lists the three ways an initializer's failure shows, the unwrapped `Error` among them, and says no model throws an `Error`; `plan/M4.md` refuses a class with `Error` in its chain; P3 proposes the D11 edit | `assumptions.md` 1, 2 (`clinit_ok`, `extracted_constants`), 5; `same-behavior.md` 1; `plan/M4.md` | N6: the sentence must bind the JDK models too |
| F6 | The fixpoint check runs in the gate only | **Yes, by the text option.** Section 7 says the gate checks the fixtures' and the generated programs' packages, that `achates lean` writes no check file, and that a user's package rests on the emitter's rule; 6.4 says what checks each of the four on-path parts, for the project's programs and for a user's | `soundness.md` 6.4, 7 | The person's question 3 (summary) is the right place for the rest |
| F7 | "Standard text" undefined | **Yes.** SPDX License List Matching Guidelines at a pinned list version, applied mechanically by M4-T8's matcher; the Apache appendix, a title line and a text repeated per holder are said to match | `licenses.md` 2 rule 2; `plan/M4.md` | — |
| F8 | Three license gaps | **Yes, all three.** Covering files are the file's own directory's, else the nearest ancestor's; rule 6 applies the rules to an M7 library's dependencies (skipped if one is unlisted or unclear; the other way is question 1); section 3 names the gate check, `plan/M4.md` task 8 adds it | `licenses.md` 2, 3; `plan/M4.md`, `plan/M7.md` | N5: rule 3's list of places |
| F9 | `writes` holds reference parameters only | **Yes.** Said in 3.3 and in item 2; `returns.updated` must list the same parameters; a constructor's receiver is never in it | `soundness.md` 3.3, 6.1; `same-behavior.md` 3.1, 3.4 | — |
| F10 | Parameter names depend on `-g` | **Yes, by saying it.** A reader comparing manifests across builds compares by position | `assumptions.md` 1 | Not a soundness matter; the choice to keep names is fine |
| F11 | (a) The M6 reading departs from PLAN's words; (b) PLAN §6.2's example is stale | **(a) Yes:** "Where A is wider than PLAN's list (from M6)". **(b) Proposed** as P2, which is all the package can do | `soundness.md` 3.1; `docs/notes/promise-v1-revision.md` 3 | — |
| F12 | "Java SE 21" and later JVMs | **Yes.** A later JVM qualifies when each instruction, linking step and initialization step the activation takes means what the JVMS for SE 21 says | `assumptions.md` 3, condition 1 | Pinning to 21 stays the person's question 4; either is sound |

Round 1's section 4 (what the checks cannot test) is in the text where the note says: the differential row of `soundness.md` 7 (one execution per input, the function seen only through the compiled program, the compilers' code shapes), 3.4 (recursion overflows, so the bullet speaks of loops), `same-behavior.md` 5 (`both-diverge` cannot come from the claimed form), `extracted_constants` (the mutable static read by an initializer, routed to `plan/M5.md`). Question 4 of round 1 (`bastore` into a `boolean[]` for old class-file versions) is in D10's M4 conformance case (`plan/M4.md`).

## 4. New findings, from the revised text

Ranked. Each says where the text is, what is wrong, a program, and the smallest change that closes it.

### N1. `extracted_constants` is anchored, and nothing now excludes another writer of the constant's objects

**Where.** `assumptions.md` 2, `extracted_constants`: parts 1 and 2, and the bullet "After the anchor, only the activation's own code could write f's objects, and the checker refuses such a write". `unshared(p)` point 3 has the clause that is missing here. Standing condition 1's "Nothing outside the JVMS" covers agents and debuggers, not a thread.

**What is wrong.** Round 1's text ("every read ... yields the constant") excluded other writers by accident. The anchored text says what f holds at its anchor (part 1) and that no initializer the activation starts or waits for writes it afterwards (part 2). A write by another thread, a finalizer or a cleaner after the anchor breaks neither part, is inside the JVMS, and is not a write of "an object reachable from p". So from M5 an execution on which another thread writes a constant table during the activation satisfies A, and the model reads the constant where the JVM reads the write. The sentence quoted above is the false step: other code can write f's objects after the anchor.

**Program (probe P1).**
```java
class K {
  static final int[] T = {1, 2, 3};
  static int g() { int a = T[0]; long x = 0; for (int i = 0; i < 1_500_000_000; i++) x += i; int b = T[0]; return a * 10 + b + (int) (x & 0); }
}
// another thread: Thread.sleep(150); K.T[0] = 5;
```
On the pinned JDK, with the JIT and with `-Xint`, `g()` returns 15. The model returns 11. At entry `T` holds the extracted constant, `K` is initialized, no initializer runs, `T` is reachable from no argument, and the other thread is ordinary Java. Every word of A and every standing condition holds; by `soundness.md` 8 this is a counterexample, and no part of the trusted base is wrong.

**What closes it.** A third part, the same as `unshared(p)` point 3: "**No other writer.** While the activation runs, no code outside it writes f or an object reachable from f: other threads, finalizers and cleaners, agents and debuggers." Replace the quoted sentence by "After the anchor, the only code that may write f's objects and is not excluded by this word is the activation's own, and the checker refuses such a write". In section 5, say that the run makes the call on one thread, as it already says for the arguments, so the part is met by construction. `unshared(p)` point 2 needs no change once this part exists: a static that comes to reach fp(p) after its anchor by another thread's write is a write of f's object.

### N2. A method that Achates did not read may resolve its class and not its method

**Where.** `assumptions.md` 3, standing condition 1, "The classes the code names" (the class resolves), and standing condition 2 ("Each method that the activation calls and that Achates did not read behaves ... as it does in the versions that `versions.toml` pins").

**What is wrong.** Condition 1 requires the class to resolve; condition 2 speaks of how the method behaves. A method that does not exist in the version on the class path behaves in no way, and whether "behaves as in the pinned version" covers "resolves as in the pinned version" is a reading, not a sentence. The gap is the Kotlin case of the second opinion's finding 2 one step further: the standard library is on the class path, in an older version.

**Program (probe P2).** The shape kotlinc writes for `fun len(a: IntArray): Int = a.size`: `Intrinsics.checkNotNullParameter(a, "a"); return a.length;`. Run against a `kotlin.jvm.internal.Intrinsics` that has `checkParameterIsNotNull` (the name before Kotlin 1.4) and not `checkNotNullParameter`: the class resolves, and the call throws `java.lang.NoSuchMethodError: 'void kotlin.jvm.internal.Intrinsics.checkNotNullParameter(java.lang.Object, java.lang.String)'`. The model returns `ok 3`. Condition 1 holds (the class resolved); condition 2 is the question.

**What closes it.** In condition 2: "Each method that the activation calls and that Achates did not read resolves (JVMS §5.4.3.3, §5.4.3.4) to the method of the pinned version, and behaves ...". This keeps the architect's decision not to exclude every `LinkageError`: a `NoSuchMethodError` or `IllegalAccessError` on a call into the analysed classes, which the lifter linked (L19), stays a counterexample.

### N3. An execution that the JVM's exit cuts short is inside A, "diverges", and the model returns

**Where.** `assumptions.md` 1 ("Execution": one run the JVMS allows from the entry state), 3 (standing condition 3: no other `VirtualMachineError`, no asynchronous exception); `same-behavior.md` 1 ("it *diverges*: it never completes"; an execution "ends in one of three ways"); `soundness.md` 3.3 ("Diverges: the activation never completes").

**What is wrong.** A run that the JVM's exit stops is a run the JVMS allows (JVMS §2.17 lets any thread call `Runtime.exit` or `halt`, and the JVM exits when the last non-daemon thread ends). It is not an asynchronous exception and not a `VirtualMachineError`, so standing condition 3 does not exclude it, and no word does. The activation "never completes", so by the definitions it diverges, and the third bullet says the function must be `div`. It is `ok`.

**Program (probe P3).** `static int m(int n) { long x = 0; for (int i = 0; i < n; i++) x += i; return (int) (x & 0xffff); }`, `m(2_000_000_000)`, with a daemon thread that calls `System.exit(3)` after 100 ms. The JVM exits with status 3 and `m` neither returns nor throws. The model of `m` is `ok`.

**What closes it.** Make an execution complete by definition, in `assumptions.md` 1: "An execution is infinite, or it ends when the activation returns or throws. A run cut short by the JVM's exit (`Runtime.exit`, `halt`, the end of the last non-daemon thread) or by the operating system is not an execution of `m`, and the claim says nothing about it." Then "diverges" means the execution is infinite, which is what `div` means (`soundness.md` 3.4), and the three-way split of `same-behavior.md` 1 is exhaustive again. (A harness timeout kills the JVM the same way; `same-behavior.md` 5 already treats that as a test outcome, not an execution.)

### N4. `closed_world`'s "extends or implements" should be transitive

**Where.** `assumptions.md` 2, `closed_world`, second bullet: "extends or implements a class or interface whose subclasses such a match lists".

**What is unclear.** In the JLS and the JVMS "extends" names the direct superclass. Take `sealed class S; open class A : S(); class B : S(); fun tag(s: S): Int = when (s) { is A -> 1; is B -> 2 }` and a Java `class C extends A` in another jar. `C` does not extend `S` directly, and the match lists `S`'s subclasses, not `A`'s. Whether `C` is "outside" under the word depends on the reading. On the JVM `tag(C())` gives 1; what the model gives depends on how M6 abstracts an object of class `C` whose nearest listed class is `A`, which `docs/naming.md` has not said. Either way the word should decide it.

**What closes it.** "is a subclass of, or implements, directly or not, a class or interface whose subclasses such a match lists". Then `C` is outside, which is the safe side, and M6 may narrow it when the metadata reader knows the hierarchy.

### N5. `licenses.md` rule 3: two more places that name a license

**Where.** `licenses.md` 2, rule 3 (a file's header, a README, the package metadata).

**What is missing.** A `COPYRIGHT` file and a `NOTICE` file are neither license files (the term names four file names) nor in rule 3's list. Upstream with an MIT `LICENSE` and a `COPYRIGHT` that says "the files under `ext/` are GPL-2.0" is taken under the rule as written, since nothing in the list contradicts the covering file. Add `COPYRIGHT` and `NOTICE` (any case, any extension) to rule 3's places. One consequence of the term to know: a `LICENSE.header` template beside an Apache `LICENSE` is a license file that matches no entry, so the program is skipped. That is the conservative side, and the matcher's log should say which file decided it.

### N6. "No model throws an `Error`" must bind the JDK models

**Where.** `assumptions.md` 5 (`clinit_ok`): "no model throws an object of class `java.lang.Error` or of a subclass of it. From M4, when `throw` comes into the subset, the checker refuses such a throw". `plan/M4.md` carries the checker's side.

**What is missing.** From M5 a model also throws what its JDK models throw. A JDK model written to the pinned JDK could return `throw` of an `Error` class where the JDK does (`AssertionError` from a method with assertions enabled, `InternalError`). The sentence in section 5 is right only if no JDK model does. Say it there ("and no JDK model does"), and carry it to `plan/M5.md` task 2: a JDK method whose pinned behaviour throws an `Error` on some input is not modeled, or the input is refused.

### Notes, not findings

- **One run-time module.** Standing condition 1 puts the analysed classes in one loader and one module. An M7 library evaluated on the module path with its dependencies as separate named modules is therefore outside A, though the harness, which uses the class path (`docs/fixture-format.md` 6.3), never meets that. `plan/M7.md` could say that libraries are run from the class path.
- **Item 4(b) and "a static field".** `same-behavior.md` 3.1 item 4(b) says "reachable at entry from an argument or from a static field", any static field of the JVM. The monitor's rule (3) can walk the analysed classes' statics only. The promise is stronger than its check, which is the right direction; `soundness.md` 7's monitor row could say so.
- **`null` inside an extracted constant.** `extracted_constants` part 1 makes a constant with a `null` row (`static final int[][] T = { null, {1} }`) equal to what Achates extracted, and `same-behavior.md` 2 gives `null` no model value. Extraction must refuse it; that is `CLINIT_SIDE_EFFECT`'s or `NULL_ELEMENTS`'s and belongs in `plan/M5.md`, not in the promise.

## 5. The PLAN edits proposed (none made)

- **P1** (§13 "Trusted:"): recommended as written. If the person makes `frontend/ir` and `frontend/cli` trusted code, the governance change is theirs; the package's 6.4 is right either way.
- **P2** (§6.2's example): right; the digest field can follow M3-T3a.
- **P3** (D11 and `Error`): needed, with N6's half sentence about the JDK models.
- **P4** (D10): right; the quoted JVMS text matches §6.5 as I read it (`putfield`/`putstatic` narrow a `boolean` only).
- **P5** (§9.2): the "entry conditions" wording is right; the monitor rule (3) edit matches item 4(b).

## 6. Promises the checks cannot test, after the revision

Unchanged from round 1 where the text now says so (section 3). Added by the revision:
- **N1's other writer** and `unshared(p)` point 3: met by construction (one thread), never exercised.
- **N2's resolution** of unread methods and **standing condition 1's module clause**: the harness uses one fresh loader and the class path, so no run meets a second loader, a named module or an older standard library.
- **N3's exit**: no run is cut short except by the harness's own timeout.

## 7. Tried, and the text holds

- The two groups: every condition is in exactly one group, and the four I put in the entry group in round 1 that the revision moved to the run group (`unshared` point 2, `extracted_constants`, the JVM bullet, the analysed-classes bullet) are right there, since each depends on which fields the execution reads or on the JVM it runs on.
- An execution that satisfies A and another from the same state that does not: `d(20000)` interpreted and compiled, as `assumptions.md` 1 now says; the claim speaks of the compiled one and of nothing else. `soundness.md` 3.2's "they all end alike" is now a consequence, not a premise.
- `m` called from its own class's initializer (JVMS §5.5 step 3): entered, inside the claim, and `extracted_constants` puts a read of a field with no anchor outside A, with the `K` example; the model of such an `m` is right wherever it reads no such field.
- An initializer that thread B runs and that throws a `StackOverflowError`: the class becomes erroneous, the activation gets `NoClassDefFoundError`, `clinit_ok` fails (it did not complete normally), outside A.
- A write by the activation's own code to a constant table after the anchor (`h` accepted by mistake, the second opinion's own-writes case): inside A and a counterexample, as the anchoring intends.
- A static that reaches an argument's row at entry through a field the activation never reads: `unshared` point 2 holds, and nothing in the model is wrong, since the activation cannot observe the sharing.
- `return T` of a constant table (M5): item 4(b) makes it a disagreement, and `plan/M5.md` refuses it.
- `mk` returning `null` and `clear` leaving a null row: `same-behavior.md` 2 says each equals no model value, and M3-T3a must refuse them (`plan/M3-tasks.md`).
- A `UByte` of 255 against the JVM `byte` −1: the unsigned row, bits at the type's width.
- The intrinsic on a local that may be `null` (`x!!`): the `nonnull` bullet says the checker models the call or refuses the method.
- The `-g` names: two correct checkers still write one list for one document, which is all section 4 needs.
- The lock: `scripts/check-promise.sh` hashes every `docs/promise/*.md`; `ops/merge` step 4 needs both review files changed on this branch, which this round does (this file, and the pointer in `docs/reviews/promise-v1.md`).
- `make gate`: not run on this branch, as decision "M3-T9c" item 16 says for a branch of drafts, notes, plan and reviews; the merge gate decides.

## 8. For the person

1. N1 is the one finding of this round that makes the claim false on an execution inside A. The fix is one part of one word, mirroring `unshared(p)` point 3; it changes no manifest.
2. N3 is a definition: say what an execution is, so "diverges" means infinite. N2 is one verb. N4 to N6 are wording and plan carry-overs.
3. If these go into a further round (M3-T9d), nothing else in the package needs to move with them.
