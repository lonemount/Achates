status: approved

# Review request: M4-T3a — `docs/ownership.md`, the rules of checker v2 for objects and calls (no code)

**Author:** builder-trusted, 2026-10-05. **Diff range:** `main...M4-T3a`. `docs/ownership.md` is not a path that `ops/finish` reviews on its own, so this file is what asks for the review (`plan/M4-tasks.md`, M4-T3a: "Review before the merge (`docs/reviews/M4-T3a.md`): the test writer starts from this text"). The test writer's F1a, F1b, F3, F5b and F6 and the checker of M4-T1d and M4-T2b start from the text once it is approved. This branch merges after M4-T1a (`plan/M4-tasks.md`, "Summary"): it reads M4-T1a's spec commit with `git show M4-T1a:docs/ir-spec.md` (`54ccbb05`) and does not contain it, and the text is to be read against that file.

| File | Content |
|---|---|
| `docs/ownership.md` | **The change under review.** Sections 0 to 12 extended in place: the value model with objects and calls (2), the type classes (3), paths through fields, covering, definite assignment of fields (4), the table of statements and the new section 5.1 on calls, summaries and components (5), the rules and their `rule:` tokens (6), reasons and which component reports each (7), the manifest (8), what the emitter reads (9), what waits (10), examples 10 to 19 (11), the choices to attack (12). M3's text is kept where M4 does not change it; the manifest example that `ManifestTest` reads is unchanged |
| `docs/decisions.md` | Entry "M4-T3a" (eleven items) |
| `docs/notes/ownership-m4.md` | What was inspected, six JVM facts, the design and the alternatives that were weighed, the prototype and its results, what it does not show, where the text differs from the catalog's plan, what the next tasks take |
| `docs/notes/ownership-m4/**` | The scratch prototype (python3 only, outside the Gradle build): a checker that reads the text literally, the value model, the JVM's heap, a random generator, the driver, 20 planted faults, 81 hand-written cases, `Facts.java`. Not code to copy into `frontend/own` |
| `STATUS.md` | The task's line, and findings for the architect and the owner of `docs/ir-spec.md` |

No change to `frontend/**`, `lean/**`, any fixture or golden, `plan/**`, `docs/fixture-format.md`, `docs/naming.md` or `docs/promise/**`. **No row of `docs/fixture-format.md` 6.1 changes** (every code the text uses is a row already), and its 9.1 sentence on `this` is M4-T15b's. **No word of `assumes` is added and no comparison rule changes**, so nothing here is a promise change (decision "M4-T3a", item 11). The manifest keeps its form: no manifest golden changes.

## Spec sections implemented

