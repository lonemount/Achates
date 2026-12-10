# How `docs/ownership.md` was extended for M4 and checked (M4-T3a)

M4-T3a (builder-trusted, 2026-10-05) wrote the rules of checker v2 into `docs/ownership.md`: objects, fields and `this`, constructors, calls with summaries, dispatch, the nullness of fields, and which component reports each of the codes that PLAN §7 lists. No code of `frontend/own` is in this task. This note says what the text rests on, what was weighed, what was tried against it, and what the next tasks take. The decision is "M4-T3a" in `docs/decisions.md`. It is the companion of `docs/notes/ownership-v1.md`, which says the same for M3. **Round 1 of the review (2026-10-05) rejected the first text for one finding, the receiver of a value class; section 11 says what it was, why the prototype and its runs did not meet it, and what changed. Sections 2, 4 and 5 are the state after round 2.**

## 1. What was inspected

| Source | What was taken |
|---|---|
| `docs/ir-spec.md` as M4-T1a wrote it (`git show M4-T1a:docs/ir-spec.md`, commit `54ccbb05`), and `docs/notes/ir-spec-m4.md` | the class records (2.6), the place `field`, `new`, `throw`, the instance `call` with `dispatch` (3.1 to 3.3), the meaning of objects and calls (4), the order of effects (5, rule 9), L19 and L30 to L39, the reasons and the closure (7, 7.1), A11 to A13, and the section "What the readers take from the text" (section 5 of the note) |
| `docs/promise/assumptions.md`, `same-behavior.md`, `soundness.md` (v1, approved) | the words and their meaning for objects (reference parameter, footprint, `nonnull(p)` over fields, `closed_world`, `clinit_ok` and `new`), the equality of an object (only for a final class), the constructed object as the result (3.4), `writes` by parameter (3.3), a callee's words (section 4) |
| PLAN §3.1, §6.2, §6.3, §7, §9.2, §9.4, §13 | the type classes, the rules and their codes, the manifest, the tuple of a method, the four rules of the monitor, the evidence table |
| `docs/fixture-format.md` 3.3, 6.1, 6.2 | the `rule:` token, the code-to-evidence table (no row changes), what `monitor` evidence needs |
| `tests/fixtures/CATALOG.md` sections 1.11 to 1.14 and 3 | the entries marked M4, to keep the rules and their names next to them (section 7 below says where the text differs from the plan) |
| `plan/M4.md`, `plan/M4-tasks.md` (M4-T3a, T1d, T2b, T1e, T4a, T4b, F1a to F8, S2), decision "M4-plan" | the bullets of the task, who reads the text, and the order |
| `docs/notes/ownership-v1.md` and its prototype | the form of the M3 text and of its checks, which this task follows |
| the JVM (Temurin 21.0.12.1) | ten facts, section 2; JVMS §4.10.1.9 (`invokespecial`, `putfield`) and §6.5 `putfield` for the facts of round 2 |

## 2. JVM facts the rules rest on

`docs/notes/ownership-m4/Facts.java` (`javac Facts.java && java Facts`; six short programs):
1. A field read before its constructor assigns it is `null`: a constructor that calls a method on `this` early gives that method a `null` field (`seen=-1`). The model has no `null` for a field, so the checker's `field-nonnull` has to see to the objects that a method builds, as `nonnull(p)` does for the ones that come in.
2. One array passed twice to a callee that writes both names sees the write through the other (`incBoth(a, a)` turns 3 into 5), and the model's two copies each become 4: `ALIAS_ARGS` (rule 3a). A callee that only reads (`sumTwo(p, p)`) is the same on copies.
3. An object and its own array passed together to a callee that writes the field `x` and the array's element (`writeX(b, b.w)`): the places are different, so the copies agree with the JVM and the call may be accepted (rule 3).
4. A callee that replaces a field and writes the old array through the other argument (`replaceW(b, b.w)`): the new array is in the field and the old one has the write. A write-back of the whole object would put the old array back, which is why two written arguments that overlap are `ALIAS_ARGS` (rule 3b).
5. A local that holds a row keeps it when the slot is replaced; a call that replaces the row ends the path as a store does (section 5.1, rule 4).
6. An immutable object stored in two fields is one object; the only difference from two equal copies is identity, which the lifter refuses (`IDENTITY`).

