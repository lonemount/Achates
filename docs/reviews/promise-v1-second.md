status: findings for the person (neither approved nor rejected; PLAN §11.7)

# Promise package v1: second opinion (M3-T10)

**Round 2 (M3-T9c, 2026-10-03): `docs/reviews/promise-v1-second-r2.md`.** It judges the revised package. 18 of the findings below are closed, S2 (finding 2) is closed for a missing class and open for a missing method, and it adds five new findings, S20 to S24 (two graded A). This file is the round-1 record and is unchanged below this note.

**Round 3 (M3-T9d, 2026-10-03): `docs/reviews/promise-v1-second-r3.md`.** It judges the package as revised after round 2. S2, S20, S22 and S23 are closed. S21 is closed in intent: a missing class is outside A only by the example (S26). S24 is closed for its scenario, with a case next to it (S28). It adds five new findings, S25 to S29, none graded A. The most notable is S25: `soundness.md` 6.4 says that `frontend/ir` is built as trusted code, and none of its code was.

**Round 4 (M3-T9e, 2026-10-03): `docs/reviews/promise-v1-second-r4.md`.** A quick check of the last small revision. It asks only whether S25 to S29 are closed by the text, and all five are. S25 is closed both ways: 6.4 now gives `frontend/ir`'s history, and M3-R2 reviews all of it before M3 closes. No new findings, fixtures or gate, as the task asks.

**Round 5 (M3-T9f, 2026-10-03): `docs/reviews/promise-v1-second-r5.md`.** A quick check after the person's governance change (`946b110`). It asks only whether the package quotes and describes PLAN §13 as `946b110` wrote it, and whether nothing else changed; both are confirmed. `soundness.md` 6 quotes the trusted line byte for byte, both sentences: 6.1 has `frontend/ir` and `jackson-core` with the rest of PLAN's list, and 6.4 has the three parts of PLAN's second sentence. In the package, only `soundness.md`'s top line and section 6 changed, and the trusted base has the same parts. No findings, fixtures or gate; four observations, none of which changes a meaning.

