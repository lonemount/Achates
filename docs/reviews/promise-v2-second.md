# Promise package v2, second opinion (M4-T16a, round 1)

The second-opinion step of M4-T16a (`plan/M4-tasks.md`): role `promise-second-opinion`, which runs the reviewer prompt on opus (`agents/models.toml`), 2026-10-05. Branch `M4-T16a` at `75b70e87`. This step neither approves nor rejects: the person decides.

**Round 2:** this step's quick check of the revision (`274a8473`) is in `docs/reviews/promise-v2-second-r2.md`. It finds S1 to S6 closed by the text. S4 depends on M4-T16b and M4-T2a's step 1, and S5 on M4-T15b; none of the three is merged yet.

**Read:**
- `git diff main...HEAD -- docs/promise/`, and the three changed files in full;
- `docs/notes/promise-v2-summary.md`, `docs/notes/leaf-classes.md` and decision "M4-T16a";
- `plan/M4-tasks.md`: M4-T16a, M4-T16b and M4-T15a;
- `git show M4-T1a:docs/ir-spec.md`: section 1, 2.3, 2.6, section 4 ("Faithful"), L22, L32, L34, L36 and 7.1;
- `git show M4-T3a:docs/ownership.md`: sections 2, 3, 5.1 and 8;
- `docs/fixture-format.md` 6.3, 8 and 9.1, and `docs/value-format.md` section 5;
- PLAN §7, §9, §11.7 and §13.

**Independence.** I did not open `docs/reviews/promise-v2.md` or any review of v1. Every session reads `git log` at its start, so I did see the subject line of the first review's commit (`75b70e87`), which sums up its F1 and F2 in one line. Two findings below cover some of the same ground: S4 (which classes are read) and S5 (the leaf row's class test). Each of the two says so, and each rests on its own scenario. After this review was written, I read the reviewer step's line in `STATUS.md`, to add this step's line below it. Nothing here changed after that.

## Summary

| # | Where | Finding | Weight |
|---|---|---|---|
| S1 | `assumptions.md` §1, Footprint, *Why leaf classes are here* | the example is false: `disjoint(a, b)` already fails on it | fix before approval |
| S2 | case 2's last sentence; the leaf row of `same-behavior.md`; `soundness.md` 3.1 (both lists) and §7 | the chain E → D (outside) → C: four places say less than case 2, and one ("only where") says the opposite | fix before approval |
| S3 | `soundness.md` 6.1, the lifter's row | v2 calls a missing record "a mistake of trusted code", but no row trusts the lifter for the class set's completeness | fix before approval |
| S4 | `assumptions.md` §1, *Analysed classes* | the list leaves out the classes read for records and fields, and "the classes that class-hierarchy analysis read" is empty in a run with no virtual call | fix before approval |
| S5 | `assumptions.md` §5; the leaf row | nothing implements the row's "class is `C` itself" in the value format, and a `gen` hook can pass the method a subclass object: the run then passes, where §5 says "never a pass" | route (M4-T15a or the fixture format), and one sentence in §5 |
| S6 | the opening line of the three files | each clause of the DRAFT v2 line becomes false at the approval, and only another approval can change it | fix before approval |

S1 to S4 and S6 are text changes in the three files, one round. S5 is mostly a routing.

## S1. The footprint example does not show what it says

`assumptions.md` §1, "Footprint", *Why leaf classes are here*. The summary (row 1) and `docs/notes/leaf-classes.md` §3 use the same example:

> Take `class L { int[] w; }`, a leaf class, and `static void f(L a, L b) { a.w[0] = 1; b.w[0] = 2; }`. If the footprints held no `L`, two arguments that are one `L` would satisfy `disjoint(a, b)`, `unshared(a)` and `unshared(b)`.

They would not. Let `a` and `b` be one object `o`, and let `o.w` be the array `arr` (`nonnull(a)` makes it non-null). `arr` is reachable from `a` and from `b`, and its type, a primitive array, is an owned mutable type. So `arr` is in fp(a) and in fp(b), whatever the footprint says of `L`, and `disjoint(a, b)` fails. The execution is outside A with the change or without it, so the example shows nothing.