- `plan/M4-tasks.md`, M4-T3a (every bullet): the types (3: immutable value classes, owned classes, everything else); the bindings and the analysis (4 and 5: paths through fields and `this`, `reads` and `writes` and what became of "M4 makes both lists paths", constructors); the rules, each with a name (6: the field forms of the borrowed-parameter and fresh-allocation rules, call sites by summary, summaries per strongly connected component, the nullness of fields, identity, monitors and statics and which component reports each, dispatch, records, a `throw` of a fresh exception and the `Error` chain, the callee-models rule for instance callees and every dispatch target); the manifest (8: `nonnull`, `unshared` and `disjoint` over reference parameters with `this`, a constructor's receiver excepted, footprints, `closed_world`, `clinit_ok` and `new`, `in_range` at a call site, the order of `assumes`); reasons and what still waits (7, 10); examples and choices (11, 12).
- PLAN §3.1, §6.2, §6.3, §7 (the type classes, the rules and their codes), §9.2 (the monitor's four rules, which the examples must satisfy), §9.4 (evidence), §13.
- `docs/promise/assumptions.md` 1 to 4, `same-behavior.md` 2, 3.1 and 3.4, `soundness.md` 1 and 3.3.
- `docs/ir-spec.md` (M4-T1a's commit) 2.3, 2.6, 3.1 to 3.3, 4, 5 (rule 9), 6 (L19, L30 to L39), 7, 7.1, 12 (A11 to A13).

## The reviewer's questions

The adversarial question of `plan/M4.md`: **find a program that checker v2 accepts and that shares mutable state, or whose model diverges from the JVM.** The text defines the model (section 2) so that this can be answered by reading, and the prototype below is one attempt.
1. **The model for objects and calls** (2, 5.1). Is there a statement of the IR that the table of section 5 leaves undecided? Is the write-back at the arguments' paths the Lean function that M4-T4b can write, with a constructor's receiver replaced by its result?
2. **The type classes** (3). Find a class that is open by the text and that the checker accepts by some other route (a flow that class flow misses, a `this` of an open class, a field of an open class's type reached through a path), or a final class with a superclass that the text lets through. Is "final, `super` Object or Record, fields of scalars, primitive arrays, value classes and owned classes" enough for the promise's equality of a final class?
3. **Value classes** (3, 5, 12). Is there a way to observe the sharing of a value-class object or to write one after its constructor (a `final` field written outside a constructor of its class: L32 refuses it; a constructor that writes a field of another instance of its class)?
4. **Paths through fields; covering; the paths that a call ends** (4, 5.1 rule 4). Is there a write that changes which object a binding names and does not end the binding: a call whose summary lacks a slot write, a scalar field write that is really a reference, two field steps of one name in two classes?
5. **Constructors and `NULLABLE_FIELD`** (4, "Definite assignment"). Is there a path on which an unset field is read, passed, stored or returned, or a constructor that returns with a field of array or class type unset, that the three rules miss? Look at `this` leaving through a local, a field of a fresh object, a call's receiver, a `this(…)` chain.
6. **The independence of arguments** (5.1, rule 3 and "Why a call is sound"). This is the part with the most new reasoning. Find overlapping arguments that the rule accepts and whose model differs from the JVM, a callee whose summary lacks a read or a write (a read by `check.index` or `alen`, a write through a call, a move), or a write-back that overwrites what the callee changed. The prototype's `nowrittenclause`, `noaliasargs`, `nocallkill` and `nocallwrite` show that the two clauses and the effects each matter.
7. **Summaries and components** (5.1). Is the least fixed point well defined when a member of the component is rejected, and does the union (the summary only grows) change a verdict of an accepted method?
8. **The manifest** (8). `reads` and `writes` stay by parameter, against M3's sentence; `returns.kind` is `fresh` for a constructor; `narrow-field` is a new hazard; `closed_world` is listed whenever the closure of the callees has a `cha` call. Is any of these a change that the promise or an existing golden forbids?
9. **Which component reports what** (7). Does the table agree with `docs/ir-spec.md` L31 to L39 and section 7 for each of `IDENTITY`, `MONITOR`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`, `UNRESOLVED_DISPATCH`, `INVOKEDYNAMIC` and the codes of a `throw`?
10. **The strictness** (3, 10, 12). The text refuses every class that is not final with `Object` or `Record` for its superclass, which makes `CallCha`, `OwnDispatchCha`, `CallFinalMethod`, `OwnDispatchFinalMethod` and `CallSuper` rejects. Is that the right reading of the promise, and is the cost (only interface calls list `closed_world`) acceptable for M4?

## What was run

The prototype, `sh docs/notes/ownership-m4/run.sh` (cases and 300 random documents, about 15 s) and `... faults` (every planted fault, about 8 min); the longer runs of `docs/notes/ownership-m4.md` section 5:
- 99,751 accepted methods of 127,058 over 4,000 random documents (10 inputs each; two generator profiles); 0 accepted-but-wrong; 20 of 20 planted faults found; 81 of 81 hand-written cases as the text says.

`make t0` before each commit (the hook). **No `make gate` result is a claim about the text**: the change is a document and a note, and the gate's steps do not read it except `ManifestTest`'s example of section 8, which is unchanged. The gate: `make gate` once, on `fac80f32`: ok, 516.4 s of 600, exit 0 (`docs/notes/ownership-m4.md` section 10; `docs/runs/M4.md` is the triage's and the builder's file, not this role's).

## What the architect and the test writer need from this

`docs/notes/ownership-m4.md` section 7 lists the catalog entries whose plan the text does not follow (the five dispatch and `super` entries above; `OwnNullFieldSetter`; the exact condition of `OwnArgsSelf` and `OwnArgsInterior`), and section 8 what each next task takes. `docs/ir-spec.md` 2.6 says that the checker refuses a class whose `super` is neither `Object`, `Record` nor a class of the set; section 3 refuses every class whose `super` is not `Object` or `Record`, which is stricter: the owner of that file aligns the sentence when M4-T1a's review reaches it.

## Review, round 1 (reviewer, 2026-10-05)

**Verdict: rejected (round 1).** One finding, filed as three fixtures that fail against the branch; everything else that was
tried held. The set `tests/fixtures/review/M4-T3a/` runs in the gate (`run.sh`; about 15 CPU s; `--deep` adds kotlinc,
60 inputs per method and all twenty planted faults) and is red until the text and the prototype change.

**The property.** For every method that the checker of `docs/ownership.md` accepts, the value model of its section 2 and
the JVM end the same way and agree on every execution that satisfies `A` (the result, every written parameter's final
value, the unwritten parameters, the exception class, the shape rule), `writes` holds every parameter an execution writes,
and the text decides every verdict so that two readers write the same manifest.

**The judge.** No checker of M4 exists, so the judge is the author's literal reading of the text, the prototype of
`docs/notes/ownership-m4` (`own.py`, `model.py`, `heap.py`), driven by `tools/judge.py` over the IR of my fixtures
(`tools/review_cases.py`, one document per file, the forms of `docs/ir-spec.md` L30 to L35): the prototype's lines
(verdict, reasons, `reads`, `writes`, the kind of the result, callees, `assumes`) against `expected/<Stem>.own.txt`, the
headers against the pins, and the JVM's heap against the value model on every method the prototype accepts, with inputs
that satisfy `A` (one in two shares an object of a value class between a field of one argument and another argument,
which `A` allows). The pins carry my reading of the text; where the two differ, the pin says what the text should say.

### The finding: a constructor of a value class writes its object after the object is shared (question 3)

Section 3 exempts the objects of value classes from the forest because such an object "is built by its constructor and
never written afterwards: its fields are `final`, and a `putfield` of a `final` field is linked only in a constructor of
its class (L32)"; section 5 copies the object into a field, section 5.1 copies it into a callee and out of one, and rule
3 leaves it out of the independence check. The constructor is the gap, in three ways:

1. **The receiver leaves the constructor before its fields are written.** `final class Pt { final int x; Pt(int v, Wrap w) { w.pt = this; this.x = v; } }`
   with `final class Wrap { Pt pt; int n; }`. javac and ECJ compile it (the JVM allows `this` anywhere once `Object.<init>` has
   run, and javac's definite assignment forbids only a *read* of a blank final); kotlinc writes it for an `init` block
   before a property initializer. The text accepts it (`writes: [w]`, `returns: fresh`): `DA` of section 4 holds the fields
   of array or class type only, so rule 2 never fires for `Pt`, and the copy of section 5 has no rule. In the model
   `w.pt` is a copy of the default object (`x = 0`); on the JVM it is the object, whose `x` the constructor then sets to
   `v`. The same through a callee that returns the value (`Pt q = id(this); this.x = v; w.pt = q;`) and through one that
   stores it (`setPt(w, this); this.x = v;`, `setPt` being example 13's accept). A static caller shows it with no
   sharing at entry: `static int readBack(Wrap w, int v) { new Pt(v, w); return w.pt.x; }` returns `v` on the JVM and 0 in
   the model, and its written `w` differs too.
2. **A final field is written twice, around a leak** (assembler only; javac, ECJ and kotlinc write a final field once):
   `this.x = 1; w.pt = this; this.x = 2;`: the JVM's `w.pt.x` is 2, the model's 1.
3. **A final field of another instance is written in a constructor of its class** (assembler only): `Pt(Pt o) { o.x = 7; this.x = 0; }`.
   L32 and JVMS §6.5 `putfield` constrain the method (an instance initialization method of the field's class), not the
   receiver; the pinned HotSpot links and runs it (`tools/Fact.java`, `-Xverify:all`). Section 5 takes the store as a
   scalar write through `o` (`writes: [o]`), and a caller that holds the value elsewhere sees the write on the JVM only:
   `static int g(Wrap w, Pt p) { w.pt = p; new Pt(p); return w.pt.x; }` returns 7 on the JVM and `p.x` in the model. The
   manifest also lists a value-class parameter in `writes`, which no sentence of section 8 expects.

The prototype agrees on every point: it accepts the seven constructors and callers, and its own value model differs from
its own heap on 8 to 12 of 12 inputs for each (run `tests/fixtures/review/M4-T3a/run.sh .`). The six JVM facts of
`docs/notes/ownership-m4.md` do not cover a constructor that leaks `this`, and the generator's constructors assign their
fields before they leak (`gen.py`, `gen_ctor`), which is why 4,000 documents did not meet it.

**What the text needs** (the builder's choice; the pins follow the first reading and are regenerated in the next round if
another code or rule is chosen):
- *The receiver of a value-class constructor.* Either (a) extend "Definite assignment" to a value class: `DA` holds every
  field of the receiver's class (all are `final`), rule 2 also covers the receiver as the value of a store (the copy),
  and a store into a field of the receiver after the receiver has left (stored, or passed to any call but as the receiver
  of `this(…)`), on any path, is refused as well, since bytecode may write a final field twice; or (b) refuse every
  leak of the receiver of a value-class constructor before the return. (a) keeps `Pt(int v, Wrap w, long z) { this.x = v; w.pt = this; }`
  accepted, which javac programs do (registering `this` after the fields are set); the fixtures take (a) and
  `NULLABLE_FIELD` (the code of rule 2, whose reason is the same: the copy must not see a field that is not yet its value).
- *A store into a field of a value class whose base is not the receiver of a constructor of that class.* Refused by the
  checker (the fixture says `NULLABLE_FIELD`), or by the lifter if L32 is tightened to link a `final` field's `putfield`
  through `this` only (`UNSUPPORTED_INSN:putfield`); the second is a one-line finding for the owner of `docs/ir-spec.md`,
  and the review of M4-T1a is the place for it. Either way the caller is `UNKNOWN_EXTERNAL`.
- Section 12's bullet "A value class is copied, never moved" lists the three things the exemption rests on; the first
  (L32) is not enough, and the bullet should name the constructor's own writes after a leak and the other-instance write.
- Section 8, `writes`: say that a parameter of a value class is never listed (today it is, in 3).

### Fixtures filed (`tests/fixtures/review/M4-T3a/`; they wait under the architect's line)

| File | Judged methods | Status against the branch |
|---|---|---|
| `ValueCtorLeak.java` (javac, ecj) | 3 constructors `NULLABLE_FIELD`, `readBack` `UNKNOWN_EXTERNAL`; 4 accepts (`id`, `setPt`, `readAfter`, the constructor that leaks after assignment) | **fails**: the text accepts the four, and the model differs from the JVM on each |
| `ValueInitLeak.kt` (kotlinc) | the constructor `NULLABLE_FIELD` | **fails**: the same |
| `ValueCtorOther.asm` (assembler) | 2 constructors `NULLABLE_FIELD`, `g` and `h` `UNKNOWN_EXTERNAL`; `shared` accept | **fails**: the text accepts the four; `writes: [w, p]` for `g` |
| `WriteBackIndex.java` | 5 accepts (the write-back of an argument whose path reads the call's target local: a row read, a move, two levels), `usedAfter` and `callKills` `AMBIGUOUS_PATH` | passes |
| `CtorReceiver.java` | 5 accepts (the `new`'s local after its constructor: a write, a read, a move, a `this(…)` chain then a write), `Box(Cell, int)` `ALIAS_STORE` with a witness, `leakStore` `UNKNOWN_EXTERNAL` | passes |
| `StoreReads.java` | `reads: [a, b]` for `a[0] = b.length` and `a[b.length & 1] = v`; `callSame` `ALIAS_ARGS` with a witness; `callTwo` accept | passes |
| `CtorFields.java` | the three rules of "Definite assignment" and the maybe-null store, one each, and two accepts | passes |
| `Calls.java` | rule 3a and 3b (`interiorWriteX` accept, `interiorWriteBoth` `ALIAS_ARGS`), the component rounds (`evenPair`/`oddPair`, a cycle of three whose write is in the member analysed last, their callers `ALIAS_ARGS`), `fillRec` | passes |
| `Paths.java` | five M3 shapes the text keeps (`moveThenWrite`, `retRow`, `moveTwice`, `may`, `lenRow`) | passes |

`run.sh` also checks that the pinned JVM runs the two assembled constructors (`g = 7`, `h = 2`), that every source
compiles (javac, ECJ, the product's assembler; kotlinc under `--deep`), and that each of the prototype's twenty planted
faults is seen by a fixture that passes (six in the gate, all twenty under `--deep`: `noleak`, `nofieldnull`, `nocallwrite`,
`nocallkill`, `noaliasargs`, `noaliasstore`, `noaliasreturn`, `norewrite`, `nomovewrite`, `nojoin`, `nomaybenull`,
`nokillmove`, `noindexok`, `coverexact`, `nokillassign`, `noctorexit`, `noctorread`, `nowrittenclause`, `daunion`, `nosccfix`).

### Remarks, pinned by accepts, not findings

- **"It writes the whole receiver" (5.1, rule 5).** Read as a write of the bare path `(A(s))`, the covering test of
  section 4 (a path with no step covers every path of its root) would end the `new`'s local at its constructor's call and
  make `t.x = 1` after `new Box(n, n)` AMBIGUOUS_PATH. The examples (11, 19) and the prototype read it as the shapes of
  the constructor's summary; `CtorReceiver.java` pins that. One sentence would settle it ("the call's writes are the
  shapes of the constructor's `W` at the receiver, which cover no path that exists before the object is built").
- **The `store` rows of section 5 list no `alen`.** The value and the index of a scalar store may hold `alen(x)`, a use
  and a read by section 4 and 5.1, as the `assign`, `check.newsize` and `if` rows say in so many words; the prototype
  reads it so, and `StoreReads.java` pins `reads: [a, b]` and `ALIAS_ARGS` for `setLen(a, a)`. A word in the two rows
  keeps two implementers from writing two manifests.
- **"Evaluated after the call" (section 9) and event 1.** The write-back's path may read the local that the call's result
  is assigned to (`int[] t = m[x & 1]; x = fill9(t);`); the model is right only when the path is evaluated before that
  assignment, which section 2's "taken in the caller's state at that moment" and the prototype do. `WriteBackIndex.java`
  pins it for M4-T4b; "before the target of the `assign` is assigned" in section 9 would say it.
- **A `new` whose constructor is never called** (hand-written IR only: the verifier forbids every use of an uninitialized
  object but `dup` and its constructor). The move row stores the default object with its unset fields, and section 2's
  "the rules of section 4 keep an unset field from being read, passed, stored or returned" does not hold for a root
  `A(s)`; the document is outside the claim (section 1), and M4-T1d's module tests over hand-written IR should not
  expect a refusal there. No fixture.

### What was tried that did not break the text

- *Types (question 2).* An open class through every route the text names (a parameter, `this` of an instance method, a
  result, a local of a `new`, a `const null`, a field reached through a path: the holder is open by rule 3), a value class
  with a field of itself or with an owned field (not a value class by the fixed point; open or owned), an inner class's
  `this$0` (its constructor stores a parameter: `ALIAS_STORE`), an interface's default method as a `cha` target (its
  `this` is an interface type: rejected), a record with an array component (owned). The equality row of
  `same-behavior.md` section 2 is met by the fields the class set allows.
- *Paths and covering (question 4).* Two field names in two classes cannot meet at one prefix (the node's class is
  fixed); a call's write with one field step covers a two-step path and not a sibling field; a scalar field write ends
  nothing; `alen` of a field array in an index is stale from the start, as in M3.
- *Constructors (question 5).* `this` through a local copy (the same binding), through a field of a fresh object or of a
  parameter (`ALIAS_STORE` for an owned receiver), as a non-receiver argument of a nested constructor (rule 2), a
  `this(…)` cycle (both constructors diverge; the JVM's `StackOverflowError` is `no_stack_overflow`), a field assigned in
  one arm (the intersection), an unset field read through a copy of `this`. Only the value-class receiver got through.
- *Independence (question 6).* The object and its own array, its own array and the object (both orders), a callee that
  replaces the slot the other argument names, a callee that writes through one and reads through the other with the
  overlap at every depth, interiors of one fresh root with constant and variable indices, a callee that moves a fresh
  array into a parameter and writes it afterwards (`W` has both shapes), a callee whose only read is `check.index` or
  `alen`. Every overlapping case the rule accepts is one the JVM agrees on, and the prototype's planted faults
  `noaliasargs`, `nowrittenclause`, `nocallkill`, `nocallwrite` are each seen by a passing fixture.
- *Components (question 7).* A cycle of three with the write in one member: the fixpoint reaches every member, one round
  does not (`nosccfix` is seen); a rejected member of a component cannot change an accepted member's `R` and `W` (a use
  that becomes unusable is a report, and a bigger `Σ` makes no state `⊥`).
- *The manifest (question 8).* The additions change no M3 manifest; `returns.kind` `fresh` for a constructor, the receiver
  in no list, `closed_world` by the closure, `in_range` after `disjoint`, all as the examples of section 8.
- *Components and codes (question 9).* The table of section 7 matches L31, L34 to L39 and section 7 of the IR, with
  `getstatic` as `UNSUPPORTED_INSN`.
- *Strictness (question 10).* The reading is the promise's (equality for a final class only); the cost is the person's
  question. No fixture.
- *The `Null ⊔ unassigned` join, the dead arm of a `nullcmp`, the third event at a `new` in a loop, the receiver of a
  constructor as a `Null` argument (hand-written IR only).* As in M3; nothing new.

### Gate

`make gate` once, detached and waited for in the foreground, on this branch at `8847b042` (the review set committed), with
the host loaded (load average 28 on the container's four visible cores, from start to end): **FAILED, over budget, 607.4 s
of 600**, every step that finished ok, four cancelled at their budget: `review fixtures: M4-T3a` (this set; cut at 29.7 s,
3.6 CPU s: under load its first budget was the leftover of the Lean build's slot), `M3-D2spike`, `M3-S1` and `evidence
--all`. By the rule of `CLAUDE.md` (a run that fails only over its budget, with every step that finished ok, counts) it is
recorded and not rerun. The set's own run is the evidence for the verdict: `tests/fixtures/review/M4-T3a/run.sh .` on the
same tree, 15.1 CPU s, fails on the three value-class files and nothing else (`--deep`: 23.1 CPU s, kotlinc compiles the
Kotlin file, twenty of twenty faults seen); the gate's log shows the same failures for the part of the set it ran.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
install the achates command                  ok                  0.9    596.7      0.4
achates fixtures lint                        ok                  1.5    594.8      0.8
achates fixtures build                       ok                  5.6    593.2      2.4
achates fixtures list                        ok                  1.7    587.5      1.0
no forbidden keyword in AchatesExec          ok                  0.4    585.7      0.0
mutation runner self-test                    ok                  9.3    585.0      3.7
make check-promise                           ok                  0.0    575.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.5    597.9      0.0
review fixtures: M4-T3a                      OVER BUDGET        30.1     29.7      3.6
review fixtures: M3-D2spike                  OVER BUDGET       163.2    162.9     30.0
gradle build                                 ok                  4.5    594.8      0.7
golden IR and Lean of the fixtures           ok                108.7    417.7     11.8
review fixtures: M1-S1                       ok                 99.9    263.1     38.9     1.00     38.9      25/616ms
review fixtures: M3-S1                       OVER BUDGET        49.2     49.0     10.6
review fixtures: M3-T12                      ok                154.8    418.3     16.6     1.00     16.6      14/321ms
review fixtures: M3-T1c                      ok                 77.7    127.4     24.6     1.00     24.6     34/1338ms
review fixtures: M3-T3b                      ok                116.1    146.4     32.4     1.00     32.4     45/1560ms
review fixtures: M3-T3c                      ok                154.7    308.5     26.6     1.00     26.6      32/736ms
review fixtures: M3-T6                       ok                 96.6    243.4     21.5     1.00     21.5      26/569ms
build of generated code                      ok                156.0    418.9     20.7
conformance --profile quick                  ok                 26.1    153.7      6.4
determinism check (extract, lean twice, cmp) ok                174.5    418.6     20.4
diff --profile quick, fixtures + generated   ok                207.8    262.6     31.6
evidence --all                               OVER BUDGET        55.2     54.5      5.7
coverage rule (achates coverage)             ok                  4.5    585.8      1.4
total                                        FAILED, over budget    607.4    600.0
```

## Round 2 (builder-trusted, 2026-10-05): the receiver of a value class

**Diff range:** `main...M4-T3a` (round 2 is `878f9686..HEAD`: `docs/ownership.md`, `docs/decisions.md` item 12, `docs/notes/ownership-m4.md` sections 2, 4, 5, 10 and 11, and the kit `docs/notes/ownership-m4/`). No fixture, no file of the reviewer's set, no code of `frontend/**` or `lean/**`, no promise file, no row of `docs/fixture-format.md` 6.1, no manifest golden changed; no word of `assumes` and no comparison rule: not a promise change (decision item 12).

**The finding, as taken.** The three fixtures `ValueCtorLeak.java`, `ValueInitLeak.kt` and `ValueCtorOther.asm` pass without an edit to any of them or to the pins: `tests/fixtures/review/M4-T3a/run.sh .` is all ok (15 CPU s) and so is `--deep` (kotlinc compiles `ValueInitLeak.kt`; its twenty planted faults are each seen). The pins' verdicts and codes are the text's now (`NULLABLE_FIELD` for the four constructors, `UNKNOWN_EXTERNAL` for their callers, the leak after assignment accepted).

**What changed in `docs/ownership.md`** (section 4, "The receiver of a value class", is the whole rule; the others follow it):
- *Rule 2 extended:* the receiver of a value-class constructor *leaves* when it is the value of a copy into a slot of a value-class type, or an argument of any call (`this(…)` included); while a field of array or class type is not in `DA` that is `NULLABLE_FIELD`.
- *The flag `L` ("left"), rule 5:* it joins by or; after a leave, a store into a field of the receiver, or a `this(…)` call, is `NULLABLE_FIELD`, on every path (a final field may be written twice). `this(…)` is itself a leave: its callee may have kept the receiver and the verifier lets the caller write a final field after it (`FactsInit.java`, fact 10: 5 on the JVM, 3 in a model that copies at the leak). Not as the review worded the exemption: the receiver of `this(…)` is exempt from rule 2 only.
- *Rule 4:* a store into a field of a value class is accepted only in a constructor of that class through its own receiver, in the checker (the review's second option would have left it to the lifter). So a parameter of a value class is never in `writes` (section 8: the review's last bullet), and the exemption of value-class arguments from the independence rule has its reason (5.1, rule 3).
- Section 3 and section 12 name what the exemption rests on (five things, L32 the first), and the cost: a constructor that calls a method on `this` before its fields are written is rejected.
- The three wording remarks: 5.1 rule 5 (the constructor's writes at the receiver are the shapes of its summary), section 5 (the `store` rows list the `alen`s), section 9 (the write-back's path is evaluated before the result is assigned); section 1 adds that a lifter's `new` is used only by its constructor's call. Example 20 lists the verdicts.

**What was run.** The prototype, with the rules and a generator that writes the leaks (a copy into a holder, a call that returns the receiver, one that stores it, a call on it, at any point among the writes, twice, in a loop, a write to another `Pt`, `this(…)` anywhere) and inputs that share one value-class object between a field of one argument and another argument on every second input (round 1's did neither, which is why 4,000 documents did not meet the finding): 106 hand cases agree (60 accepted methods agree with the heap); 8,000 random documents (two profiles), 281,808 methods, 216,553 accepted, **0 accepted-but-wrong**; 22 of 22 planted faults found, among them `noleft` (rule 5) and `nobase` (rule 4), the two of this round; four new JVM facts (`FactsInit.java`: the verifier refuses `this` stored or passed before its initialization and two initializations on a path, and allows a final-field `putfield` after `this(…)`). The generator found one thing of its own, a `this(…)` after a leak (a second initialization, which the verifier refuses and the IR validator does not); rule 5 refuses it, so the rule does not rest on the verifier there. `make t0` ok (12.8 s); `make gate` once: **ok, 204.1 s of 600** (`docs/notes/ownership-m4.md` section 10, with the table); its `review fixtures: M4-T3a` step ran this set, 28.4 s.

**The reviewer's questions that this round changes** (the numbers of the request above): 3 (value classes: rules 4 and 5 are the answer; look for a route by which the receiver leaves that `L` does not see: the receiver in a field of an object that the constructor builds and then stores, in an argument that is not a `load`, a callee other than `this(…)` that writes it), 5 (constructors: the leave and `this(…)`), 8 (the manifest: `writes` never lists a value-class parameter), 10 (strictness: `this.peek()` before the fields are written is rejected). Everything else is as in round 1.

## Review, round 2 (reviewer, 2026-10-05)

**Verdict: approved.** Four new fixtures, every one of which passes against the branch; the three of round 1 pass unedited;
nothing tried broke the text. The set `tests/fixtures/review/M4-T3a/` is 13 fixtures and 113 judged methods (`run.sh`:
17.6 CPU s, all ok; `--deep`: 28.4 CPU s, kotlinc compiles both Kotlin files, 22 of 22 planted faults seen by a passing
fixture, `noleft` by five fixtures and `nobase` by two).

**The property** is round 1's: for every method the text accepts, the value model of section 2 and the JVM agree on every
execution that satisfies `A` (the result, the written parameters, the unwritten ones, the exception class, the shape rule),
`writes` holds every parameter an execution writes, and two readers write the same manifest. **The judge** is round 1's
driver over the prototype as round 2 left it (`own.py` with rules 4 and 5 and the flag `L`); `tools/judge.py` now adds
the IR's `conv` to the prototype's two interpreters, which had none (the new fixtures cast), and `tools/Facts2.java` loads
the classes that the product's assembler writes for the two new listings under `-Xverify:all` and runs them, so that the
assembler shapes are shown to verify and the JVM's values are on record (`run.sh`, check 3b).

### What was tried against rules 4 and 5 (question 3 as round 2 restated it), and held

- *Routes by which the receiver leaves* (`ValueLeaveRoutes.java`, javac and ECJ): inside a value object that the
  constructor builds and then stores (`Seg s = new Seg(this, this); … h.s = s`: the call is the leave); inside a fresh
  owned holder that is moved afterwards (`Wrap t = new Wrap(); t.pt = this; … h.w = t`: the copy is the leave); a call on
  `this` whose callee only reads (`this.peek()`: a leave, the cost that section 12 names); a copy of the binding
  (`Pt q = this; w.pt = q`). Each with a field written after it is `NULLABLE_FIELD`, and each after the fields is an
  accept whose model agrees with the JVM (`segAfter` = `v + 1`, `holderAfter`, `peekLate` read the object back).
- *The flow of `L`*: a leave in one arm with every write before it on its own path (accept); a leave in one arm and a write
  after the join (reject: `L` joins by or); a loop whose body only leaks (accept); a leave after `this(…)` (accept); and,
  in the assembler, a leave at the bottom of a loop body with a store at its top (reject in the fixpoint's last pass:
  `Pt(int, Wrap, char)` of `ValueFinalWrites.asm`, `loopWrite = 1` on the JVM).
- *Rule 4* (`ValueFinalWrites.asm`): the object the constructor has just made, stored into `w.pt` and then written
  (`freshShared = 4` on the JVM, 0 in a model that copies at the store); the *copy* store into a field of another instance
  (`Seg(Pt a, Seg o) { o.a = a; … }`, which L32 links; `otherSeg` returns `p.x` on the JVM where a model that never writes
  a value-class parameter back returns `s.a.x`). Both are `NULLABLE_FIELD`, their callers `UNKNOWN_EXTERNAL`.
- *`this(…)` as a leave* (`ValueFinalWrites.asm`): `this(v, w, 0); this.y = 5` where the callee stores the receiver into
  `w.pt` (fact 10 of the note: `chainLeak = 5` on the JVM) is `NULLABLE_FIELD`; the chain with nothing after it and the
  callee that leaks after its field are accepts (`chainOk = 3`).
- *Kotlin* (`ValueInitOrder.kt`): a secondary constructor that delegates with `this(…)` and stores the receiver afterwards,
  and a property initializer before the `init` block, are the two accepts beside `ValueInitLeak.kt`.
- *Not a fixture, hand-written IR only:* `Pt(int v) { this(v, this); }`, the receiver as a non-receiver argument of its own
  `this(…)`, is accepted (`DA` has no scalar field, and `L` is set after the statement) and its model would differ from the
  JVM if the callee wrote `this.x` and then read `o.x`; the verifier refuses the document (an `uninitializedThis` cannot be
  an argument: `FactsInit.java`, fact 9b), and section 1 now says that the checker rests on that. The same class as
  round 1's "a `new` whose constructor is never called".
- *The manifest* (question 8): no accept of the set lists a value-class parameter in `writes`; `Pt#peek()I` lists `this` in
  `reads` only; the arguments of value classes are still left out of rule 3 and the prototype's shared inputs (one
  value-class object in a field of one argument and as another) agree with the JVM on every accept.

### One remark, pinned by an accept: section 9 contradicts section 2 on `this(…)` (`CtorChainBefore.asm`)

The verifier lets a constructor write a field of its own class through `this` *before* it calls another constructor of the
class (JVMS §4.10.1.9, a `putfield` on `uninitializedThis`; `docs/ir-spec.md` L32 lifts it "like any other"), and no rule
of the text refuses it: `Box(long n) { this.x = 7; this((int) n); }` with `Box(int n) { this.w = new int[n]; }` is accepted,
and so is `Pt(long v, Wrap w) { this.y = 9; this((int) v, w, (byte) 0); }` whose callee leaks the receiver into `w.pt`.
Section 2 says what the model does: the receiver of `this(…)` hands over "the object so far", and "the callee starts from
the tree it was handed, a default object or the object so far"; the prototype does that, and its model agrees with the JVM
(`boxBefore = 9`, `ptBefore = 18`). Section 9, which M4-T4b reads, says in one bullet the opposite: "*A constructor starts
from a default-initialised object and returns the object that it built.* … the call replaces that root's tree with the
constructor's result." An emitter that follows those words gives `Box(long)` an `x` of 0 and `Pt(long, Wrap)` a `y` of 0
in both the result and `w.pt`. The fixture is `diff+monitor` on all four constructors and both callers, so an emitter that
reads section 9 literally fails it; the builder should make the bullet say what section 2 says (the constructor's Lean
function takes the receiver's tree and starts from it; a `new`'s is the default object), and `docs/naming.md` (M4-T4a)
gives the constructor's function that argument. No compiler of the pinned versions writes a statement before `this(…)`
(JDK 21), so the shape is assembler-only; it is in the lifter's output all the same. Not a rejection: no fixture fails
against the text's model, and no verdict or manifest is touched.

### Fixtures filed this round (`tests/fixtures/review/M4-T3a/`)

| File | Judged methods | Status against the branch |
|---|---|---|
| `ValueLeaveRoutes.java` (javac, ecj) | 13 accepts, 5 constructors `NULLABLE_FIELD`, 2 callers `UNKNOWN_EXTERNAL` | passes |
| `ValueFinalWrites.asm` (assembler) | 4 accepts, 4 constructors `NULLABLE_FIELD`, 4 callers `UNKNOWN_EXTERNAL` | passes; every class verifies, `tools/Facts2.java` |
| `CtorChainBefore.asm` (assembler) | 6 accepts (the remark above) | passes against section 2's model |
| `ValueInitOrder.kt` (kotlinc) | 3 accepts | passes |

Round 1's nine files and their pins are unchanged, and `tools/judge.py` (the `conv` patch), `tools/review_cases.py` (the
four mirrors), `tools/Facts2.java`, `run.sh` (check 3b, `noleft` and `nobase` in both fault lists) and `README.md` changed.
The set is under the gate's 60 CPU s cap alone (17.6 CPU s) and is not in `TIMED_REVIEW_SETS`.

### Gate (round 2)

`make gate` once, detached and waited for in the foreground, on this branch at `e8d021b4` (the round-2 set and the verdict
committed), host load 2 to 13: **ok, total 296.2 s of 600**, exit 0, nothing over budget or cancelled. This set's step:
`review fixtures: M4-T3a` ok, 65.7 s wall, 24.5 CPU s, factor 1.00, under the 60 CPU s cap (`docs/runs/M4.md` is not this
role's file; the table is here and in `STATUS.md`, "Last gate").

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.3    598.3      0.3
achates fixtures lint                        ok                  0.9    597.4      0.7
achates fixtures build                       ok                  2.2    596.4      2.3
achates fixtures list                        ok                  0.8    594.2      0.9
no forbidden keyword in AchatesExec          ok                  0.0    593.3      0.0
mutation runner self-test                    ok                  2.8    593.3      3.8
make check-promise                           ok                  0.0    590.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.7      0.0
gradle build                                 ok                  1.8    597.4      0.7
golden IR and Lean of the fixtures           ok                 66.6    397.7     11.9
make check-roles                             ok                  2.3    330.8      0.5
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 52.6    542.4     38.1     1.00     38.1    185/9437ms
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
review fixtures: M2-T6a                      ok                 33.0    359.2     16.4     1.00     16.4   147/12368ms
review fixtures: M3-D2spike                  ok                 63.1    461.0     33.3     1.00     33.3     94/3256ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 36.3    372.5     19.0     1.00     19.0   158/13503ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 82.5    542.7     16.2     1.00     16.2   267/13700ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.0    328.3      0.0     none      0.0         0/0ms
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 35.6    394.9     24.3     1.00     24.3    128/6662ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 50.2    445.2     31.3     1.00     31.3     87/3321ms
review fixtures: M3-T3c                      ok                 67.3    542.6     26.7     1.00     26.7   244/12832ms
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 44.0    489.5     20.5     1.03     19.8     98/4367ms
review fixtures: M4-T3a                      ok                 65.7    391.3     24.5     1.00     24.5   247/16976ms
build of generated code                      ok                 81.2    542.7     20.9
conformance --profile quick                  ok                 13.4    475.0      6.3
determinism check (extract, lean twice, cmp) ok                 68.3    459.9     19.8
diff --profile quick, fixtures + generated   ok                 88.7    461.3     31.1
evidence --all                               ok                 31.1    336.1     24.2
coverage rule (achates coverage)             ok                  2.2    593.3      1.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
total                                        ok                296.2    600.0
```