**Role:** promise-second-opinion, with the reviewer prompt (`agents/models.toml`: opus, the architect's model; independence rests on the separate session). 2026-10-03, branch `M3-T9b` at `265088f`.

**Read:**
- `docs/promise/{soundness,assumptions,same-behavior,licenses,proof-templates}.md`;
- PLAN §3, §4, §6 to §9, §11.6 to §11.8, §13 to §15;
- decisions "D2 sealed", "M3-T9a" and "M3-T9b"; `docs/notes/promise-v1-summary.md`;
- `docs/naming.md`, `docs/ir-spec.md` (4, L19, 12), `docs/value-format.md`, `docs/fixture-format.md` (6, 9), `docs/testing.md` (2);
- `plan/M3.md`, `plan/M3-tasks.md`, and the "Carried from M3-T9a" sections of `plan/M4.md`, `plan/M5.md` and `plan/M7.md`.

**Not read:** `docs/reviews/promise-v1.md`. Of the first review I saw only that it exists and its count of findings (`STATUS.md`, the "Promise package" line).

**How to read.** Each finding says where the text is, what is wrong, a concrete program or scenario, and what would close it. Severity:
- **A**: a state that A allows on which the claim is false or has no fixed meaning.
- **B**: a term that is undefined or defined twice, or a rule that a later milestone needs and the lock would freeze.
- **C**: clarity, or a limit of the evidence that the text should state.

Findings marked "from M4" or later are about words that v1 defines for all of v0.1. Approving v1 locks them, and a change waits for M8 (`docs/notes/promise-v1-summary.md` section 1).

## Summary

| # | Sev | Where | Finding |
|---|---|---|---|
| 1 | A | soundness 3.1, 3.2; assumptions 3 | "Satisfies A" is defined for a state, but five words hold or fail on a run, and the JVMS lets runs from one state differ (probe P1) |
| 2 | A | assumptions 3 | Classes that are neither analysed nor the JDK's are not covered; Kotlin's `Intrinsics` gives a counterexample at M3 (P2) |
| 3 | A | assumptions 3 | The same bytes in two class loaders make a linked call throw `IllegalAccessError` (P3) |
| 4 | A | assumptions 2, `extracted_constants` | The word fails inside the initializers it relies on, and the method's own writes can falsify it (from M5) |
| 5 | A | soundness 5, 6.1; same-behavior 2 | JDK models "as the API specification defines" against exact class comparison; the JDK condition is outside A (P4; from M5) |
| 6 | A | same-behavior 2; assumptions `nonnull` | Java `null` has no row, and M3 lifts `aconst_null` and `aastore` |
| 7 | B | same-behavior 3.1 item 4 | A result that aliases a static passes the shape rule (from M5) |
| 8 | B | assumptions 1, `clinit_ok`, 5 | The initializer of `m`'s own class runs before the activation |
| 9 | B | soundness 1 | "An accepted method" is not tied to the document that was checked |
| 10 | B | same-behavior 2 | Equality is defined twice, once in the unlocked `naming.md`; unsigned types have no row |
| 11 | B | soundness 1, 6.1 | No Lean-side condition; Lean's core library is on the path and not named |
| 12 | B | soundness 6.4, 1, 7 | 6.4's reason for three untrusted parts holds only for the project's own programs |
| 13 | C | soundness 3.3; same-behavior 3.1, 3.4 | Two sources for the written parameters; two readings of a constructor's receiver |
| 14 | C | assumptions 3, `closed_world` | "The analysed class path" is not defined |
| 15 | C | soundness 6.3, 7 | The evidence does not reach code shapes that the three compilers do not write |
| 16 | C | assumptions `in_range` | Narrowing of `byte`, `short` and `char` fields is asserted, not cited (P5; from M4) |
| 17 | C | soundness 7 | The divergence argument uses continuity, which nothing states |
| 18 | C | soundness 3.1 | The list of narrowings of PLAN's list has three items; there are five |
| 19 | C | licenses 2 | "Standard text" and "license file" are not defined, and rules 1 and 3 cannot both apply |

## Findings

### 1. "Satisfies A" is defined for a state, but five words hold or fail on a run (A)

**Where.** `soundness.md` 3.1 ("A word about 'the activation' is about the run that starts from that state"), 3.2 ("So on a state that satisfies A, they all end alike"), 8; `assumptions.md` 3, last paragraph.

**Problem.** `no_stack_overflow`, `no_oom`, `clinit_ok`, `extracted_constants` and point 3 of `unshared(p)` are conditions on the run, and so is standing condition 2. From one entry state the JVMS allows runs that differ in exactly these:
- JIT timing changes the size of frames;
- the garbage collector and other threads change when memory runs out;
- scheduling decides whether another thread writes first.

So "the run that starts from that state" is not one run, and 3.2's "they all end alike" is false. The claim then has two readings, and they differ:
- If a state satisfies A when the words hold on *some* run, the claim is false: another run overflows where the model returns `ok`.
- If on *every* run, the claim excludes states on which the method did return. A test that saw `ok` cannot tell whether its input was in A.

**Scenario.** `static int d(int n) { return n == 0 ? 0 : 1 + d(n - 1); }`, `n = 20000`, on the pinned JDK (probe P1):
- in a fresh JVM, default flags: `StackOverflowError`;
- in the same JVM after `d(500)` has run 20,000 times: returns 20000;
- `-Xint`: overflows; `-Xcomp`: returns.

The state at entry that the JVMS can see is the same in all four.

**What would close it.** State the claim per execution: for every execution of `m` from an entry state on which every word of A and both standing conditions hold, the outcome of that execution and the Lean function agree. Then:
- 3.2 needs no sentence about every execution ending alike;
- §8 and `same-behavior.md` 1 speak of an execution, not a state;
- `assumptions.md` 5 ("an input can turn out to be outside A") reads as meant: the run that overflowed is outside A, and the run that returned is inside.

### 2. Classes that are neither analysed nor the JDK's are not covered, and M3 depends on one (A)

**Where.** `assumptions.md` 3: condition 1 (the bytes of the analysed class path; "The classes of the JDK are the JVM's own") and condition 2 (only `VirtualMachineError`). `assumptions.md` 2, `nonnull(p)`, the "Kotlin" bullet (the intrinsics as no-ops, M3-T3a).

**Problem.** kotlinc's code calls `kotlin.jvm.internal.Intrinsics` on every non-null reference parameter of a public function.
- The checker treats the call as a no-op, so the model does not depend on the class, but the JVM does.
- The Kotlin runtime is not a JDK class, and it is in the analysed class path only if the user puts it there.
- Neither standing condition mentions it, and a `LinkageError` is not a `VirtualMachineError`.

**Scenario.** `fun len(a: IntArray): Int = a.size`. kotlinc writes `Intrinsics.checkNotNullParameter(a, "a")` first. The method is analysed without the stdlib on the class path.
- Run with no stdlib: `NoClassDefFoundError` (probe P2, the same bytecode built with ASM).
- Run with a stdlib that lacks the method: `NoSuchMethodError`.

Every word holds, and so do both standing conditions. The JVM throws, and the model gives `ok 3`. By §8's definition that is a counterexample, with no bug anywhere.

**What would close it.** Make condition 1 cover every class the activation uses:
- the analysed class path, with the same bytes;
- the JDK's classes, which are the JVM's own;
- the Kotlin runtime: the version pinned in `versions.toml`, or a requirement that it be on the analysed class path.

Alternatively, condition 2 could exclude every `LinkageError`, which would also cover finding 3.

### 3. The same bytes in two class loaders make a linked call fail (A)

**Where.** `assumptions.md` 3, condition 1. The trusted lifter's linking rule relies on one loader (`docs/ir-spec.md` L19: "all the classes of a run have one loader, so the same run-time package is the same package name").

**Problem.** L19 links a package-private or protected call because caller and callee have the same package name. But the JVM's run-time package is the package name *and* the defining loader (JVMS 5.3). Also, a public class in a named module is accessible only if the module exports its package (JVMS 5.4.4). Condition 1 asks for the same bytes, not for one loader or one module.

**Scenario.** `package p; public class A { public static int f(int x) { return B.g(x) + 1; } }` and `class B { static int g(int x) { return x * 2; } }`. Load `B` from loader L2, and `A` from L1, whose parent is L2 (probe P3):
- with one loader, `f(5)` is 11;
- with two, `IllegalAccessError: failed to access class p.B from class p.A`.

The bytes are the analysed ones and A holds; the model gives 11. The tests use one loader per run (`docs/fixture-format.md` 6.3), so no check can see this.

**What would close it.** Add to condition 1: the classes of the analysed class path are defined by one class loader, in one run-time module (or all in unnamed modules). The tests already meet this.

### 4. `extracted_constants` fails inside the initializers it relies on, and the method can falsify it (A, from M5)

**Where.** `assumptions.md` 2, `extracted_constants` ("Whenever the activation reads a static field, or an element or field of an object reachable from one, it reads the value of the constant that Achates extracted"); `plan/M5.md`, "Carried from M3-T9a".

**Problem.** The word is a condition on every read during the run. The run includes the static initializers that the activation starts (`assumptions.md` 1) and the method's own writes. Two consequences:
- **Initializers.** An initializer that reads its own table while it builds it reads values that are not the extracted constant.
  - The harness runs every input in a fresh loader (`docs/fixture-format.md` 6.3), so the initializer always runs inside the activation, and the word fails on every test input.
  - That contradicts `assumptions.md` 5 ("The tests never choose a state outside A"). It also puts the method outside the claim whenever its class is not yet initialized.
- **The method's own writes.** Suppose the checker wrongly accepts a write through a static path (`STATIC_ARRAY_WRITE`).
  - The read after the write reads a value that is not the constant, so the state no longer satisfies A.
  - So the claim excludes exactly the runs on which the checker's mistake shows: a bug in the static rules can never be a counterexample.
  - Point 2 of `unshared(p)` ("reachable from a static field that the activation reads") has the same problem, because it does not say *when*.

**Scenario.** The initializer case:
```java
class Tab { static final int[] SQ = new int[4]; static { for (int i = 0; i < 4; i++) SQ[i] += i * i; } }
class U { static int sq(int i) { return Tab.SQ[i & 3]; } }
```
`U.sq`'s `getstatic` starts `Tab.<clinit>`, whose `SQ[1] += 1` reads `SQ[1] = 0`, not the extracted 1.

The own-writes case: `static final int[] T = {1}`, `static int g() { h(); return T[0]; }` and `static void h() { T[0] = 9; }`, with `h` accepted by mistake. The JVM gives 9 and the model 1, and §8 does not call it a counterexample.

**What would close it.** Anchor the word at entry and leave the initializers to `clinit_ok`:
- At entry, every static field that the activation reads outside a static initializer holds the constant Achates extracted, and so does everything reachable from it.
- Fields set by the activation's own initializers are `clinit_ok`'s.

Writes through statics are then left to the checker's rules, and a missed one is a counterexample. Anchor point 2 of `unshared(p)` at entry too. Also say what a read means when Achates extracted nothing for the field, such as the `$assertionsDisabled` field read by a JDK external's own code.

### 5. JDK models "as the API specification defines" against exact class comparison; the JDK condition is outside A (A, from M5)

**Where.**
- `soundness.md` 5 item 2: "The claim holds on a JVM whose JDK implements each external as the Java SE 21 API specification says."
- `soundness.md` 6.1: JDK models are trusted for "each JDK model as the Java SE 21 API specification defines its method".
- `same-behavior.md` 2: "A subclass or a superclass of `C` is not `C`".

**Problem.** The API specification often names an exception class, and the JDK throws a subclass of it. Under the exact-class rule:
- a model written to the specification disagrees with the pinned JDK;
- a model written to the pinned JDK can disagree with another JDK that meets the specification.

Also, `soundness.md` 3.1 says a state satisfies A when the words and *two* standing conditions hold. The condition on the JDK in §5 is a third one, stated only there.

**Scenario.** `System.arraycopy(new int[3], 0, new int[3], 2, 2)`. The specification says "an `IndexOutOfBoundsException` is thrown", but JDK 21.0.12.1 throws `java.lang.ArrayIndexOutOfBoundsException` (probe P4). `Arrays.fill(new int[3], 0, 4, 0)` behaves the same way. `plan/M5.md` lists `arraycopy` with out-of-range indices among the cases for the JDK models.

**What would close it.** Trust each JDK model for the pinned JDK's behaviour, which conformance checks. Make "every external behaves as the pinned JDK's (`versions.toml`)" a standing condition in `assumptions.md` 3. The other way is to compare an external's exception up to the class the specification names, which is a loosening, so it is the person's call.

### 6. Java `null` has no row, and M3 lifts `aconst_null` and `aastore` (A, from M3)

**Where.** `same-behavior.md` 2 (the array row; only Kotlin's `T?` has `null`) and 3.1, items 1 and 2. `assumptions.md` 2, `nonnull(p)`: "The checker keeps `null` out of what the method itself creates", and the Kotlin bullet.

**Problem.**
- `nonnull(p)` speaks of entry only.
- M3 lifts `aconst_null`, `ifnull`, `ifnonnull` and `aastore` (`plan/M3-tasks.md`, M3-T1a). So a method can return `null`, or leave a `null` row in a written parameter.
- No row says how a JVM `null` compares with a model value. PLAN §7's `NULL_ELEMENTS` covers `anewarray` and partial `multianewarray`, not these.
- The no-op rule for Kotlin's `checkNotNull` is argued from `nonnull(p)`, which does not reach a local.

**Scenario.**
- `static int[] mk(int n) { int[] r = null; if (n > 0) r = new int[n]; return r; }` with `n = 0`: the JVM gives `ok null`.
- `static void clear(int[][] a) { a[0] = null; }`: `post` holds a `null` row.
- `fun f(a: IntArray, c: Boolean): Int { val x: IntArray? = if (c) a else null; return x!!.size }` with `c = false`: `x!!` is `Intrinsics.checkNotNull(x)`, and the JVM throws `NullPointerException`.

**What would close it.** Add to section 2: outside a `T?`, a JVM `null` equals no model value, whether it is a result, a written parameter or something reachable from one. Then the checker must refuse these methods, or the claim is false on them. Restrict the no-op rule for the intrinsics to values reachable from a parameter.

### 7. A result that aliases a static passes the shape rule (B, from M5)

**Where.** `same-behavior.md` 3.1 item 4; PLAN §9.2, monitor rules (2) and (3).

**Problem.** Item 4(b) forbids a result that was reachable from an *argument* at entry, and 4(c) one that *became* reachable from a static during the call. A result that was already reachable from a static at entry passes both, and the monitor has no rule for it. Together with finding 4, nothing catches it:
- the call that returns the table agrees;
- the later calls that read the changed table are outside A.

This is the latent sharing that item 4 is there to make a disagreement.

**Scenario.** `static final int[] T = {1, 2, 3}; static int[] table() { return T; } static int sum() { return T[0] + T[1] + T[2]; }`. A Java caller runs `table()[0] = 100; sum()`. The JVM gives 105 and the model of `sum` gives 6. `table()` agrees on every input, and `sum()` is not covered, because `T` no longer holds the extracted constant.

**What would close it.** Add 4(d): no object of the result's footprint was reachable from a static field at entry. The monitor can check it with the same reachability walk as rule (2).

### 8. The initializer of `m`'s own class runs before the activation (B)

**Where.** `assumptions.md` 1 (the activation runs "from its first instruction"; at entry "no instruction of `m` has run"; "The evidence runner counts the same frames"), 2 (`clinit_ok` and its `NoInitBoom` example) and 5 (`clinit_ok`).

**Problem.**
- `invokestatic` initializes the class that declares the callee before the callee's first instruction runs (JVMS 5.5). So the initializer of `m`'s own class is not part of `m`'s activation, and `clinit_ok` ("Every static initializer that runs during the activation") says nothing about it.
- For `NoInitBoom#f`, the reason it is outside the claim is that no entry state of `f` exists, not that "no state satisfies `clinit_ok`".
- The harness initializes `m`'s class inside the call (a fresh loader), so its JVM line is `throw java.lang.ExceptionInInitializerError`. §5 tells triage the cause is "either an input outside A or a real difference", and it is neither.
- Separately, `docs/fixture-format.md` 6.2 counts only the outermost call of `m` as an activation, while §1 makes every call one, recursive calls included. So "counts the same frames" is not true for recursion.

**Scenario.** `NoInitBoom#f` (`tests/fixtures/review/M2-T1c/NoInit.java`). A variant that matters for callers: `Holder.buf = a; C.m(a);`, where `C`'s initializer writes `Holder.buf[0] = 42`. `m` sees 42 at entry, but a caller who applies the model to the array as passed sees 0.

**What would close it.** Either:
- define the activation to start at the invocation, including the initialization of `m`'s class, so that `clinit_ok` covers it and "entry" comes after it; or
- keep the definitions, and correct the `NoInitBoom` paragraph and §5.

In both cases, say which frames the runner counts.

### 9. "An accepted method" is not tied to the document that was checked (B)

**Where.** `soundness.md` 1 ("A method whose manifest, written by `achates check`, has the status `ACCEPTED`"); PLAN §6.2 (a manifest has `id` and `lean`, and nothing that names its document).

**Problem.** `achates lean ir.json --manifest manifest.json` pairs a method and its manifest by method id. Nothing in the definition requires the manifest to come from `achates check` on *this* document.

**Scenario.**
1. Check version 1 of `p.A#f([[I[[I)V`; it is accepted.
2. Change the body to `a[0] = b[0];` and extract it again.
3. Run `achates lean ir-v2.json --manifest manifest-v1.json`.

By §1 the result is the model of an accepted method, and the claim is false on it.

**What would close it.** The manifest records a digest of the IR document (or of the class bytes) it was computed from, `achates lean` refuses a mismatch, and §1 says "accepted on this document".

### 10. Equality is defined twice, once in a file the lock does not cover (B)

**Where.** `same-behavior.md` 2: "equal when the model value is the one that `docs/naming.md` assigns to that JVM value of the declared type", followed by one row per type.

**Problem.**
- The lead sentence delegates equality to `docs/naming.md`, which builders change under review without a promise approval (M3-T4a, M3-T16b, M4, M6).
- The rows define equality too, and nothing says which one governs when they differ. So approving the rows does not fix what "equal abstracted values" means.
- Kotlin's unsigned types (D12, M6) are inside v0.1, and no row covers them.

**Scenario.** M6: `fun id(x: UByte): UByte = x` with input `255u`; on the JVM the `byte` holds −1.
- If `naming.md` maps an unsigned `B` to the model value 255, the lead sentence makes −1 and 255 equal.
- The `byte` row ("the same integer in the type's range") makes them unequal, unless "the type" means `UByte`.

**What would close it.** The rows govern, and `naming.md` must conform to them, as the file's opening already says of `docs/value-format.md`. Add rows for unsigned `B`, `S`, `I` and `J`: equal when they have the same bits.

### 11. No Lean-side condition, and Lean's core library is on the path but not named (B)

**Where.** `soundness.md` 1 ("It means what Lean's kernel takes the definition to mean"), 3.4, 6.1 and 6.4.

**Problem.**
- **The core library.** Every model's meaning rests on definitions in Lean's core library:
  - `BitVec` and its operations (D1);
  - `List` (D4);
  - `Lean.Order`'s `CCPO` and `fix`, which give `div` its meaning (D2).

  None of these is in 6.1's table (which has the kernel and `AchatesExec`) or in 6.4 (which has the elaborator). Conformance tests `BitVec` and `List` on the rows it tries. Nothing tests `fix`, because no test confirms a divergence.
- **Which runtime.** `achates lean` writes `path = "<leanDir>"` and copies `lean-toolchain` (`docs/naming.md`, "The package"). A package built later against another revision of `lean/` still builds, and means what that revision says.

**Scenario.** A user writes a package with Achates at revision X, then updates the checkout to a revision Y in which an operation of `AchatesExec` changed. `lake build` succeeds, and the model now uses Y's operation. The claim does not say which of the two it is about.

**What would close it.**
- Add "Lean's core library, at the pinned toolchain" to 6.1, trusted for the definitions that `AchatesExec` and `partial_fixpoint` use.
- Add a Lean-side condition to §1: the package as `achates lean` wrote it, built at its `lean-toolchain` against the `AchatesExec` of the same Achates revision.

### 12. 6.4's reason for three untrusted parts holds only for the project's own programs (B)

**Where.**
- `soundness.md` 6.4: the IR's reader and writer, the CLI and the elaborator are "checked by machine".
- §1: "which the gate's build of generated code reports".
- §7: "The build of generated code checks this on every package".

**Problem.** The claim covers every accepted method, the user's code included. On a user's method only the validator runs (in `achates extract` and in the emitter), and it checks form, not meaning. The goldens, the differential run and the fixpoint check (`scripts/build-generated.sh`) run only on the fixtures and the generated programs, and `achates lean` does not run the fixpoint check. So for the user's code these three parts are trusted in the sense 6.1 gives the word: a mistake in them can make the claim false, and nothing checks the run.

**Scenario.** A defect in `IrWriter` swaps the operands of `binop sub` for one rare node shape, and the document it writes is still valid. A user's method with that shape gets a wrong model, and no golden or differential run includes it. The same holds for a CLI that pairs a manifest with the wrong method.

**What would close it.**
- Say this in 6.4, so that the person's question (summary item 18) rests on the right premise.
- Either have `achates lean` (or the package) run the fixpoint check, or drop "every package" from §7.

### 13. Two sources for the written parameters, and two readings of a constructor's receiver (C)

**Where.**
- `soundness.md` 3.3 and `same-behavior.md` 3.1 use the manifest's `writes`; PLAN §6.2 also has `returns.updated`.
- `same-behavior.md` 3.4 and `assumptions.md` 1 make a constructor's receiver the result, not a reference parameter. PLAN §6.3 and `docs/fixture-format.md` 9.1 call `this` a written parameter.

**Problem.**
- `writes` and `returns.updated` both list the updated parameters. Nothing says they must be equal, or which one bullet 1's tuple follows.
- Item 2 ("read the object it referred to at entry") assumes that `writes` holds only reference parameters, and nothing states that.
- For a constructor, `this` is the result in one reading and a written parameter in the other, so the tuple could hold it once or twice.
- 6.1 trusts the checker for its verdicts and its words, not for the summaries that define the tuple.

**Scenario.** A manifest with `"writes": ["a", "b"]` and `"returns": {"kind": "void", "updated": ["b"]}`; or `<init>(I)V` with `"writes": ["this"]`.

**What would close it.**
- One list governs, `writes`, and it holds reference parameters only.
- A constructor's receiver is never in it.
- 6.1 adds "the read and write summaries" to the checker's row.

### 14. "The analysed class path" is not defined (C)

**Where.** `assumptions.md` 3, condition 1, and `closed_world`; `soundness.md` 5.

**Problem.** The term can mean the `--classpath` given to `achates extract`, or the classes that Achates read (the entries and their closure, `docs/ir-spec.md` 7.1), and the two differ. For `closed_world` the difference decides the claim. Under the first reading, a class that class-hierarchy analysis never read is still inside the class path, so it is not "outside".

**Scenario.** `achates extract --classpath app.jar --entry 'p.A#f(...)'` reads `p.A` and its callees. `app.jar` also holds `p.Sub`, which was never read and overrides a call target that the analysis took as the only one. Under the first reading `closed_world` holds, and the call goes to `p.Sub`.

**What would close it.** Define the term once, in `assumptions.md` 1: the set of class files that class-hierarchy analysis and the lifter read.

### 15. The evidence does not reach code shapes that the three compilers do not write (C)

**Where.** `soundness.md` 6.3 ("The claim is about class files, whoever compiled them") and the evidence table of 7.

**Problem.** The claim covers every class file that verifies and that the lifter accepts. The differential runs cover what `javac`, ECJ and `kotlinc` write, plus the `.asm` fixtures and the generator. The column "What it does not show" says "only the inputs tried", but not "only these code shapes".

**Scenario.** Class files that an optimizer such as ProGuard or R8 has rewritten (locals reused across types, merged returns, `swap` and `dup_x2` chains), or that `scalac` wrote within the subset. They are accepted on the word of the lifter and the structurer alone.

**What would close it.** Add that sentence to the differential row.

### 16. Narrowing of `byte`, `short` and `char` fields is asserted, not cited (C, from M4)

**Where.** `assumptions.md` 2, `in_range`, "Arrays and fields need no word": "A field of one of these types (M4) holds a value of its type (JVMS §2.3), and `putfield` and `putstatic` narrow a `boolean` with `& 1`."

**Problem.** The text gives the rule for `boolean` only, and PLAN D10 plans a conformance case for `boolean` fields only. For `byte`, `short` and `char` it relies on §2.3's ranges, without naming the rule that turns an out-of-range `int` into a field value. The model of `putfield` has to apply that same rule. I could not read the JVMS text in this session; probe P5 shows what HotSpot does.

**Scenario.** An `.asm` method `put_b(I)I`: `iload 0; putstatic P.b:B; getstatic P.b:B; ireturn`. On HotSpot 21.0.12.1, 300 gives 44, and `put_s` and `put_c` give 1 for 65537 (P5).

**What would close it.** Cite the rule for each type, or record HotSpot's truncation as the behaviour the claim assumes. Extend D10's M4 conformance case to `B`, `S` and `C` fields.

### 17. The divergence argument uses continuity, which nothing states (C)

**Where.** `soundness.md` 7, "The argument": "no finite unfolding of the model ends, so the least fixed point is `div`".

**Problem.** That step needs the least fixed point to be the limit of the finite unfoldings. That holds when the definition's functional is continuous, not only monotone, and monotonicity is all that `partial_fixpoint` proves. The emitter's forms are continuous, because each step calls the function a finite number of times, through `bind` and `if`. But neither `docs/naming.md` nor the fixpoint check says so. Since no test confirms a divergence, this argument is all the bullet has.

**What would close it.** One sentence: the emitter writes only functionals built from `bind`, `if` and calls, which are continuous in `JResult`'s flat order, so the least fixed point is the limit of the unfoldings.

### 18. The list of narrowings of PLAN's list has three items; there are five (C)

**Where.** `soundness.md` 3.1: "A also holds three things that PLAN's list does not name."

**Problem.** Two more words narrow PLAN's list, and the promise does not name them as narrowings (the summary for the person does, in items 6 and 9):
- `nonnull(p)` reaches every row and field, where PLAN says only "the arguments are non-null";
- `unshared(p)` also excludes statics that the activation reads, and every other writer (threads, finalizers, agents).

**Scenario.** `static int f(int[][] a)` called with `a = {null}`. PLAN's words allow this state; A does not.

**What would close it.** List five narrowings, not three.

### 19. `licenses.md`: "standard text" and "license file" are not defined, and rules 1 and 3 cannot both apply (C)

**Where.** `licenses.md` 2, rules 1 to 4.

**Problem.**
- Rule 2 lets only the copyright notice and the holders' names differ from "the license's standard text". It does not say which text (the SPDX License List's, and at which version?). Real files also differ in title lines, line breaks and Apache's appendix. Read strictly, the rule skips most libraries; read loosely, it needs the judgment that §2 forbids.
- Rule 1 takes "the nearest" license file above the copied files. Rule 3's last bullet asks about a license file "between that file and the files to be copied", and once the nearest one is taken there cannot be one.
- The file does not say what counts as a license file (`LICENSE`, `COPYING`, `LICENSE-APACHE`), or what happens when one directory holds two.

**Scenario.**
- An MIT `LICENSE` whose first line is "The MIT License (MIT)" and whose text is wrapped at 72 columns.
- An Apache-2.0 `LICENSE` without the appendix.
- A directory that holds both a `LICENSE` (MIT) and a `COPYING` (GPL-3.0).

**What would close it.**
- Match texts by the SPDX License List Matching Guidelines, at a pinned version of the list.
- Name the file names that count as license files.
- Treat two license files that name different licenses in one directory as rule 4's `AND`, unless upstream states `OR`.
- Drop or rewrite rule 3's last bullet.

## Probes

All ran on the pinned JDK (Temurin 21.0.12.1) in the agent image, under `/tmp`. None is a fixture (see "Fixtures").

- **P1** (finding 1). `static int d(int n) { return n == 0 ? 0 : 1 + d(n - 1); }`, called as `d(20000)`:
  - `java -Xint`: `StackOverflowError`; `java -Xcomp`: 20000;
  - default flags: `StackOverflowError` (`d(10000)` returns);
  - default flags, after a loop that calls `d(500)` 20,000 times: `d(20000)` returns 20000.
- **P2** (finding 2). ASM-built `k.KtLen#len([I)I`, the shape kotlinc writes: `aload 0; ldc "a"; invokestatic kotlin/jvm/internal/Intrinsics.checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V; aload 0; arraylength; ireturn`.
  - With `kotlin-stdlib-2.4.20.jar`: `ok 3`.
  - Without it: `java.lang.NoClassDefFoundError`.
- **P3** (finding 3). `p.A` and `p.B` as in finding 3.
  - One `URLClassLoader` over both directories: 11.
  - `B` in L2 and `A` in L1, whose parent is L2: `IllegalAccessError: failed to access class p.B from class p.A (p.B is in unnamed module of loader java.net.URLClassLoader @…; p.A is in unnamed module of loader java.net.URLClassLoader @…)`.
- **P4** (finding 5).
  - `System.arraycopy(new int[3], 0, new int[3], 2, 2)`: `java.lang.ArrayIndexOutOfBoundsException`.
  - `Arrays.fill(new int[3], 0, 4, 0)`: `ArrayIndexOutOfBoundsException`.
  - `Arrays.fill(new int[3], 2, 1, 0)`: `IllegalArgumentException`.
  - `Arrays.copyOf(new int[3], -1)`: `NegativeArraySizeException`.
- **P5** (finding 16, and `in_range`). An ASM-built class with static fields `b:B`, `s:S`, `c:C` and `z:Z`, and for each a method `put_x(I)I` that does `putstatic`, `getstatic`, `ireturn`:
  - for 300: `put_b` gives 44, `put_s` 300, `put_c` 300, `put_z` 0;
  - for 65537, all four give 1;
  - `-Xint` gives the same results.

  `call300()I` is `sipush 300; invokestatic id(B)I`, with `id(B)I` being `iload 0; ireturn`. It returns 300: the parameter is not narrowed on entry, as the text of `in_range` says.

## Tried, and it held

- `in_range`: the gap is real (P5), and the word closes it. L19 keeps every M3 call to `int` and `long` arguments, so before M4 no callee's `in_range` needs a caller to establish it.
- The shape rule catches each of these:
  - `a[0] = b[0]` (4(a));
  - a row moved from an argument into the result (4(b));
  - an argument stored into a static (4(c)).
- A row moved out of an argument and written afterwards (`int[] r = a[0]; a[0] = new int[1]; r[0] = 7;`), seen by a caller that kept `r`: excluded in so many words (`soundness.md` 4, `same-behavior.md` 3.1). It is a stated limit, not a gap.
- Sharing created just before a throw (`a[0] = b[0]; throw …`): the state after a throw is excluded (`same-behavior.md` 3.2).
- Recursion that never ends: no state satisfies `no_stack_overflow`, so the divergence bullet matters only for loops. That is consistent, though the text does not say it.
- `disjoint` for every pair of reference parameters, written or not, agrees with §4, with the value format and with `docs/fixture-format.md` 9.1.
- Sealing: by `docs/naming.md`'s account, `Java.f = Java.f.real` follows from the holder's own proof, so it adds no assumption (6.2).
- Fuel: kept out of the claim (3.4 and §4), and `achates lean` does not offer it.
- `both-diverge`: it cannot occur in the claimed form, because the compiled `partial_fixpoint` program runs forever and prints no `div`. `soundness.md` 3.4 says so, and `same-behavior.md` 5 never counts it as a pass.

## Fixtures

None filed. The findings are about the promise's text, not the tool's output. The probes test the JVM, not Achates, and as gate sets they would only add cost to a gate that already runs over budget. Each probe is small enough to rerun by hand from the description above.