`docs/notes/ownership-m4/FactsInit.java` (round 2; ASM, no branches so no frames; needs the pinned `asm` jar, which any Gradle cache or the CLI's install has; run it in a fresh directory, it writes `./out`: `javac -cp asm.jar -d cls FactsInit.java && java -Xverify:all -cp asm.jar:cls FactsInit`), on the pinned JDK with `-Xverify:all`:
7. A constructor that stores `this` into a field of a parameter *before* its initialization (`Object.<init>` or `this(…)`) is a `VerifyError` ("Bad type on operand stack"). Before the initialization `this` is `uninitializedThis`.
8. A constructor that initializes `this` twice on one path (`this(0); this(0);`) is a `VerifyError` ("Bad operand type when invoking <init>").
9. A `putfield` of a field of the class itself on `uninitializedThis`, before the initialization, verifies (a); passing `this` to a method before it does not (b). So in verified bytecode the receiver can leave a constructor only after its initialization.
10. After the initialization the receiver is a free object: `C5(int v, W w) { this(v, w, 0L); this.x = 5; }`, where the three-argument constructor assigns `this.x = v` and stores `this` into `w.pt`, verifies and runs, and `w.pt.x` is 5 afterwards (a model that copies the receiver at the leak says 3). A `putfield` of a final field of the class is allowed anywhere in a constructor of the class, any number of times, on any receiver (the reviewer's `tools/Fact.java`: `Pt(Pt o) { o.x = 7; … }` returns 7 on the pinned HotSpot).

## 3. The design, and what was weighed

**The model.** `docs/ownership.md` section 2 extends M3's value model in the way the plan asks: a tree has nodes that are arrays or objects; a location has steps `[i]` and `.f`; a reference local is a binding (a root and steps evaluated where it is used). A `new` makes a root `A(s)` that holds a default object; a constructor's call writes that root back; a call hands over copies of the trees at the arguments' paths and writes back the trees of the callee's written parameters. The one new idea is the *write-back at a path*; everything else is M3's rules with one more kind of step.

**Alternatives that were rejected.**
- *Reads and writes as paths in the manifest* (M3's text said "M4 makes both lists paths"). The claim speaks of written parameters and the model returns written parameters (`soundness.md` 3.3, `same-behavior.md` 3.1), so a path list adds nothing to what is promised and would change every manifest golden. The paths are the summary of section 5.1: computed, not written. A member can be added later.
- *Inheritance and non-final classes.* The promise defines the equality of an object only for a final class. A weaker rule (a non-final parameter that is read and never written) might be sound, but needs a promise row, and a final subclass of a base with fields needs the base's structure, its constructor and a flow from the subclass. The text takes the strict reading (final, `super` Object or Record), says so in section 3 and in section 10, and puts the cost in section 12. Section 7 below lists the catalog entries that this changes.
- *A value class as a binding `Val`* (no path, no root). The constructor of a value class writes its own receiver, so the object under construction needs a root; the text keeps one mechanism for every class and exempts the *value-class values* from the alias rules, with a copy in place of a move.
- *Independence as PLAN words it* ("allowed only if the callee writes none of them"), i.e. a callee that writes any parameter that overlaps another is rejected. It is simpler and sound, and it rejects `writeX(b, b.w)`, which the catalog's `OwnArgsInterior` family and any `this`/field call needs to accept (`this.n` is written, `this.w` read). The text compares *places*, the shapes of the summary, and adds clause 3b for the write-back of two written parameters that overlap (fact 4).
- *`NULLABLE_FIELD` from a pass over the whole class.* A method that stores a `null` is rejected itself, and an accepted constructor assigns every field, so every object that an accepted method builds has non-null fields. The rule is per method, as `nonnull(p)` is per entry.
- *A call judged only against accepted callees' summaries.* The reasons of a method would then depend on the verdicts of its callees, and a component of mutual recursion would need a second fixpoint. The text judges every call against the callee's summary, rejected callee or not; the method is rejected either way (`UNKNOWN_EXTERNAL`).
- *Summaries replaced by the last round.* An analysis of a method that is later rejected can lose a read that an earlier round recorded (a use that becomes unusable adds nothing), so replacing the summary could cycle. The text unites: the summary only grows.

**What a reviewer should attack** is the list at the end of `docs/ownership.md` (section 12) and these:
- the independence rule and its two clauses (a place written through one parameter against the places reached through another; two written arguments that overlap), and the claim "overlap that does not matter" of section 5.1;
- the definite-assignment rules of constructors (read, leak, return), and the claim that nothing observes an unset field;
- that a value class is never written after its constructor. Round 1 found that L32's link rule for `final` fields is not enough; the text now rests on rules 4 and 5 of section 4 as well (section 11 below), and a reviewer should attack those: a route by which the receiver of a value-class constructor leaves that the flag `L` does not see, or a write to a value-class object that is not a constructor's own receiver.

## 4. The prototype

`docs/notes/ownership-m4/` is a scratch Python kit (python3 only), outside the Gradle build (PLAN §1.3). Nothing in it is code to copy into `frontend/own`.

| File | What it is |
|---|---|
| `own.py` | the checker of sections 3 to 8 read literally: the type classes, bindings with field steps, the join, every statement's transfer function, the loop fixpoint, the move and the copy, the constructor's `DA` and, from round 2, the flag `L` of a value-class constructor and the base rule for a store into a value class's field, the call sites (independence, effects, kills, results), the summaries and the components, the callee closure, the manifest's members. 22 planted faults (`OWN_MUT=<name>`; `noleft` and `nobase` are round 2's) |
| `heap.py` | the IR with the JVM's heap (`docs/ir-spec.md` section 4): objects with identity, fields, arrays, calls. The ground truth |
| `model.py` | the value model of section 2 as an interpreter of the IR: roots, trees by value, bindings evaluated at the use, the move, the copy, the call with its write-back. It raises `NotInModel` where the text says that an accepted method never goes |
| `gen.py` | random IR methods over five classes (two value-class and owned shapes among them), arrays, constructors, instance and static calls, null patterns, loops, recursion pairs, aliasing arguments (default profile; `GEN_PROFILE=alias` for the one with more overlapping arguments). Valid IR by construction. From round 2, `gen_pt_ctor`: constructors of the value class `Pt` that let `this` out (a copy into a holder, a call that returns it, one that stores it, a call on it) at any point among the writes of the fields, more than once, inside a loop, with a field written twice, a write to another `Pt`, and `this(…)` anywhere; a constructor of the class that is a callee of `new` takes class-typed arguments |
| `diffrun.py`, `fuzz.py` | for each accepted method, run the heap and the model on inputs that satisfy `A` (distinct non-null objects, forests; and, from round 2, on every second input one object of a value class shared between a field of one argument and another argument, which `A` allows): the result, every written parameter's final value, the exception class, an unwritten parameter unchanged, the shape after the call (the arguments and the result are trees; the result shares nothing with an argument) |
| `cases.py`, `run_cases.py` | 106 hand-written methods with their verdicts and manifest members: the examples of section 11 and the cases behind them (81 in round 1; round 2 adds the receiver of a value class, example 20: 25 methods, two classes `Seg` and `Hold`) |
| `irdsl.py`, `show.py` | the builder of IR and a pseudo-code printer for reading findings |
| `Facts.java`, `FactsInit.java` | the ten facts of section 2 (the last four are ASM-assembled and need the `asm` jar) |
| `run.sh` | `sh docs/notes/ownership-m4/run.sh` (cases and 300 documents), `... faults` (every planted fault, about 5 min) |

## 5. Results

The runs of the prototype on the final text (python 3.12; the harness keeps every entry object alive, since an `id` reused after garbage collection once made the shape check fail on a correct method):

| Run | Documents | Methods | Accepted | Accepted with writes | Accepted with a fresh result | Accepted with `closed_world` | Accepted but wrong |
|---|---|---|---|---|---|---|---|
| the 106 hand-written cases (round 2) | 1 | 106 | | | | | verdicts: 0 differ; the 60 accepted agree with the heap |
| default profile, 10 inputs each, **round 2** (the generator writes the value-class leaks; one value-class object shared between arguments on every second input) | 4,000 | 140,904 | 112,109 | 31,220 | 38,797 | 571 | **0** |
| alias profile, 10 inputs each, **round 2** | 4,000 | 140,904 | 104,444 | 27,611 | 36,152 | 546 | **0** |
| *round 1, on the text before the review (its generator never let `this` out before assigning its fields and shared no value-class object):* the 81 hand-written cases | 1 | 81 | | | | | verdicts: 0 differ |
| *round 1:* default profile, 10 inputs each | 2,000 | 63,496 | 51,793 | 13,307 | 19,085 | 299 | **0** |
| *round 1:* alias profile (`GEN_PROFILE=alias`: more overlapping arguments), 10 inputs each | 2,000 | 63,562 | 47,958 | 11,569 | 17,672 | 307 | **0** |

An accepted method must agree with the JVM's heap on the result, on every written parameter's final value, on the exception class and on the unwritten parameters, and the arguments and the result must be a forest after the call. 22 planted faults (`OWN_MUT=<name>`, 400 documents of 10 methods each, 8 inputs each, the default profile; `sh docs/notes/ownership-m4/run.sh faults`, 5 min) each switch one part of a rule off, and each run counts the accepted methods that are wrong:

| Fault (`OWN_MUT=`) | What is switched off | Accepted-but-wrong runs found |
|---|---|---|
| `noaliasstore` | `ALIAS_STORE` | 421 |
| `noaliasreturn` | `ALIAS_RETURN` | 416 |
| `norewrite` | the rewrite of the bindings at a move | 81 |
| `nomovewrite` | the write of a move (the parameter is not in `writes`) | 792 |
| `nojoin` | a use of a binding with two paths | 367 |
| `nomaybenull` | a use of a maybe-null binding | 67 |
| `nokillmove` | the paths a store or a move covers (event 2) | 73 |
| `noindexok` | the rule for `alen` in an index | 73 |
| `coverexact` | *may equal* is expression equality | 16 |
| `nokillassign` | the paths an assignment ends (event 1) | 103 |
| `noctorexit` | the check at a constructor's `return` (rule 3 of `DA`) | 734 |
| `noctorread` | the read of an unset field (rule 1) | 442 |
| `noleak` | `this` as an argument, or as a copy into a field, before every field is assigned (rule 2) | 774 |
| `noaliasargs` | clause (a) of rule 3: written against reached places | 105 |
| `nowrittenclause` | clause (b) of rule 3: two written arguments that overlap | 4 |
| `nocallkill` | the paths a call's writes cover | 17 |
| `nocallwrite` | a call's writes in the caller's `writes` | 1,189 |
| `nofieldnull` | a maybe-null value stored into a field | 138 |
| `daunion` | `DA` joins by union | 110 |
| `nosccfix` | the rounds of a component (one round only) | 263 |
| `noleft` (round 2) | the flag `L`: a field of a value-class receiver written after the receiver left, and `this(…)` after a leave (rule 5) | 1,046 |
| `nobase` (round 2) | the base rule: a store into a field of a value class through anything but a constructor's own receiver (rule 4) | 11 |

Every fault is seen. `noaliasargs` and `nowrittenclause` are the two clauses of the independence rule; the second is the rare one, and it is the clause that the text added after fact 4 of section 2. `nobase` is the rare one of round 2: it needs a value-class object shared between a field of one argument and another argument (the new inputs of `diffrun.py`) and a constructor that writes a field of another `Pt`; with inputs that share nothing (round 1's) it is seen by no run, which is how round 1 missed the finding. The earlier recorded runs (3,000 documents, 95,241 methods, 78,228 accepted, before the union in the component's round and the alias profile) also had 0 accepted-but-wrong.

**What the work found.** (1) A leak that the first version of the rule allowed: a constructor that passed `this` as a *non-receiver* argument of another constructor was exempt from the leak rule; the exemption is now the receiver of `this(…)` alone. (2) The return of a part of a fresh root: the first version rejected it, and M3's text accepts it (only a path rooted at a parameter is `ALIAS_RETURN`), so the text keeps M3's reading and no M3 verdict moves. (3) A summary that could shrink, seen by reading the iteration and not by a run: the union. (4) In round 2, with the new generator, a finding that was the *generator's*: a `this(…)` call after a leak. The verifier refuses it (fact 8), but the IR validator does not, and the checker accepted it and the model differed from the heap. Rule 5 now refuses a `this(…)` after a leave, so the rule does not rest on the verifier there.

## 6. What the prototype does not show

- It reads hand-written and generated IR, not `frontend/lift`'s output, which has no objects until M4-T1c. The IR shapes follow `docs/ir-spec.md` L30 to L35 and the five examples `m4-…` of its section 11.
- It generates `int` fields and parameters, arrays of `int` and `int[][]`, and no `long`, narrow or `boolean` values; the narrowing of a field and an element is the runtime's (`docs/naming.md`, M4-T4a) and D10's conformance case.
- It has no Kotlin, no ECJ, no `invokedynamic`, and at most four reference parameters; calls pass at most three reference arguments.
- It does not test the class-flow rule (its classes never mismatch), `closed_world` as a semantic fact (it only lists the word), the manifest's `lean` names, or the hazards.
- The model passes a *default object's* unset fields as a sentinel; the Lean placeholder is M4-T4a's decision.

## 7. Where the text differs from the catalog's plan

`tests/fixtures/CATALOG.md` says that its entries are plans and not decisions about a verdict. The test writer derives each header from `docs/ownership.md`, `docs/ir-spec.md` and the JVMS (`plan/M4-tasks.md`, F1a to F6), so these are the entries whose plan the text does not follow. None is edited here.

| Entry | Plan | The text says | Why |
|---|---|---|---|
| `OwnDispatchFinalMethod`, `CallFinalMethod` | A: a call of a final method of a non-final class | REJECT `UNSUPPORTED_TYPE:L<class>;` (the class is open, so its method's `this` is) | section 3: no non-final class is a type |
| `OwnDispatchCha`, `CallCha` | A: a non-final class with one subclass that does not override; `closed_world` | REJECT `UNSUPPORTED_TYPE` for the class: a subclass of a class has another superclass; a call through an interface to the one final class that implements it is the accept that lists `closed_world` (`OwnDispatchInterfaceOne`, `CallInterfaceSingle`) | section 3, section 6 `dispatch` |
| `CallSuper` | A: `invokespecial` of a superclass method | REJECT `UNSUPPORTED_TYPE` (the subclass has a superclass other than Object) | section 3 |
| `OwnNullFieldSetter` | R: a setter that assigns a possibly-null parameter | a parameter is non-null by `nonnull(p)`: `this.w = a` is `ALIAS_STORE`; `NULLABLE_FIELD` needs a local that may be null (`int[] t = c ? new int[1] : null; this.w = t;`) | section 5, section 6 `field-nonnull` |
| `OwnArgsSelf` | R: `x.mul(x)` where `mul` writes `this` | REJECT only when the places overlap: `mul` writes `this.w[*]` and reads `y.w[*]`. A `mul` that writes `this.lo` and reads `y.hi` is accepted | section 5.1, rule 3 |
| `OwnArgsInterior` | R: `fill(this, this.w)` where the callee writes both | REJECT for a callee that writes both (3b); the accept is the callee that writes `this.n` and reads the array | section 5.1, rule 3 |
| `OwnMutableStaticStore`, `OwnStaticArrayWrite*`, `OwnMutableStaticCounter`, `OwnExn*`, `OwnRecord*`, `OwnMonitor*`, `OwnIdentity*`, the interface calls on a receiver of an interface type | | as `docs/notes/ir-spec-m4.md` section 5 says: these codes are the lifter's, and a method that has one has no body for the checker | `docs/ir-spec.md` L31 to L39 |
| `OwnTypeInterface` | R: an interface type as a parameter | `UNSUPPORTED_TYPE:L<interface>;` by the checker (the lifter lifts an interface type) | section 3 |
| `OwnTypeFinalFieldMutableObj` | R: a final class with a field of an unsupported type | `UNSUPPORTED_TYPE:L<class>;` for the class that has the field | section 3: the class is open |

## 8. What the next tasks take from the text

- **M4-T1d** (the checker for objects). Sections 3, 4 and the rows of section 5 for fields, `new`, constructors and `throw`; the rules `type-classes`, `field-nonnull` and the field forms of M3's. The transfer functions in `own.py` are a reading that passed the runs above, and its planted faults are a list of what the module's tests must catch (`noctorexit`, `noctorread`, `noleak`, `daunion`, `nofieldnull` for the constructor; `norewrite`, `nokillmove`, `coverexact` for the field steps). The manifest keeps its form: **no manifest golden changes** (`reads`, `writes`, `returns.kind` for an object, `assumes` with `this` are new values for methods that no M3 document has). `plan/M4-tasks.md` expects T1d to write every manifest golden again "if the form changes": it does not.
- **M4-T2b** (the checker for calls). Section 5.1, the rules `call-sites`, `summaries`, `dispatch`, `callee-models`. The summary is not a manifest member. The planted faults `noaliasargs`, `nowrittenclause`, `nocallkill`, `nocallwrite`, `nosccfix` are what the module's tests must catch; the union in the component's round is a property to test.
- **M4-T4a and M4-T4b** (naming and the emitter). Section 9 and the list "What the emitter owes": a call hands over copies and writes back at the argument's path; a constructor starts from a default object and returns the built one, and its receiver is never in `writes`; a value class is copied; a field is a step. The placeholder for an unset field is T4a's choice. `returns.kind` is `fresh` for a constructor, and the manifest's `lean` for `<init>` is T4a's name.
- **M4-T15a and M4-T15b** (the value format and the harness). The monitor's shape rule is over *owned* objects: an object of a value class is in no footprint and may be shared, and a monitor that flags it is a false alarm (section 3). The input builder makes forests and gives every field a non-null value. A constructor entry is run on a default object that the harness builds with `new` and no constructor.
- **M4-T1c and M4-T2a** (the lifter). The checker reads class records, `this`, `new`, `field` places, the instance `call` with `dispatch`, `throw`. The sentence of `docs/ir-spec.md` 2.6 ("the checker refuses a class whose `super` is neither `java.lang.Object`, `java.lang.Record` nor a class of the set") is weaker than section 3: the checker refuses every class whose `super` is not Object or Record. One line for the owner of that file, when M4-T1a's review reaches it.
- **The test writer** (F1a, F1b, F3, F5b, F6). The headers of the entries above, from the text. The examples of section 11 are verdicts, not fixture names (fixture names are M4-T3b's).
- **The architect** (M4-S2). `plan/coverage.toml` `[M4]` gets the tokens `type-classes`, `field-nonnull`, `call-sites`, `summaries`, `dispatch`, `identity`, `exceptions`, `records` each as `@accept` and `@reject`, and `monitors` and `statics` as `@reject` only (no construct of M4 is their accept: `docs/ownership.md` section 6); the M3 tokens stay. The catalog differences of section 7 are the architect's to route.

## 9. A question for the person, not blocking

`docs/ownership.md` takes the strictest reading of the promise for classes: final, no superclass but `Object` and `Record`. A weaker rule that accepts a *non-final* class or a *final subclass* needs promise text (a row of `same-behavior.md` section 2 for such an object, and probably a word of `assumes`), which is a v2 change with both reviews. Nothing in M4 waits on it. If the person wants `invokevirtual` through an abstract class to be an accept in M4 or M5, say so before M4-S2.

## 10. The gate

**Round 1** (the text before the review):

A document and notes only: `docs/ownership.md`, `docs/decisions.md` ("M4-T3a"), `docs/notes/ownership-m4.md` and its kit, `docs/reviews/M4-T3a.md`, `STATUS.md`. No source, fixture or golden changed. The prototype's runs are in `docs/notes/ownership-m4.md` section 5 (99,751 accepted methods of 127,058, 0 accepted-but-wrong; 20 of 20 planted faults found; 81 of 81 hand-written cases). `make t0`: ok in the hook (its first run went over budget, 63.0 s, in the Gradle fast tests, which read `docs/ownership.md`, with the host loaded; the second ran them memoized, 28.2 s).

`make gate` once, in the foreground, on branch `M4-T3a` at `fac80f32` (host load 12.2 at the start, 12.9 and 14.4 over the last five and fifteen minutes; a second session was running scratch Python): **ok, total 516.4 s of 600**, exit 0, nothing over budget or cancelled. The heavy steps that ran, not memoized (the cause is not established: no source changed, and `docs/ownership.md` is an input of the own module's tests): `review fixtures: M3-T1c` 97.9 s, `M3-T3b` 109.0 s, `build of generated code` 163.1 s, `determinism check` 168.7 s, `diff --profile quick` 101.6 s, `evidence --all` 71.4 s.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  1.6    597.3      0.3
achates fixtures lint                        ok                  4.6    592.5      0.8
achates fixtures build                       ok                  9.9    587.8      2.3
achates fixtures list                        ok                  4.8    577.8      1.0
no forbidden keyword in AchatesExec          ok                  0.0    572.9      0.0
mutation runner self-test                    ok                 20.1    572.7      4.0
make check-promise                           ok                  0.4    552.5      0.0
lake build AchatesExec AchatesProof conformance ok                 65.0    598.4     47.3
gradle build                                 ok                 31.4    592.5      0.8
golden IR and Lean of the fixtures           ok                 72.8    323.3     11.8
make check-roles                             ok                  1.7    252.7      0.2
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 57.9    270.8     22.3     1.01     22.0      30/864ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 97.9    421.6     25.0     1.07     23.3      14/481ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                109.0    380.2     32.4     1.01     31.9      19/549ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
build of generated code                      ok                163.1    422.8     21.0
conformance --profile quick                  ok                 40.3    421.1      6.2
determinism check (extract, lean twice, cmp) ok                168.7    421.7     20.6
diff --profile quick, fixtures + generated   ok                101.6    259.4     31.8
evidence --all                               ok                 71.4    157.4     25.6
coverage rule (achates coverage)             ok                 10.7    572.9      1.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    178.4  took  15.1  cpu   2.1  factor 1.07
  at    213.8  took  19.9  cpu   2.1  factor 1.08
  at    253.9  took  15.1  cpu   2.1  factor 1.07
  at    289.0  took   7.1  cpu   2.0  factor 1.01
  at    316.1  took   9.9  cpu   2.1  factor 1.05
  at    346.3  took   5.1  cpu   2.0  factor 1.03
  at    371.4  took   4.7  cpu   2.0  factor 1.01
  at    396.2  took   5.0  cpu   1.9  factor 1.00
  at    421.1  took   7.9  cpu   2.0  factor 1.00
  at    449.0  took   5.2  cpu   2.0  factor 1.01
  at    474.2  took   3.5  cpu   1.8  factor 1.00
  at    497.7  took   4.1  cpu   2.0  factor 1.04
total                                        ok                516.4    600.0
```

**Round 2.** The change is `docs/ownership.md`, `docs/decisions.md`, this note and the kit of `docs/notes/ownership-m4/`, as in round 1; no source, fixture or golden. `make t0` ok in the hook (12.8 s) at `7f01b4f3`. `make gate` once, in the foreground, on branch `M4-T3a` at `7f01b4f3` (load 1.8 at the start, 5.3 at the end): **ok, total 204.1 s of 600**, nothing over budget, over cap or cancelled; `review fixtures: M4-T3a` (the reviewer's set, which was red in round 1) ran 28.4 s, 16.5 CPU s, and passes; the probe factor was 1.00 throughout. The set alone, `tests/fixtures/review/M4-T3a/run.sh .`: all ok (15 CPU s), and `--deep` (60 inputs per method, kotlinc, the twenty planted faults of its list): all ok, `ValueInitLeak.kt` compiles. Log `build/gate-logs/m4-t3a-r2.txt` (git-ignored).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.2    598.6      0.3
achates fixtures lint                        ok                  0.8    597.8      0.7
achates fixtures build                       ok                  1.6    597.0      2.2
achates fixtures list                        ok                  0.6    595.4      0.9
no forbidden keyword in AchatesExec          ok                  0.0    594.7      0.0
mutation runner self-test                    ok                  2.4    594.7      3.5
make check-promise                           ok                  0.0    592.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.9      0.0
gradle build                                 ok                  1.4    597.8      0.7
golden IR and Lean of the fixtures           ok                 36.6    514.3     11.5
make check-roles                             ok                  1.5    435.3      0.4
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 49.4    485.0     22.0     1.00     22.0   495/52847ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 24.7    449.0     15.5     1.00     15.5   247/24667ms
review fixtures: M3-D2spike                  ok                 59.4    500.8     32.8     1.00     32.8   594/62000ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 28.3    477.6     18.0     1.00     18.0   283/32080ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1    433.6      0.0     none      0.0       1/106ms
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 34.9    549.6     24.1     1.00     24.1   342/35368ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 48.4    549.5     31.6     1.00     31.6   476/47352ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 28.4    441.2     16.5     1.00     16.5   274/24054ms
build of generated code                      ok                 62.5    549.6     20.3
conformance --profile quick                  ok                 10.0    495.3      6.4
determinism check (extract, lean twice, cmp) ok                 54.1    549.6     19.4
diff --profile quick, fixtures + generated   ok                 69.8    486.9     30.4
evidence --all                               ok                 20.0    417.0     23.0
coverage rule (achates coverage)             ok                  1.7    594.7      1.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     50.4  took   4.4  cpu   1.9  factor 1.00
  at     74.8  took   5.7  cpu   1.8  factor 1.00
  at    100.5  took   3.3  cpu   1.8  factor 1.00
  at    123.9  took   3.7  cpu   1.9  factor 1.00
  at    147.7  took   5.0  cpu   1.8  factor 1.00
  at    172.7  took   3.3  cpu   1.8  factor 1.00
  at    196.0  took   1.4  cpu   1.7  factor 1.00
total                                        ok                204.1    600.0
```

## 11. Round 1 of the review: the receiver of a value class (round 2 of the task)

**The finding** (`docs/reviews/M4-T3a.md`, "Review, round 1"; fixtures `tests/fixtures/review/M4-T3a/ValueCtorLeak.java`, `ValueInitLeak.kt`, `ValueCtorOther.asm`). The first text exempted the objects of value classes from the forest because "an object is built by its constructor and never written afterwards: its fields are `final`, and a `putfield` of a `final` field is linked only in a constructor of its class (L32)". L32 constrains the *method*; it does not say whose object or when. Three shapes get through it, and the first text accepted all of them: (1) a constructor lets `this` out before it writes its fields and writes them afterwards (`w.pt = this; this.x = v;` and the same through a callee that returns the receiver or stores it; javac, ECJ and kotlinc write these); (2) bytecode writes a final field twice around a leak; (3) a constructor of the class writes a final field of *another* instance (`o.x = 7`; the pinned HotSpot links and runs it). The model copies a value-class object wherever it is stored or passed, so in each the model holds the object as it was at the copy and the JVM holds the object that the constructor goes on writing. `static int readBack(Wrap w, int v) { new Pt(v, w); return w.pt.x; }` returns `v` on the JVM and 0 in the model.

**Why the prototype did not meet it.** Three reasons, all in the harness and none in the checker's reading of the text: the six JVM facts of round 1 do not include a constructor that leaks `this`; the generator's constructors assigned every field before they let `this` out (`gen_ctor`: the leak is a call of a `peek` that only reads); and `diffrun.py` built independent inputs, so no value-class object was ever shared between a field of one argument and another argument, which `A` allows (a value class is in no footprint). The 4,000 documents of round 1 could not have shown `nobase` at all.

**What was weighed.** The review proposed two readings for the receiver and two places for the other-instance write.
- *Receiver, (b): refuse every leak before the return.* Simple, and it rejects `Pt(int v, Wrap w, long z) { this.x = v; w.pt = this; }`, a registration of `this` after the fields are set, which javac programs have. Not taken.
- *Receiver, (a): extend `DA` and refuse a store after a leak.* Taken, with one change of shape: `DA` is unchanged (the fields of array or class type), and a flag `L` (left, joined by or) carries the leave. For a value class the leak-time `DA` check of rule 2 is then redundant for the copy: a field of class type that is not in `DA` at the leak is either assigned later (rule 5) or reaches a `return` unassigned (rule 3 of `DA`) or never returns. It stays, so that the three events (a read, a leave, a return) are judged one way for every class, and so that the reasons are the same set. The scalar fields need no `DA`: an unset scalar field is 0 in the copy as on the JVM, and rule 5 keeps it so.
- *The other-instance write.* In the checker (rule 4: a store into a field of a value class is accepted only in a constructor of that class through its own receiver) or in the lifter (L32 links a final field's `putfield` through `this` only, `UNSUPPORTED_INSN:putfield`). Taken: the checker, since the soundness of the model must not rest on a rule that the lifter's reader may relax; the L32 tightening is still the owner of `docs/ir-spec.md`'s to do, as a second line of defence, and the review of M4-T1a is the place for it (`STATUS.md`, "Findings").
- *`this(…)` as a leave.* The review's text exempts the receiver of `this(…)` from the leak rule. For `DA` that is right (the callee is accepted by the same rules and assigns every field). For `L` it is not: the callee may have leaked the receiver after assigning its fields, and the verifier lets the caller write a final field after the chain (fact 10: `w.pt.x` is 5 on the JVM, 3 in the model). So `this(…)` is a leave, and a later store is `NULLABLE_FIELD`. The prototype's generator found the converse by itself: a `this(…)` after a leak is a second initialization, which the verifier refuses (fact 8) and the IR validator does not; rule 5 refuses a `this(…)` after a leave, so that no accepted document depends on the verifier there.

**What it costs.** A constructor of a value class that passes `this` to any call before it has written its fields (`int k = this.peek(); this.y = 1;`) is rejected, though the callee only reads: a summary has no word for "keeps". A constructor that registers `this` after its fields are written, and a chain `this(…)` alone, are accepted. No compiled program of the corpora of M4 is known to need more; the M4 corpus runs will say (`achates scan`).

**What does not change.** No word of `assumes`, no comparison rule, no row of `docs/fixture-format.md` 6.1 (`NULLABLE_FIELD` has the evidence `none`), no manifest golden, no manifest member. A parameter of a value class is now never in `writes` (section 8), where before the text allowed it by accident (`writes: [o]` for `Pt(Pt o)`).

**Wording remarks of the review, settled in the text** (they are pinned as accepts by `CtorReceiver.java`, `StoreReads.java` and `WriteBackIndex.java`, which passed before and after): the call of a constructor writes the shapes of its summary at the receiver and not the bare path `(A(s))` (5.1, rule 5); the `store` rows of section 5 list the `alen`s of the value and the index as uses and reads; the write-back's path is evaluated before the call's result is assigned (section 9). A `new` whose constructor is never called is hand-written IR only, and the guarantees of section 1 now say that the lifter's `new` is used only by its constructor's call.

**What the next tasks take.** M4-T1d: the state of a constructor of a value class holds `L`; rule 4 needs the class of the `field` place and the binding of the base; the module's tests must catch `noleft` and `nobase` (the reviewer's fixtures name the shapes: `ValueCtorLeak`, `ValueInitLeak`, `ValueCtorOther`). M4-T2b: a call that has the receiver among its reference arguments sets `L` (5.1, rule 5); the summaries need nothing new. The test writer (F1a, F3): the headers of the leak shapes are `NULLABLE_FIELD` with evidence `none`, and their callers `UNKNOWN_EXTERNAL`; example 20 of `docs/ownership.md` lists them. The owner of `docs/ir-spec.md`: L32's sentence says "any constructor of the class, any receiver"; tightening it to `this` is optional.
