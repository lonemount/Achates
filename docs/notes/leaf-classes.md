# Leaf classes in M4: why the middle step is sound under `closed_world`, and what it touches (M4-leaf)

Architect, 2026-10-05, for decision "M4-leaf". The person answered M4-T3a's optional question (`git show M4-T3a:docs/notes/ownership-m4.md`, section 9): take the middle step in M4. A class that is not final is a type when no analysed class extends it, under `closed_world` (no class outside the analysed classes extends it). Inheritance, abstract classes and `super` calls stay refused. The person asked for a stop before planning if the step were unsound or needed more than `closed_world`. This note gives the reasoning behind the plan, which is in `plan/M4-tasks.md` (task 16, M4-F9).

**Revised at M4-T16a** (2026-10-05, the person's answers to the first draft of promise v2). The note argues for the coarse form, in which a subclass outside the analysed classes may not be loaded at all. v2 takes the fine form: no object that the activation meets is an instance of such a subclass. Section 2's point 1 then needs to hold only for those objects, and "loaded" is no longer the question for the leaf case. Read `docs/notes/promise-v2-summary.md`, sections 5 and 6. **Round 2** (after the two reviews): from M4 the analysed classes are every class on the class path given to Achates, whatever the entries, so section 4's "the set that L34's class-hierarchy analysis reads" is that set; and section 3's footprint example is corrected (`docs/notes/promise-v2-revision.md`).

Read for it:
- `docs/promise/*.md` (v1, approved 2026-10-04);
- `git show M4-T1a:docs/ir-spec.md` (`54ccbb05`): 2.6, L30 to L34, 7.1, 10c (V-CLS-1, V-CLS-2), and section 4, "Faithful";
- `git show M4-T3a:docs/ownership.md` (`f2b6caf4`): sections 0, 2, 3, 8, 10, 11 (example 13, `useBase`; example 17) and 12;
- `git show M4-T3a:docs/notes/ownership-m4.md`, sections 3, 7 and 9;
- `tests/fixtures/CATALOG.md` §1.13, §3.9, §3.10 and §4;
- `plan/M4-tasks.md`, PLAN §3.1, §7 and §13.

## 1. Words

- A **leaf class** is a class whose record has `kind` `class` (neither final, abstract nor an interface), whose `super` is `java.lang.Object`, and that no analysed class names as its superclass. The checker reads that last fact from the document (section 4).
- The **widened `closed_world`** adds a third case to the word's two. No class outside the analysed classes that is a subclass of a leaf class, directly or not, is loaded before or during the activation.

## 2. Why the step is sound under `closed_world`

Take an execution that satisfies the widened word, and a leaf class `C`.
1. **Every object that is an instance of `C` has the class `C` itself.** An object of class `D` exists only once `D` is loaded. No analysed class extends `C`: the lifter puts every analysed subclass into the document (section 4), and the checker refuses `C` when one is there. A subclass outside the analysed classes, directly or not, is not loaded, by the word. Neither is an analysed class `E` whose superclass `D` is outside the analysed classes and extends `C`: loading `E` loads `D` (JVMS §5.3.5), and `D` is excluded.
2. **So `C` behaves as a final class does,** for every fact the checker and the model use:
   - *its fields* are its own: its superclass is `Object`;
   - *a call* `invokevirtual C.m` with `m` neither private nor final gets `dispatch` `cha`, with the target `C.m` (L34, step 2: the concrete analysed classes below `C` are `C` alone). The selection for an object of class `C` is `C.m` (JVMS §5.4.6). `closed_world` is listed for it already;
   - *a constructor* `C.<init>` is entered on an object of class `C`. Only a subclass's constructor reaches it on another object, through `super(…)`;
   - *a value class* that is a leaf is immutable. Its fields are `final`, and L32 links a `putfield` of a `final` field only in a constructor of its declaring class;
   - *equality* field by field and the *forest* of owned objects are those of one class with one layout.
3. **The class-flow rule** of `docs/ownership.md` section 3 still holds: between two classes that are not open, neither is a subclass of the other, since the superclass of each is `Object` or `Record`.

**A mistake of the lifter must stay visible.** The word speaks of classes *outside* the analysed classes. Suppose the lifter misses an analysed subclass `D` of `C` (rule 4 of section 4 not met). Then `C` passes as a leaf, an execution that passes a `D` still satisfies the word, and the model, which reads a `C`, can differ from the JVM: that is a counterexample to the claim. This is what the promise asks of a mistake in trusted code (`assumptions.md`, `unshared(p)`, "Why points 1 and 2 hold at a fixed moment"). A stronger word, "no class other than `C` is a subclass of `C`", would put that execution outside A and hide the mistake. The draft keeps "outside the analysed classes".

No other assumption is needed. The step does not need more than `closed_world` as an assumption: no new word, no new standing condition. It does need the existing definitions to reach the same classes (section 3).

## 3. What the promise revision touches

The person named two places: `closed_world` in `assumptions.md`, and the object row of `same-behavior.md` section 2. Five more lines of the same change are needed. None of them is a new assumption.

| File and place | Change | Why it is needed |
|---|---|---|
| `assumptions.md` section 1, "Footprint" | the owned mutable types take in a leaf class with mutable fields, as they take in a final class | **Required for soundness.** Without it an object of such a class is in no footprint. Take `class L { int v; }` with no subclass and `static void f(L a, L b) { a.v = 1; b.v = 2; }`. Two arguments that are one `L` satisfy `disjoint(a, b)` and `unshared`, since neither footprint holds an `L`. The JVM leaves `a.v` at 2, and the model's two copies leave 1. (Corrected at M4-T16a, round 2: this note first had `class L { int[] w; }`, which does not show it, since the array is in both footprints and `disjoint(a, b)` fails anyway; `docs/reviews/promise-v2-second.md`, S1.) The shape rule (`same-behavior.md` 3.1, item 4) and the monitor would not see it either |
| `assumptions.md` section 1, a term for the leaf class; "Analysed classes", if the search for subclasses is not already what class-hierarchy analysis read | defined | the word and the row name it |
| `assumptions.md` section 2, `closed_world` | the third case, with an example | the person's item |
| `assumptions.md` section 2 ("Listed for") and section 4 | when a manifest lists it: an activation that can hold or compare an object of a leaf class | Changing when a manifest lists a word is a promise change (the file's opening list). The rule must reach every leaf object that the model relies on. That includes one reached only through a field type: `final class H { L l; int n; }` and `static void setN(H h) { h.n = 1; }` write `h`, and `h.l` is compared after the call. It includes the receiver of a leaf class's constructor (`super(…)` above). It includes the callees, as for a `cha` call. Section 4's sentence "three facts that the checker computes" becomes four |
| `assumptions.md` section 5 | how the tests meet it: the input builder makes an object of the class itself; the fresh loader loads only analysed classes | so a run never meets a subclass |
| `same-behavior.md` section 2 | a row for an object of a leaf class | the person's item. An object of a subclass equals no model value; the word puts that execution outside A |
| `soundness.md` 3.1, "Where A is narrower than PLAN's list" | a bullet: `closed_world` also excludes subclasses of leaf classes outside the analysed classes | PLAN §13 says "the closed-world dispatch assumption". The word now speaks of more than dispatch. A may be narrower than PLAN's list, as for `nonnull(p)`'s second part, so PLAN §13 needs no edit; the table row stays |

**Points for the draft to settle, with its two reviews:**
- *"Loaded".* A hidden class (`MethodHandles.Lookup.defineHiddenClass`) can extend a non-final class that it can access, and JVMS §5.3 may not call its creation "loading". The approved word has the same gap for an override of a `cha` target. The draft should say "loaded or created" if the JVMS text leaves any doubt.
- *Other bytes under an analysed name.* A class with an analysed class's name and other bytes, in another loader or a later version, that extends `C`. Standing condition 1 ("the JVM runs the bytes that Achates read" for each analysed class "that the activation uses") may or may not reach a class whose object the activation only holds. The draft should say which text covers it.
- *The cost, for the summary.* Frameworks that subclass at run time (CGLIB proxies, mocking libraries, Kotlin's all-open plugin with Spring) make executions outside A.

## 4. The IR: the checker reads the document alone

The checker reads the IR and no class file (`docs/ir-spec.md` 2.6, "Nobody reads a class file again after the lifter"). The class set of 2.6 holds a member's superclasses and field types, not its subclasses. So the document must show whether an analysed class extends a member. Two forms were weighed:
- **a rule 4 of the class set** (chosen): the set holds each analysed class whose `super` is a member that is an object class of kind `class`. A record then names `C` as its `super` exactly when an analysed class extends `C` directly. Indirect subclasses need no record: the direct one already makes `C` open. No member is added, so no record's bytes change.
  - *The examples of M4-T1a's text do not change.* Their one record of kind `class` is an exception class, `m4-throw`'s `p.A$MyExn`, which is not an object class. The rule does not apply to it, and nothing in the example extends it anyway.
  - *The validator.* V-CLS-2 ("every record is reached from those") has to admit the new records;
- **a member** (`leaf` or `extended`) in every record: rejected. It changes the bytes of every record and every M4 example of the text, and it states a fact about the set of analysed classes inside the record of one class.

"Analysed" in rule 4 must be the set that L34's class-hierarchy analysis reads, so that the word and the analysis speak of one set. The lifter part goes with that analysis, which reads the classes of the class path: M4-T2a, step 1. The text and the validator are M4-T16b. The broken chain of section 2 (an analysed `E` whose superclass `D` is outside the analysed classes) gives `E` no record, and the word covers it.

## 5. The rules, and the review of M4-T3a

**M4-T3a's review goes on, on the final-only text. The leaf rule is an amendment, M4-T16c.**
- *The text may not get ahead of the promise.* `docs/ownership.md` section 0 refuses a rule that needs a word or a row the package lacks. The leaf rule needs the v2 row and the widened word. Revised now, M4-T3a could not merge before the person approves v2.
- *What waits on M4-T3a.* M4-T1d, M4-T15a and M4-T4a wait for it, and so do the test writer's F1a, F1b, F3, F5b and F6. Holding all of them for a promise round is the disruption to avoid.
- *The final-only text is sound,* and the leaf rule leaves most of it as it is. The amendment changes:
  - the condition of rules 1 and 2 of section 3 (`kind` `final`, or a leaf);
  - the trigger of `closed_world` in section 8;
  - the first row of section 10;
  - examples (13's `useBase` and a dispatch through a leaf class) and section 12's "strictness" choice.

  Paths, constructors, summaries, the independence rule and the reasons do not change.
- *Review question 10.* The person's decision answers M4-T3a's question 10 (the strictness). A finding of that review that asks for non-final classes is answered by M4-T16c, and M4-T3a does not change for it.

## 6. The catalog

Each planned entry, read against the leaf rule, by its feature in the catalog:

| Entry | Feature (catalog) | Does the leaf rule reach it? | Where it goes |
|---|---|---|---|
| `OwnDispatchFinalMethod` (§3.9), `CallFinalMethod` (§1.13) | a final method of a non-final class | yes, when no class extends that class | from F1b and F5b to M4-F9 |
| `OwnTypeNonFinal` (§3.10) | a mutable non-final class as a parameter | yes, when no class extends it | from F1b to M4-F9 |
| `OwnKtOpenClass` (§4, planned M6) | an `open class` parameter | yes: Kotlin's non-final class | M4-F9 writes it, or marks it covered by `OwnTypeNonFinal.kt` |
| `OwnDispatchCha` (§3.9), `CallCha` (§1.13) | a non-final class *with one subclass* | no: the class has a subclass, and the subclass has another superclass | stay with F1b and F5b |
| `CallSuper` (§1.13) | `super.m()` | no: inheritance | stays with F5b |
| `OwnDispatchAbstract`, `OwnDispatchOverride` (§3.9) | abstract methods, overrides | no | stay with F1b |
| `OwnTypeInterface`, `OwnTypeObject`, … (§3.10) | interfaces and platform classes | no | stay with F1b |

New entries name what the leaf rule adds: dispatch through a leaf class (`OwnDispatchLeaf`, `CallLeaf`), a leaf value class (`OwnTypeLeafValue`), a leaf class reached through a field type (`OwnTypeLeafField`), a leaf class's constructor (`OwnTypeLeafCtor`), and a non-final class that a class of the fixture extends (`OwnTypeLeafExtended`). Their headers are the test writer's, from M4-T16c's text.

## 7. Other choices weighed

- **The IR change on M4-T1a's branch now,** before its review. That would save one review. But M4-T1b's session is running on that branch, and its review request is next. Rejected: least disruption.
- **The checker inside M4-T1d or M4-T2b.** Both start before the person can approve v2, so that would be a conditional plan. M4-T16d is small and follows both.
- **The leaf fixtures activated by M4-T2a.** That works only if M4-T16d and M4-F9 are merged before the activation, which depends on the promise round. M4-T16e activates them in every order, and M4-T2a's activation leaves their lines alone.
- **The generator.** M4 closes on M4-genrun2 (decision "M4-decide"). For that run to exercise leaf classes, `m4` must generate them, so M4-T5a merges after M4-T16d. M4 cannot close before task 16 anyway: M4-T9a waits for every task.
- **Coupling.** Task 16 adds one wait to the main pipeline: M4-T2a's step 1 waits for M4-T16b, a small text and validator change that needs only M4-T1a merged. M4-T5a's merge also waits for M4-T16d. The promise round couples to nothing else.
