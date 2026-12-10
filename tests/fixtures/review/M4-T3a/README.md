# Reviewer fixtures for M4-T3a (`docs/ownership.md`: the rules of checker v2 for objects and calls)

Filed by the reviewer on 2026-10-05 (round 1, rejected; round 2, approved) against branch `M4-T3a` (the text of the
checker, no code). Verdict in `docs/reviews/M4-T3a.md`.

**Property.** For every method that the checker of `docs/ownership.md` accepts, the value model of its section 2 and the
JVM end the same way and agree on every execution that satisfies `A` (the result, every written parameter's final value,
the unwritten parameters, the exception class, the shape rule); `writes` holds every parameter an execution writes; and
for every method it rejects, the reasons are the codes the text names.

**Run.** `tests/fixtures/review/M4-T3a/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with
it). Needs `python3`, `java` and `javac` (the pinned JDK 21) and the pinned ASM jar; ECJ, the product's assembler and
kotlinc (`--deep`) are taken from the CLI's install when it exists. No checker of M4 exists yet (M4-T1d, M4-T2b), so the
judge is the author's own literal reading of the text, driven by this reviewer's programs:

| Tool | What it is |
|---|---|
| `docs/notes/ownership-m4/` | The author's scratch prototype: `own.py` (sections 3 to 8, with twenty planted faults under `OWN_MUT`), `model.py` (the value model of section 2 as an interpreter: roots, trees, the move, the copy, the call with its write-back), `heap.py` (the JVM's heap), `irdsl.py` (the builder of IR). |
| `tools/review_cases.py` | The IR of every fixture here, one document per file, written with the author's builder in the forms of `docs/ir-spec.md` L30 to L35 (the product lifter has no objects until M4-T1c). |
| `tools/judge.py` | The driver: runs the prototype on each document, writes one line per method (verdict, reasons as codes and details, `reads`, `writes`, the kind of the result, callees, `assumes`) and compares it with `expected/<Stem>.own.txt`; checks that each fixture's header parts agree with the pin (`docs/fixture-format.md` 3.2); runs every method the prototype accepts on the JVM's heap and in the value model on inputs that satisfy `A`, one input in two sharing an object of a value class between a field of one argument and another argument (which `A` allows: a value class is in no footprint). A difference is a failure of the text whatever the pin says. |
| `tools/Fact.java` | Assembles with ASM the two constructors of `ValueCtorOther.asm` and runs them on the pinned JVM: `g = 7`, `h = 2`. |
| `tools/Facts2.java` | Round 2: loads the classes that the product's assembler wrote for `ValueFinalWrites.asm` and `CtorChainBefore.asm` under `-Xverify:all` and runs their static methods (`chainLeak = 5`, `freshShared = 4`, `loopWrite = 1`, `otherSeg = 7`, `chainOk = 3`, `boxBefore = 9`, `ptBefore = 18`): the listings verify, and the values are the JVM's. |
| `expected/<Stem>.own.txt` | The pins: the reviewer's reading of the text. Where the text accepts a method whose model differs from the JVM, the pin says what the text should say, and its line fails against the prototype until the text and the prototype change. |

What `run.sh` checks: (1) the pins, the headers against the pins, and the JVM against the model on 12 inputs per accepted
method (60 under `--deep`); (2) the fact of `tools/Fact.java`; (3) every `.java` compiles under javac and ECJ, the `.asm`
assembles with the product's assembler, the `.kt` compiles with the pinned kotlinc under `--deep`; (4) each planted fault
of the prototype is seen by a fixture that passes check 1 (six in the gate, all twenty under `--deep`), so the set is not
vacuous. About 12 CPU s in the gate.

**The fixtures** (`// achates-fixture`; they wait for the M4 pipeline under the architect's line in `STATUS.md`, "Waiting
fixtures", and are then judged by the product like any fixture):

