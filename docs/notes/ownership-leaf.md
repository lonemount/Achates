# The leaf rule in `docs/ownership.md`: what it rests on, what was tried against it, and what the next tasks take (M4-T16c)

Builder-trusted, 2026-10-06. M4-T16c amends `docs/ownership.md` for leaf classes (decision "M4-leaf", the person's answer to M4-T3a's optional question). No code of `frontend/` changed: M4-T16d builds the checker's part from the text. This note is the companion of `docs/notes/ownership-m4.md` (M4-T3a's note, which describes the prototype that this task extends) and of `docs/notes/leaf-classes.md` (why the step is sound under `closed_world`). The decision is "M4-T16c" in `docs/decisions.md`.

## 1. What was read

- `docs/promise/*.md` as the person approved them for leaf classes (v2, 2026-10-05; `0fc20c6f`): `assumptions.md` section 1 (*Footprint of p*, *Analysed classes*, *Leaf class*, *Classes that an activation names*), section 2 (the row and the subsection `closed_world`, with its two examples and the chain through a class outside), sections 4 and 5; `same-behavior.md` section 2 (the row for an object of a leaf class) and 3.1; `soundness.md` 3.1, 6.1 (*Rule 4 rests on the lifter alone*) and 7.
- `docs/ir-spec.md` 2.6 and L34 as M4-T16b wrote them (rule 4 of the class set, the analysed classes, a class that cannot be written, the reach of L34's argument).
- `docs/notes/leaf-classes.md`, `docs/notes/ir-spec-leaf.md`, `docs/notes/promise-v2-summary.md`; `plan/M4-tasks.md` (M4-T16c, M4-T16d, M4-F9) and `tests/fixtures/CATALOG.md` for the entries that the leaf rule touches.
- The JVM, for four sentences of the text (section 5 below).

## 2. What the text says now (the places that changed)

| Place of `docs/ownership.md` | Change |
|---|---|
| header, section 0 | the amendment; the leaf rule among what the checker covers; M4-T16d among who builds what; a bullet that lists the promise rows the rule rests on, one by one (v2); the manifest string stays (no member, word, code or token is added) |
| section 1 | the checker relies on the class set's records, which are the lifter's (rule 4): the one place where a *missing* record is read as a fact |
| section 2 | a leaf class's structure has the fields of its record and no others; (C1) says an object of a leaf class is of that class itself on every execution that satisfies `closed_world` |
| section 3 | *final class* and *leaf class* defined; *plain class* = either; rules 1 and 2 take plain classes; rule 3 (open) names what stays open; a paragraph "The leaf rule" with the four facts it rests on, each another component's; the value-type paragraph, the owned-type bullet and the class-flow paragraph read for leaf classes |
| section 6 | `type-classes` and `dispatch` rows and paragraphs; no new `rule:` token |
| section 8 | item 7 of `assumes`: the two M4 triggers, with the smallest set `N` of classes that the activation names; the callees paragraph; a second example manifest (five entries) |
| section 10 | the first row narrowed (a non-final class that no analysed class extends is not waiting); the statics row says that M5 must extend the trigger to static fields of a class type |
| section 11 | the class list; example 13 (`useBase` stays a reject, because `Derived` extends `Base`; `useDerived`, `useTail`, `useAbs`, `useLBoxed`); example 17 (dispatch through a leaf class, `tickAcc`); the new example 21 |
| section 12 | "no non-final class is a type" rewritten; two new bullets to attack (the routes to an activation, and the leaf value class); the `closed_world` bullet extended |

No code `docs/fixture-format.md` 6.1 lacks: every reason of the amendment is a row already (`UNSUPPORTED_TYPE` for an open class, as before). No `rule:` token is added: the leaf condition is `type-classes`, its `closed_world` part is `dispatch`.

## 3. The prototype

`docs/notes/ownership-m4/` (python3 only, writes nothing) now has:
- `own.py`: `Doc.is_leaf` and the type classes of section 3 (a plain class is a final class or a leaf class); `named_classes` and the callee closure for the second trigger; `closed_world` is `has_cha or names_leaf`. Seven planted faults: `leafext` (a record that extends the class is not looked at), `leafsuper` (`super` is not looked at), `nocwfield` (no closure over field types), `nocwctor` (the receiver of a constructor is not counted), `nocwlocal` (the types of locals are not counted), `nocwcallee` (no callees), `nocwdeep` (direct callees only).
- `cases.py`: 13 more classes (`Derived`, `Ctr`, `LPt`, `LWrap`, `Frame`, `Outer`, `Mid`, `Tail`, `Abs`, `LBoxed`, `LNode`, `Acc`, `AccSub`) and 43 more cases (149 in all), the verdicts of example 21 among them. `run_cases.py` reads `cw` and `!cw` at the end of an expectation: the word is there, or it is not.
- `gen.py`: the *leaf profile* (`GEN_PROFILE=leaf`, or `alias,leaf`): each of the five object classes is declared `class` with probability 0.45, and one of those may get an analysed subclass (a record whose `super` it is), which makes it open. The methods are those of the same seed under the default profile, so every difference is the leaf rule's.
- `diffrun.py`, `heap.py`, `model.py`: the heap run gets objects the checker must not take for the class itself. A place of a class that has an analysed subclass sometimes holds an object of that subclass (a record in the document; it makes the class open, so no accepted method has such a place unless a fault is planted). A place of a class of kind `class` that no record extends sometimes holds an object of `cn$Out`, a class outside the analysed classes with the fields of `cn` and one more. The model's tree for an argument is the structure of the *declared* class (`h2t` projects), so a written parameter, a result or a constructed object of a subclass equals no model value, which is the promise's row. A run **meets** an outside object when one is reachable from an argument at entry or is the receiver of a constructor (the first and second bullets of "the objects that the activation meets", `assumptions.md` section 2; no other object of a subclass can come into a document without statics or a `new` of the subclass). The harness then asks one thing of the method: **an accepted method whose run meets an outside object lists `closed_world`**. If it does, the run is outside `A` and only counted (does the model differ or not); if it does not, that is a finding, `UNLISTED`.
- `FactsLeaf.java`: seven JVM facts, run on the pinned JDK (section 5).
- `run.sh`: the profile run after the cases; `run.sh leaf` the seven faults; `faults` the 22 of M4-T3a (unchanged).

## 4. Results

Run on 2026-10-06, python 3.12, in the agent container: 2 min 39 s and 2 min 27 s for the two 4,000-document runs, 1 min 11 s for `run.sh leaf`, 7 min 29 s for `run.sh faults`.

**Cases.** 149 methods, 0 differ (106 of M4-T3a, 43 new).

**The default profile is unchanged.** 300 documents, 8 inputs: 10,485 methods, 8,414 accepted, 39 list `closed_world`, 0 findings: the figures of M4-T3a's final text. With final classes only, the new code lists the word exactly where the old did.

**The leaf profile, on the checker as the text has it** (seeds 1 to 4,000, 10 inputs for each accepted method):

| Profile | Methods | Accepted | List `closed_world` | Name a leaf class | Only by the leaf trigger | Runs that met an outside object | the model also differs | the model agrees | Findings |
|---|---|---|---|---|---|---|---|---|---|
| `leaf` | 140,904 | 97,844 | 52,002 | 51,914 | 51,583 | 182,020 | 58,533 | 123,487 | 0 |
| `alias,leaf` | 140,904 | 91,165 | 47,881 | 47,838 | 47,520 | 164,920 | 56,461 | 108,459 | 0 |

So 189,009 accepted methods ran, 346,940 of their runs met an object of a class outside the analysed classes, every one in a method that lists the word, and in 114,994 of them the model and the JVM differ: the word is what keeps those out of `A`. In the other 231,946 the method read the object or did not touch it (a write to it, or a result or a constructed object that is of the subclass, is a difference by the class clause), so nothing observable differs; the promise's row ("an object of a subclass equals no model value") is stronger than the comparison here, which is why the word is listed for those too and not only where a run differs.

**The planted faults** (`run.sh leaf`, and `run.sh faults` for the old ones):

| Fault | What it does | Cases | 300 documents of the leaf profile |
|---|---|---|---|
| `leafext` | a class that a record extends is taken as a leaf class | 6 differ | 1,047 findings |
| `nocwfield` | the word is not listed through a field type | 2 differ (`frameK`, `outerZ`) | 415 findings |
| `nocwctor` | the word is not listed for a leaf class's constructor | 2 differ (`ctrInit`, `lptInit`) | 1,678 findings |
| `leafsuper` | a class of kind `class` with another `super` is taken as a leaf class | 1 differs (`useTail`) | none |
| `nocwlocal` | the type of a local is not counted | 1 differs (`localNull`) | none |
| `nocwcallee` | no callees in the closure | 3 differ | none |
| `nocwdeep` | direct callees only | 1 differs (`callsInsideDeep`) | none |

The three faults that the brief names are found by the heap run, with objects of a subclass. The other four are found by the cases alone, and the random runs cannot show them. That is not a gap of the harness: it is a property of the rule. An object of a subclass reaches an activation only through a type that some method of it names (section 12 of the text, the routes), so a trigger that is too small *at a place where the type is named elsewhere in the activation* hides nothing that a run can meet: `nocwlocal` and the two callee faults make a manifest lack a word that the promise lists ("no more and no fewer", `assumptions.md` section 4) without a run that the word would have left out. They matter when statics come in (M5: an object read from a static field of a class that only a callee reads), and the cases pin the exact listing meanwhile. `leafsuper` is the same: the model of such a class lacks the inherited fields, which no generated document reads (a constructor of it calls its superclass's with a receiver of the wrong class, which class flow refuses).

The 22 faults of M4-T3a are all found on the default profile with the extended harness (`run.sh faults`: 4 to 1,189 findings each).

## 5. What the JVM says (`FactsLeaf.java`, `java FactsLeaf.java`, Temurin 21.0.12.1)

```
1. f(x, x) with `a.v = 1; b.v = 2`: x.v=2  (one object: the write through b is seen through a)
2. new Cell() while Tagged, D and E are loaded: class=Cell  madeBy=FactsLeaf$Cell
3. put(new Tagged(), 1): v=1 tag=0 class=Tagged (a model with Cell's fields alone has no value equal to it: ...)
4. new Tagged(): Cell's constructor saw madeBy=FactsLeaf$Tagged  (the activation of Cell.<init> meets a subclass object: the constructor names the leaf class)
5. read(new Cell()) = 0, read(new Tagged()) = 100  (invokevirtual selects the receiver's class's method)
6. put(new E(), 2): v=2 instanceof Cell=true class=E  (an E is an instance of D, which is outside: ...)
7. Cell up = new Tagged(): true  (no check at the assignment: only closed_world keeps it out of A)
```
- 1 is why a leaf class's object is in the footprint (the example of `assumptions.md` section 1): two arguments that are one object differ from two that are equal.
- 2 is the sentence "a `new` of the class makes exactly that class".
- 3 and 4 are the promise's example (`put(new Tagged(), 1)`) and the constructor case: the constructor of a leaf class is run by a subclass's `super(…)` on a subclass object, so the constructor's activation meets one, and the receiver of a constructor counts as a class that the activation names.
- 5 is case 1 of the word (a call that class-hierarchy analysis resolved), which v1 had.
- 6 is *A chain through a class outside*.
- 7 shows that nothing at an assignment keeps a subclass object out of a place of the leaf class: the promise's word is the only thing that does.

## 6. What the runs do not show

- **Rule 4's records.** Every document of the prototype is hand-made, so the records are right by construction. The one dependence on the lifter is that every analysed subclass of a member of kind `class` has a record (`docs/ir-spec.md` 2.6). The validator cannot see a record that is missing (it reads no class file), and `soundness.md` 6.1 names it as the lifter's. M4-T2a's step 1 builds it, with a module test for each way to lose one; this task cannot test it.
- **A subclass that overrides.** The objects of `cn$Out` have the fields of `cn` and no override. Case 1 (a class outside that overrides a target) is v1's and is not touched by this task; for leaf classes the word is listed for any method that names the class, so an override would only add a run that the word already leaves out.
- **The kit's own comparison is weaker than the row.** It compares the written parameters, the result and the constructed object. A subclass object that is only read, or not touched, gives no difference (section 4, 231,946 runs). The text relies on the row and on the word, not on this comparison.
- **No static fields.** The routes of section 12 end at the lifter's refusal of `getstatic` until M5.

## 7. For the next tasks

**M4-T16d** (`frontend/own`). From the text, no more:
- **The type classes.** The class condition of value and owned classes becomes "a plain class": kind `final` with `super` `Object` or `Record`, or a leaf class. A leaf class needs the *whole* list of records of the document: a record that no method names can make a class open (section 3). `Doc.is_leaf` of the prototype is eleven lines.
- **`closed_world`.** The second trigger, in the place where M4-T2b computes the word, over the same closure of `callees` as the first. The set `N` of section 8, item 7: the types of the parameters (`this` included; the receiver of a constructor too, though it is in no list of the manifest), of the result and of the locals; the class of each `new`; the class of the method itself when it is an instance method or a constructor (it adds nothing to the parameters in the IR, since `this` is one, and costs nothing); and the closure over the field types. A `const`'s type is not counted. `nocwctor`, `nocwfield`, `nocwlocal`, `nocwcallee` and `nocwdeep` are the faults to plant in module tests; the cases `ctrInit`, `lptInit`, `frameK`, `outerZ`, `localNull`, `callsInside` and `callsInsideDeep` are the examples to read.
- **The word once.** A method with a `cha` call and a leaf class lists it once, in its place (item 7 of the list).
- **Nothing else changes** in sections 4 and 5: a leaf value class takes rules 4 and 5 of section 4 as a final one does.

**M4-F9** (the test writer; its entries are the catalog's). The verdicts that the text gives, by the constructs of the task: a mutable class that is not final with no subclass in the fixture, as a parameter, as `this`, built by its constructor: ACCEPT, `closed_world` in the manifest (`OwnTypeLeafCtor`, `OwnDispatchLeaf`, `CallLeaf`); the same class with only `final` primitive fields, as a parameter and as a result: ACCEPT, `returns` `value` (`OwnTypeLeafValue`); a method of it that is neither private nor final: `dispatch` `cha`, and a `final` one: `exact`, and in both the word is listed (`OwnDispatchFinalMethod`); a final class with a field of such a class's type, passed to a method that reads another field: ACCEPT, `closed_world` (`OwnTypeLeafField`); the same class with a subclass in the fixture that no part names, as a parameter: REJECT `UNSUPPORTED_TYPE:L<class>;` (`OwnTypeLeafExtended`, and `OwnTypeNonFinal` if its fixture has a subclass). The catalog's `OwnDispatchCha` (a non-final class with one subclass that does not override) is a REJECT: the class has a subclass, so it is open (example 17, `tickAcc`).

**M4-T7b** (the scan). The scan's `closed_world` for leaf classes reads the same index as the lifter and the same trigger; section 8, item 7 is the text.

**M5.** A static field of a class type is an object that the activation meets: the trigger must name its class (section 10).

## 8. For the reviewer

The adversarial question of the task: an accepted method whose activation meets an object of a subclass of a leaf class, outside the analysed classes, without `closed_world` in its manifest. Section 12 of the text lists the routes by which such an object reaches an activation and the type that names the class on each; the three that a run can show are planted (`nocwctor`, `nocwfield`, `leafext`). The attack that this task cannot make is on the lifter's records (section 6 above).