The change is still needed, but the example needs a scalar field:

```java
class L { int v; }                                  // a leaf class
static void f(L a, L b) { a.v = 1; b.v = 2; }
```

Let `a` and `b` be one `L`. With no `L` in any footprint, fp(a) and fp(b) are empty, so `disjoint(a, b)`, `unshared(a)` and `unshared(b)` hold. The JVM leaves `a.v` at 2, and the model, which has two copies, gives `a' = {v = 1}`. The shape rule (`same-behavior.md` 3.1, item 4(a)) also speaks of footprints, so it sees nothing either.

Why it matters: a reader can refute this example in two lines, and an approved example that is false weakens the rest of the text. A reader may also take from it that `disjoint` does not look through a field of an object outside the footprint, but it does.

## S2. The chain through an outside class: four places say less than case 2, and one says the opposite

Case 2 speaks of "an *instance* of a class outside the analysed classes that is a subclass … of a leaf class". *A chain through a class outside* says why. Take an analysed class `E` whose superclass `D` is outside and extends `Cell`: an object of `E` is an instance of `D`. Section 1's *Leaf class* is careful too: "no analysed class extends a leaf class, directly or through other analysed classes".

Five places drop the qualifier:
1. The last sentence of case 2: "an analysed subclass would make the class no leaf class (section 1)". `E` is an analysed subclass of `Cell`, and `Cell` stays a leaf class: `E` has no record, since its `super`, `D`, is not a member of the class set.
2. The leaf row of `same-behavior.md`: "`closed_world` puts outside A every execution in which the activation meets an object of such a subclass outside the analysed classes …; an analysed subclass makes `C` no leaf class". The first half misses `E`, and the second half is false for `E`.
3. `soundness.md` 3.1, *Where A is narrower*: "meets an object of a class outside the analysed classes that extends, directly or not, a leaf class". An object of `E` is not of a class outside.
4. `soundness.md` 3.1, *Where A is wider*: "The word excludes one **only** where the receiver … is of such a class or inherits from one, and, for a leaf class, where the activation meets an object of a subclass outside the analysed classes." This contradicts case 2.
5. `soundness.md` §7, *What no run exercises*: "an object that the activation meets, of a class outside the analysed classes that … extends a leaf class".

*Scenario.*
- The classes:
  - in `app.jar`: `class Cell { int v; }`, `final class Fix { static void put(Cell c, int x) { c.v = x; } }` and `final class E extends D {}`;
  - in `plugin.jar`: `class D extends Cell {}`.
- Achates is given `app.jar` only, and reads `Cell`, `Fix` and `E`.
- `E` names `D` as its `super`, and `D` is not a member of the class set, so `E` gets no record. `Cell` is then a leaf class, and the checker accepts `put` with `closed_world`.
- The run: `put(new E(), 1)`, with both jars.

The two texts then disagree:
- *By case 2,* the object is an instance of `D`, which is outside and extends `Cell`. The execution is outside A.
- *By `soundness.md` 3.1* ("only where … an object of a subclass outside the analysed classes"), `E` is analysed, so the word does not exclude the execution: it is inside A. The JVM object then equals no model value (the leaf row), so the execution is a counterexample.

`soundness.md` takes its words from `assumptions.md`, so case 2 should win. But the person approves both texts, and triage would read 3.1 first when sorting a run.

*Fix.*
- Items 2 to 5: write "an instance of a class outside the analysed classes that extends …".
- Items 1 and 2: replace "an analysed subclass would make the class no leaf class" with what section 1 says. An analysed class below `C` whose superclasses up to `C` are all analysed would make `C` no leaf class. One below a class outside is an instance of that class (*A chain through a class outside*).

## S3. No row of the trusted base covers the records that v2 relies on

v2 makes the *absence* of a record into a fact that the checker accepts on: `C` is a leaf class when no record names it as `super`. Section 1 says that a record the lifter leaves out "is a mistake of trusted code (`soundness.md` section 6)".

