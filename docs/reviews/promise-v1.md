status: reviewed, round 1 (superseded for the revised package by `docs/reviews/promise-v1-r2.md`, round 2, for the second revision by `docs/reviews/promise-v1-r3.md`, round 3, for the last revision by `docs/reviews/promise-v1-r4.md`, round 4, a quick check, and for M3-T9f's alignment with PLAN §13 as of `946b110` by `docs/reviews/promise-v1-r5.md`, round 5, a quick check; the reviewer neither approves nor rejects)

> **Round 2 (M3-T9c, 2026-10-03):** the package was revised after this review and the second opinion; the reviewer's reading of the revision, with the resolution of each finding below and the new findings N1 to N6, is `docs/reviews/promise-v1-r2.md`. This file is kept as the round-1 record, which `docs/notes/promise-v1-revision.md` cites by finding number.
>
> **Round 3 (M3-T9d, 2026-10-03):** the package was revised again after the two round-2 reviews; the reviewer's reading of that revision, with the resolution of N1 to N6 and the new findings N7 (the JSON library under `frontend/ir`'s reader is not in the trusted base's list) and N8 (license files below `META-INF/` in a jar), is `docs/reviews/promise-v1-r3.md`.
>
> **Round 4 (M3-T9e, 2026-10-03):** the last small revision; the reviewer's quick check, which confirms only that N7 and N8 are closed by the text (no new findings, no fixtures, no gate), is `docs/reviews/promise-v1-r4.md`.
>
> **Round 5 (M3-T9f, 2026-10-03):** the person's governance change (`946b110`) rewrote PLAN §13's trusted line, and M3-T9f brought `soundness.md` 6 in line with it; the reviewer's quick check, which confirms only that the package quotes and describes that line as `946b110` wrote it and that nothing else changed (no new findings, no fixtures, no gate), is `docs/reviews/promise-v1-r5.md`.

# Promise package v1: the reviewer's reading

**Reviewer**, 2026-10-03, on branch `M3-T9b` at `c488257`, as the promise-package section of `agents/reviewer.md` says. The package is the four drafts `docs/promise/soundness.md`, `assumptions.md`, `same-behavior.md` and `licenses.md` (`proof-templates.md` is M8's skeleton). Read with them: `docs/notes/promise-v1-summary.md`, PLAN §3, §4, §6 to §9, §11.6 to §11.8, §13 to §16, decisions D2, "D2 sealed", "M3-T9a" and "M3-T9b", `docs/ir-spec.md` sections 1, 4, 7, 7.1, 8 and 12, `docs/naming.md` (the outcome type, the boolean boundary, sealed definitions, the fixpoint check, fuel), `docs/fixture-format.md` 6 and 9, `docs/value-format.md`, `docs/testing.md` 2, the JVMS (§2.10, §2.11.1, §4.10.1.2, §5.5, §6.5), `lean/AchatesExec/Java/Result.lean`, `scripts/build-generated.sh`, `scripts/check-promise.sh` and `ops/merge`. I did not read `docs/reviews/promise-v1-second.md` and there is no builder session to read.

The code-review rule about `docs/promise/**` does not apply here. No fixture is filed: a promise review has no branch to break, and nothing below is a claim about the tool's behaviour today. Every finding has a concrete program or scenario; the person decides which ones become M3-T9c.

## 1. What the package has to do

Take any method whose manifest says `ACCEPTED` and any JVM state that satisfies the manifest's `assumes` list A together with the two standing conditions of `assumptions.md` section 3. The package must define "satisfies A" and "agree" so that, on every such state, the three bullets of PLAN §13 are true of the JVM's activation and the generated Lean function, and so that no state on which no model of the method could be right is left inside A. Every word must be one the checker can list from the signature and the two facts of `assumptions.md` section 4, and every comparison must be one `docs/value-format.md` can implement.

## 2. What holds

- The claim is PLAN §13 word for word, with no fuel bound, and the divergence bullet is honest about what supports it: `JResult`'s order is `FlatOrder div` (`Result.lean` lines 60 to 69), the fuel form is kept outside the claim, and the evidence table says that no test confirms a divergence.
- The words cover PLAN's list. `in_range(p)`, `clinit_ok` and the standing conditions each exclude a state on which no model could be right, and the drafts say so rather than hiding it in a sentence. The `BoolRet` gap (M1-T3 review) is closed at the entry by `in_range` and at the call by L19.
- The shape rule of `same-behavior.md` 3.1 item 4 makes `a[0] = b[0]` a disagreement, which values alone would pass. Item 3 makes an unwritten parameter's change a disagreement. A `bound` is kept out of the vocabulary.
- The trusted base is PLAN §13's list, and the three things on the path that the list does not name are named. The architect's grep is right: `bv_decide` appears in none of `lean/AchatesExec*`, `frontend/emit` or the committed Lean goldens.
- Sealing adds nothing to the trusted base: the holder is `opaque` with a value, and the equations are theorems of the kernel (M3-D2spike review, rounds 1 and 2).
- `licenses.md` is a closed list and sends every unclear case to "skipped", as PLAN §11.8 wants.

## 3. Findings

Ranked. Each says where the text is, what is wrong or missing, a program or scenario that shows it, and the smallest change that would close it.

### F1. "Satisfies A" is defined on a state, but five of its conditions are properties of an execution, and the claim then quantifies over every execution

**Where.** `assumptions.md` section 3 ("A JVM state satisfies A when every word of A holds ... A word about 'the activation' is about the run that starts from that state"), `soundness.md` 3.1 (the same sentence) and 3.2 ("The claim speaks of every execution that the JVMS allows from the state. So on a state that satisfies A, they all end alike").

**What is wrong.** `no_stack_overflow`, `no_oom`, standing condition 2 (no `InternalError`, no asynchronous exception) and the other-thread half of `clinit_ok` are not decided by the entry state. The JVMS fixes neither a frame's size nor a stack's or heap's limit, and from one state the JVMS allows an execution that overflows and one that does not. "The run that starts from that state" names one run where there are many. The two readings give different claims:
- (a) the state satisfies A only if *every* execution from it satisfies the run-words: then a state on which one JIT tier would overflow is outside A even for the run that completes, which is a weaker promise than the text seems to make;
- (b) the state satisfies A if *some* execution does: then 3.2's "they all end alike" is false, and the claim as stated is false on the overflowing execution.

**Programs.**
- `static int depth(int n) { return n == 0 ? 0 : 1 + depth(n - 1); }`, entry `n = 20000` on a thread with a 256 KB stack: an interpreted frame is several times the size of a C2 frame, so the interpreted execution throws `StackOverflowError` and the compiled one returns 20000. The model returns `ok 20000`. Same state, two JVMS-allowed executions, two outcomes.
- `static int grow() { int[] t = new int[1]; while (true) t = new int[t.length * 2]; }`: with a 16 GB heap the JVM allocates `new int[1 << 30]`, computes `1 << 31`, and throws `NegativeArraySizeException`, as the function does; with a 512 MB heap it throws `OutOfMemoryError` first. Whether the state satisfies `no_oom` depends on `-Xmx`, which is not part of "the state" as section 1 defines it (the arguments in place, nothing run).
- `clinit_ok`, the waited-for initializer: whether thread B's `<clinit>` of `K` completes is thread B's execution, not the state at A's entry.

**What closes it.** Define the words of A in two groups: *entry words* (`nonnull`, `unshared` points 1 and 2, `disjoint`, `in_range`, `extracted_constants` at entry, standing condition 1's first and fourth bullets) are conditions on the state; *run words* (`no_stack_overflow`, `no_oom`, `clinit_ok`, `unshared` point 3, `closed_world`'s loading, standing condition 1's third bullet, standing condition 2) are conditions on an execution. Then state the claim as: for every state whose entry words hold, and every execution of `m` from it that the JVMS allows and whose run words hold, that execution and the function agree. 3.2's "they all end alike" then says that every execution satisfying A ends as the function does, which is what the "if and only if" needs, and the summary's item 15 ("under A nothing can make two runs differ") becomes true as written.

### F2. A `nullable` parameter (M6) has no word about what it reaches, so a non-null argument with a null row is inside A

**Where.** `assumptions.md` section 2, `nonnull(p)` ("listed for every reference parameter that the IR does not mark `nullable`") and section 4.

**What is wrong.** The reach-past-p half of `nonnull` is dropped together with the p-itself half when the parameter is `nullable`. A non-null argument whose rows or fields are null then satisfies every word, and the model (`Option (JArray (JArray JInt))`) cannot represent it: the abstraction of `same-behavior.md` section 2 is undefined for that state, and the claim speaks of it.

**Program.** Kotlin, M6: `fun first(a: Array<IntArray>?): Int = if (a == null) -1 else a[0][0]`, descriptor `([[I)I`, the parameter marked `nullable` from the metadata. A Java caller passes `new int[1][]`: the JVM throws `NullPointerException` at `a[0][0]`; the function has no value to be applied to. The manifest lists `unshared(a)`, `disjoint` pairs, `in_range` for nothing, and no `nonnull(a)`.

**Also for the person (coverage, not soundness).** D12 puts `nullable` on parameters, fields and returns only, not on array elements. A Kotlin `Array<IntArray?>` parameter is therefore modeled with non-null rows, and a well-typed Kotlin caller that passes `arrayOf(null)` is outside A. The drafts should say that, since the words are written for v0.1.

**What closes it.** List `nonnull(p)` for every reference parameter and define it in two parts: (i) p is not null, waived when the IR marks p `nullable`; (ii) if p is not null, no array element and no instance field reachable from p holds null, except a field the IR marks `nullable`. One word, one sentence more, and M6 lists nothing new.

### F3. A write to an object that leaves an argument's footprint during the call is visible to the caller and absent from the model, and "agree" allows it

**Where.** `same-behavior.md` 3.1, last paragraph ("An object that was in an argument's footprint at entry may be out of it after the call ... nothing about it is promised"); `soundness.md` section 4, fifth bullet; `assumptions.md` `unshared(p)` ("A reference into fp(p) may be held elsewhere, in a caller's local for instance").

**What is wrong.** The three sentences together let a method write an object the caller still holds and say nothing about it. The checker's rules (M3-T3a) accept the pattern, the four items of 3.1 hold, and no check of PLAN §9 sees it: the monitor compares `a` after the call and the result, and the orphaned row is reachable from neither.

**Program.** `static void h(int[][] a) { a[0][0] = 9; a[0] = new int[1]; }` with the caller `int[] row = a[0]; h(a); return row[0];`. After the call, `a` is `[[0]]` on both sides, the shapes are trees, nothing is reachable from a static: by 3.1 the return agrees. The caller reads 9; the model's `a'` holds `[0]` and the old row is gone. (The variant `int[] r = a[0]; a[0] = new int[1]; r[0] = 9;` is a different case: either the checker refuses it, or the model writes the new row and the differential run catches the mismatch. The finding is about the write *before* the row leaves.)

**What closes it.** One of two decisions, and the person should take it, not the architect:
- make it part of agreeing: item 4(d), "no object that was in an argument's footprint at entry and is not in it after the call was written during the call", testable by a monitor that snapshots the entry footprints; then `h` is a disagreement and the checker must refuse "write, then replace";
- or keep the promise as it is and say in `soundness.md` section 4 and in the user-facing text that an argument's footprint is borrowed whole: a caller that keeps a reference into an argument's interior across the call gets no promise about it.

### F4. `closed_world` covers call targets only; a Kotlin sealed hierarchy that the model matches on (M6) needs the same condition

**Where.** `assumptions.md` section 2, `closed_world` ("no class outside the analysed class path overrides a call target that class-hierarchy analysis found"); section 4.

**What is wrong.** M6 turns a sealed `when`, `instanceof` and `checkcast` over a closed hierarchy into a match on a class tag (PLAN §3.1, §14 M11). A subclass loaded from outside the analysed class path is not an overriding call target, so no word excludes it, and the model's match has no case for it. The summary says v1's words are written for v0.1 so that M4 to M7 list theirs without a promise change; this is a word M6 needs, and under PLAN §11.7 it would otherwise wait for M8.

**Program.** Kotlin: `sealed class S; class A : S(); class B : S(); fun tag(s: S): Int = when (s) { is A -> 1; is B -> 2 }`. A sealed class's constructor is `protected` at the JVM level, so a Java class `C extends S` in the same package of another jar links and runs unless the pinned `kotlinc` writes a `PermittedSubclasses` attribute (the M6 reader can check; Java `sealed` of M11 is JVM-enforced). On `tag(new C())` the JVM throws `kotlin.NoWhenBranchMatchedException`; the function's match has `A` and `B` only.

**What closes it.** Widen the word: "`closed_world`: no class that the JVM loads from outside the analysed class path overrides or implements a call target that class-hierarchy analysis found, or extends or implements a class or interface whose hierarchy the model treats as closed", listed when the activation has such a call or such a match. Also say what "the analysed class path" is: the set of classes Achates read, so that a class on the class path that Achates did not read (unreadable, or outside a scan's filter) is outside the closed world.

### F5. The entry's own class initializer is outside the activation, so `clinit_ok`'s example and section 5's reading of it are off, and the "never a pass" claim needs one more condition

**Where.** `assumptions.md` section 1 (activation: "from its first instruction"), `clinit_ok` (the `NoInitBoom#f` example), section 5 (`clinit_ok` bullet); `same-behavior.md` section 1 ("or a static initializer fails, the state did not satisfy A").

**What is off.** The JVMS runs the initialization of `m`'s class as part of the caller's `invokestatic`, before `m`'s frame exists. So at any entry state, `m`'s class is initialized or being initialized by the activation's thread, and `NoInitBoom#f` is not a case of `clinit_ok`: no activation of `f` ever starts, the claim is vacuous for it, and what the harness reports is not an input outside A but no activation at all. The words of `clinit_ok` concern the classes of callees and, later, of `new` and `getstatic` targets. The recursive case does exist and is covered: `class K { static final int[] T = mk(); static int[] mk() { return new int[]{ f(1) }; } static int f(int x) { return x + T.length; } }` enters `f` while `K` is being initialized by the same thread; `T` is null, the JVM throws `NullPointerException`, and `extracted_constants` (M5) puts the state outside A.

**Section 5's claim.** "An initializer that throws shows on the JVM side as an `ExceptionInInitializerError` or a `NoClassDefFoundError`. No model outcome equals either." JVMS §5.5 step 11 wraps an exception in `ExceptionInInitializerError` only if its class is not `Error` or a subclass; an `Error` passes through unwrapped. So the sentence holds only because no model throws a subclass of `java.lang.Error`, which nothing in the package or in D11 says: D11's rule for application exception classes (M4: a constructor that only calls a superclass constructor) does not forbid `extends Error`. Program: `class Boom extends Error { Boom() { super(); } }`, `class K { static { if (true) throw new Boom(); } static int g(int x) { if (x < 0) throw new Boom(); return x; } }`. On every call of `K.g` the JVM throws `p.Boom` from the initializer; the function throws `p.Boom` for `x < 0` only; at `x = -1` the differential run *passes* on a state outside A, which section 5 says never happens.

**What closes it.** In section 1, say that at entry the class of `m` is initialized or being initialized by the activation's thread, and that `clinit_ok` is about the initializers the activation starts or waits for, as its definition already says; replace the `NoInitBoom` example by the recursive one or drop it; in `same-behavior.md` section 1 say "a static initializer that the activation starts or waits for fails". In section 5, add "no model throws a subclass of `java.lang.Error`", and have M4's rule for application exception classes require a superclass chain that ends in `Exception` (or make the lifter refuse `extends Error`).

### F6. "The build of generated code checks this on every package" is true in the gate only

**Where.** `soundness.md` 3.4 ("Sealed operations" and the fixpoint check), section 7 ("*The check.* The build of generated code checks this on every package"), 6.4 (the elaborator's output "is checked by machine").

**What is off.** The check file is written by `scripts/build-generated.sh` into `.lake/FixpointCheck.lean` of each package the gate builds; `achates lean` writes no such file (`docs/naming.md`, "The check on a generated package": the file is not part of the package), and `frontend/cli` and `frontend/emit` do not mention it. A user who runs `achates lean` on their own class path and `lake build` runs no fixpoint check. For them the divergence bullet rests on the emitter's rule alone (`docs/naming.md`, "The shape of a method": the result is `JResult T`, never a synonym).

**Scenario.** A user's package, built outside the gate, with a loop whose result type the elaborator resolves to a fallback bottom. Today the emitter cannot write such a type, so the scenario needs an emitter bug; the point is that the sentence promises a machine check that does not run for the reader.

**What closes it.** Either say "in the gate, on every package of the fixtures and the generated programs" and that a user's package relies on the emitter's rule, or have `achates lean` write the check file into every package it generates and have the user's build run it (an untrusted task; `AchatesProof` would then be a dependency of a generated package, which touches D7 and is the person's call).

### F7. `licenses.md` 2.2: "the license's standard text" is undefined, and a literal reading skips almost every real license file

**Where.** `licenses.md` section 2, rule 2 ("Only the copyright notice and the names of the copyright holders may differ from the license's standard text").

**What is wrong.** Real license files differ from the SPDX text in ways the rule does not name: an Apache-2.0 `LICENSE` without the appendix ("How to apply the Apache License to your work"); an MIT file titled "The MIT License (MIT)" or wrapped at a different width; a BSD-3-Clause whose third clause says "Neither the name of <Org> nor the names of its contributors" where SPDX's template says "the copyright holder"; a `LICENSE` that holds the text twice (one per holder). Under the rule as written each is "unclear" and skipped, which is not what section 1 intends; under a looser reading the rule decides nothing.

**What closes it.** Name the rule: "The file's text matches the SPDX License List entry under the SPDX License Matching Guidelines (whitespace, punctuation, capitalisation, bullets and the text the entry marks as replaceable or omitable are ignored)", and say who applies it (the M4-T8 adapter mechanically, or a person). Also say that an Apache-2.0 file without the appendix is a match.

### F8. `licenses.md`: three smaller gaps

- **2.1 "the nearest one above them in the upstream tree".** A license file *beside* the files is not "above" them. Say "in the same directory or the nearest ancestor".
- **Dependencies of an M7 library.** Evaluating a library puts its runtime dependencies on the analysed class path (`closed_world` reads them). Say whether a dependency must be on the allowlist to be loaded (nothing is copied) and whether a library whose dependency is not is skipped. Scenario: an MIT library with an LGPL dependency.
- **No check runs it.** Nothing in the gate verifies that every `tests/fixtures/public/<set>/<OrigClass>/` has its license file and a `SOURCE.md` whose SPDX identifier is on the allowlist. Section 9 of `docs/testing.md` (the coverage rule) is where a mechanical check belongs; the package can say that one exists. Not a promise change, but the person may want it before M4-T8 copies anything.

### F9. `writes` is read as holding reference parameters only, and nothing says so

**Where.** `same-behavior.md` 3.1 item 2 ("Take each parameter in the manifest's `writes` ... read the object it referred to at entry"); `soundness.md` 3.3 bullet 1; `assumptions.md` section 6 (`writes` is "a fact the checker computes").

**What is missing.** Item 2 has no meaning for a scalar. `static int dec(int n) { n = n - 1; return n; }` reassigns its parameter; if the checker ever listed `n` in `writes`, the comparison would read "the object `n` referred to at entry". One sentence in `same-behavior.md` ("`writes` lists reference parameters only; a scalar parameter is passed by value and is never written") pins it before `docs/ownership.md` (M3-T3a) fixes the manifest.

### F10. The words name parameters by their IR names, which depend on `-g`

**Where.** `assumptions.md` section 1, "How a word is written" ("Each argument is the name of a parameter in the method's IR document").

**What follows.** Without debug names the IR names parameters `p0`, `p1`, ... (`docs/ir-spec.md` 2.5), so one method compiled with and without `-g` has manifests `nonnull(a)` and `nonnull(p0)`. Two correct checkers still write the same list for one IR, as section 4 says, but a reader who compares manifests across builds (M7 libraries are rarely compiled with `-g`) sees different words for the same condition. Either say it, or name parameters by position as `bound` does (`#0`). Not a soundness matter.

### F11. The claim's wording departs from PLAN §13 at M6, and PLAN's example manifest is stale

- `soundness.md` 3.1's table reads "the arguments are non-null" as `nonnull(p)` "except one that the IR marks `nullable` (M6)". At M6 the claim is therefore not "PLAN §13 as written" for a nullable argument. The person should know, since the summary's item 1 says it is.
- PLAN §6.2's example manifest has `nonnull`, `disjoint`, `closed_world`, `no_stack_overflow` and `no_oom`, and lacks `unshared`, `in_range` and `clinit_ok`. It is marked illustrative; a PLAN edit is the person's.

### F12. Standing condition 1 names "Java SE 21" without saying what a later JVM is

**Where.** `assumptions.md` section 3, condition 1, first bullet; `soundness.md` section 5, item 2.

**Scenario.** A JVM for Java SE 23 implements the JVMS for SE 23. Does the claim hold on it? The subset's instructions have not changed between the two, so the intent is yes, but the text says 21. Say either "implements the JVMS for Java SE 21 or later" with the instructions of the subset read as SE 21 defines them, or pin to 21 on purpose.

## 4. Promises the checks of PLAN §9 cannot test

Listed so the person reads them as decisions rather than as things the gate will catch.

- **The divergence bullet** (acknowledged in `soundness.md` 7). Note also that for recursion the bullet is vacuous: every infinite recursion overflows the stack on the JVM, which puts the state outside A, so the bullet speaks of loops only.
- **The quantifier of F1.** Each input runs once on one JIT state of the warm worker JVM; no test runs the same input under the interpreter and under C2 (`BoolRet` is the one place that does, by hand, for `ireturn`).
- **F3's orphaned write.** The monitor compares the arguments and the result after the call, not objects that left a footprint during it.
- **F2's null rows under a nullable parameter**, and **`in_range` for `byte`, `short` and `char`**: the value format's reader rejects an out-of-range value and has no null row, so no differential run can reach either gap. The evidence that the gap is real is `BoolRet` (for `boolean`) and the JVMS text.
- **`closed_world`** (and F4): no test loads a class from outside the analysed class path.
- **`unshared` point 3 and the standing conditions**: by construction (`assumptions.md` 5 says so).
- **The function itself.** Nothing observes the value of a `partial_fixpoint` function except the compiled program (through `@[csimp]`, the Lean compiler and the C compiler, none trusted for the claim by 6.3) and a proof (M8). So every row of the evidence table for check 2 reaches the function only through the untrusted path; the "What it does not show" column for check 2 should say so.
- **`both-diverge`** cannot occur under `partial_fixpoint`: the model executable never writes `div` (`soundness.md` 3.4), so the differential run sees `both-timeout` only. Say so next to the table in `same-behavior.md` 5, so that nobody reads a `both-diverge` count as evidence for the bullet.
- **`extracted_constants` against a `<clinit>` that reads a mutable static of another class** (M5): `static final int[] T = new int[Config.size];` with `Config.size` set by `main`. The extracted constant is whatever Achates's JVM saw; the state is outside A when the values differ, so the promise is safe, but PLAN §7's `CLINIT_SIDE_EFFECT` ("writes nothing except its own class's static finals and calls only modeled methods") does not forbid the read. For `plan/M5.md`.
- **Licenses**: nothing mechanical (F8).

## 5. Questions for the person

1. F1: which quantifier. The two-group formulation keeps the claim as strong as the text intends and makes 3.2 true.
2. F3: borrow the footprint whole (say it loudly), or add item 4(d) and refuse "write, then replace".
3. F4: widen `closed_world` in v1, since M6 needs it and the next approval is M8.
4. D10 says the `putfield`/`putstatic` narrowing of a `boolean` is confirmed by a conformance case in M4. `in_range`'s "Arrays and fields need no word" and standing condition 1's fourth bullet also rely on `bastore` masking a `boolean[]` store with `& 1` for every class-file version an M7 library may carry. Whether the pinned HotSpot does that for old class-file versions is a question for that conformance case, not a finding here; I did not verify it.

## 6. Tried, and the text holds

- Aliasing arguments: the same array for `p` and `q`, a row of `p` as `q`, a row reachable twice inside `p` (`a[0] == a[1]`): `disjoint` and `unshared` point 1 exclude each, with the example in the text.
- `a[0] = b[0]` with equal post-values: item 4(a) and (b) make it a disagreement, and the monitor's rule (1) sees it.
- A fresh row replacing `a[0]`: item 2 compares the outer array, which is right on both sides.
- A fresh array stored into a static and returned (M4): item 4(c), the monitor's rule (2) extended to the result (M3-T5).
- A constructor that stores a parameter into a field, or leaks `this` into a static: 4(b) and 4(c), and the checker's `ALIAS_STORE`/`MUTABLE_STATIC`.
- A `Z` return of 2 from hand-written bytecode: `ireturn` narrows, `Java.toBool` matches (`BoolRet`), so no word is needed for returns, as `same-behavior.md` 2 says. A `Z` argument at a call: L19 refuses until M4.
- A `<clinit>` that writes an argument through a static: the initializer is in the activation, so `unshared` point 2 already excludes it; `clinit_ok`'s write clause is redundant but harmless.
- Infinite recursion (`f(n) = f(n)`): the JVM overflows, the state is outside A, the function is `div`; no bullet is false.
- `MIN / -1`, `i = MIN` loop bounds, shift by 33: operations of the trusted runtime, outside this package's text.
- Immutable value objects shared between arguments: in no footprint, so `disjoint` holds and the model is right.
- The fuel form: outside the claim by `soundness.md` 1 and 3.4; `achates lean` does not offer it.
- The lock: `scripts/check-promise.sh` hashes every `docs/promise/*.md`, so `proof-templates.md`'s skeleton is locked at v1 and M8's text is the final approval's diff, as PLAN §11.7 says. `ops/merge` step 4 requires this file and the second opinion on the branch.
- Section 7's argument for the divergence bullet is labelled an argument, not a test; nothing in it is wrong, and it depends on step-wise agreement, which the text says.