| File | What it presses |
|---|---|
| `ValueCtorLeak.java` | **The finding of round 1** (question 3 of the request). A value class is copied wherever it is stored, passed or returned, because "it is built by its constructor and never written afterwards" (section 3). But a constructor of the class can let `this` out *before* it has written its fields, and write them afterwards: `w.pt = this` (the copy of section 5), `Pt q = id(this)` (a value returned), `setPt(w, this)` (a callee that stores it), each followed by `this.x = v`. javac and ECJ compile all three; the text accepts them (`DA` holds the fields of array or class type only, and the copy has no rule), and the model's `w.pt.x` is 0 where the JVM's is `v`. `readBack` shows it from a static method. The pins carry the reviewer's reading: `NULLABLE_FIELD` for the three constructors, `UNKNOWN_EXTERNAL` for their caller; `Pt(int, Wrap, long)` leaks after its one field is assigned and is an accept. |
| `ValueInitLeak.kt` | The Kotlin form: an `init` block that stores `this` before the property initializer runs. |
| `ValueCtorOther.asm` | The two shapes no compiler writes: a final field of *another* instance written in a constructor of its class (L32 and JVMS 6.5 constrain the method, not the receiver; the pinned HotSpot links and runs it, `tools/Fact.java`), and a final field written twice around a leak. Section 5.1 rule 3 leaves a value-class argument out of the independence check, so `g`, which puts `p` into `w.pt` and then builds a `Pt` from `p`, is accepted: the JVM returns 7, the model `p.x`. |
| `WriteBackIndex.java` | The write-back of a written argument goes to its path evaluated with the locals of the call, before the call's result is assigned to its target (section 2, "taken in the caller's state at that moment"; section 9, "evaluated after the call"): an index local assigned by the call, through a row read, a move and two levels. `usedAfter` and `callKills` are the rejects beside them. |
| `CtorReceiver.java` | Section 5.1 rule 5, "it writes the whole receiver" read as the prototype and the examples do: the constructor's call writes the shapes of its summary, not the bare path `(A(s))`, so the `new`'s local keeps its binding (a write, a read, a move after the constructor; a `this(…)` chain then a write). A constructor that stores its receiver into a field of a parameter is `ALIAS_STORE` (the receiver is a parameter of the analysis), with a witness. |
| `StoreReads.java` | The `alen` in the value or the index of a scalar store is a use and a read (section 4 "Uses", section 5.1 "Summaries"), which the table of section 5 does not say in its `store` rows: `reads: [a, b]` for `a[0] = b.length`, and `setLen(a, a)` is `ALIAS_ARGS`. |
| `CtorFields.java` | The three rules of "Definite assignment" and the maybe-null store, one each, so that the prototype's constructor faults are seen by a passing fixture (check 4). `Box(int)` uses the value it reads (`this.x = t.length`), so ECJ keeps the read too (M4-T2a step 5, A5). |
| `ValueLeaveRoutes.java` | **Round 2** (question 3 as round 2 restated it: a route by which the receiver leaves that `L` does not see). The routes section 12 names, each as a reject (a field written after it) beside its accept: the receiver inside `new Seg(this, this)` that is then stored, inside a fresh `Wrap` that is then moved, a call on `this` whose callee only reads (`peek`: the cost), a copy of the binding (`Pt q = this`); and the control flow of `L`: a leave in one arm with the writes before it on each path (accept), a leave in one arm and a write after the join (reject), a loop whose body only leaks (accept), a leave after `this(…)` (accept). javac and ECJ. |
| `ValueFinalWrites.asm` | **Round 2**, rules 4 and 5 in the shapes no compiler writes: `this(v, w, 0); this.y = 5` where the callee leaks the receiver (fact 10: the JVM's `w.pt.y` is 5); a fresh `Pt` stored into `w.pt` and then written (rule 4 on `A(s)`); a final field written on each pass of a loop around a leak (rule 5 at the loop head); `o.a = a` in `Seg(Pt, Seg)`, the *copy* store into another instance (rule 4; `otherSeg` returns `p.x` on the JVM). Their callers are `UNKNOWN_EXTERNAL`; `chainOk`, `Pt(int)`, `Pt(int, Wrap, byte)` and `Seg(Pt, Pt)` are the accepts. Every class verifies (`tools/Facts2.java`). |
| `CtorChainBefore.asm` | **Round 2**, section 9 against section 2: a field of the receiver written *before* `this(…)` (JVMS 4.10.1.9 allows a `putfield` of the class's own field on `uninitializedThis`; L32 lifts it). Section 2 hands the callee "the object so far"; section 9's bullet says a constructor "starts from a default-initialised object". `Box(long) { this.x = 7; this((int) n); }` and `Pt(long, Wrap) { this.y = 9; this(…); }` (whose callee leaks the receiver) are accepts whose JVM values (`boxBefore = 9`, `ptBefore = 18`) hold the emitter of M4-T4b to section 2. |
| `ValueInitOrder.kt` | **Round 2**: the two Kotlin forms that leak the receiver *after* its field is written (a secondary constructor that delegates with `this(…)` and then stores `this`; a property initializer before the `init` block): accepts, beside `ValueInitLeak.kt`. `Pt()` and `Late()` are the default builders of the `Wrap` input's fields (fixture-format 9.1; M4-T2a step 5, A8), not judged. |

**M4-T2a step 5, the retry's stop (2026-10-08).** The activation judged these fixtures for the first time; three were wrong, each
derived again from the text. (A5) ECJ drops the dead `int[] t = this.w` of `Box(int)` (no read, so its manifest's ACCEPT is right for
that class file), and fixture-format section 5 wants one verdict under each compiler: `Box(int)` now uses `t` before `w` is assigned,
`this.x = t.length`, which keeps rule 1 alone (the use of `t` is usable, a scalar store is no report; `noctorread` still turns it into
an accept, the only line it changes) under javac and ECJ. (A7) `Calls`: `oddPair` and `tri1` wrote `a[0] = b[0]`, which with one array
passed twice is a self-copy, so no input could change a cell and the monitor's check (5) (fixture-format 6.2: a shared object whose
own cells differ at return) could not fire for `callEvenSame` or `callTri<k>Same`; they write `a[0] = b[0] + 1`, which keeps every
summary (`W = {a[*]}`, `R ⊇ {b[*]}`) and every pin. (A8) `ValueInitOrder.kt`: the `Wrap` input's fields `pt` and `late` had no builder
(9.1: a `gen` hook or a constructor with no parameters, to depth 3); `Pt()` and `Late()` are now there, not judged, and not mirrored
(`tools/review_cases.py` mirrors the judged methods). `tools/review_cases.py` follows A5 and A7; the pins are unchanged.

**M6-T1e reviewer step (2026-10-20).** `judge.py` installs review/M4-T2b's `tools/own6.py` (KN4 over the prototype): `Paths#may` is accepted (its header, its pin, its heap run). The document `NullUses` of `tools/review_cases.py` (no fixture file, so no golden) keeps a maybe-null local where KN4 still refuses it, the witness of the planted fault `nomaybenull` that `Paths#may` was.