But `soundness.md` 6.1 trusts the lifter for one thing: "an IR that means what the bytecode means (`docs/ir-spec.md`, "Faithful")". "Faithful" (on `M4-T1a`) is about methods. For every argument, "each class parameter `null` or any object of its class or a subclass", the outcome of the IR method is the outcome of the bytecode. Rule 4 is about which *other* classes exist. "Faithful" names the `cha` call, so class-hierarchy analysis is covered. Rule 4 is not.

*Scenario.* Achates reads `class Tagged extends Cell`, and the lifter drops its record. Then no row of 6.1 is broken:
- *The lifter.* The IR of `put` still means what its bytecode means: "Faithful" lets `c` be an object of a subclass, and `c.v = x` is right for it.
- *The checker* followed the rules on the document it was given. 6.1 trusts it for "an ACCEPT only where the rules of `docs/ownership.md` hold".
- *`frontend/ir`* handed on what it was given.

So §8 sorts the counterexample `put(new Tagged(), 1)` as "a gap in the words". That calls for a change to the promise, not a fix in the lifter.

Before v2, a missing record could only make the checker refuse: a class with no record is unknown, and an unknown class is open. v2 is the first place where a missing record makes the checker accept more. So the row belongs in this round.

*Fix.* In 6.1, add to the lifter's "Trusted for": "…; and the class records of `docs/ir-spec.md` 2.6, among them a record for every analysed class that extends a member of kind `class` (rule 4), which the checker reads as 'no analysed class extends it'". The IR validator reads no class file, so it cannot check rule 4. Section 6.4 could say so where it lists what checks what: for the project's own programs, only the golden IR and the verdict fixtures see rule 4.

## S4. "Analysed classes": the list is short, and one of its sets can be empty

`assumptions.md` §1:

> The classes whose class files Achates read to make the model: the classes of the entries and of their callees (7.1), and from M4 the classes that class-hierarchy analysis read (L34). The search for the subclasses of a class (… rule 4 …) reads the same classes.

The leaf case now rests on this list, and two readings of it matter.
1. *It leaves out the classes read for records and fields.* Take the `put` of S2 (`Fix#put(LCell;I)V`):
   - The run set is {`Fix#put`}, so "the classes of the entries and of their callees" is {`Fix`}.
   - `put` has no virtual call, so class-hierarchy analysis adds nothing.
   - So by the list, `Cell` is not an analysed class, although the lifter read `Cell.class` for its record (2.6) and for `putfield Cell.v` (L32).

   Then standing condition 1, "The classes the code names", fails on every execution of `put`. Resolving `Cell` must give "an analysed class, a class of the JDK, or a class of the Kotlin standard library", and `Cell` is none of these. A cannot be satisfied, and the claim says nothing about `put`. No one means that, but it is what the list says. IR 2.6 reads "analysed class" as any class that the lifter read, and it cites this list as its source.
2. *"The classes that class-hierarchy analysis read" is a set of one run.* L34 reads class files when it resolves a call that is not exact. `put` has no such call, so in that run class-hierarchy analysis read nothing, and "the search … reads the same classes" reads nothing too.
   - Then `class Tagged extends Cell` in the same build is not an analysed class, `Cell` is a leaf class, and the checker accepts `put`.
   - That is still sound: case 2 puts every run that meets a `Tagged` outside A. But it switches off the safeguard that *A mistake stays visible* relies on.
   - It would also give an ACCEPT to M4-F9's planned `OwnTypeLeafExtended` (a non-final class that a class of the fixture extends), whose expected verdict is REJECT.

   M4-T2a's step 1 plans "the same index" for both, which is the intended reading. The promise should say so.

This finding covers some of the same ground as the first review's F1, as its commit subject states it: which classes the search reads. The two consequences above are this review's own.

*Fix.* Define the term as: the classes, other than platform classes, whose class files Achates read for the IR document by any rule of `docs/ir-spec.md`. That is:
- the classes of the entries and of their callees;
- the classes of the class set (2.6);
- from M4, the classes that L34 and rule 4 read, which both read whether or not the method has a call that needs class-hierarchy analysis.

## S5. Nothing implements the leaf row's class test, and a `gen` hook can need it

The leaf row says "the object's class is `C` itself", and that an object of a subclass "equals no model value". `assumptions.md` §5 argues that no run meets a subclass, so the clause never applies in a test. It closes with: "An execution can still break a run condition … The run reports a mismatch to investigate, never a pass."

Two facts break that:
- *The value format has no class.* `docs/value-format.md` section 5 (open, M4) says: "Class name given by the descriptor, so not repeated in the value." M4-T15a's brief says that "an object of a class of kind `class` is coded as one of kind `final` with the same fields". So the JVM runner writes a subclass object as `C`'s fields, and the comparator finds it equal.
- *A `gen` hook can return a subclass object.* `docs/fixture-format.md` 9.1 lets a fixture's `gen` hook return any fresh non-null object of the declared type, and double-brace initialisation is a common way to write one:

  ```java
  class Cell { int v; int[] w;
    static Cell gen(int seed) { return new Cell() {{ v = seed; w = new int[4]; }}; } }   // Cell$1 extends Cell
  ```

What happens then depends on the search for subclasses:
- *If it reads `Cell$1`,* `Cell` is no leaf class, and the fixture finds out from its verdict.
- *If it does not* (S4), `Cell$1` is outside. Every run of `put(Cell, int)` meets it, so each run is outside A by case 2. Yet each run **passes**: after the call the value of `c` is `{v = x, w = […]}`, which is equal by `C`'s fields.
- *A hidden class* that a `gen` hook defines (contrived, but nothing forbids it) is outside in every reading, and its runs pass the same way.

So for case 2, §5's "never a pass" does not hold as the tests stand. This is a gap in the evidence, not in the claim. But this file says that the leaf row governs the value format, and the value format does not implement the row.

This covers some of the same ground as F2 in the first review's commit subject (that the class test is untestable). The point here is that such runs pass, and where the subclass object comes from.

*Fix (a routing, and one sentence).* Either of these:
- M4-T15a: the JVM runner compares `getClass()` with the declared class for each object of a leaf class that it encodes: a written argument, the result, or a field at any depth. On a difference it writes a `fail` code (a new code, such as `subclass`).
- `docs/fixture-format.md` 9.1: `gen` must return an object of `C` itself, and the harness checks it.

Then the bullet in §5 can say which of the two holds.

## S6. The DRAFT v2 line becomes false at the approval

Each of the three files opens with this line:

> **DRAFT v2** (…). Until the person approves this draft, v1 on `main` is the promise, this text promises nothing that v1 does not, and `make check-promise` fails on this file.

`make approve-promise` locks these bytes. From then on, every part of the line is false:
- "DRAFT";
- "v1 on `main` is the promise";
- "this text promises nothing that v1 does not";
- "`make check-promise` fails on this file".

Only another approval can change the line (PLAN §11.7). v1 has the same defect: "Until then the gate only warns, and nothing here is promised yet" has been on `main` since 2026-10-04. v2 replaces that stale sentence with another one.

*Scenario.* After `ops/finish M4-T16a`, a user reads `docs/promise/assumptions.md` on `main` and finds "this text promises nothing that v1 does not". v1 refuses every method that names a non-final class, so the user concludes that leaf classes are not promised.

*Fix.* Write a line that is true both before and after the approval. PLAN §11.7's "marked DRAFT in the file" still allows one, for example: "Version 2 (M4-T16a, …; decision "M4-leaf"). It is a draft until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v1, approved on 2026-10-04, is the promise." Drop "promises nothing that v1 does not" and "fails on this file", which speak only of the draft's state.

## Smaller points

- *"v1 implies case 1"* (summary §4; decision "M4-T16a", items 4 and 8). The implication needs v1's "loaded" to cover a hidden class, and the draft itself doubts that: case 3 says "created" for that reason. On the draft's reading, a hidden receiver class that overrides the target satisfies v1's case and fails case 1. No M4 execution can tell the two apart: under v1 the IR type of a `cha` call's receiver is a final class, and an object of a hidden class cannot be passed for it. So nothing is lost, but the summary should give that reason rather than the implication.
- *Two senses of "analysed class".* Section 1 now says that "`closed_world` says which classes of a run are the analysed classes", by loader, name and bytes. In that sense, the second bullet of standing condition 1 ("for each analysed class that the activation uses, the JVM runs the bytes that Achates read") holds by definition, and its third bullet does the work. A `p.Cell` with other bytes is still excluded, by the third bullet. Say which sense standing condition 1 uses.
- *"Of an owned mutable type"* (Footprint). For an object of a subclass of a leaf class `L`, this can be read as "an instance of `L`" or as "of class `L` itself". The reading decides only whether a lifter mistake shows on a run with two arguments. The leaf row shows the mistake on any run with one argument, so either reading is safe. "Whose class is" would settle the question.

## Promises that the checks of PLAN §9 cannot test

- Cases 1 and 2 of `closed_world`. The person accepted this (answer 3), and `soundness.md` §7 says so.
- *Which classes of a run are outside.* Each case (another loader, other bytes, a hidden class) needs more than the one fresh loader that every run uses. §7 already lists "a second loader".
- The leaf row's class test: nothing implements it (S5).
- The completeness of rule 4: only the verdict fixtures and the golden IR see it, and only for a subclass in the fixture's own build (S3, S4).

## What I tried that held

- *A leaf object seen only through a field* (`final class H { L l; int n; }`, `setN(H h)`, with `h.l` an object of a subclass). The field closure names `L`, and the object is met because it is reachable from an argument. Excluded.
- *A constructor under `super(…)`*, and a `this(…)` chain inside `C`'s constructors that a subclass's `super()` reaches. The constructor meets the object being built. Excluded.
- *A callee meets the object*, which the caller allocated or which is reachable from an argument. The activation includes the callees, and the objects that a callee has at its entry are objects that the caller met. The caller's word covers them, as `docs/ownership.md` 5.1 needs.
- *A subclass object of a leaf class that the activation does not name.* The activation could meet one only in a place whose IR type is `L`, or a class between `L` and the object's class. Such a class is no IR type, and interfaces and `Object` are refused types. So limiting case 2 to the leaf classes that the activation names loses nothing.
- *G1 and G2 in M4.* With final and leaf receivers only, and case 2, the receiver's class is a concrete analysed class whose selection L34 computed. That also holds for an `invokeinterface` whose target is a default method of an interface. I agree that both gaps are unreachable in M4.
- *A default method overridden by an outside subinterface*, implemented by an outside subclass of a leaf class. Case 2 excludes the receiver before the question of "overrides" for interfaces arises.
- *A package-private target, and an outside subclass in another run-time package that declares the same method.* The method does not override the target (JVMS §5.4.5), so selection gives the target. Case 1 need not exclude it, and it does not.
- *A Java `sealed` class that is not abstract.* Its kind is `class`. Each permitted subclass is analysed (so the class is no leaf) or outside (case 2). `PermittedSubclasses` only narrows which subclasses can exist.
- *An enum whose constants have bodies.* Its kind is `class`, but its `super` is `java.lang.Enum`, so it is no leaf class.
- *Another loader, other bytes, or a multi-release jar's versioned entry.* Each is outside by the new bullet, and standing condition 1 excludes it as well.
- *A write from outside that stores a subclass object into an argument during the activation.* Point 3 of `unshared(p)` requires such a write to be ordered with the activation: before the entry or after it.
- *A leaf value class shared between two arguments.* This is harmless, as for a final value class. An outside subclass that adds a mutable field is met, and excluded.
- *The list rule is a fact of the IR.* Every input of "the classes that an activation names" is in the document: 2.3, rules 1 and 3 of 2.6, and the callee bodies of the closure.
- *No new word, and no standing condition changed.* The diff touches three files; `licenses.md` and `proof-templates.md` are unchanged.
