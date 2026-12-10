# Ownership: the rules of the checker

The spec of `achates check` (PLAN §6.5, §7): the rules that decide whether a lifted method gets a model, the manifest it gets (PLAN §6.2), and what the emitter reads from the checker. Written by the trusted builder for M3 (M3-T3a, 2026-10-03) from PLAN §6.2, §7, §9.2 and §13, `docs/ir-spec.md`, the promise package's drafts (`docs/promise/*.md`, v1) and `docs/fixture-format.md`. **Extended for M4 (M4-T3a, 2026-10-05; revised after round 1 of its review, the same day: the receiver of a value class, section 4)** from `docs/ir-spec.md` as M4-T1a wrote it (the M4 constructs, L30 to L39 and the amended L19), the promise package as the person approved it (v1, 2026-10-04), PLAN §7 and the entries that `tests/fixtures/CATALOG.md` marks M4: objects, fields and `this`, constructors, calls with summaries, dispatch, nullness of fields. The test writer's fixtures (`tests/fixtures/CATALOG.md`, section 3) and the checker (`frontend/own`, M3-T3b; M4-T1d and M4-T2b for the part that M4 adds; M4-T16d for the leaf rule) are written from this file and from nothing else (PLAN §11.2). Where the code or a fixture disagrees with it, this file is right and the other is a finding. Where it differs from PLAN §7, this file governs and PLAN §7 is out of date.

**Amended for leaf classes (M4-T16c, 2026-10-06; decision "M4-leaf", the person's answer to M4-T3a's optional question).** A class that is not final and that no analysed class extends, a *leaf class*, is a type from M4, under `closed_world`. The amendment is no code: sections 0, 1, 2, 3, 6, 8, 10, 11 and 12 change, and M4-T16d builds the checker's part from them (the type classes of section 3, the second trigger of `closed_world` in section 8). It is written from the promise package as the person approved it for leaf classes (v2, 2026-10-05: `docs/promise/*.md`), from `docs/ir-spec.md` 2.6 as M4-T16b wrote it (rule 4 of the class set: the document shows the subclasses) and from `docs/notes/leaf-classes.md`. Inheritance, abstract classes, interfaces as types and `super` calls stay refused. Where a sentence below says "the promise" with no version, it means v2; `docs/notes/ownership-leaf.md` has the evidence.

**M6 nullable text (M6-T1a, 2026-10-13).** Sections 3 to 6, including 5.0 and 6.2, and 7 to 9 implement the words of the second redesign, decision "M6-T1a-r2", approved by reviewer step 0 round 3. The metadata producer is `docs/ir-spec.md` 6a. **M6-T1e** implements these checker, validator and emitter rules; its separate test-writer/reviewer steps handle existing NULL_ELEMENTS rows. This text changes no fixture, golden or promise, adds no assumption word or comparison rule, and keeps both schema strings.

**M6 unsigned amendment (M6-T2a; KU1 to KU5).** `docs/ir-spec.md` 2.6 and 7.2 define the class-path checks and the fourteen exact candidates; its section 4 gives each row's JVM meaning and 10g the validator amendments. Section 3 below keeps unsigned scalar values outside ownership, and 5.3 fixes their external summaries. The flag and J rows activate with the metadata/pipeline tasks; K activates only after approved promise v4. This text changes no promise word or same-behaviour rule, and implements none of those tasks by itself. The fixture inventory and its search are `docs/notes/kotlin-unsigned.md`, section 3.

## 0. Scope, authority and versioning

- **What the checker is.** `achates check ir.json --out manifest.json` reads an IR document and writes a manifest, and the emitter reads from the checker the *resolution* of section 9. It is trusted code: a mistake in it can make the claim of `docs/promise/soundness.md` false (its section 6.1).
- **What it covers.** From M3: static methods over `int`, `long`, `boolean`, `byte`, `short`, `char` and arrays of those, of one or more dimensions, with branches and loops (`docs/ir-spec.md`, "The M3 subset"). M4 adds, in the same checker (`docs/ir-spec.md`, "The M4 subset"):
  - the objects of final classes and of leaf classes, with fields (section 3), and `this`, instance methods, constructors and `new`;
  - calls of every kind that the IR has, with arrays, objects, narrow values and `void` in their descriptors, each judged against the summary of its callee (section 5.1);
  - a `throw` of a fresh exception;
  - the calls that the lifter resolved by class-hierarchy analysis, and the objects of leaf classes (`closed_world`, section 8).

  Everything else is refused before the checker sees it, with the reason codes of `docs/ir-spec.md` section 7. Section 10 lists what comes later and which file changes then.
- **Who builds what.** M4-T1d builds the checker for objects (sections 3 and 4, the rows of section 5 for fields, `new` and constructors, and the rules `type-classes`, `field-nonnull` and the field forms of the M3 rules); M4-T2b builds the checker for calls (section 5.1 and the rules `call-sites`, `summaries`, `dispatch` and `callee-models`); M4-T16d adds the leaf rule to both (the class condition of the type classes in section 3, where M4-T1d keeps it, and the second trigger of `closed_world` in section 8, where M4-T2b computes the word). They read this file and nothing else (PLAN §11.2).
- **What this file does not decide.** The words of a manifest's `assumes` (`docs/promise/assumptions.md`) and the rules that compare outcomes (`docs/promise/same-behavior.md`) are the promise package's. A rule here that needs a word or a comparison that the package lacks is refused until the package has it, and the need goes to "Needs a human" in `STATUS.md` (PLAN §11.7). Nothing in this file adds one: M4-T3a read every rule below against the words of `docs/promise/assumptions.md` section 2 and the rows of `docs/promise/same-behavior.md` section 2, and none needs a word or a row that they lack; M4-T16c read the leaf rule against v2 in the same way (next bullet), and it needs none that v2 lacks.
- **The promise rows that the leaf rule rests on (v2).** Each is a sentence of the package, and the rule below is wrong if the sentence is. None is this file's to change.
  - `assumptions.md` section 1, *Footprint of p*: from M4 the owned mutable types include final classes and leaf classes with mutable fields, and an object of an immutable value class, final or leaf, is in no footprint. So a leaf class's object is in the footprint, and `disjoint` and `unshared` speak of it (the example `f(L a, L b)` with one object for both: rule 3 of section 5.1 judges the same shape for calls).
  - Section 1, *Analysed classes*: from M4 every class whose class file is on the class path of the run that wrote the IR document, other than a platform class, whatever the entries. *Leaf class*: a record of kind `class` with `super` `java.lang.Object` that no record of the document names as its `super`. *Classes that an activation names*: the classes of each parameter (`this` included), of the result and of each local, of each `new`, the method's own class when it is an instance method or a constructor, and the class of each field of a class type of each class in the set; for the method and for each method that it calls, directly or not, whether the call can run or not.
  - Section 2, the row and the subsection *`closed_world`*: its second case, "no object that the activation meets is an instance of a class outside the analysed classes that is a subclass, directly or not, of a leaf class that the activation names", with *the objects that the activation meets*, *A mistake stays visible* (a record that the lifter leaves out makes a class a leaf class that is not one; the word does not hide it) and *A chain through a class outside* (an analysed class below a class outside has no record, and `closed_world` still covers its objects).
  - Section 4: a manifest lists `closed_world` when the activation has a call that class-hierarchy analysis resolved, or names a leaf class (or, from M6, has a match over a closed hierarchy), and the activation includes the callees.
  - Section 5: how the tests meet the word. No run meets an object of a subclass of a leaf class, so none exercises the word's second case, and a fixture's `gen` hook returns objects of the declared classes themselves (`docs/fixture-format.md` 9.1, from M4-T15b).
  - `same-behavior.md` section 2: the row *object of a leaf class `C`*, "the object's class is `C` itself, and every instance field of `C` is equal by its type's row"; an object of a subclass equals no model value. And 3.1, item 4: the shape rule over footprints.
  - `soundness.md` 3.1 (`closed_world` speaks of more than dispatch), 6.1 (*Rule 4 rests on the lifter alone*: the records of the class set are the lifter's, and a record that it leaves out is a bug of the lifter, not a gap in the words) and section 7 (*What no run exercises*).
- **Version.** The manifest's schema string is `achates-manifest/0.1` (section 8). A construct, member or rule that M4 and later add changes this file in the commit that implements it and does not change the string. A change that makes a valid manifest invalid, or changes what one means, changes the string and is recorded in `docs/decisions.md`. M4 adds to the manifest and changes no member that M3 wrote: the hazard `narrow-field`, the value `fresh` of `returns.kind` for a constructor, and `this` among the parameters that a list names. Every manifest of M3 is valid under this file and means what it meant, so the string stays. The leaf rule (M4-T16c) adds no member, word, code or `rule:` token: it changes which classes are types (section 3) and when `closed_world` is listed (section 8). No manifest written before it changes its meaning: a method that named a class of kind `class` (`UNSUPPORTED_TYPE`) if no record extended it, and is now judged by the rules; a method that names no leaf class has the words that it had.

**M5 constants (M5-T1a).** The read-only constant roots and the `statics` accept below are implemented by M5-T1b, emitted by M5-T1c and activated by M5-T1d. They change neither the approved assumptions vocabulary nor the same-behavior rules. Lifter refusals and the bounded extraction are `docs/ir-spec.md` L38; the record is its 2.7.

**M6 data classes, companions and default arguments (M6-T3a).** KD1 to KD4 of the approved redesign (decision "M6-T3a, the redesign"; `plan/M6-tasks.md`, "Task 3: the design"; reviewer step 0, round 2) govern this amendment; M6-T3b builds it. A data class uses the existing type classes. Constants remain the records of IR 2.7, with extraction under L38's companion production and loader of N(D). A parameter marked `kind: "marker"` in IR 2.3 is absent from the analysis, but its method's own manifest entry is rejected: the callable closure below and entry acceptance are distinct. KD4 adds the `object-methods` rule and `OBJECT_METHOD` reason. The promise's vocabulary and comparisons stay unchanged; `docs/notes/m6-t3a-text.md` lists the fixtures and the required fixture-format row.

## 1. What the checker promises

**Input.** A valid IR document: `achates check` runs the validator of `docs/ir-spec.md` section 10 first and stops, with the validator's message and no manifest, on an invalid one. The rules below rely on the validator's guarantees: every array operand and the `base` of every `field` place is a local (V-ELEM-1, V-FIELD-1); a heap read, a store, an allocation and a check are statements (V-HEAP-1, V-NN-1, V-IDX-1, V-NEW-1); the receiver of an instance call is a local that a `check.nonnull` guards, except a constructor's (V-CALL-3, V-NN-1); every argument has the type of its parameter, where a class type is any class type (V-CALL-1, V-ASG-1, V-STORE-1); and a local is assigned on every path to a load of it (V-USE-2). They also rely on what the lifter links, which no rule here re-derives: a `call` node is a call that `docs/ir-spec.md` L19, L33 and L34 link (so an argument for a `boolean`, `byte`, `short` or `char` parameter is in range of its type, 3.2.3), a `store` to a `final` field is in a constructor of its class (L32: *any* constructor of the class and *any* receiver, which section 4, "The receiver of a value class", does not leave to the lifter), an object that a `new` made is used only as the receiver of its constructor's call until that call returns (L31, L33: the verifier lets nothing else take an uninitialized object), a `dispatch` is `exact` or `cha` as L34 says, and a `throw` names a modeled exception class (L35, V-THROW-1). And one that is new with the leaf rule: the class set holds a record for each analysed subclass of a member of kind `class` (rule 4 of the class set, `docs/ir-spec.md` 2.6), so a member of kind `class` that no record names as its `super` has no analysed subclass (an `abstract` or `interface` member has no such records, and is open whatever its subclasses are). Section 3 reads that missing record as a fact, the one place where the IR is read so, and a lifter that leaves a record out makes the checker take a class as a leaf class that is not one (`docs/promise/soundness.md` section 6.1, *Rule 4 rests on the lifter alone*): the validator cannot see it, since it reads no class file. A document that the lifter did not write is outside the claim (`docs/promise/soundness.md` section 1).

**Output.** One manifest entry for each method of the document, in the order of the document (section 8); and, for the emitter, the resolution of each accepted method (section 9).

**An `ACCEPTED` entry** means three things, for every execution of the method that satisfies its assumptions `A` (`docs/promise/assumptions.md` section 3):
1. *The model is the JVM.* The value model of section 2 and the JVM end the same way and agree (`docs/promise/same-behavior.md` section 3). That includes the shape rule: the arguments and the result are trees, pairwise disjoint, and the result shares nothing with an argument (item 4 of its 3.1). A *footprint* holds the objects of owned types (section 3); the objects of value classes are values and are in none. For a leaf class, the claim holds on the executions in which every object of the class that the activation meets is of that class itself: `closed_world` leaves the others out (section 8), and on them the claim says nothing.
2. *The summary is true.* `writes` holds every reference parameter whose footprint the method can write, and no unwritten parameter changes; `returns` says what the result is (section 8). The receiver of a constructor is the object that it builds: it is the result, and in no list. A call is judged against the summary of its callee (section 5.1), and an accepted method has callable callees in S* only (section 8, "Callees").
3. *The manifest is complete.* `assumes` holds exactly the words of `docs/promise/assumptions.md` section 4 (section 8).

**A `REJECTED` entry** means that the checker could not show 1 to 3. It never means that the method is wrong: PLAN §1.3 and §7 are cautious by design ("soundness over coverage"). Every reason the checker finds is in the entry (section 7). A method is never accepted in part. A callee without a callable model rejects its caller by section 8, "Callees"; a marker method's entry-only rejection does not remove its callable model (5.1).

**Limits.** The analysis of one method is bounded, so that a document cannot make the checker run for hours or exhaust its stack: it gives up when it has judged 1,000,000 statements (the passes of section 5, "The iteration", counted: a loop that holds a loop is judged again for each pass of the outer one; and the rounds of section 5.1, "Strongly connected components", counted: a statement is judged again in each round of its component) and when statements nest 100,000 levels deep (the body of an outline counted where its `outlined` statement stands: `docs/ir-spec.md` 3.5 lets a document chain outlines far deeper). Past any of the three limits the document gets **no manifest**: `achates check` stops with a message that names the method and the limit, as it does for an invalid document. A limit is a refusal of the document and never a verdict on a method, since section 7's size verdict applies to the generated mutual block and a method is judged as a whole; it is far above what a compiler writes for source that a person wrote (a nest of ten loops judges each statement of its innermost body at least 1,000 times). Each loop head ascends by the accumulated join of section 5 and therefore settles on the finite state lattice even when a statement transfer is not monotone. The limits still count every pass of nested loops and every round of a call component; they can refuse such a document before all those iterations finish. Neither limit is raised to reach a fixpoint.

Before it judges a statement, the analysis also checks a bound on *paths* (section 4): no path of a binding, or of a slot that a copy
group holds, and no shape of the method's own summary as its round began (5.1), has more steps than L, the most *levels* among the
types of the method's parameters and locals, the classes of its `new`s and the result types of the calls whose results it assigns,
in its body and in its outlines' bodies. The levels of a type are the most steps of a typed path from a root of that type: none for a
scalar or for a class that is neither a type of section 3 nor a node, one more than its element's for an array type, one more than the
most of its fields' for a class (none for a class with no field; a class met again on its own chain adds none), and, for a node, whether
or not it is a type, the most of its variants'.
A path or shape with more steps is the third limit. The rules of sections 3 to 5 never make one: every path and every shape is typed
(section 4, "Typed junctions"), so it has at most the levels of its root's type, and the root of a path with a step has one of those
types. On a method whose types are scalars and arrays of them, L is the most dimensions of an array type among its parameters and
locals, and every path is an *array path*, whose steps are all index steps. The bound is checked so that the finiteness that
section 4's lattice and 5.1's rounds rest on holds of the code as well as of the rules: a path or shape that grew at each pass of a
loop, or at each round of a component, would make each pass or round cost more than the last, which the count of statements does
not bound.

## 2. The value model

The Lean function of a method has no heap: an array is a *value* (`JArray`, decision D4), an object is a structure value, and a store returns the new value (`docs/naming.md`, "Arrays (M3)"; M4-T4a writes the structures). The JVM has a heap: a graph of array objects and objects, in which two references can name one object (`docs/ir-spec.md` section 4 and A10). The *value model* is the meaning that the Lean function must have, stated on the IR; the emitter (M3-T4b for arrays, M4-T4b for objects) writes a function that computes it, and the checker accepts a method only where the value model and the JVM agree. This section says what the value model is; sections 4 to 6 say when the two agree.

**State.**
- A value for each scalar local, as in the IR.
- A *tree* is a finite structure of *nodes*. A node of an array type `[t` is a sequence of children: scalars when `t` is a scalar, nodes when `t` is an array type. A node of an object class `c` (section 3) is a record with one child for each field of `c`: a scalar for a field of a scalar type, a node for a field of an array or class type. For a leaf class, the fields are those of its record and no others: the model has one structure for it, and an object of a subclass would have no tree. A tree can hold an absent child at an instance field that the IR marks `nullable` (section 5.0); no array row or unflagged field is nullable. Besides those valid absences, there is one construction placeholder: the tree that a `new` makes is a *default object*, whose scalar fields are 0 and whose unflagged fields of an array or class type are *unset* until its constructor assigns them; flagged fields start with the valid absence `none`. The rules of section 4, "Definite assignment", keep an unset unflagged field from being read, passed, stored or returned.
- A *root* is a place that holds a tree by itself. There are three kinds from M5:
  - `P(k)`, for the k-th parameter of the method, counted from 0 (`this` is parameter 0 of an instance method and of a constructor), when it is a reference parameter: the argument's tree as it was at entry, or `none` when this parameter is marked `nullable` and the argument is null; a non-null argument includes every row below it or the object with every field below it. In a constructor, `P(0)` is the object being built: it is not a reference parameter of the claim (`docs/promise/assumptions.md` section 1) but it is a root. A parameter is a root, not a local: a later assignment to the *local* of that name changes which tree the local denotes, never the root.
  - `A(s)`, for an allocation statement `s`: a `newarray`, a `multianewarray`, a `new`, or a `call` whose result is an array or an object. It is the tree that the latest run of `s` made, or `none` for a nullable null call result, until it is moved (below).
  - `S(F)` (M5), for an array constant of the field triple F (ir-spec.md 2.7), is a permanently **read-only** tree. Every read of F binds to the same root; a scalar constant makes no root. The root is never moved, written back, or returned. It has no parameter index and is in no manifest `writes`.
- A *location* is a root and a list of *steps*, `(r, s₁, …, sₖ)`. The step `[i]` takes element `i` of an array node; the step `.f` takes the child for field `f` of an object node. A location denotes the subtree that one reaches from the root's tree by taking the steps in order.
- A reference local has a *binding*: `null`, or a *path*, a root and a list of steps in which each `[e]` carries an index *expression* of the IR. A path denotes a location when each `eⱼ` is evaluated, in the state of the moment at which the path is used. So a reference local is a *reborrow*: a name for a place in a root's tree, never a copy of what is there. This is what "locals behave like Rust reborrows" (PLAN §7) means, and why section 4 asks that the locals which an `eⱼ` reads stay as they were.

**Statements.** A statement of the IR (`docs/ir-spec.md` 3.3) means this in the value model, in addition to what the IR says of scalars, branches, loops and the checks:

| Statement | In the value model |
|---|---|
| `assign x (const null)` | `x` is bound to `null` |
| `assign x (load static(F))` | a scalar gives its recorded value at the access width; an array binds `x` to `(S(F))` |
| `assign x (load y)`, both references | `x` gets the binding of `y` (a copy of the path, not of the tree) |
| `assign x (load elem(a, i))`, the element a scalar | `x` is the element at the location of `a`, extended by `[i]` |
| the same, the element a row | `x` is bound to the path of `a` with the step `[i]` added at the end |
| `assign x (load field(b, C, f))`, the field a scalar | `x` is the scalar at the location of `b`, extended by `.f` |
| the same, the field of an array or class type | `x` is bound to the path of `b` with the step `.f` added at the end |
| `assign x (newarray …)` or `(multianewarray …)` at `s` | a new root `A(s)` holds the new tree; `x` is bound to `(A(s))` |
| `assign x (new C)` at `s` | a new root `A(s)` holds a default object of `C`; `x` is bound to `(A(s))` |
| `store elem(a, i) := v`, the element a scalar | the root of `a`'s path gets a new tree, equal to the old one except at that location, where the element is `v`, narrowed as `docs/ir-spec.md` section 1 says |
| `store field(b, C, f) := v`, the field a scalar | the same, at the location of `b` extended by `.f`; `v` is narrowed as the type of `f` says |
| `store elem(a, i) := load t` or `store field(b, C, f) := load t`, the slot of an array type or of an owned class (section 3); `t` bound to `(A(s))` | the *move*: the tree of `A(s)` becomes the child at the slot, **and `A(s)` is no root any more**: every binding whose path starts at `A(s)` now starts at the slot, `(root of a or b, …its steps, [i] or .f, …)`. In particular `t` is bound to the slot |
| `store field(b, C, f) := load t`, the slot of a value class | the *copy*: the child at the slot becomes a copy of the tree at `t`'s location. `t` stays bound where it was, and a root `A(s)` stays a root |
| `assign x (call f[e₀, …, eₙ])` and `call f[e₀, …, eₙ]` | the *call*, below |
| `return load t` | the result is the tree at `t`'s location (a copy of it, for a value class) |
| `throw C` | the run ends with *throws C*; the state after it is unspecified (D2) |
| `check.nonnull`, `check.index`, `check.newsize`, `check.divisor`, `alen` | as in the IR |

Any other store of a reference, and any return of a path of an owned type that is rooted at a parameter, is not in the value model: the checker never accepts a method that does one (section 5).

**Nullable value-model cases (M6).** The table and call paragraph below read the present case; section 5.0 and E2 of section 9 give their absent case. A boundary `M(p)` uses its local snapshot to choose null or the current tree at `p`. A nullable-field null store writes absence in the root tree, a nullable call argument hands over absence, and no write-back through an absent argument occurs. These are the JVM's null references, not an extra heap object.

**The call.** A call `f[e₀, …, eₙ]` runs the value model of `f` on roots of its own. Each scalar argument is evaluated. Each reference argument, a `load x` with `x` bound to a path `pₖ`, hands over *a copy of the tree at `pₖ`* as the root `P(k)` of the callee. When the callee returns, for each parameter `k` in the `writes` of the callee's manifest entry (section 8) the tree at `pₖ`, *taken in the caller's state at that moment*, becomes the callee's final tree of `P(k)`: the *write-back*. A callee that throws ends the caller's run with the same class; the state is then unspecified. A scalar result is the callee's. A result of an array or class type is the callee's returned tree, held by a new root `A(s)` for the call statement `s`, and the target local is bound to `(A(s))`. A constructor is called on a receiver bound to `(A(s))` (the `new` that made it) or to the path of `this` (`this(…)`): its receiver is written back as well, although it is never in `writes` (it is the result: `docs/promise/same-behavior.md` 3.4), and the callee starts from the tree it was handed, a default object or the object so far.

**Result.** A run ends as the IR says (`docs/ir-spec.md` section 4). When it returns, the observable state is the result and the trees of the parameter roots at the end of the run; the emitter returns those of the written parameters (PLAN §6.3). The result of a constructor is the tree of its receiver at the end.

**What it takes for the two to agree.** On an execution that satisfies `A`, the JVM's state and the model's correspond at every point, in four clauses:
- **(C1) Trees.** The JVM objects that a root's tree stands for have its shape, its elements and its fields. For a present `P(k)`, the object that the argument refers to and everything below it; a null nullable argument has no tree. For a present `A(s)`, the object that the latest run of `s` made, while it is not moved; a null nullable result has no tree. An object of a leaf class is of that class itself: a `new` makes exactly that class, and an object that comes in is one on every execution that satisfies `closed_world` (section 8; `docs/promise/same-behavior.md` section 2, the row for a leaf class).
- **(C2) Forest.** The clause is unchanged for parameter and fresh roots. Static roots are read-only values: no accepted activation observes their sharing by a write or identity operation. Even if outside code before entry arranged equally valued constants to share arrays at their anchors, their values stay fixed by `extracted_constants` and the `statics` rule; the model needs no new identity promise. The extraction refuses sharing in the reflected graph, but does not claim that the approved word itself prohibits every such sharing in a program execution. Distinct locations in the trees of parameter and fresh roots of owned types (section 3: arrays and owned classes), of one root or of two, are distinct JVM objects. At entry this is `unshared(p)` and `disjoint(p, q)` (`docs/promise/assumptions.md`), and a root `A(s)` is a new object. Every statement keeps it. The one exception is the objects of value classes: two locations may hold one object, which is complete when its constructor returns, is never written after that (section 3, and section 4, "The receiver of a value class") and has no identity that the model can observe (`IDENTITY` is refused), so a copy of its tree is the object.
- **(C3) Bindings.** A `Ref(p)` local holds the non-null JVM object at the location `p` denotes (an equal object for a value class). A `Null` local holds null. An `M(p)` local holds null or that object. Locals in one copy group hold the same reference; if the group holds a slot, that slot holds this reference now. These are statements on every execution reaching the point, not conclusions from metadata.
- **(C4) Non-null.** A `Ref(p)` local is non-null. Every reference child in a tree is present, except a field that the IR marks `nullable`, or an unset unflagged field of a default object that no accepted use observes (section 4, "Null"). An `M(p)` local and a nullable parameter root can be absent.

Sections 5 and 6 are the proof, by cases on the statement, that an accepted method keeps C1 to C4 until it ends, and that a call keeps them (section 5.1). Objects that leave every tree (the row that a move replaces, the object that a field's new value detaches) are described by no clause, and every local that might hold one is marked unusable. The caller sees an argument only through its own root (`docs/promise/same-behavior.md` 3.1, "borrowed whole").

## 3. Types

- **Scalars** have no ownership: a `boolean`, `byte`, `short`, `char`, `int` or `long` is a value. Its only part in this file is `in_range(p)` in the manifest (section 8) and the index expressions of a path (section 4).
- **Unsigned scalar boundaries (KU4).** A true `unsigned` on `B`, `S`, `I` or `J` denotes the same JVM bits at width 8, 16, 32 or 64, respectively (`docs/ir-spec.md` 2.3 and 4). It adds no footprint, root, path, alias or nullness fact and changes no type-class rule, summary, arithmetic instruction or `nonnull` condition. A byte or short still crosses the descriptor boundary with the existing sign extension and narrowing; a masked unsigned comparison is the exact external call, not a new class flow. `in_range(p)` continues to concern the descriptor's value at its boundary: a UByte pattern 255 is the byte carrier −1, in range, not an int argument 255 to a B parameter. The flag changes only the boundary interpretation/name and the harness's edge bit patterns. The metadata reader sets it only by KU4's exact classifier/descriptor and KN's matched slots; an unmatched bridge, companion field, `$default` or marker constructor gets no inferred flag. Unsigned arrays receive no element flag, and a boxed unsigned platform type stays `UNSUPPORTED_TYPE` as any other unsupported platform object type does.
- **Arrays.** The *primitive array types* are `[Z`, `[B`, `[S`, `[C`, `[I`, `[J` and `[[…` of those, 1 to 255 dimensions. The *element* of `[t` is a scalar when `t` is `Z`, `B`, `S`, `C`, `I` or `J`, and a *row* when `t` is an array type.
- **Object classes.** The class records of `docs/ir-spec.md` 2.6 give each class its `name`, `kind`, `super` and `fields`, and the checker sorts the classes of the document into three *type classes*. Two terms come first.
  - A **final class** is a class whose `kind` is `final` and whose `super` is `java.lang.Object` or `java.lang.Record`.
  - A **leaf class** is a class whose `kind` is `class` (neither final, abstract nor an interface) and whose `super` is `java.lang.Object`, and that no record of the document names as its `super`. The document holds a record for each analysed subclass of a member of kind `class` (rule 4 of the class set, `docs/ir-spec.md` 2.6), so a member that no record names has no analysed subclass. A class of kind `class` with another superclass is not a leaf class, however few classes extend it: its objects hold fields that its own record does not list, and its constructor calls a superclass's.

  A class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is open and reports `UNSUPPORTED_TYPE:<descriptor>` with no line, as every other open class does. This is the class-name requirement of `docs/value-format.md` 5 and 7, applied before the type fixed point, so a field of such a class makes its containing class open too. In particular `spec.module-info` is not a model type even if its class file is a valid object class. A method that names it directly, or through such a containing type, is refused before a runner has to encode it; no codec error is an accepted outcome.

  The value format also requires ASCII identifier field names (section 5). Handling fields with non-ASCII names waits for M7 with the selector-format work of decision "M6-plan", item 8; the class-name guard above does not claim to handle them.

  A **plain class** is a final class or a leaf class. The first two type classes are the least fixed point of these rules; a class that neither rule reaches is open.
  1. A class is a **value class** when it is a plain class and every field is `final` and has a scalar type or the type of a value class.
  2. A class is an **owned class** when it is a plain class, it is not a value class, and every field has a scalar type, a primitive array type, or the type of a value class or of an owned class.
  3. Every other class is an **open class**: a class that is neither final nor a leaf class (a `class` that a record extends, `abstract`, an interface); a class with another superclass, final or not, whose state and constructor the model has no structure for; a class with a field of any other type (a `String`, a boxed number, a `float`, an array of classes, a class of the JDK, an open class); a class on a cycle of field types, nullable or not (the analysis requires a finite lattice of paths over an acyclic field graph).
- **The leaf rule** (M4-T16c; decision "M4-leaf"). The checker treats a leaf class as it treats a final class: one structure, with the fields of its record, built by `new` and its constructor, read and written through fields, copied or moved as section 2 says. No rule of sections 4 and 5 changes for it. What differs is that an object that comes in can be of a subclass, which is why the word of section 8 comes with it. Four facts make it sound, and each is another component's.
  - *The row.* The promise defines the equality of an object of a leaf class `C` as: the object's class is `C` itself and every instance field of `C` is equal. An object of a subclass equals no model value (`docs/promise/same-behavior.md` section 2). So the model, which has one structure for `C`, describes an object of `C` and no other.
  - *The analysed subclasses.* A leaf class has none, by its definition: a record that names the class as `super` makes it open, whether or not any method of the document names that subclass. That is rule 4 of the class set, which is the lifter's: a record that it leaves out makes a class a leaf class that is not one, and the claim is then false on an execution that meets an object of that subclass. That is a bug of the lifter and no gap in the words (`docs/promise/assumptions.md` section 2, *A mistake stays visible*; `docs/promise/soundness.md` 6.1).
  - *The other subclasses.* A subclass whose class file is not on the class path of the run is outside the analysed classes, and so is an analysed class below it (*A chain through a class outside*). `closed_world` leaves out every execution that meets an object of one, and every method whose activation names a leaf class lists the word (section 8). A `new` of the class makes exactly that class, whatever the JVM has loaded.
  - *The footprint.* A leaf class with mutable fields is an owned class: its objects are in the footprint (`docs/promise/assumptions.md` section 1), so `disjoint` and `unshared` speak of them, and C2 of section 2 holds for them as for any owned class. A leaf class with only `final` scalar or value fields is a value class: its objects are values, in no footprint.

  Whether a class is a leaf class is read from the document that holds the method. Rule 4 reads every analysed class of the class path in every run, so the answer for a class does not depend on which methods the run has or on its entries; two runs on different class paths can differ, and a manifest speaks of the run that wrote its IR document (`docs/promise/assumptions.md` section 1, *Analysed classes*). So the checker reads the class records of the whole document, never only those that the method names: a record that no method names can be the one that makes a class open. A class that is not a leaf class stays open for every reason that it was open for before: abstract classes, interfaces, classes that have an analysed subclass and classes with another superclass are not types in M4, and section 10 says what waits for them.
- **Owned mutable types** (PLAN §7): the primitive array types and the owned classes, final or leaf. Their instances are the *footprint* that the shape rule speaks of (`docs/promise/same-behavior.md` 3.1, item 4), and the heap they form must be a forest (C2).
- **Value types** (PLAN §7, "immutable value classes"): the value classes: records, and final and leaf classes whose fields are all `final` and of a scalar or value type. An instance is a Lean value. It is in no footprint, and sharing it is harmless (`same-behavior.md` 3.1, item 4). It is built by its constructor and never written afterwards. That rests on three things, and L32 is only the first: (1) its fields are `final`, and a `putfield` of a `final` field is linked only in a constructor of its class (`docs/ir-spec.md` L32), which constrains the *method* and not the receiver (JVMS §6.5 `putfield`; HotSpot runs a constructor that writes a final field of *another* instance of its class, or writes one field twice); (2) the checker accepts a `store` into a field of a value class only in a constructor of that class, through its own receiver (section 4, rule 4), so no other object of a value class is written by any accepted method; (3) in a constructor, the receiver is copied (stored into a field of a value class, passed to a call) only when its fields of an array or class type are assigned, and no field of it is written after that, on any path (section 4, rules 2 and 5), so a copy taken inside the constructor is the object that the constructor ends with. The caller holds the object only after the constructor has returned: it made it with `new` and nothing else uses it before (L31), or the constructor is called on `this` by another constructor of the class (`this(…)`), where the caller counts the call as a leak. A leaf value class is a value on the same three things, and on a fourth that only `closed_world` gives: a subclass could add fields that it writes, so an object of a leaf class is a value only because the activation meets no object of a subclass (the leaf rule, above).
- A *reference type* is an owned type or a value class; a *reference local* is a parameter or a local of one.
- **Everything else** is `UNSUPPORTED_TYPE:<descriptor>`, with the descriptor as the class file writes it (`docs/ir-spec.md` section 7, "Spelling of `detail`"). The lifter lifts the methods whose types are object classes of any kind (`docs/ir-spec.md` section 1), so the checker reports the code, for each distinct descriptor, when a parameter (`this` included), a result, a local or a `const` has the type of an open class. It reports no line. A class that no type of the method names is not judged. A method that names an open class is rejected, and so is every method that calls it (`callee-models`, section 6).
- **Class flow.** The IR does not compare class types (`docs/ir-spec.md` section 1): an assignment, an argument, a return or a store takes any class type where a class type is expected. The checker compares them where a value of a class type flows into a place of a class type: the `assign x (load y)` of two locals, a heap read or a call result into its target, an argument for a parameter, the value of a `store` to a field, and a `return`. If the two descriptors differ, the method is rejected with `UNSUPPORTED_TYPE:<the descriptor of the place's type>`. After the report the state goes on as it was (section 4), and the value's path keeps its classes: a later junction that needs the
place's class is not typed there (section 4, "Typed junctions"). A `null` has no class and flows anywhere. Why: the model has one structure for each class and no subtyping, and the promise defines the equality of an object only for a final class or a leaf class (`same-behavior.md` section 2). Between two classes that are not open, verified bytecode has no such flow: neither is a subclass of the other, since the only superclass of either is `Object` or `Record` (the `super` of a leaf class is `java.lang.Object` by definition, and a class that a record extends is open). A flow from an object of a subclass outside the analysed classes into a place of a leaf class is no flow of the document: it is an execution that `closed_world` leaves out (section 8). What remains is a document that the lifter did not write, and the loophole that the verifier leaves for interfaces (JVMS §4.10.1.2; `docs/ir-spec.md` A12), which L34 (e) already refuses for a receiver.

**Data classes (M6, KD1).** A Kotlin data class is an ordinary class record. Its final `val` scalar fields and fields of immutable types can make it a value class by this section's recursive tests; a `var` or a field of an owned type makes it owned. A constructor, `copy` or `componentN` is judged as an ordinary method. There is no exemption for a generated method: a constructor that stores a borrowed array is `ALIAS_STORE`, and its `copy` callers have no model under the ordinary closure. On the JVM these methods allocate, read and store the same fields as their ordinary bytecode; metadata's `data` label changes no step or ownership rule. The three instance methods of KD4 have the refusal in section 6. Kotlin inline value classes are a different construct: their static `equals-impl0` and `hashCode-impl` functions do not meet KD4's names and instance flag, and this task gives them no new treatment. M6's extra treatment of inline value classes is limited to unsigned types.

**Marker declarations (M6, KD3).** The type rule ignores only a `kind: "marker"` parameter that the IR validator admits under 10e. It does not ignore an unmarked unused parameter. No root, binding, footprint or model argument represents the marker; every ordinary parameter keeps its IR position and its existing type and ownership checks. This is an analysis of the JVM method on its ordinary arguments, whose outcome is independent of the marker by L40, not an accepted entry claim about all descriptor arguments.

### 3.1 Closed class trees (M6, KS2, KS6 to KS8)

Promise v4, approved by the person at `2bc50bf2`, supplies the node row of `same-behavior.md` section 2 and the node trigger of `assumptions.md` section 4. From this boundary extension a supported node is a type of parameters (`this` included), results and fields as well as locals and stack entries. Its definitions of node and variant, and the validator's one rule, are [ir-spec.md 2.6.1](ir-spec.md#261-closed-class-trees-m6-ks1). The checker reads those records and 10f's checked facts, never class files. It does not supply another hierarchy definition. The earlier rules continue outside this extension.

**Variants.** A variant is a type by section 3's final-class rules, with the single exception that its superclass is a node. No node on its chain may declare an instance field. Then every modeled instance field belongs to the variant's own structure, and promise v2's row for an object of a final class compares exactly those fields. A variant needs no new word or equality row and is a type at parameters, results and fields as well as locals. Its constructors, nullness and ownership are the earlier final-class rules; an omitted super-delegation is ir-spec 6.1's, not an ownership relaxation.

**Nodes.** A node's representation is an inductive over all variants below that node, one case holding each variant's structure (naming, “Closed class trees”). It is a type only when no node of its tree declares an instance field and **every variant of its tree** is a type under the variant rule. A variant with an unsupported field therefore makes every node of that tree open; its other variants retain their own types. The open variants are exactly those the final-class rule refuses: for instance a field of `float` or `double`, a platform class, an analysed open class. A node-typed field is judged in the same least fixed point as the other class-typed fields: it is supported when that node is supported. A cycle through a node and its variants remains open, including a cycle between trees. Cycles of field types remain open; their representation and footprint need a separate approved design. An `object` class is a final variant like another; the inability to model its static `INSTANCE` does not forbid an `instanceof` of a value already held locally.

A node reference is `Option` of its inductive. The actual variant determines the same fields and footprint as before. If all variants are value classes, copies share no owned footprint. If any is owned, uses of the node follow the owned-reference restrictions conservatively; the variant's value fields do not become mutable and a tag adds no JVM object to the footprint. No node itself is allocated or given a zero object: it is abstract. Value and owned variants keep their own classification when used through their own type.

**The boundary (promise v4).** A supported node is a type at every ordinary class boundary. Its non-null value stands for exactly one of its variants, by `same-behavior.md` section 2, not a structure chosen by equality of fields. Null remains the absent reference. An ordinary instance method declared on a node is judged with its node-typed `this` by the same rules; a selected single target can therefore have a callable model. A node is abstract and has no zero object: its constructors remain the omitted delegations of ir-spec 6.1, not modeled constructor entries; a document that presents one as an entry is `UNSUPPORTED_TYPE:<node descriptor>`.

`closed_world` is listed when the activation names a node, whether or not it tests a tag. The named-class set follows the node's permitted lists through intermediate nodes and variants, and then their class-typed fields, as promise v4 defines it. Case 3 excludes an outside class below a named node or loaded under that node's name; case 2 still covers a leaf class reached through a variant's fields. No assumption word or equality rule is added here.

**Repeated property reads (N14).** `if (h.s is A) h.s.x` is refused when kotlinc emits two getter calls. Each result is a separate value for KS3.3's must-analysis; testing the first proves nothing about the second, since the getter could return another object. This extension does not identify repeated getter calls or repeated final-field reads as one local.

**Flow and narrowing.** Section 3's Class flow gains exactly one ordinary unequal-class flow: C into D when D is a node and C lies below D in its tree. The emitter injects from the IR types alone, including node-to-ancestor flows, and preserves null. Every other ordinary unequal-class flow retains `UNSUPPORTED_TYPE:<destination descriptor>` at its statement. The special downward flow is only `assign` with `narrow: true` (ir-spec 3.3), after 10f has checked 6.1's must-analysis. The emitter projects only there. It returns an arbitrary total fallback on other cases, which the proof guarantees is never used in A. A missing flag does not license projection from types alone.

These operations change no object's owner: the binding retains its original root and path, fresh/borrowed status, snapshots and read-only restrictions. The path keeps its classes too (section 4, "Typed junctions"). A narrowing is reached only with an object of its variant, so on an arm
where the narrowed local holds a path of another variant, which no execution reaches, the first field place, move or argument that
needs the variant is a junction that is not typed there: it forms no path from that path, and when the local is `Ref`, the state after
it is `⊥`. There the emitter's projection is its fallback `none`, never used on an execution (`docs/naming.md`, "Projection"). A test reads the tag, not fields; it introduces no root, borrowed path or summary write. A narrowing copies the same reference and uses the earlier copy/reborrow/move rules. If a narrowed owned value is mutated, the write-back reconstructs the original inductive case at the root with the updated variant structure, preserving its tag; this is the same location, not two independently owned objects. Value-variant writes remain restricted to its own constructor through its own receiver. All rules for alias arguments, stores, returns and ambiguous paths continue. No representation conversion can erase an ownership failure.

**Dispatch.** The concrete receiver classes below a node are the linked variants of its tree (ir-spec 6.1, L34). The class-file closure argument excludes G1 and G2 there; multiple targets are still `UNRESOLVED_DISPATCH`. A single selected node method is judged by the ordinary callable closure and its node-typed receiver; multiple selected targets remain refused. This preserves the strict links of methods and constructors other than the special delegation case.

**Interfaces.** Sealed interfaces stay open and `UNSUPPORTED_TYPE`, as other interfaces do. JVMS §4.10.1.2 lets a verified interface-typed place contain an `Object` that implements no such interface; no approved word excludes it. Therefore a permitted list on an interface does not give it this type or a sum representation. Interfaces and closures only shown by analysis wait for their own design and promise decision (PLAN M11).

## 4. Bindings

The checker computes, at every point of a method, a *binding* for each reference local. It is a flow analysis over the structured IR (section 5): forward, with joins at the end of an `if`, a `switch` and a `block`, at the head of a `loop`, and at the target of a `break` and a `continue`, run until nothing changes (the lattice is finite: every path is typed (below, "Typed junctions"), so it has at most the levels of its root's type, which the
dimensions of an array and the acyclic graph of the fields bound, and section 1's third limit checks it; and the steps are drawn from the finite set of the method's index expressions and the field names).

**Paths.** A *path* is a root and a list of *steps*: `(P(k))`, `(A(s), [e₁])`, `(P(0), .w, [e₁])`. A step `[e]` is the `index` member of an `elem` place as the IR writes it, compared as trees (same `k`, same members). A step `.f` is the name of a field: the child of an object node has one declaring class, so the name is enough. A path is *rooted at a parameter* when its root is `P(k)`. The *shape* of a path rooted at `P(k)` is `(k, steps)` with every `[e]` written `[*]` (section 5.1).

**Typed junctions (M6-T4b-f1).** A path names a place by field names and index expressions. Its *classes* are the types that the node
at its end can have, read from its root through its steps: a root's are its type's (the parameter's for `P(k)`; for `A(s)`, the array
type of a `newarray` or `multianewarray`, the class of a `new`, or the result type of a call's callee; the constant's for `S(F)`), a
node standing for its variants; a step reads only those classes of the path before it that are reference types (section 3): `.f` gives
the types of the fields named `f` that they declare, and `[e]` the element types of those that are array types. A path gets a step only
where a junction typed there forms it (below), and the place of such a junction takes only an object of a reference type (a callee's
shapes are typed from its parameter's type, so at a parameter of another type a call forms no step), so an open class among a root's
classes names no object that reaches a step. A
path is *typed* when each of its steps is a step of a class of the path before it that is a
reference type (section 3): a field that the class declares, or the element of an array type. A root or a reference field can have a node type (section 3.1), so a path can have several variant classes at each such level. Three
statements put the object at a path into a place whose class the IR names, and each is a *junction*, *typed* at the path when a class of
the place is a class of the path:
- a `field(b, C, f)` place, read or stored, at a path `p` of `b`: typed at `p` when `C` is a class of `p`;
- a move of `t`, bound to `(A(s))`, into the slot `q`: typed when a class of `A(s)` is a class of `q` (always, for a row: V-STORE-1);
- a reference argument, `Ref(p)` or `M(p)`, for a parameter of type `P`: typed at `p` when a class of `P` is a class of `p` (an array
  argument always is: V-CALL-1).

A copy, a `return`, an `assign` of a local (a class flow or a narrowing) and the tests form no path and are not junctions; a move of
`M((A(s)))` into a nullable field (5.0) forms only its slot.

*What a junction forms.* A junction forms paths from an operand's path `p` only where it is typed at `p`, and of those only the typed
ones: the field's `p ++ .f`, with its read or write and the target's path; the move's rewritten paths `q ++ [s₁ … sₙ]`, in bindings and
in held slots; a call's effects `p ++ w` (5.1, rule 4), for `M(p)` as for `Ref(p)`. A path that it does not form is *left out*: a binding
or group that would hold it is stale, a slot that a move would rewrite to it is held no more, and its read or write is not made, so it
stales nothing. That loses nothing that an execution does. At a junction that is not typed, with a `Ref` operand inside the scope below,
no execution reaches the statement; with an `M(p)` operand only null does, and null reaches nothing (5.0). A path of a root or a
parameter with several classes that is not typed names a field of another class than the object's. Otherwise the method is rejected: an unusable use is reported, a root of
an open class comes from a reported class flow (section 3), and a callee with an open parameter is outside S* (section 8). The paths of
5.1's rule 3 and of covering are compared, never formed.

*When no execution reaches it.* On every execution that reaches a statement, a `Ref(p)` local holds the object at `p` (C3). When the
classes of `p` are reference types, that object's class is one of them, or, outside `closed_world`, a class with no record below a leaf
class among them (C1; section 3, the leaf rule; for a path with a step, the junctions that formed its steps passed only objects of the
classes that its steps read, as above). A place whose classes are reference types takes only an object of one of its classes
or of a class below one (V-FIELD-1, and the verifier for the code that the lifter writes; a narrowing by 10f). A class of `p` that is
not one of the place's classes is not below one either, since its superclass is `Object`, `Record` or a node, none of which is a
reference type; and no class with a record lies between a leaf class and a class with no record below it (rule 4 of the class set). So
at a junction that is not typed at the path `p` of an operand bound to `Ref(p)`, where the classes of the place and of `p` are reference
types, no execution reaches the statement, inside `A` or outside it. The statement is judged in its state before as its rows say, with
what it forms as above: every report of its rows, its resolution facts, and the reads and writes at the paths that it forms. The state
after it is `⊥`. Nothing else ends the state at a junction: an `M(p)` local can be null on an execution that reaches it, and null
passes every reference place, so at a junction that is not typed at `p` its effects are left out as above and the state goes on; a place of an interface type takes any
object (JVMS §4.10.1.2), and a root of an open class holds an object of any class below it, so there the junction forms what it forms
as above and the state goes on. So every path of the state and every shape (5.1) is typed.

**Index expressions.** The expressions of a path are evaluated in the state where the path is used (section 2), so each must denote the same value there as when the path was made. An expression is a function of the locals it mentions. A scalar local keeps its value until it is assigned (event 1 below). A reference local can occur in it only inside `alen`, and the length it gives depends on which object the local holds, that is on the local's own binding, which can mention locals in turn. That makes a chain: `u = m[alen(w) & 1]; y = n[alen(u) & 1]; w = new int[3]; y[0] = 1` assigns `w`, which ends `u`'s path, and `y`'s path then evaluates `alen(u)` through `u`'s new meaning, though no statement touched the local that `y`'s expression names. And it makes a cycle: after `q[r.length & 1] = r`, the move binds `r` to a path that mentions `r`. So the checker allows `alen(x)` in the expression of a path only when `x` is bound to `Ref((P(k)))`, a parameter's own array with no step: the length of that object never changes and depends on nothing else. A path that is formed with any other `alen` (a row read whose index has one; a move whose slot index has one) is *stale* from the start, and a use of it is `AMBIGUOUS_PATH`. The index of a scalar load or store is not a path: its statement evaluates it, and it is free. A field step has no expression, so no assignment to a local ends it.

**Binding.** A binding is three things: a flag *nullable*, a set of paths, and a flag *stale*. A local that has no binding yet is *unassigned*. The binding of the local is one of:

| Binding | Nullable | Paths | Stale | Meaning |
|---|---|---|---|---|
| unassigned | no | none | no | not assigned yet on any path; V-USE-2 forbids a load of it |
| `Null` | yes | none | no | `null` on every path that reaches here |
| `Ref(p)` | no | `{p}` | no | the object at path `p`, non-null, on every path |
| `M(p)` | yes | `{p}` | no | null, or the object at path `p`, on every execution reaching this point |
| *unusable* | any other combination | | | the checker cannot say which object, or whether it is `null` |

**Join.** Pointwise: the flags are or-ed, the path sets are united. The unreachable state `⊥` is the identity. So `Null ⊔ Ref(p)` is `M(p)`, the maybe-null binding, and `Ref(p) ⊔ Ref(q)` with `p ≠ q` is unusable: two paths. A path is *the same* as another only when the root is the same and the steps are the same (index expressions as trees, field names): `m[0]` and `m[1]` are two paths, `m[i]` and `m[i]` are one, `this.a` and `this.b` are two.

**Uses.** The occurrences of a reference local `x` that the checker judges are:
- the array of a `check.index`, an `alen`, a heap read or a store (the `array` of an `elem` place), the `base` of a `field` place of a heap read or a store, and the local of a `check.nonnull`;
- the value of a store into an array of arrays or into a field of an array or class type, and the value of a `return`;
- each reference argument of a `call`, the receiver included;
- the argument of a `nullcmp`.

`assign y (load x)` is not a use: it copies the binding of `x` to `y`, unusable or not. At a use the binding of `x` is classified:
- `Null` or `Ref(p)`: *usable*; the rule of section 5 for the statement applies;
- stale, or with two or more paths: the method is rejected with **`AMBIGUOUS_PATH`**;
- `M(p)`: admitted at the two null tests below, and as a value at section 5.0's nullable boundaries only. Every other use reports **`NULL_ELEMENTS`**, or **`NULLABLE_FIELD`** for a value stored in an unflagged reference field. In particular an `M` cannot directly be a heap-read/store base, an `alen` operand or an array-row value. A preceding `check.nonnull` refines it first. The binding's nullable bit is an analysis component, distinct from the IR slot flag; forbidden maybe-null uses with more paths/staleness retain the independent reports described in 5.0.
Outside the two test transfers and the permitted boundary exceptions, ambiguity and forbidden maybe-nullness can both hold, and both are then reported. After a report the state goes on as it was (nothing is repaired), so that the result does not depend on the order in which the analysis meets the statements.

**Copy groups (KN4 (a)).** Alongside the bindings, each reachable state partitions the reference locals into groups. Two locals are in one group only when they hold the same JVM reference on every execution reaching the point. A group can also hold a slot `q` (a path): its locals then hold the reference that the JVM slot holds now. A group has one binding, shared by its locals; it keeps that binding while it holds a slot, even with no locals. Drop a group with neither locals nor slots.

- `assign y (load x)` takes `y` out of its old group and into `x`'s, with the binding read before the assignment.
- A heap read with one non-stale path `q` (a row or a reference field) takes its target into the group holding `q`, with that group's binding. If none holds `q`, make a group holding it with the read's binding. Re-reading a tested field therefore retains the refinement until its slot may change.
- Each reference parameter at entry has a group holding `(P(k))`. An allocation's target has a group holding `(A(s))`. Any other reference assignment makes the target a group of its own.
- An assignment to a local in an index expression of `q` ends every hold on `q`; `write(q')` ends every hold on a slot covered by `q'`; a new run of `s` ends every hold rooted at `A(s)`. A move rewrites held slots exactly as it rewrites paths.
- At a join, keep two locals together, or a local with a slot, only when both states have them together; `⊥` is the identity. **A slot is held after a join only when both states hold it**, with the join of their bindings, including when its group has no locals (R3-N5). A write in one arm does not leave the other arm's refined slot binding in force after the join.
- Events 1 and 2, allocation invalidation, moves and refinements change the whole group's binding when they change a binding without assigning a local. Keep one binding per group so this invariant holds by construction.

Equal path bindings do not establish a copy group: `x` and `y` separately assigned on different arms can each be `M(p)` without holding the same reference on an execution. The state lattice is finite: locals and paths are finite, bindings join by union and or, copy groups by partition intersection, held slots by intersection, `DA` by intersection and `L` by or. Along section 5's accumulated loop heads, groups can only split, holds and `DA` can only be lost, and binding paths and flags and `L` can only grow. A transfer within a pass can refine a binding or re-form a group, so finiteness alone does not make the transfer monotone; the iteration retains each previous head in its join.

**The two null refinements (KN4 (b)).** In `if (nullcmp op x) T E` with `x` bound `M(p)`, bind its whole group `Null` in the null arm. In the non-null arm bind that group `Ref(p)` and also the group holding `p`, if another group holds it. After `check.nonnull x` on `M(p)`, use that same non-null refinement: the null execution throws before the following state. Neither statement reports a reason for an `M(p)`. A stale or multiple-path binding at these two tests reports `AMBIGUOUS_PATH` and refines nothing. A `Null` or `Ref(p)` test/check has its previous transfer, including the unreachable state after a check of `Null`.

On the JVM the tests read the local reference, not an object through the path. The emitter reads the local snapshot too, so the branch and NPE agree. On the non-null execution `M(p)` identifies the object at `p`, each copy holds that reference, and the group holding `p` holds it too. `b = a; a = null` separates `a` from `b`; a write into a field between two reads ends its old hold. Testing one local never refines another just because their bindings look equal.

**The write rule (KN4 (a′)).** Read the base, the value's binding and the index in the state **before** the store, then apply `write(q)` before its move/copy/null effect. This order matters for `storeBack`: `v = t` with `t` bound to `Ref((P(0), .v))` is `ALIAS_STORE`, not a use of the binding that this very write has just made stale (R3-N4). The write nevertheless stales a later use.

Every `store` whose base is usable and typed at its place (above, "Typed junctions") calls `write(q)` for its slot `q`, whatever its value and whatever it reports: scalar, move, copy, `const null`, `Null`, `M`, `ALIAS_STORE`, `NULL_ELEMENTS`, `NULLABLE_FIELD` or `STATIC_ARRAY_WRITE`. A move whose value is not typed at its slot is one of these stores: its write is made, and the typed-junction rule leaves out the
move's rewrite. A usable base that is not typed at its place forms no slot, and its store writes nothing. A call invokes it for each shape `(k, w)` of the callee's `W`, at `pₖ ++ w` for every argument bound `Ref(pₖ)` or `M(pₖ)` at which the typed-junction rule forms that path, constructors and JDK summaries included. One `write(q)` function:

1. adds `q`'s shape to `W` when the root is a parameter;
2. stales every local/group binding with a path covered by `q` (event 2);
3. ends every group's hold on every slot covered by `q`.

Every storing row and call uses that function. The value decides the subsequent move/copy/null effect and reports, never whether a write happened. A scalar store covers no reference path because a path ends at a node; it still contributes its shape to `W`. A store through `S(F)` contributes no parameter shape and keeps `STATIC_ARRAY_WRITE`. A non-usable base reports its use and gives no usable slot; no accepted reachable store has such a base. V-NN-1's preceding check makes a `Null` base unreachable and refines an `M` base. There is no `store static` in valid IR: outside `<clinit>`, L38 refuses `putstatic` with `MUTABLE_STATIC`.

A JVM path can change its denotation in four ways: assignment to an index local; replacement of a reference in a slot by `putfield`/`aastore`, directly or by a callee; a new run of its allocation site; or moving its fresh root into a slot. Event 1, this write rule, event 3 and the move cover those four. Joins keep only common holds. Thus every remaining `Ref(p)` names the same object at its location, and every remaining `M(p)` is null or that object; `W` contains every parameter slot the method or its callees may write, including writing null.

**What makes a binding stale.** A path is a name for a place, valid while the expressions in it and the tree around it are as they were when the path was made. Three events end that, and each sets *stale* on every binding/group it may touch and ends the affected slot holds:
1. **An assignment to a local that a path reads.** `assign z …` sets *stale* on every binding, of any local (the new binding of `z` included), that has a path with an index expression mentioning `z`. An expression *mentions* the locals named by its `load`s of locals and by the `array` of its `alen`s. PLAN §7 says that symbolic indices are captured when the reference is loaded; v1 does not carry a captured value, so it asks for more than PLAN does: `t = m[i]; i++; t[0] = 1` is `AMBIGUOUS_PATH`, because the model evaluates the expression where `t` is used and the old value of `i` is gone.
2. **A write into a slot** that may be the slot a path goes through: a store into a row or a field, of **any value**, and every write that a call makes through its arguments (section 5.1), by `write(q)` above. A reference store can change which object is at a location; a write of a scalar covers no path, because a path ends at a node and never at a scalar. See *covering* below.

3. **A new run of allocation statement `s` (KN4 (c)).** Before a `newarray`, `multianewarray`, `new`, or call with a reference result binds its target, stale every binding rooted at `A(s)` and end every hold on a slot rooted at `A(s)`. Then bind the target to the new root and its group. On the JVM this run makes/returns the new object, while an older local can still hold the previous run's object; a refinement must never identify that older object with this root. The old join-only argument no longer suffices once `M((A(s)))` can be refined. Paths and slots already rewritten by a move are not rooted at `A(s)` and retain their new meaning.

**Covering.** The slot of a store is the path `q = p ++ [i]` for an element, where `p` is the path of `a` and `i` is the store's index expression, and `q = p ++ [.f]` for a field, where `p` is the path of `b`. A path `p'` is *covered* by `q` when it has the same root, has at least as many steps as `q`, and each of the first `|q|` steps of `p'` *may equal* the same step of `q`. Two index steps may equal each other unless both are constants of type `I` with different values: `m[0]` and `m[1]` are different slots, and `m[i]` and `m[j]` may be one. Two field steps may equal each other only when they name the same field: `this.a` and `this.b` are two slots. An index step and a field step never equal: the nodes that two paths with equal prefixes reach have one type. A step `[*]`, which only a shape has (section 5.1), may equal every index step. For a write that a call makes, the slot is the path `pₖ ++ w` of section 5.1, rule 4, as it stands. A path that `q` covers goes through the slot, or ends at it: the write may have replaced the object that it denotes.

**Null.** Array rows remain non-null: `nonnull(p)` covers incoming rows even for a nullable parameter, full `multianewarray` builds every row, and no accepted store places a null row. An unflagged reference parameter is non-null by `nonnull(p)`; a nullable one starts `M((P(k)))`. Incoming reference fields are non-null by `nonnull(p)`'s second part except the fields the IR marks nullable. Built objects' unflagged reference fields are definitely assigned before observation, and never receive null in an accepted method; nullable fields may be absent by section 5.0. Thus C4 holds for `Ref` and for every unflagged child; an `M` states its two cases without treating absence as an object. `Null` is certainly null, from `const null` or refinement of an `M` in the null arm.

**Definite assignment (constructors; rule `field-nonnull`).** The receiver of a constructor is the object that is being built: a root `P(0)` that starts as a default object (section 2), whose fields of an array or class type are unset. The state of a constructor holds, besides the bindings, the set `DA` of the fields of the receiver's class that have an array or class type, are **not marked nullable**, and are *definitely assigned*: given a non-null value on every path that reaches here. `DA` starts empty, joins by intersection (`⊥` is the identity), and grows in two ways:
- a `store field(b, C, f) := v` with `b` bound to `Ref((P(0)))`, the path of the receiver itself, and `v` bound to a `Ref`: an unflagged `f` joins `DA`;
- a call of a constructor of the same class with the receiver `this` (`this(…)`): `DA` becomes the set of all such fields, because the callee is accepted by this very rule and assigns each of them on every path that returns.

Nullable reference fields are outside all three requirements below, including the "some field" checks; "every field" in the `this(…)` rule means every unflagged reference field. Three rules report **`NULLABLE_FIELD`**, each at its statement:
1. a read of an unflagged field of an array or class type of the receiver, an `assign x (load field(b, C, f))` with `b` bound to `Ref((P(0)))`, while `f ∉ DA`: the field is unset;
2. a use of the receiver itself, a binding `Ref((P(0)))` with no step, as an argument of a call, receiver included, or (in a constructor of a value class) as the value of a `store` into a slot that has the type of a value class (the copy of section 5), while some field is not in `DA`: the callee takes `nonnull`, which covers the fields, and a copy must not see a field that is not yet its value. The one exception is the receiver of the `this(…)` call above. A path that goes below the receiver (`this.w`, once `w` is assigned) is a complete object or array and may be passed;
3. a `return` of the constructor while some field is not in `DA`.

In every method, constructor or not, a `store` into an **unflagged** field of an array or class type whose value is `const null`, `Null` or maybe-null reports `NULLABLE_FIELD` and still calls `write(q)` when its base is usable; it makes no accepted value update. A flagged field has section 5.0's null/move/copy effect. The field of a value that is stale or has two paths is reported as any use is (`AMBIGUOUS_PATH`). So a field is non-null at every point at which a method that the checker accepts can look at it, and the model needs no observed `none` for an unflagged field.

**The receiver of a value class (rules 4 and 5 of `field-nonnull`).** The objects of a value class are copied wherever they are stored, passed or returned, and a copy is the object only if the object is not written afterwards (section 2, C2). Outside a constructor of its class nothing can write one: its fields are `final` and L32 links a `putfield` of one only in a constructor of the class. A constructor is the place where an object is written, and L32 does not say whose object, or when: `Pt(Pt o) { o.x = 7; … }` writes a field of *another* instance, `Pt(int v, Wrap w) { w.pt = this; this.x = v; }` lets `this` out before its field is written (javac and ECJ compile it; so does kotlinc, for an `init` block before a property initializer), and bytecode can write a final field twice. In each, the copy that the model takes (the store into `w.pt`, the argument of a call) is of an object that the JVM goes on writing, and the model's `w.pt.x` is 0 where the JVM's is `v`. Two rules and a flag close it. In them `K` is the class that a `field` place names (`store field(b, K, f)`), and a *constructor of a value class* is a constructor whose receiver has the type of a value class.

- **The flag *left*, `L`.** The state of a constructor of a value class holds `L` besides the bindings and `DA`. It starts false, joins by or (`⊥` is the identity), and becomes true after a statement at which the receiver *leaves*: (a) a `store field(b, K, f) := load t` whose slot has the type of a value class (the copy of section 5) with `t` bound to `Ref((P(0)))`, the receiver itself; (b) a `call` that has `Ref((P(0)))` among its reference arguments, the receiver included, `this(…)` too: the callee can keep the object, store it or return it, and the callee of `this(…)` may have done so, whatever its summary says. A local that is a copy of `this` has the binding of `this`, so a store of it or a call that takes it is the same event. A leave while some field is not in `DA` is rule 2.
- **Rule 4.** A `store` into a field of a value class (`K` is a value class) whose base `b` is usable is `NULLABLE_FIELD`, unless the method is a constructor of `K` and `b` is bound to `Ref((P(0)))`, the receiver. That refuses the write to another instance (`o.x = 7`), to a part of the receiver (`this.a.x = 5`, where `a` is a value class: L32 refuses it too, since the method is not a constructor of the class of `a`), to the object that the constructor has just made with `new`, and a write in a method that is not a constructor of `K` (the lifter refuses it: L32; this rule does not rest on that).
- **Rule 5.** In a constructor of a value class, a `store` into a field of the receiver (`b` bound to `Ref((P(0)))`, so `K` is the receiver's class), and a call of a constructor of that class with the receiver `this` (a `this(…)`, which writes the receiver's fields), at a statement where `L` holds: `NULLABLE_FIELD`. The receiver has left, on some path, and a copy of it is in someone's hands: no field may change. The rule holds for every path, because bytecode may write a final field twice and the checker does not follow the order of the writes.

A store into a field of the receiver *before* the receiver leaves needs nothing: `Pt(int v, Wrap w, long z) { this.x = v; this.y = v; w.pt = this; }` is accepted, and so is `Pt(int v) { this(v, v); }` (the callee is accepted by these very rules, and `this(…)` is itself a leave: nothing may write the receiver after it). A read of any field after the receiver left is fine: the copy is the object. A leave in the body of a loop makes `L` true at the head of the next pass, so a store at the top of the body is rule 5, in the fixpoint's last pass like every report. A document whose constructor calls `this(…)` twice on a path, or after the receiver left, is one that the verifier refuses (JVMS §4.10.1.9, `invokespecial` and `putfield`: an object that has been initialized is no longer uninitialized, and before that only a `putfield` of a field of the class itself may use `this`; `docs/notes/ownership-m4/FactsInit.java`, facts 7 to 9): rule 5 refuses it all the same. What the verifier does allow is a `this(…)` whose callee leaks the receiver, followed by a `putfield` of a final field (fact 10): that is why `this(…)` is a leave.

An owned class needs neither rule: its receiver cannot be stored (`ALIAS_STORE`, section 5), a callee that takes it sees the object itself and not a copy, and a write after a call is an ordinary write that the call sites judge (section 5.1).

## 5. The analysis

Every statement is judged in the state before it. A statement in a loop is judged with the state that the fixpoint gives it, never with an earlier one. A statement in the unreachable state `⊥` is judged by nothing: it runs in no execution, and it contributes no read, no write and no reason of its own. (One thing in it still counts: a `call` is a callee of the method whatever the state at the statement, because the callees are read from the IR with no analysis. Section 8, "Callees".) `outlined n` is the body of outline `n`, in place (`docs/ir-spec.md` 3.5). Uses are classified as section 4 says; a rule below applies when the use is usable. `line` of a reason is the `line` of the statement (of the `if`, for its condition), absent when it has none. `read(q)` adds the shape of `q` to `R` when its root is a parameter. `write(q)` is section 4's single function: it adds the parameter-rooted shape to `W`, stales covered paths, and ends covered slot holds for **every** root, including `A(s)` and `S(F)`; a non-parameter root adds no summary shape (section 5.1). The parameters that occur in `R` and `W` are the manifest's `reads` and `writes` (section 8).

**Initial state.** An ordinary reference parameter `x` of position `k` is `Ref((P(k)))` when unflagged and `M((P(k)))` when `nullable`, with a group holding its root in either case; `this` is always `Ref((P(0)))`. `nonnull(p)` remains listed, with its first part waived only at the flagged slot. In a constructor the receiver is `Ref((P(0)))` too: it is the object being built, and `DA` is empty (section 4, "Definite assignment"). No other local has a binding.

**Statements.**

| Statement | Uses | Effect on the state | Reads, writes | Reasons |
|---|---|---|---|---|
| `assign x (const null)` | | `x` := `Null` | | |
| `assign x (load y)`, references | none | `x` := the binding of `y`; join `y`'s copy group | | `UNSUPPORTED_TYPE`: class flow (section 3) |
| `assign x (load elem(a, i))`, scalar element | `a` | | `read(p ++ [i])` for the path `p` of `a` | |
| `assign x (load elem(a, i))`, row | `a` | `x` := `Ref(p ++ [i])` for the path `p` of `a`, if `a` is `Ref(p)`; otherwise `x` := the binding of `a` with the step `[i]` added to every path, nullable no. Stale if `i` has an `alen` of a local that is not `Ref((P(k)))` (section 4, "Index expressions") | `read(p ++ [i])` | |
| `assign x (load field(b, C, f))`, scalar field | `b` | | `read(p ++ [.f])` for the path `p` of `b` | |
| `assign x (load field(b, C, f))`, field of an array or class type | `b` | `x` := `Ref(p ++ [.f])`, or `M(p ++ [.f])` for a nullable field, if `b` is `Ref(p)`; otherwise `x` := the binding of `b` with the step `.f` added to every path, nullable as the field, stale as `b` is | `read(p ++ [.f])` | `NULLABLE_FIELD`: in a constructor, the field is unflagged, `b` is `Ref((P(0)))` and `f ∉ DA`. `UNSUPPORTED_TYPE`: class flow |
| `assign x (newarray …)`, `(multianewarray …)`, `(new C)`, statement `s` | the locals in `alen`s of the counts | event 3 first; `x` := `Ref((A(s)))` in a group holding `(A(s))` | `read(q)` for each `alen` | `UNSUPPORTED_TYPE`: class flow, for a `new` |
| `assign x (call …)` and `call …` | the arguments | section 5.1 | section 5.1 | section 5.1 |
| `assign x e`, `e` of any other kind | the locals in `alen`s of `e` | | `read(q)` for each `alen` | |
| `store elem(a, i) := v`, scalar element | `a`, and the locals in `alen`s of `v` and `i` | | `write(p ++ [i])`; `read(q)` for each `alen` of `v` and `i` | |
| `store field(b, C, f) := v`, scalar field | `b`, and the locals in `alen`s of `v` | | `write(p ++ [.f])`; `read(q)` for each `alen` of `v` | `NULLABLE_FIELD`: `C` is a value class and the rules 4 and 5 of section 4 refuse the store |
| `store elem(a, i) := load t` or `store field(b, C, f) := load t`, the slot of an array type or of an owned class; `t` is `Ref((A(s)))` | `a` or `b`, `t` | if `a` (or `b`) is `Ref(p)`, let `q` be the slot, `p ++ [i]` or `p ++ [.f]`: **the move**, after reading the value's binding and applying `write(q)`. Then every path `(A(s), s₁, …, sₙ)`, in every binding, becomes `q ++ [s₁, …, sₙ]`. `t` is now `Ref(q)`; rewrite the held slots with the paths. If `i` has an `alen` of a local that is not `Ref((P(k)))`, the bindings that the second step rewrote are stale. If `a` (or `b`) is not `Ref(p)`, nothing: the use is reported. For a field of the receiver of a constructor, an unflagged `f` joins `DA` | `write(q)` | `UNSUPPORTED_TYPE`: class flow |
| the same, `t` is `Ref(p')`, `p'` not a bare root `(A(s))` | `a` or `b`, `t` | `write(q)` when the base is usable; no move | `write(q)` | `ALIAS_STORE`: a path rooted at a parameter, a part of a fresh array or object, or a fresh array or object already moved (its path is the slot) |
| `store field(b, C, f) := load t`, the slot of a value class; `t` is `Ref(p')` | `b`, `t` | **the copy**: `write(q)` first; nothing is rebound by the copy itself. For a field of the receiver of a constructor, an unflagged `f` joins `DA`. In a constructor of a value class, if `p'` is `(P(0))`, the receiver itself, the receiver leaves: `L` becomes true (section 4, "The receiver of a value class") | `write(q)` for the slot `q` | `UNSUPPORTED_TYPE`: class flow. `NULLABLE_FIELD`: rule 2 (the value is the receiver and some field is not in `DA`), and, when `C` is a value class, rule 4 (the base is not the receiver of a constructor of `C`) and rule 5 (the base is the receiver and `L` holds) |
| `store elem(a, i) := const null`, or `:= load t` with `t` `Null` or `M` | `a`, `t` | `write(q)` when the base is usable; no accepted row update | `write(q)` | `NULL_ELEMENTS` |
| `store field(b, C, f) := const null`, or `:= load t` with `t` `Null` or maybe-null | `b`, `t` | `write(q)` when the base is usable; flagged fields: 5.0 | `write(q)` | `NULLABLE_FIELD` only for an unflagged field's nullness; receiver rules remain |
| `return load x` | `x` | | | `x` is `Ref(p')` with `p'` rooted at a parameter, and its type an owned type: `ALIAS_RETURN`. `x` is `Null` or `M`: `NULL_ELEMENTS` only for an unflagged return (5.0). `UNSUPPORTED_TYPE`: class flow with the type of the result |
| `return const null` | | | | `NULL_ELEMENTS` only for an unflagged return |
| `return`, `return e` for a scalar | the locals in `alen`s | | | in a constructor, `NULLABLE_FIELD` when some field of an array or class type is not in `DA` |
| `check.nonnull x` | `x` | `Null`: the state after is `⊥`. `Ref`: none. `M`: section 4's group refinement | | |
| `check.index a i` | `a` | `Null`: `⊥` | `read(p)` for the path `p` of `a` | |
| `check.newsize`, `check.divisor` | the locals in `alen`s of the operands | | `read(q)` for each `alen` | |
| `throw` | | the state after is `⊥` | | |
| `if c T E`, `c` a `cmp` | | `T` and `E` start from the state | `read(q)` for each `alen` | |
| `if (nullcmp op x) T E` | `x` | for `M`, section 4's two group refinements; otherwise the null arm keeps the state, and the non-null arm is `⊥` for `Null`, unchanged for `Ref` | | |
| `if (nullcmp op (const null)) T E` | | the arm in which the argument is `null`: the state; the other: `⊥` | | |
| `switch`, `block`, `loop`, `break`, `continue`, `outlined` | | the control flow of `docs/ir-spec.md` section 4: a `break t` and a `continue t` send the state to their target and the state after them is `⊥`; the state after a `loop` is the join of the states at its `break`s, `⊥` if it has none | | |

A `return` in a method that returns an owned type has the `ALIAS_RETURN` check; a `return` of a value class never does: a value-class object is a value, and the result is a copy of the tree at its path. A `throw` ends the run, and the model needs nothing of it but the class that the IR names: the lifter has shown that the class is modeled (`docs/ir-spec.md` L35, V-THROW-1), which includes that no `java.lang.Error` is thrown (`docs/promise/assumptions.md` section 5).

Every reference heap-read row first computes the binding above, with a field's nullable bit supplied by 5.0, then applies section 4's slot-group rule when it has one non-stale path. A refinement held by a group therefore supplies the target's binding rather than being discarded. Nullable returns and call arguments use 5.0's exceptions to the table.

The rows that form a path at a junction (a field read or a store through a field, a move, a call's effects) form only what section 4's
typed-junction rule forms. Where a junction is not typed at the path of a `Ref` operand, and the classes of its place and of that path
are reference types, the statement is judged as its row says and the state after it is `⊥` (section 4, "Typed junctions").

**After every `assign z …`** (any of the rows above, a call and a scalar assignment included), once its own effect is applied, every binding that has a path with an index step whose expression mentions `z` is stale (section 4, event 1): the bindings of the other locals, and the new binding of `z` itself when its path reads `z` (`t = m[alen(t)]`). The right-hand side is read before the assignment.

**The move and the copy are the only ways a non-null reference enters a slot.** Null also enters a flagged field by 5.0, always after the same `write(q)`. A store of a reference that is neither is refused, so the model of an accepted method places each tree of an owned type exactly once. A value class is copied: the same object can sit in two places, and the model holds two equal values.

**Reports.** The reasons of a method are the set of all reports of all its statements, in the fixpoint's states. The same code and detail on the same line is one reason.

**The iteration.** The analysis starts at the first statement of the body, in the initial state, and takes the statements in the order of the text. A `loop` is iterated from the state before it, `h₀`: `hₙ₊₁` is `hₙ` joined with `h₀`, the state at the end of the body started in `hₙ`, and the states that its `continue`s sent to the head, until `hₙ₊₁ = hₙ`. Retaining `hₙ` makes the sequence ascending even when the back edge loses a state that an earlier pass sent. It settles on section 4's finite state lattice; at equality the head contains the entry and every back edge produced by judging the body in that head. This is a fixpoint of the accumulated iteration, not a requirement that the unaccumulated back edge equal the head. The body is then judged once more in that `h`, and only that pass makes reports and adds to `R` and `W`; a nested loop is iterated again in each pass of the outer one, with the same rule, so a report is made only in a pass in which every enclosing loop is at its fixpoint. Every statement of the body sends what it sends in that last pass and in no other, a `break` or a `continue` whose target is outside the loop included: the states that an earlier pass sent to a block or to an outer loop are dropped before the next pass starts (the structurer hoists a `return` out of a loop behind a `break` to the enclosing block, and that `return` is judged in the state that the last pass of the loop sent). Statement transfers need not be monotone. For example, the null arm of a test of `Ref(p)` keeps its state, whereas a test of `M(p)` refines its group to `Null` there and a following `check.nonnull` makes the state `⊥`; also, the store of a fresh array or object takes no move when the slot's base has no usable binding (the table above: "nothing", the use is reported). The ascending head prevents either case from undoing a previous pass. The *reasons*, `R`, `W` and resolution are those of the final pass of this specified iteration and of no other order: a junction that is not typed adds no such step (its `⊥` is below every state, and a larger operand leaves out at least the paths that a
smaller one left out, whose bindings are stale); two implementations that follow it write the same result. Earlier passes contribute to the head, not directly to reports, summaries or outward sends.

### 5.0 Nullable slots and their boundary (KN4 (d))

One checker function reads a slot's flag from the IR document; every entry, call argument/result, return, field read/store and definite-assignment rule below calls it. The rules on `M(p)` and groups themselves read no metadata or compiler flag: Java's `Null ⊔ Ref(p)` is the same binding. This section supplies the flag-dependent exceptions to the statement table.

| Slot/use | Binding and reports | Meaning on the JVM |
|---|---|---|
| entry parameter with `nullable`, never the leading instance `this` | `M((P(k)))` in a group holding `(P(k))`; keep `nonnull(p)` in `assumes`, waiving its first part only | the argument is null or the reference at the parameter's root; if non-null, the reachable rows and unflagged fields still satisfy `nonnull(p)`'s second part |
| call argument for a callee parameter with `nullable` | `const null`, `Null`, `M(p)` report no null reason; without that flag each reports `NULL_ELEMENTS`; other use/class-flow rules remain | pass null or that tree to the same parameter slot; the callee reads this very flag at entry |
| call result whose callee `ret` is `nullable` | target `M((A(s)))` in the group holding `(A(s))`; apply event 3 before binding it; without the flag use `Ref((A(s)))` | the returned reference is null or the fresh result/tree of this call; it shares no owned object with an argument |
| return where the method `ret` is `nullable` | `const null`, `Null`, `M(p)` report no null reason; `ALIAS_RETURN` reads `p` as for `Ref(p)`; without the flag each reports `NULL_ELEMENTS` | return null or the permitted fresh/value tree; a borrowed owned path still cannot escape |
| read of a `nullable` instance reference field with base `Ref(p)` | new binding `M(p ++ [.f])`, then the heap-read group rule; a non-usable base gives its binding with the step added, nullable true | the JVM field holds null or the object at that child slot; a surviving group can prove a subsequent read non-null |
| definite assignment of a `nullable` reference field | outside `DA` and outside every "all fields assigned" requirement of section 4, rules 1 to 3 | the object's default null is a valid value of that field; no constructor assignment is required for this field |
| store `const null` or `Null` into a `nullable` reference field | no `NULLABLE_FIELD` for nullness; `write(q)` then a null store | `putfield` sets that field to null; the root's updated tree carries `none` back to the caller |
| store `M((A(s)))` into a `nullable` field of an owned type | `write(q)` first; move on a non-null execution, null store otherwise; afterwards the value's group is `M(q)` and holds `q`; every other binding rooted at `A(s)` is stale | the fresh object is installed once or the field is cleared; the local's null snapshot still decides which case happened |
| store `M(p)` with `p` not a bare fresh root into such an owned field | `write(q)` and `ALIAS_STORE`, as for `Ref(p)` | a potentially borrowed object would become a stored alias on a non-null execution |
| store `M(p)` into a `nullable` field of a value-class type | `write(q)`, then copy the value on the non-null execution or store null | the immutable object's value can be copied; null is represented by `none` |
| unflagged reference field | a null/`Null`/maybe-null store is `NULLABLE_FIELD`, still `write(q)`; its `DA` obligations remain | no accepted writer leaves this field null where the model requires a child |
| array row | null/`Null`/`M` store is `NULL_ELEMENTS`, still `write(q)` | a nullable containing array does not admit null elements; D12 supplies no row flag |

At a call, independence (5.1 rule 3) and summary effects (rule 4) treat `M(p)` as `Ref(p)`. This over-approximates: on an execution where it is null, the callee reaches nothing through it. Null has no path. Every stale/multiple-path use remains refused. A nullable return changes no `returns.kind` and adds no manifest member: `ir_sha256` identifies the flag-bearing document, V-CALL-2 makes callers read that same callee record, and the promise's `T?` row compares its result. A written nullable parameter whose entry value was null compares null to the model's `none` under same-behavior 3.1 item 2 and the `T?` row.

**Order and reasons.** Classify all operands from the state before the statement, then make the universal write before the store effect, or each summary write before the call's result assignment. A `nullable` flag removes only the nullness report at its listed boundary. It removes no `AMBIGUOUS_PATH`, class-flow `UNSUPPORTED_TYPE`, `ALIAS_STORE`, `ALIAS_RETURN`, `ALIAS_ARGS`, value-class receiver `NULLABLE_FIELD`, static-write refusal or callee refusal. A stale or multiple-path null test reports `AMBIGUOUS_PATH` and refines nothing (section 4). Other uses keep the previous independent reports for stale/multiple paths and forbidden maybe-null values: both may be reported. Canonical ordering/deduplication is section 7, independent of this transfer order.

**Handoff of the existing NULL_ELEMENTS rows.** The consumer implementation task is **M6-T1e**, not this text task. It implements `M(p)`, groups, both refinements, event 3, the universal write, the boundary, V-FLAG-1 and E1 to E3. Its test-writer step derives existing headers again and its reviewer step updates the seven affected review sets before round 1. The 99 candidate rows, the sharper 93 rows and 23 callers in the design's census are inputs, not asserted new verdicts; section 6.2 names the written parts by construct. No fixture or golden changes with this text. The census of the write rule alone predicts no verdict/reason change on record; the implementation's measured goldens decide it. The old maybe-null-test mutant's re-derivation belongs to the milestone's mutation task.

### 5.1 Calls and summaries

**Marker callees (M6, KD3).** Judge a lifted marker method with its marked parameter absent from the state and the type checks (IR 2.3, L40, V-MARK-1 and V-MARK-2). No summary shape names that parameter; no `reads`, `writes`, return component, root or effect is attached to it. The receiver and the ordinary descriptor parameters keep their positions. Its `call` nodes have arguments for those parameters only, so every rule below judges them exactly as for an unmarked callee. A marker that the JVM receives is neither an owned tree handed over nor a nullable model value; L40 has already shown that the null push omitted at the call has no effect and the callee never reads its value.

A marker method with no other own reason belongs to S just like an ordinary method. The largest callable subset S* also requires every lifted callee to have a callable model; only membership in S* lets a caller use the marker method's model. Its own manifest entry nevertheless is `REJECTED`, with the entry-only reason `UNSUPPORTED_TYPE:<marker descriptor>` without `at` or `line` (section 8). That reason is added after the callable closure is determined, and never removes a method from S or S*. Every other own reason and every missing-callee reason still removes it and propagates in the ordinary way. For example `R#copy$default` has no callable model when `R#copy` cannot be modeled; its rejected entry carries both the marker reason and `UNKNOWN_EXTERNAL` for the call. This separates a lifter refusal (no body), a failed own judgement (outside S), a failed callable closure (outside S*) and the marker's entry-only rejection (possibly inside S*).

**Summaries.** A *shape* is a parameter position `k` and a list of steps in which every index step is `[*]` ("some index") and every field step is `.f`. It is written with the parameter's name: `a[*]`, `this.w[*]`, `m[*][*]`, `b.x`. Position 0 is the receiver of an instance method and of a constructor. The *summary* of a method `m` is a pair `Σ(m) = (R, W)` of sets of shapes: `R` has the shape of every `read(q)`, and `W` the shape of every `write(q)`, that the analysis of `m` makes for a path `q` rooted at a parameter, those that its calls make there included (rule 4 below). The sets over-approximate what an execution reads and writes through its parameters: every heap read, store, `check.index` and `alen` of a path rooted at a parameter is in them, and so is what a callee does through an argument. The manifest's `reads` and `writes` are the parameters that occur in `R` and in `W` (section 8): they are what the claim speaks of. The shapes are what call sites use, and they are not a member of the manifest.

**Call sites.** A `call` of `f` in a reachable state, with one argument for each ordinary callee parameter (the receiver first), in their IR order. In the rules below k is that parameter's IR position; a final marker has no argument to judge:
1. *Uses.* A reference argument is `load x` or `const null`, and `x` is a use (section 4): a binding that is stale or has two paths is `AMBIGUOUS_PATH`. A `const null`, a `Null` and an `M` argument report `NULL_ELEMENTS` exactly when the callee's parameter is not `nullable` (5.0); a flagged parameter waives `nonnull(p)`'s first part, not its reachable-child condition. The one reference argument that may be `Null` is the receiver of a constructor, which is a fresh root. A scalar argument has only the `alen`s in it to judge, as in any expression.
2. *Class flow.* An argument of a class type has the descriptor of its parameter, else `UNSUPPORTED_TYPE` (section 3).
3. *Independence.* Let `T` be the arguments of owned types (arrays and owned classes) that are `Ref(pₖ)` or `M(pₖ)`, `pₖ` the path of the argument for the parameter `k`. The arguments of value classes are left out: a value is copied, and nothing can change it (no accepted method writes the object of a value class that it did not build, section 4, rule 4). For two different `k` and `j` in `T`, let `Wₖ` be the set of the paths `pₖ ++ w` for the shapes `(k, w)` of `W(f)`, and `Rⱼ` the set of the paths `pⱼ ++ r` for the shapes `(j, r)` of `R(f) ∪ W(f)`. Two paths *may overlap* when they have the same root and, for as many steps as the shorter one has, each step of one may equal the same step of the other (section 4, "Covering"). The call is rejected with **`ALIAS_ARGS`** when
   - (a) a path of `Wₖ` may overlap a path of `Rⱼ`: the callee writes, through one parameter, a place that it reaches through another; or
   - (b) `k` and `j` are both parameters that the callee writes (they occur in `W(f)`) and `pₖ` and `pⱼ` may overlap: the callee's model hands back both trees, and one write-back could put a stale copy of the part they share over the other.

   So two arguments that overlap are fine when the callee only reads them (`x.dot(x)`), and when the places that it writes and reads through them are different places of one tree (it writes `this.n` and reads the array `this.w` that was passed as the second argument, and writes nothing through that one).
4. *Effects.* For each reference argument `Ref(pₖ)` or `M(pₖ)`, each shape `(k, w)` of `W(f)` is `write(pₖ ++ w)` and each shape of `R(f)` is `read(pₖ ++ w)`. An effect is made only where section 4's typed-junction rule forms its path, for `M(pₖ)` as for `Ref(pₖ)`: an argument that is not
typed at its parameter has none. When that argument is `Ref(pₖ)` and the classes of the parameter and of `pₖ` are reference types, no
execution reaches the call: it is judged as these rules say, and the state after it is `⊥` (section 4). A write ends the paths that it covers (section 4, event 2): a callee that replaces a row, or the object of a field, detaches the object that a local of the caller may still hold.
5. *The receiver of a constructor.* A constructor is called on a receiver `Ref((A(s)))`, the `new` that made the object, or `Ref((P(0)))` in `this(…)`. The call is judged as any call, and its writes at the receiver are the shapes of the callee's `W` at position 0 (`(0, .x)`, `(0, .w, [*])`), added to the receiver's path like any shape of rule 4: they cover the paths that go through those fields, and no path that existed before the object was built (the bare path `(A(s))`, which the `new` made and which a binding names, is covered by no shape). So the local of a `new` keeps its binding after the constructor's call, and `t.x = 1` after `new Box(n, n)` is no `AMBIGUOUS_PATH`. For `this(…)`, `DA` becomes every field (section 4, "Definite assignment"). The `new` and the call make the object together: the receiver stays bound to `(A(s))`. In a constructor of a value class, a call that takes the receiver among its reference arguments is a leave, and a `this(…)` after a leave is `NULLABLE_FIELD` (section 4, "The receiver of a value class").
6. *The result.* A call that returns an array or an object is an allocation site `s`: event 3 runs before the target is bound `Ref((A(s)))`, or `M((A(s)))` when the callee's `ret` is `nullable`, in a group holding `(A(s))`. A callee in S* returns only a fresh array or object, or a value (section 8, `returns`), so the result shares nothing with an argument. A scalar result has no binding.
7. *After the statement* the target of an `assign` has been assigned (event 1 of section 4).

**Narrow arguments.** The checker adds nothing for a `boolean`, `byte`, `short` or `char` argument. The lifter writes such a call only where the IR shows the argument in range of the parameter's type (`docs/ir-spec.md` 3.2.3, L19 (d)), so the callee's `in_range` holds at the call. The forms of 3.2.3 that rest on the caller's own parameters hold because the caller lists `in_range(p)` for each of its parameters of those types (section 8); the forms that rest on a read of an array or of a field hold by the "Values" bullet of standing condition 1 (`docs/promise/assumptions.md` section 3, and `docs/ir-spec.md` A13).

**Why a call is sound.** The caller's model runs the callee's model on copies of the trees and writes back the written ones (section 2); the JVM runs the callee on the heap. Four things make the two agree.
- *The callee's model.* For an ordinary accepted callee, its own claim gives agreement on every execution that satisfies its `A`. A marker callee in S* has the same agreement on its ordinary arguments by the same type, body, summary and closure checks; L40 proves independence from its last JVM argument, and the caller passes `null` with no erased effect. Its entry is not accepted and supplies no `A` or manifest words for the marker. The conditions on the ordinary arguments hold at the call: `nonnull(p)` by rule 1 and C4; `unshared(p)` because the caller's trees are a forest (C2); `in_range(p)` because the lifter linked the call only where the argument is in range; `clinit_ok`, `extracted_constants` when required, `closed_world`, `no_stack_overflow` and `no_oom` because they are the caller's own words, the activation including its callees (section 8); `disjoint(p, q)` for the arguments that rule 3 lets overlap, by the next point.
- *Overlap that does not matter.* When two arguments' footprints overlap but no place that the callee writes is a place that it reaches through another parameter (rule 3a), the JVM's callee reads the same values that it would read on disjoint copies, because a place changes only by a write through the parameter that reaches it. So its execution is the execution on disjoint copies, and the callee's model agreement applies to the copies, a marker callee included.
- *The write-back.* The trees that the callee returns replace the trees at the arguments' paths. Two written arguments that do not overlap (rule 3b) share no part that either write-back could overwrite, so their order does not matter. An argument that is only read and lies inside a written one is handed back, inside the written tree, as it was: the callee's model changes what it writes and nothing else.
- *What the call detaches.* A binding of the caller that goes through a slot that the callee writes is ended (rule 4), so no local is left with a path that now leads to another object.

**Strongly connected components.** The call graph has an edge from `m` to the target of every `call` in the IR of `m`, reachable or not. The methods are judged one component at a time, callees first. Within a component, `Σ` starts empty for every member; each member is analysed (sections 4 and 5) with the current `Σ` of the members and the final `Σ` of every other callee; its new `Σ` is its old `Σ` united with the `R` and `W` of that analysis; and the round is repeated until no `Σ` changes. Each member's analysis uses section 5's accumulated loop heads, including when a null refinement removes a back edge. `Σ` only grows by construction (an analysis of a method that is later rejected can lose a read that an earlier round recorded, when a use becomes unusable, and the union keeps the round from going back), and its shapes are finite (every shape is typed from its parameter's type, section 4, "Typed junctions", so it has at most that type's levels; section 1's
third limit checks it), so the rounds end. The reasons of a method are those of its last analysis, in which every call is judged against a final `Σ`. A call is judged against the `Σ` of its callee whether or not the callee is accepted: the `Σ` of a method is what its analysis found, a rejected method included, and a callee outside S* makes its caller `UNKNOWN_EXTERNAL` anyway (section 8, "Callees"). No accepted method depends on the `Σ` of a method outside S*. A marker method in S* is callable despite its own entry's rejection; its final `Σ` is computed and used with the marker absent, never read from the rejected manifest entry.

### 5.2 JDK model summaries (M5-T2a)

From M5-T2c, a call linked by E2 (`docs/ir-spec.md` 7.2) uses the fixed
summary below, not a summary inferred from JDK bytecode. Target lookup
first uses a method record when one is present, as IR 7.2 requires; the
external summary applies only to a target without a record. The model's
behaviour and exact exception classes are `docs/naming.md`'s JDK table.
`a`, `src`, `dst` and `original` name parameter positions of the model;
`[*]` has the same meaning as in 5.1. A bare array shape reads its length.
Scalar operands have no heap shape. These summaries over-approximate even
length-zero operations; they never remove a write because an input happens
to make it ineffective.

| Admitted rows | R (reads) | W (writes) | Result |
|---|---|---|---|
| `Math.abs`, `min`, `max`, each width | empty | empty | scalar |
| All five `Integer` and all five `Long` rows | empty | empty | scalar |
| `System.arraycopy(src, srcPos, dst, dstPos, length)` | `src`, `src[*]`, `dst` | `dst[*]` | void; updated destination only |
| Whole-array `Arrays.fill(a, v)`, each element type | `a` | `a[*]` | void; updated array only |
| `Arrays.copyOf(original, newLength)`, each element type | `original`, `original[*]` | empty | fresh one-dimensional primitive array |

**Uses, nulls and effects.** The explicit array `check.nonnull`s of 7.2
precede the call. A known null ends the path with `NullPointerException`
and puts the following call in `⊥`; no call-site `NULL_ELEMENTS` is added
there. Reachable calls use reference bindings as 5.1 rule 1 requires.
Stale or ambiguous bindings are still `AMBIGUOUS_PATH`. Effects and
propagation into the caller's `R` and `W` follow 5.1 rule 4, including
writes through a row of a parameter or a field. A model introduces no
new assumption word; the caller's existing words cover its activation.
The model itself also checks null before ranges/sizes, for direct runtime
and conformance calls.

**The equal-path arraycopy exception.** For this exact admitted row alone,
if usable source and destination bindings are the same path (same root
and equal captured steps by section 4), allow them through rule 3a. E2
already makes them one-dimensional arrays of the same primitive type.
There is only one written argument, so rule 3b has no second tree to
write back. Capture source contents as a value before any destination
write, copy the selected source slice into the destination value, and
write back the destination once through that path. This is the pinned
JVM's temporary-copy behaviour for either overlap direction and for equal
positions. All later reads through either local resolve from the same
updated root; the saved source value is not written back.

For different paths, apply 5.1's independence test unchanged. Paths that
may overlap without being equal are `ALIAS_ARGS`; a runtime equality
speculation is never enough. This exception applies to a parameter, a
usable row path or a fresh root alike. It grants no alias permission to
another model or to a lifted wrapper's callers: a wrapper still has its
ordinary summary and is judged by 5.1. Distinct entry parameters retain
the manifest's `disjoint` word. No promise condition is weakened.

**Fresh copyOf results.** Rule 6 of 5.1 gives the result an allocation root
at the call, including a dropped result's allocation site. It shares no
owned cell with the source at every length, including equal length and
zero. A clone of a nested array permitted by G would allocate only the
outer identity and share rows; that is no fresh footprint. E1 has no such
row and grants no summary for it. A future nested-array model needs its
own design and review.

**Writes into statics.** Every shape in W is a write for `statics`, exactly
as an element store through that path is. From the constants activation,
a model writing through an extracted static array or a row of it is
`STATIC_ARRAY_WRITE`, even for zero length, an empty fill or equal copy
positions. Passing a table to `fill`, or as `arraycopy`'s destination,
cannot hide the write behind an external call. This applies transitively
through a lifted wrapper's W too. Reading a table with `copyOf` or as an
`arraycopy` source uses the constants task's read/anchor rules;
`copyOf`'s fresh result is no path rooted at a static. No model writes a
static field itself. This is the cross-task obligation for M5-T1a/T1d
and M5-T2c; M5-T1a's still-pending text supplies the static path and
extraction rules, without changing this write rule.

**Callee acceptance and the manifest.** JDK targets are terminals with
these summaries in the SCC computation of 5.1 and acceptance closure of
section 8; they have no program-method entry. A lifted method is accepted
only if every call either has an accepted lifted callee or links to an
admitted JDK row. For an accepted entry, `callees` lists its lifted targets
only. `externals` lists the admitted JDK target ids called by it or by its
transitive lifted callees, reachable or not, sorted by UTF-8 bytes and
without duplicates. Include the admitted E1 methods in each such root
row's fixed E3 body closure as well: `copyOf` adds `Math.min(II)I` and
`System.arraycopy`; the two `Long` zero-count rows add their `Integer`
rows. The list has one id for `arraycopy` whatever its specialization.
An array-clone site and initializer/implicit-exception code have no
separate E1 model entry; they are covered by the row's reviewed native
reason and the existing words. `closed_world` and `extracted_constants` continue
to propagate over lifted callees; these rows add no trigger of their own.
An unknown platform target never appears in an accepted manifest.

The written fixtures affected by the new link are named in
`plan/M5-tasks.md`, M5-T2a, rule 3(c). The F1b/F1c fixtures, including the
equal-path copy, narrow-argument and unlisted/lookalike cases, are the
planned witnesses. The fixtures and review sets wait for M5-T2b/T2c;
this text commit activates none of them.

### 5.3 Unsigned external summaries (M6-T2a)

The target is one of `docs/ir-spec.md` 7.2's activated and E3-admitted J/K rows, by exact id. The checker consumes that fixed table and the IR; it reads no class file or metadata and never recognises a model by a package/name pattern. A method record takes the ordinary 5.1 rules instead. All fourteen rows are static and scalar-only; their parameters are in JVM descriptor order, and their result is a scalar of that descriptor (B/S returns have the ordinary access conversion). Each has `reads: []`, `writes: []`, returns a scalar, has no updated parameter and creates no fresh ownership root. These are ownership read/write lists, so reading a scalar argument does not put it in `reads`.

| Rows | Scalar result | JVM meaning for ownership |
|---|---|---|
| `Integer.divideUnsigned(II)I`, `remainderUnsigned(II)I`, `compareUnsigned(II)I` | `I` | Reads only the two int values; changes no object or caller local; division/remainder throw ArithmeticException on zero before any observable write |
| `Integer.toUnsignedLong(I)J` | `J` | Reads one int value and returns its zero-extended bits; changes no reachable state |
| `Long.divideUnsigned(JJ)J`, `remainderUnsigned(JJ)J` | `J` | Reads only the two long values; changes no object or caller local; zero divisor throws before any observable write |
| `Long.compareUnsigned(JJ)I` | `I` | Reads two long values, returns their unsigned ordering, and changes no reachable state |
| `UInt.constructor-impl(I)I`, `ULong.constructor-impl(J)J` | `I`, `J`, respectively | Returns the argument bits without allocating an object or moving a reference |
| `UByte.constructor-impl(B)B`, `UShort.constructor-impl(S)S` | B/S boundary, read as `I` | Returns the in-range narrow argument bits, with no allocation or heap write |
| `Intrinsics.compare(II)I` | `I` | Compares two signed int values, including the masked narrow values kotlinc gives it; no reference is read or written |
| `UnsignedKt.uintCompare(II)I`, `ulongCompare(JJ)I` | `I` | Compares unsigned int/long bit patterns and changes no reachable state |

The names abbreviate the exact owners of the IR table, not other classes with those method names. The section-4 sentences there fix quotient, remainder and comparison values. No row writes a static; `clinit_ok` still covers initialization, and 2.6/P2k plus approved v4 establish K's code identity. The empty summary is a statement about the row execution inside A; it is no claim that initializers run no code.

An accepted direct call lists the row's binary-class id in `externals`, never `callees`, with the existing deduplication, order and transitive propagation of section 8. `Intrinsics.compare(II)I` belongs to the unsigned table, and every other Intrinsics method belongs to the catalog; all UnsignedKt methods belong to task 2, but only its two listed comparisons have rows. An unlisted or inactive K call is `UNKNOWN_EXTERNAL` with the ordinary template entry; satisfying G as a closure edge grants no independent summary. In particular a direct `Intrinsics.compare(JJ)I`, unsigned array accessor, `hashCode-impl` or `equals-impl0` gets no unsigned model.

P2k/CP failures stop before a checker document exists, with no method reason. Otherwise the lifter's four-step order, the checker's refused-method pass-through and the existing reason sorting remain (sections 7/8; `docs/ir-spec.md` 7). A bad unsigned flag/signature is a validator error under 10g, not an ownership guess or a new reason code. The scalar summaries relax no alias rule: a lifted wrapper's summary remains computed by 5.1 and callers of the wrapper use it.

**Fixtures read again (rule 3 (c)).** The complete written-source and probe inventory is the searched list in `docs/notes/kotlin-unsigned.md` 3, with pinned branch heads and header selectors; that list is part of this amendment's reading guide. Planned catalog rows `KtUnsigned*`, `JdkUnsignedInt`, `JdkUnsignedLong`, `PitUnsignedHelper` need headers from this text when written. Existing masked-byte and limb arithmetic retain their bytecode operations. `review/M3-T1a`'s `ub-*` remains unknown; the three no-platform shadow runs in the inventory remain ordinary analysed classes; the index probes are read under 2.6's stops, not ownership verdicts.

## 6. The rules

Each rule has a name, the `rule:` token of `covers` (`docs/fixture-format.md` 3.3), the reason code of its rejections, and the clause of section 2 that it keeps. Every rule has at least one accept and one reject example in section 11, except the two that no M4 construct can accept (`monitors`, `statics`: below). The coverage rule asks for both separately (`docs/testing.md` section 9). A reject for `ALIAS_STORE`, `ALIAS_RETURN` or `ALIAS_ARGS` has the evidence `monitor`, and a fixture of it needs a witness that shows the sharing (`docs/fixture-format.md` 6.2). The checker is also cautious about shapes for which no execution shows any: `m[0] = m[0]` shares nothing, and `if (a == null) { m[0] = a; }` for a `Ref` parameter stores `null` or never runs. Both are `ALIAS_STORE` here (the rule is on the path, not on what a run does), and neither can be a reject fixture; the fixtures of these codes use shapes like examples 2 and 3 of section 11. `plan/coverage.toml`'s `[M3]` table has the seven tokens of M3; M4-S2 adds the tokens below to `[M4]`, each as `@accept` and `@reject` except the two said.

| Token | Accepts | Rejects (code) | Keeps |
|---|---|---|---|
| `params-borrowed` | A parameter's arrays and objects, `this` included, and everything below, read and written in place through the parameter or any local bound to it | a reference rooted at a parameter is stored into a slot or a field (`ALIAS_STORE`); one is returned (`ALIAS_RETURN`) | C2 |
| `fresh-allocations` | A fresh array or object (a `new` with its constructor, a call that returns one) moved into a slot or a field once, the local now bound to the slot; a fresh array or object returned; a copy of a parameter's elements into a fresh array | a fresh array or object moved a second time, or a part of one stored (`ALIAS_STORE`); one returned after it was moved (`ALIAS_RETURN`) | C1, C2 |
| `access-paths` | A local that is a reborrow of a parameter, of a row, of a field or of a fresh root, read and written | a local whose path may not be the object that it holds, used (`AMBIGUOUS_PATH`) | C3 |
| `merge-paths` | Two paths that are the same where they meet | two paths where they meet, used after the join (`AMBIGUOUS_PATH`) | C3 |
| `null-elements` | A fresh array of every dimension (`new int[n][m]`); one-path `M` tested/refined, or null/`M` at a nullable boundary (5.0) | a partial allocation (`NULL_ELEMENTS`, the lifter's); null/`M` stored in a row, returned or passed to an unflagged slot; another forbidden maybe-null use (`NULL_ELEMENTS`) | C3, C4 |
| `nonnull-params` | An unflagged parameter under `nonnull(p)`; `M` tested by `nullcmp`/`check.nonnull` and used after its group refinement; null/`M` at a flagged parameter boundary | a maybe-null use outside section 4's tests and 5.0's boundaries (`NULL_ELEMENTS`); stale/multiple paths at a use (`AMBIGUOUS_PATH`) | C3, C4 |
| `callee-models` | A call of a method in S*: a static method, an instance method, a constructor, including a marker callee | a call of a method outside the callable closure (`UNKNOWN_EXTERNAL`); a marker's entry-only rejection is no such failure | |
| `type-classes` | Arrays, value classes and owned classes, final or leaf, as the type of a parameter, `this`, a result, a local or a field; a value-class object stored and returned more than once | a class that is open, a class that a record extends and a class with another superclass among them (`UNSUPPORTED_TYPE`); a flow between two classes (`UNSUPPORTED_TYPE`) | C1, C2 |
| `field-nonnull` | A constructor that assigns every **unflagged** field of array or class type a non-null value before any read and before `this` leaves it; a nullable field cleared or conditionally filled by 5.0; a field stored a non-null value elsewhere; the receiver of a value class stored or passed after its fields are assigned, with no field written after | a field left unassigned on a path, read before it is assigned, `this` passed before every field is assigned, a `null` or maybe-null value stored; a final field of a value class written outside its own constructor's receiver; a field of a value class's receiver written after the receiver left (`NULLABLE_FIELD`) | C4, and C2 for value classes |
| `call-sites` | Arguments that may overlap when the callee writes none of the places that it reaches through the other; arguments of a value class; a fresh array and a parameter in one call | arguments that may overlap when the callee writes a place that it reaches through another (`ALIAS_ARGS`); a null argument (`NULL_ELEMENTS`) | C2 |
| `summaries` | A method that calls itself, and methods that call each other, with writes that the caller's arguments do not meet | the same, when the write is in a callee of a callee, or in the other member of a cycle (`ALIAS_ARGS`) | C2 |
| `dispatch` | A call resolved exactly, or by class-hierarchy analysis, and a method whose activation names a leaf class (`closed_world` in `assumes` for the last two) | a call with no single target (`UNRESOLVED_DISPATCH`, the lifter's) | C1, for the leaf part |
| `identity` | A comparison with `null` | a comparison of two references, an identity hash (`IDENTITY`, the lifter's) | |
| `monitors` | none | `synchronized`, `monitorenter` (`MONITOR`, the lifter's) | |
| `statics` | a scalar or table read of an extracted constant, including a row reborrow and a read-only helper with no reference-static reads | a `putstatic` outside `<clinit>` (`MUTABLE_STATIC`), a direct or callee write through a static path (`STATIC_ARRAY_WRITE`), a static-derived reference stored or returned (`ALIAS_STORE`, `ALIAS_RETURN`) | C1, C3, C4 |
| `exceptions` | A `throw` of a fresh exception of a modeled class | a `throw` of anything else, or of a class whose constructor does more than call its superclass's, or whose chain reaches `java.lang.Error` (the lifter's) | |
| `records` | A record used as a value | a call of a record's generated `equals`, `hashCode` or `toString` (`INVOKEDYNAMIC`, the lifter's) | |
| `object-methods` | Static methods and other names or descriptors, subject to the ordinary rules | a lifted instance `equals(Ljava/lang/Object;)Z`, `hashCode()I` or `toString()Ljava/lang/String;` (`OBJECT_METHOD`) | |

**`params-borrowed`.** "Parameters are borrowed" (PLAN §7). The method may read them and write them in place. No reference to a parameter's array or to a part of it escapes: it is not stored (`ALIAS_STORE`) and not returned (`ALIAS_RETURN`). Why: after `m[0] = m[1]` the two slots name one object. A write through `m[1]` is seen through `m[0]` on the JVM and not in the value model (C2), and the shape rule of `same-behavior.md` 3.1 item 4(a) is broken. The same holds for `m[0] = a` with a second parameter `a`, and for a return of `a` or `m[0]` (the result shares with an argument, item 4(b)). It applies to a path rooted at a parameter whatever its steps, and so to a local that was bound to such a path by a copy or a row read, and to a fresh array after it was moved into a parameter's tree (the binding was rewritten at the move). **From M4 the parameters are also the objects of owned classes, `this` included, and a step of a path can be a field.** `this.w = a` stores a parameter into a field, `this.w = other.w` a part of another parameter, `return this.w` a part of `this`, and `return this` the parameter itself: all of them `ALIAS_STORE` or `ALIAS_RETURN`, and all with the evidence `monitor`. The rule is about owned types. An object of a value class is a value: it may be stored in a field and returned, since a copy of its tree is the object (C2). A constructor's receiver is a parameter of the analysis like another: a constructor that stores one of its array parameters into a field (`this.w = a`) shares the caller's array with the new object, so it copies what it is given, into an array of its own.

**`fresh-allocations`.** A fresh array or object has one owner, a local. It may be *moved*: stored into a slot of a parameter's tree, of a field, or of another fresh root, and then the local, and every other local bound to the root or to a part of it, is rebound to the slot (the model rewrites the paths, section 2). It may be returned, if it was not moved. Why: a second store of the same array would make it two places (`m[0] = t; m[1] = t`), a part of a fresh array stored elsewhere (`g = new int[2][3]; m[0] = g[0]`) would put one row in two trees, and the result of `return t` after `m[0] = t` is a row of the parameter. The sharing in the second case shows to the monitor only if both places are still reachable after the call, so a fixture whose evidence is `monitor` has to keep them so (it also returns `g`, say). **From M4 an allocation is also a `new` and a call that returns an array or an object.** `t = new Box(…)` is a `new` that makes a root `A(s)`, and the constructor's call writes that root and leaves the local bound to it; `c.b = t` then moves the object into the field `b` of `c`, once; `return t` returns it, if it was not moved. A call whose callee is in S* returns a fresh array or object (section 8, `returns`), so its target is a root too. In a constructor, `this.w = new int[n]` moves a fresh array into a field of the object that is being built.

**`access-paths`.** A local bound to a path is a reborrow, and the model reads and writes through the path (section 2). The checker keeps a path while its expressions and the slots on it are as they were, and ends it when a write into a slot may have replaced the object (event 2 of section 4) and when a local that the path reads is assigned (event 1). A path whose index reads the length of an array that is not a parameter's own never starts ("Index expressions"). A later use of such a local is `AMBIGUOUS_PATH`: the JVM's local holds the old object, and the model's path leads to the new one. A write to a *scalar* element or field never ends a path: it changes no object's identity. **From M4 a path goes through fields too, and a call can write.** `t = b.w; b.w = new int[2]; t[0] = 1` is `AMBIGUOUS_PATH`, because the store into `.w` covers the path of `t`. So is `t = m[0]; reset(m); t[0] = 1` when `reset` stores a new row into `m` (section 5.1, rule 4), and not when it writes only the scalars of a row (the shape `m[*][*]` covers no path of one step).

**`merge-paths`.** "If two different paths merge at a join point, the method is rejected with `AMBIGUOUS_PATH`" (PLAN §7). The rule is on *uses*: the join is harmless if the local is assigned again before it is read. Two paths are different when their roots differ or any step differs, an index as a tree and a field by name, so `c ? m[0] : m[1]` and `c ? a.w : b.w` are two paths, and `c ? m[i] : m[i]` is one. A phi for the index (the checker and the emitter joining two index expressions into a variable that each arm assigns) would accept `c ? m[0] : m[1]`; v1 does not have it.

**`null-elements`.** `anewarray` and partial `multianewarray` still create forbidden null rows (the lifter's `NULL_ELEMENTS`). A store of null, `Null` or `M` into a row is `NULL_ELEMENTS` and still calls `write(q)`. An unflagged return or callee parameter refuses null/`M` with the same code. A `nullable` slot has only 5.0's exceptions; array elements have no flag. A null test or `check.nonnull` of a non-stale one-path `M` refines its copy group for every compiler (section 4), so it is no longer a reason to reject. No metadata supplies that refinement.

**`nonnull-params`.** Keep `nonnull(p)` for every reference parameter, including a nullable one, with only its first part waived by the flag. An unflagged parameter starts `Ref((P(k)))`; a nullable parameter starts `M((P(k)))`. `check.nonnull` remains in the IR and model: it is a no-op on `Ref`, and throws or refines on `M`. A snapshot null comparison is also a permitted refinement. A local's maybe-null state is judged by these same rules even when it arose from a Java branch or Kotlin local with no slot flag.

**`callee-models`.** An accepted method has a Lean function, so every method that it calls has one (section 8, "Callees"). From M4 a callee is a static method, an instance method, a constructor, or the one `target` of a call that the lifter resolved (`dispatch`), and the lifter has already refused the calls whose callee it could not lift or link (`UNKNOWN_EXTERNAL`, `docs/ir-spec.md` 7.1, with the platform's classes); the checker's part is the callees outside its callable closure S*, including KD4's own-judgement rejections. A marker callee's entry-only rejection is excluded from that test (5.1).

**`type-classes`.** Section 3. A parameter, result, local or constant of the type of an open class is `UNSUPPORTED_TYPE:<descriptor>`; so is a flow of one class into a place of another. The three classes are decided from the records alone, so the reports do not depend on which methods the document has. Why *final or leaf, no other superclass*: the promise defines the equality of an object only for a final class or a leaf class (`same-behavior.md` section 2), and the model has a structure for each such class and none for a hierarchy. A class with another superclass, a class that a record extends, an abstract class and an interface are therefore not types of M4 (section 10); a *call* through an interface, to a final or leaf class that implements it, is (`dispatch`). A leaf class is a type only under `closed_world`: every method that names one lists the word (section 8), which leaves out the executions that meet an object of a subclass outside the analysed classes. The leaf condition is part of this rule, since it is the class condition of value and owned classes, and its `closed_world` part is `dispatch`'s: no token of its own. Value classes are exempt from the forest: their objects are values, which holds because an object is complete when its constructor returns and is not written afterwards (section 3; section 4, "The receiver of a value class", is what the checker adds to L32 for it).

**`field-nonnull`.** An unflagged reference field is definitely assigned non-null before observation, and no accepted method assigns null/`M` to it (section 4); a nullable field has 5.0's exception to definite assignment, stores and reads. Both stores call `write(q)`, including refused null stores. Kotlin `var w: IntArray? = null` is therefore a valid nullable-field null store once the field is flagged, while an unflagged `lateinit var w: IntArray` keeps its constructor obligation. A field getter that returns a borrowed owned path is still `ALIAS_RETURN`; a nullable annotation does not permit it to escape. The following receiver/copy rules still apply, counting only unflagged reference fields for definite assignment. **The field of a constructor's receiver is `NULLABLE_FIELD` in three more ways that need no store**: it is read before it is assigned, `this` is passed to a call before every field is assigned (the callee's `nonnull(this)` would be false), and a path of the constructor returns before every field is assigned. **And in three more for a value class** (section 4, "The receiver of a value class"; the code is the rule's because the reason is the same, that a copy must see the field as it is: the object is not yet its final value): the receiver is stored into a field of a value class before every field is assigned (rule 2); a final field of a value class is written by anything but a constructor of its class through its own receiver (rule 4: `Pt(Pt o) { o.x = 7; … }`); and a field of the receiver is written, or `this(…)` is called, after the receiver left (rule 5: `Pt(int v, Wrap w) { w.pt = this; this.x = v; }`). A field of an owned class needs none of this, since its object is never copied.

**`call-sites`.** "Call sites use callee summaries... Arguments whose paths may overlap are allowed only if the callee writes none of them; otherwise `ALIAS_ARGS` (for example `x.mul(x)` when `mul` writes `this`)" (PLAN §7). Section 5.1 makes it exact: the summary says where in each argument's tree the callee reads and writes, "may overlap" is the relation of section 4's "Covering" on whole paths, and the condition is on the places that a callee writes against the places that it reaches through another parameter, which is weaker than PLAN's "writes none of them" and implies it for whole arguments. `x.mul(x)` where `mul` writes `this.w[*]` and reads `y.w[*]` is rejected (the place written through `this` may be the place read through `y`), and so is it where `mul` writes `this` and reads `y` in any way that reaches the same fields; `x.dot(x)` where `dot` only reads is accepted; `fill(this, this.w)` where the callee writes `this.n` and only reads `a[*]` is accepted, and where it writes `a[*]` as well is rejected by 3b. A callee's words are not the caller's (`assumptions.md` section 4, "Callees"): the call is judged here, from the caller's bindings and the callee's summary, and the callee's `assumes` are shown to hold in section 5.1, "Why a call is sound". An argument of a value class is left out, and a fresh root is a root of its own, so `copy(t, a)` with `t` fresh and `a` a parameter is accepted.

**`summaries`.** "Summaries are computed bottom-up over the call graph's strongly connected components, each iterated to a fixpoint" (PLAN §7). Section 5.1: a component starts with empty summaries and the members are analysed until none changes, so a recursive method's summary has the writes of its own recursive calls and a mutual recursion has the writes of the other member. A call is judged against the final summary, so `ev(a, b)` that calls `od(a, b)` that writes `a` is `ALIAS_ARGS` at a call `ev(x, x)` of a caller, though `ev` itself writes nothing in its own body. A self-recursive writer (`fill(a, i)` calling `fill(a, i + 1)`) is accepted: the call passes one array.

**`dispatch`.** The lifter resolves each call of an instance method (`docs/ir-spec.md` L34) and writes `dispatch`: `exact` (the callee is private or final, or the class that the instruction names is final, or the instruction is an `invokespecial`) or `cha` (class-hierarchy analysis over the analysed classes found one target). A call with no single target is refused by the lifter with `UNRESOLVED_DISPATCH`, and so is its method. The checker judges the `target` of a call like any other callee, and lists `closed_world` in the `assumes` of a method whose activation has a `cha` call or names a leaf class: its own calls and classes and those of its callees, reachable or not (section 8). The word excludes the executions on which a class outside the analysed classes overrides or implements the target of a `cha` call (case 1 of `assumptions.md` section 2) and those in which the activation meets an object of a class outside the analysed classes that extends a leaf class that it names (case 2). The checker needs nothing else for dispatch: a call has one target, so there is no merge of targets to judge. With the classes of section 3 a `cha` call is an `invokeinterface` of an interface whose one implementation is a final or leaf class, or an `invokevirtual` through a leaf class whose method no analysed class overrides: a leaf class has no analysed subclass, so the one selection is the class's own method. (An inherited method of `Object` has a platform callee, which the lifter refuses, `UNKNOWN_EXTERNAL`.) An `invokevirtual` on a receiver of a final class is `exact`, and so is one whose method is private or final, in a leaf class too; the call names the leaf class all the same, so the method lists the word. Neither of the two receivers that L34's argument does not reach (*G1* and *G2*, `docs/ir-spec.md` L34, "The reach of that argument") can occur on an execution that satisfies `closed_world`: the receiver is an object of a final or leaf class itself, an analysed class whose selection the lifter computed.

**`identity`.** The model has no identity: a Lean value has none, and two references that name one object differ from two that name equal ones only through writes. The lifter refuses what compares or hashes identity: `if_acmpeq` and `if_acmpne` with no `null` operand, `System.identityHashCode` and a call that resolves to `Object.hashCode()` (`IDENTITY`, `docs/ir-spec.md` L37). A comparison with `null` is a `nullcmp`, and fine (PLAN §7). The checker reports nothing for it: the entry of a refused method copies the reason (section 7). Evidence `shared-vs-copied`.

**`statics` (M5).** A `load static` is accepted exactly when its field triple names an extracted constant in the validated document. A scalar is its value, with the access-width conversion of ir-spec.md 3.1. An array is `Ref(S(F))`; local copies, row loads, joins and index invalidation use the existing path rules. It is never an allocation `A(s)`, a parameter, or a movable root. This gives `OwnStaticArrayRead` and `OwnClinitTable` their accept once their headers and bytes agree with L38; the planned fixtures are not activated by this text.

- A `putstatic` outside `<clinit>` stays `MUTABLE_STATIC`, with no `ALIAS_STORE` beside it. No `store static` exists in valid IR. An initializer's `putstatic` is read only by L38's extraction grammar.
- A store through **any descendant of S(F)** is `STATIC_ARRAY_WRITE`, whether it writes a scalar, replaces a row, or comes through a local alias. At a call, any summary write to an actual argument rooted at S(F) is the same code **at the call**. The checker enforces this even when L38's bytecode reason flow did not find it. A call is not made safe by writing the same value back: this is a rule on writes, not their observed effects.
- A static-derived reference stored into another owned tree is `ALIAS_STORE`; it is never a fresh move. A static-derived array returned, including a row reached through a local, is `ALIAS_RETURN`: the result's footprint can have been reachable from a static at entry (same-behavior.md 3.1 item 4(b)), so this is a conservative refusal even if initialization happened during this particular activation. Fresh arrays that copy its **scalar values** may be stored and returned by the usual rules.
- A constant table or row may be passed to a callee only when no actual argument rooted in a static is written, and the callee's **whole transitive call closure reads no reference-valued static field**. The latter conservative check uses a set of constant triples per method, propagated to a fixed point over SCCs beside section 5.1's parameter summaries. A closure can still read scalar constants. A reference-static read in that closure makes the call `ALIAS_ARGS`, even if the reflected fields were disjoint: outside code before the anchors can arrange sharing while preserving their constant values. This keeps point 2 of `unshared(p)` without relying on an unpromised identity relation between different fields. In particular `helper(T)` with `helper` reading T through `getstatic` is refused, even for a read-only helper. Unknown callees remain `callee-models`' refusals.
- For a helper satisfying these checks, passing a frozen table is the existing read-only borrowing case: no write to the borrowed tree can make an alias observable, no owned reference can escape, and all reads are functions of the tree's scalar values. The caller's abstract tree therefore gives the same helper result even when the concrete frozen graph shares a row. This extends the read-only call argument of section 5.1, not the assumptions on ordinary reference parameters; writes to ordinary parameters still require the forest. Scalar results and fresh trees of copied scalars are safe; a helper returning a borrowed row is already `params-borrowed`'s `ALIAS_RETURN`.

`extracted_constants` is listed **exactly** when the activation can read a static field: any `load static`, scalar or array, in the method or its transitive callee closure, reachable or not. It occupies section 8's existing item 6, once. `clinit_ok` remains listed for every accepted method; no assumption word is added. The field's anchor, later initializer writes and outside writers are precisely the approved word's three parts; a write by the activation after the anchor remains a counterexample if the checker misses it, not an execution outside A.

**The monitor.** Rule (3) of the heap monitor (PLAN 9.2; fixture-format.md 6.3) walks static fields of analysed classes as well as argument roots when checking that the result's footprint was not reachable at entry from a static. It checks rows as well as outer arrays, and uses identity; a returned constant table is not rescued by equal scalar contents. Its analysed-class walk is weaker than the promise's every-static-field condition (soundness.md 7). `static-write` witnesses still make a changed cell observable; direct and call-mediated writes need witnesses under the fixture checklist, not a changed verdict fixture.

**`monitors`.** `MONITOR` is the lifter's: a `synchronized` method, `monitorenter` and `monitorexit`, with `EXCEPTION_HANDLER` beside it for the exception table that a `synchronized` block makes. The checker reports nothing. A held lock is not witnessed (PLAN §9.4), so the code has the evidence `none`, and the rule has no accept: no construct of M4 is the rule's accept.

**`statics`.** From M5, every external write summary is a write through the argument path, including an extracted static array (5.2). The constants task defines the static bindings and read rules; the JDK activation must preserve `STATIC_ARRAY_WRITE` for those writes. Through M4, `MUTABLE_STATIC` and `STATIC_ARRAY_WRITE` are the lifter's (`docs/ir-spec.md` L38): `putstatic` outside `<clinit>`, and a store whose array or object derives from a static. `getstatic` is `UNSUPPORTED_INSN:getstatic` until M5. The checker reports nothing, and a method that has a `putstatic` has no body for it, so `ALIAS_STORE` is not reported beside `MUTABLE_STATIC`. Evidence `static-write`. The rule has no accept until M5 reads constants.

**`exceptions`.** A `throw` of a fresh exception: the checker's rule is the row of section 5 (the state after is `⊥`; nothing is read or written), and what makes it sound is the lifter's: an exception is its class (D11), and a class is modeled only if it is a predefined class or an analysed class whose constructors are trivial and whose chain reaches a predefined class, which no `java.lang.Error` does (`docs/ir-spec.md` L35, 2.6; `docs/promise/assumptions.md` section 5). Every other `throw` and every handler is refused by the lifter, with the codes of `docs/ir-spec.md` section 7 (`UNSUPPORTED_INSN:athrow` for a value that is not fresh, `UNSUPPORTED_TYPE` for an analysed class that is not modeled, `UNSUPPORTED_INSN:new` for a platform class that is not predefined, `EXCEPTION_HANDLER`). The checker never meets an exception as a value.

**`records`.** A record is an object class whose `super` is `java.lang.Record`: a value class when its components are scalars or value classes, and an owned class when one is an array. Its constructor calls `Record.<init>`, which is no step (L33), and its accessors are plain `getfield` methods. A call to its generated `equals`, `hashCode` or `toString` is `INVOKEDYNAMIC` at the call (L39), and the lifter refuses the method. The checker reports nothing.

### 6.1 Active fixture parts and their evidence

**M4-T3b (2026-10-08).** The following active fixture parts witness each rule above, including the M3 array forms and the M4 object, call and leaf forms. This index records concrete accept and reject examples under the existing rules. Each cited part declares the row's `rule:<name>` in `covers`, the shown verdict and the shown evidence kind. The [fixture format](fixture-format.md#33-covers) defines how those tokens count.

Paths in the table are relative to `tests/fixtures/`; each link goes to the source file. A `::` suffix lists exact header selectors, including a class prefix where the header has one. Without a suffix, every active judged part of that file has the row's token, verdict and evidence. Java parts are checked under both `javac` and `ecj`, and Kotlin parts under `kotlinc`. Only the cited parts of a mixed file count: for example, `OwnCalleeRow`'s rejected `wrap` and `wrapTwice` cover `callee-models`, whereas its rejected `clear` covers `null-elements`; `OwnMaybeNullEscape`'s accepted `sameGroup` is not one of its rejected boundary uses; `OwnArgsSelf`'s accepted `add` is not one of its rejected call sites. Under section 4's null refinements, `OwnMaybeNullUse`'s `may` and `testedFirst` and `OwnCalleeRejected`'s `f` are accepted; section 5.1 also admits `f`'s callers `g` and `h`.

Every cited method has a passing saved result in `tests/fixtures/expected/evidence/<compiler>/<path-without-extension>.evidence.json` (`docs/fixture-format.md` 12.1). For example, the Java `OwnFreshMoveField` results are `expected/evidence/javac/java/ownership/OwnFreshMoveField.evidence.json` and the corresponding `ecj` file; its Kotlin twin's is `expected/evidence/kotlinc/kotlin/ownership/OwnFreshMoveField.evidence.json`. The result records the resolved method id, the header verdict, the manifest status/reasons and each evidence kind's `pass`. `diff+monitor` means equality with the model and no heap-monitor violation; `monitor`, `shared-vs-copied` and `static-write` mean that the declared witness passed the attributed check of `docs/fixture-format.md` 6.2. `none` checks the verdict and reasons alone.

The scope exceptions are the ones already fixed above and in `plan/coverage.toml`: `monitors` and `statics` have no accept in M4, so their rows cite rejects only; `records` is Java-only (`[M4]`, not `[M4.kotlin]`, and M4-F1b's Java-only list). For `null-elements`, Java's `OwnMultiFull` covers full multidimensional allocation, while Kotlin's `OwnFreshReturn` covers non-null primitive-array allocation; no `OwnMultiFull.kt` is claimed. For `statics`, Java's `OwnStaticArrayWrite` and `OwnStaticArrayWriteNested` write through a table that is an extracted constant: steps 1 and 2 let the method through, and the store's `STATIC_ARRAY_WRITE` is a row of step 3 (`docs/ir-spec.md` L38 and section 7; M5-T2-f1, J6). In their Kotlin twins the `object`'s `<clinit>` also builds `INSTANCE`, outside L38.3, so each read of the table is `CLINIT_SIDE_EFFECT`, a reason of step 1, and step 3 is not asked: those parts are `REJECT` with `reason: CLINIT_SIDE_EFFECT` and `evidence: none`, and they witness no rule of section 6. Kotlin's `statics` row cites the two `MUTABLE_STATIC` parts; no `OwnStaticArrayWrite.kt` or `OwnStaticArrayWriteNested.kt` is claimed. The leaf fixtures witness the declared leaf types and their models, not the executions involving outside subclasses excluded by `closed_world` (section 0; `docs/promise/assumptions.md` section 5).

| Rule (`rule:` token) | Verdict | Java fixture parts | Kotlin fixture parts | Declared evidence |
|---|---|---|---|---|
| `params-borrowed` | `ACCEPT` | [java/ownership/OwnParamWriteArray.java](../tests/fixtures/java/ownership/OwnParamWriteArray.java); [java/ownership/OwnParamWriteInPlace.java](../tests/fixtures/java/ownership/OwnParamWriteInPlace.java) | [kotlin/ownership/OwnParamWriteArray.kt](../tests/fixtures/kotlin/ownership/OwnParamWriteArray.kt); [kotlin/ownership/OwnParamWriteInPlace.kt](../tests/fixtures/kotlin/ownership/OwnParamWriteInPlace.kt) | `diff+monitor` |
| `params-borrowed` | `REJECT` | [java/ownership/OwnStoreRowAlias.java](../tests/fixtures/java/ownership/OwnStoreRowAlias.java); [java/ownership/OwnStoreParamToField.java](../tests/fixtures/java/ownership/OwnStoreParamToField.java); [java/ownership/OwnReturnParam.java](../tests/fixtures/java/ownership/OwnReturnParam.java); [java/ownership/OwnReturnField.java](../tests/fixtures/java/ownership/OwnReturnField.java) | [kotlin/ownership/OwnStoreRowAlias.kt](../tests/fixtures/kotlin/ownership/OwnStoreRowAlias.kt); [kotlin/ownership/OwnStoreParamToField.kt](../tests/fixtures/kotlin/ownership/OwnStoreParamToField.kt); [kotlin/ownership/OwnReturnParam.kt](../tests/fixtures/kotlin/ownership/OwnReturnParam.kt); [kotlin/ownership/OwnReturnField.kt](../tests/fixtures/kotlin/ownership/OwnReturnField.kt); [kotlin/ownership/OwnNullFieldSetter.kt](../tests/fixtures/kotlin/ownership/OwnNullFieldSetter.kt) | `monitor` |
| `fresh-allocations` | `ACCEPT` | [java/ownership/OwnFreshReturn.java](../tests/fixtures/java/ownership/OwnFreshReturn.java); [java/ownership/OwnFreshMoveIntoRow.java](../tests/fixtures/java/ownership/OwnFreshMoveIntoRow.java); [java/ownership/OwnFreshMoveField.java](../tests/fixtures/java/ownership/OwnFreshMoveField.java) | [kotlin/ownership/OwnFreshReturn.kt](../tests/fixtures/kotlin/ownership/OwnFreshReturn.kt); [kotlin/ownership/OwnFreshMoveIntoRow.kt](../tests/fixtures/kotlin/ownership/OwnFreshMoveIntoRow.kt); [kotlin/ownership/OwnFreshMoveField.kt](../tests/fixtures/kotlin/ownership/OwnFreshMoveField.kt) | `diff+monitor` |
| `fresh-allocations` | `REJECT` | [java/ownership/OwnMoveRowTwice.java](../tests/fixtures/java/ownership/OwnMoveRowTwice.java); [java/ownership/OwnMoveRowThenReturn.java](../tests/fixtures/java/ownership/OwnMoveRowThenReturn.java); [java/ownership/OwnMoveTwice.java](../tests/fixtures/java/ownership/OwnMoveTwice.java); [java/ownership/OwnMoveThenReturn.java](../tests/fixtures/java/ownership/OwnMoveThenReturn.java) | [kotlin/ownership/OwnMoveRowTwice.kt](../tests/fixtures/kotlin/ownership/OwnMoveRowTwice.kt); [kotlin/ownership/OwnMoveRowThenReturn.kt](../tests/fixtures/kotlin/ownership/OwnMoveRowThenReturn.kt); [kotlin/ownership/OwnMoveTwice.kt](../tests/fixtures/kotlin/ownership/OwnMoveTwice.kt); [kotlin/ownership/OwnMoveThenReturn.kt](../tests/fixtures/kotlin/ownership/OwnMoveThenReturn.kt) | `monitor` |
| `access-paths` | `ACCEPT` | [java/ownership/OwnLocalReborrow.java](../tests/fixtures/java/ownership/OwnLocalReborrow.java); [java/ownership/OwnFreshMoveThenWrite.java](../tests/fixtures/java/ownership/OwnFreshMoveThenWrite.java) | [kotlin/ownership/OwnLocalReborrow.kt](../tests/fixtures/kotlin/ownership/OwnLocalReborrow.kt); [kotlin/ownership/OwnFreshMoveThenWrite.kt](../tests/fixtures/kotlin/ownership/OwnFreshMoveThenWrite.kt) | `diff+monitor` |
| `access-paths` | `REJECT` | [java/ownership/OwnStaleRowMove.java](../tests/fixtures/java/ownership/OwnStaleRowMove.java); [java/ownership/OwnStaleIndexInc.java](../tests/fixtures/java/ownership/OwnStaleIndexInc.java) | [kotlin/ownership/OwnStaleRowMove.kt](../tests/fixtures/kotlin/ownership/OwnStaleRowMove.kt); [kotlin/ownership/OwnStaleIndexInc.kt](../tests/fixtures/kotlin/ownership/OwnStaleIndexInc.kt) | `none` |
| `merge-paths` | `ACCEPT` | [java/ownership/OwnSamePathJoin.java](../tests/fixtures/java/ownership/OwnSamePathJoin.java); [java/ownership/OwnJoinThenReassign.java](../tests/fixtures/java/ownership/OwnJoinThenReassign.java) | [kotlin/ownership/OwnSamePathJoin.kt](../tests/fixtures/kotlin/ownership/OwnSamePathJoin.kt); [kotlin/ownership/OwnJoinThenReassign.kt](../tests/fixtures/kotlin/ownership/OwnJoinThenReassign.kt) | `diff+monitor` |
| `merge-paths` | `REJECT` | [java/ownership/OwnAmbigIfJoin.java](../tests/fixtures/java/ownership/OwnAmbigIfJoin.java); [java/ownership/OwnAmbigTernary.java](../tests/fixtures/java/ownership/OwnAmbigTernary.java) | [kotlin/ownership/OwnAmbigIfJoin.kt](../tests/fixtures/kotlin/ownership/OwnAmbigIfJoin.kt); [kotlin/ownership/OwnAmbigTernary.kt](../tests/fixtures/kotlin/ownership/OwnAmbigTernary.kt) | `none` |
| `null-elements` | `ACCEPT` | [java/ownership/OwnMultiFull.java](../tests/fixtures/java/ownership/OwnMultiFull.java) | [kotlin/ownership/OwnFreshReturn.kt](../tests/fixtures/kotlin/ownership/OwnFreshReturn.kt) | `diff+monitor` |
| `null-elements` | `REJECT` | [java/ownership/OwnNullElemsNew2D.java](../tests/fixtures/java/ownership/OwnNullElemsNew2D.java); [java/ownership/OwnNullStoreRow.java](../tests/fixtures/java/ownership/OwnNullStoreRow.java) | [kotlin/ownership/OwnNullElemsNew2D.kt](../tests/fixtures/kotlin/ownership/OwnNullElemsNew2D.kt); [kotlin/ownership/OwnNullStoreRow.kt](../tests/fixtures/kotlin/ownership/OwnNullStoreRow.kt) | `none` |
| `nonnull-params` | `ACCEPT` | [java/ownership/OwnNonNullParam.java](../tests/fixtures/java/ownership/OwnNonNullParam.java) | [kotlin/ownership/OwnNonNullParam.kt](../tests/fixtures/kotlin/ownership/OwnNonNullParam.kt); [kotlin/spec/KtIntrinsicsNoop.kt](../tests/fixtures/kotlin/spec/KtIntrinsicsNoop.kt) | `diff+monitor` |
| `nonnull-params` | `REJECT` | [java/ownership/OwnMaybeNullEscape.java](../tests/fixtures/java/ownership/OwnMaybeNullEscape.java) :: `passMaybe` | [kotlin/ownership/OwnMaybeNullEscape.kt](../tests/fixtures/kotlin/ownership/OwnMaybeNullEscape.kt) :: `storeMaybe` | `none` |
| `callee-models` | `ACCEPT` | [java/ownership/OwnCalleeAccepted.java](../tests/fixtures/java/ownership/OwnCalleeAccepted.java) | [kotlin/ownership/OwnCalleeAccepted.kt](../tests/fixtures/kotlin/ownership/OwnCalleeAccepted.kt) | `diff+monitor` |
| `callee-models` | `REJECT` | [java/ownership/OwnCalleeRow.java](../tests/fixtures/java/ownership/OwnCalleeRow.java) :: `wrap`, `wrapTwice` | [kotlin/ownership/OwnCalleeRow.kt](../tests/fixtures/kotlin/ownership/OwnCalleeRow.kt) :: `wrap`, `wrapTwice` | `none` |
| `type-classes` | `ACCEPT` | [java/ownership/OwnTypeImmutableValue.java](../tests/fixtures/java/ownership/OwnTypeImmutableValue.java); [java/ownership/OwnTypeFinalMutable.java](../tests/fixtures/java/ownership/OwnTypeFinalMutable.java); [java/ownership/OwnTypeLeafValue.java](../tests/fixtures/java/ownership/OwnTypeLeafValue.java); [java/ownership/OwnTypeNonFinal.java](../tests/fixtures/java/ownership/OwnTypeNonFinal.java) | [kotlin/ownership/OwnTypeImmutableValue.kt](../tests/fixtures/kotlin/ownership/OwnTypeImmutableValue.kt); [kotlin/ownership/OwnTypeFinalMutable.kt](../tests/fixtures/kotlin/ownership/OwnTypeFinalMutable.kt); [kotlin/ownership/OwnTypeLeafValue.kt](../tests/fixtures/kotlin/ownership/OwnTypeLeafValue.kt); [kotlin/ownership/OwnTypeNonFinal.kt](../tests/fixtures/kotlin/ownership/OwnTypeNonFinal.kt) | `diff+monitor` |
| `type-classes` | `REJECT` | [java/ownership/OwnTypeInterface.java](../tests/fixtures/java/ownership/OwnTypeInterface.java); [java/ownership/OwnTypeLeafExtended.java](../tests/fixtures/java/ownership/OwnTypeLeafExtended.java) | [kotlin/ownership/OwnTypeInterface.kt](../tests/fixtures/kotlin/ownership/OwnTypeInterface.kt); [kotlin/ownership/OwnTypeLeafExtended.kt](../tests/fixtures/kotlin/ownership/OwnTypeLeafExtended.kt) | `none` |
| `field-nonnull` | `ACCEPT` | [java/ownership/OwnFieldAllPaths.java](../tests/fixtures/java/ownership/OwnFieldAllPaths.java); [java/ownership/OwnTypeLeafField.java](../tests/fixtures/java/ownership/OwnTypeLeafField.java); [java/ownership/OwnTypeLeafCtor.java](../tests/fixtures/java/ownership/OwnTypeLeafCtor.java) | [kotlin/ownership/OwnFieldAllPaths.kt](../tests/fixtures/kotlin/ownership/OwnFieldAllPaths.kt); [kotlin/ownership/OwnTypeLeafField.kt](../tests/fixtures/kotlin/ownership/OwnTypeLeafField.kt); [kotlin/ownership/OwnTypeLeafCtor.kt](../tests/fixtures/kotlin/ownership/OwnTypeLeafCtor.kt) | `diff+monitor` |
| `field-nonnull` | `REJECT` | [java/ownership/OwnNullFieldUnset.java](../tests/fixtures/java/ownership/OwnNullFieldUnset.java); [java/ownership/OwnNullFieldSetter.java](../tests/fixtures/java/ownership/OwnNullFieldSetter.java) | [kotlin/ownership/OwnNullFieldUnset.kt](../tests/fixtures/kotlin/ownership/OwnNullFieldUnset.kt) | `none` |
| `call-sites` | `ACCEPT` | [java/ownership/OwnArgsSelfReadOnly.java](../tests/fixtures/java/ownership/OwnArgsSelfReadOnly.java); [java/ownership/OwnArgsDisjoint.java](../tests/fixtures/java/ownership/OwnArgsDisjoint.java); [java/ownership/OwnArgsFreshAndParam.java](../tests/fixtures/java/ownership/OwnArgsFreshAndParam.java) | [kotlin/ownership/OwnArgsSelfReadOnly.kt](../tests/fixtures/kotlin/ownership/OwnArgsSelfReadOnly.kt); [kotlin/ownership/OwnArgsDisjoint.kt](../tests/fixtures/kotlin/ownership/OwnArgsDisjoint.kt); [kotlin/ownership/OwnArgsFreshAndParam.kt](../tests/fixtures/kotlin/ownership/OwnArgsFreshAndParam.kt) | `diff+monitor` |
| `call-sites` | `REJECT` | [java/ownership/OwnArgsSelf.java](../tests/fixtures/java/ownership/OwnArgsSelf.java) :: `twice`, `doubleIt` | [kotlin/ownership/OwnArgsSelf.kt](../tests/fixtures/kotlin/ownership/OwnArgsSelf.kt) :: `twice`, `OwnArgsSelfKt#doubleIt` | `monitor` |
| `summaries` | `ACCEPT` | [java/ownership/OwnSummarySelfRecursion.java](../tests/fixtures/java/ownership/OwnSummarySelfRecursion.java); [java/ownership/OwnSummaryMutualRead.java](../tests/fixtures/java/ownership/OwnSummaryMutualRead.java); [java/ownership/OwnSummaryMutualWrite.java](../tests/fixtures/java/ownership/OwnSummaryMutualWrite.java) :: `evenPair`, `oddPair` | [kotlin/ownership/OwnSummarySelfRecursion.kt](../tests/fixtures/kotlin/ownership/OwnSummarySelfRecursion.kt); [kotlin/ownership/OwnSummaryMutualRead.kt](../tests/fixtures/kotlin/ownership/OwnSummaryMutualRead.kt); [kotlin/ownership/OwnSummaryMutualWrite.kt](../tests/fixtures/kotlin/ownership/OwnSummaryMutualWrite.kt) :: `evenPair`, `oddPair` | `diff+monitor` |
| `summaries` | `REJECT` | [java/ownership/OwnSummaryTransitive.java](../tests/fixtures/java/ownership/OwnSummaryTransitive.java) :: `callWrapSame`; [java/ownership/OwnSummaryMutualWrite.java](../tests/fixtures/java/ownership/OwnSummaryMutualWrite.java) :: `callEvenSame` | [kotlin/ownership/OwnSummaryTransitive.kt](../tests/fixtures/kotlin/ownership/OwnSummaryTransitive.kt) :: `callWrapSame`; [kotlin/ownership/OwnSummaryMutualWrite.kt](../tests/fixtures/kotlin/ownership/OwnSummaryMutualWrite.kt) :: `callEvenSame` | `monitor` |
| `dispatch` | `ACCEPT` | [java/ownership/OwnDispatchFinalClass.java](../tests/fixtures/java/ownership/OwnDispatchFinalClass.java); [java/ownership/OwnDispatchPrivate.java](../tests/fixtures/java/ownership/OwnDispatchPrivate.java); [java/ownership/OwnDispatchFinalMethod.java](../tests/fixtures/java/ownership/OwnDispatchFinalMethod.java); [java/ownership/OwnDispatchLeaf.java](../tests/fixtures/java/ownership/OwnDispatchLeaf.java); [java/ownership/OwnDispatchInterfaceOne.java](../tests/fixtures/java/ownership/OwnDispatchInterfaceOne.java) | [kotlin/ownership/OwnDispatchFinalClass.kt](../tests/fixtures/kotlin/ownership/OwnDispatchFinalClass.kt); [kotlin/ownership/OwnDispatchPrivate.kt](../tests/fixtures/kotlin/ownership/OwnDispatchPrivate.kt); [kotlin/ownership/OwnDispatchFinalMethod.kt](../tests/fixtures/kotlin/ownership/OwnDispatchFinalMethod.kt); [kotlin/ownership/OwnDispatchLeaf.kt](../tests/fixtures/kotlin/ownership/OwnDispatchLeaf.kt); [kotlin/ownership/OwnDispatchInterfaceOne.kt](../tests/fixtures/kotlin/ownership/OwnDispatchInterfaceOne.kt) | `diff+monitor` |
| `dispatch` | `REJECT` | [java/ownership/OwnDispatchInterfaceTwo.java](../tests/fixtures/java/ownership/OwnDispatchInterfaceTwo.java); [java/ownership/OwnDispatchOverride.java](../tests/fixtures/java/ownership/OwnDispatchOverride.java) | [kotlin/ownership/OwnDispatchInterfaceTwo.kt](../tests/fixtures/kotlin/ownership/OwnDispatchInterfaceTwo.kt); [kotlin/ownership/OwnDispatchOverride.kt](../tests/fixtures/kotlin/ownership/OwnDispatchOverride.kt) | `none` |
| `identity` | `ACCEPT` | [java/ownership/OwnIdentityNullTest.java](../tests/fixtures/java/ownership/OwnIdentityNullTest.java) | [kotlin/ownership/OwnIdentityNullTest.kt](../tests/fixtures/kotlin/ownership/OwnIdentityNullTest.kt) | `diff+monitor` |
| `identity` | `REJECT` | [java/ownership/OwnIdentityEq.java](../tests/fixtures/java/ownership/OwnIdentityEq.java); [java/ownership/OwnIdentityHashCode.java](../tests/fixtures/java/ownership/OwnIdentityHashCode.java); [java/ownership/OwnIdentityObjectHash.java](../tests/fixtures/java/ownership/OwnIdentityObjectHash.java) | [kotlin/ownership/OwnIdentityEq.kt](../tests/fixtures/kotlin/ownership/OwnIdentityEq.kt); [kotlin/ownership/OwnIdentityHashCode.kt](../tests/fixtures/kotlin/ownership/OwnIdentityHashCode.kt); [kotlin/ownership/OwnIdentityObjectHash.kt](../tests/fixtures/kotlin/ownership/OwnIdentityObjectHash.kt) | `shared-vs-copied` |
| `monitors` | `REJECT` | [java/ownership/OwnMonitorBlock.java](../tests/fixtures/java/ownership/OwnMonitorBlock.java); [java/ownership/OwnMonitorMethod.java](../tests/fixtures/java/ownership/OwnMonitorMethod.java) | [kotlin/ownership/OwnMonitorBlock.kt](../tests/fixtures/kotlin/ownership/OwnMonitorBlock.kt); [kotlin/ownership/OwnMonitorMethod.kt](../tests/fixtures/kotlin/ownership/OwnMonitorMethod.kt) | `none` |
| `statics` | `REJECT` | [java/ownership/OwnMutableStaticCounter.java](../tests/fixtures/java/ownership/OwnMutableStaticCounter.java); [java/ownership/OwnMutableStaticStore.java](../tests/fixtures/java/ownership/OwnMutableStaticStore.java); [java/ownership/OwnStaticArrayWrite.java](../tests/fixtures/java/ownership/OwnStaticArrayWrite.java); [java/ownership/OwnStaticArrayWriteNested.java](../tests/fixtures/java/ownership/OwnStaticArrayWriteNested.java) | [kotlin/ownership/OwnMutableStaticCounter.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticCounter.kt); [kotlin/ownership/OwnMutableStaticStore.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticStore.kt) | `static-write` |
| `exceptions` | `ACCEPT` | [java/ownership/OwnExnThrowFresh.java](../tests/fixtures/java/ownership/OwnExnThrowFresh.java); [java/ownership/OwnExnAppClass.java](../tests/fixtures/java/ownership/OwnExnAppClass.java) | [kotlin/ownership/OwnExnThrowFresh.kt](../tests/fixtures/kotlin/ownership/OwnExnThrowFresh.kt); [kotlin/ownership/OwnExnAppClass.kt](../tests/fixtures/kotlin/ownership/OwnExnAppClass.kt) | `diff+monitor` |
| `exceptions` | `REJECT` | [java/ownership/OwnExnAppSetsField.java](../tests/fixtures/java/ownership/OwnExnAppSetsField.java); [java/ownership/OwnExnErrorChain.java](../tests/fixtures/java/ownership/OwnExnErrorChain.java) | [kotlin/ownership/OwnExnAppSetsField.kt](../tests/fixtures/kotlin/ownership/OwnExnAppSetsField.kt); [kotlin/ownership/OwnExnErrorChain.kt](../tests/fixtures/kotlin/ownership/OwnExnErrorChain.kt) | `none` |
| `records` | `ACCEPT` | [java/ownership/OwnRecordValue.java](../tests/fixtures/java/ownership/OwnRecordValue.java) | — | `diff+monitor` |
| `records` | `REJECT` | [java/ownership/OwnRecordEquals.java](../tests/fixtures/java/ownership/OwnRecordEquals.java); [java/ownership/OwnRecordHashCode.java](../tests/fixtures/java/ownership/OwnRecordHashCode.java); [java/ownership/OwnRecordToString.java](../tests/fixtures/java/ownership/OwnRecordToString.java) | — | `none` |

**`object-methods` (M6, KD4).** In its own judgement the checker reports `OBJECT_METHOD`, once, with no `detail`, `at` or `line`, for a lifted instance method whose name and descriptor are one of `equals(Ljava/lang/Object;)Z`, `hashCode()I`, `toString()Ljava/lang/String;`. Instance means the receiver count of IR 2.3 and V-SIG-1, reflecting the class file's unset `ACC_STATIC` flag. The rule reads only the name, descriptor and instance flag, never the body, calls or metadata. A private instance method with the same signature is refused too, even though it overrides nothing. The reason is a cautious exclusion of these methods, not a claim that their particular execution observes identity. The method is outside S; callers get `UNKNOWN_EXTERNAL:<id>` through the callable closure. Its other own reasons, if any, are also retained, in section 7's order.

On the JVM these names and descriptors are the public, overridable methods of `Object`; resolution and selection reach a class's override by them (JVMS 5.4.3.3, 5.4.5, 5.4.6). Refusing every such lifted instance method therefore refuses a data class's generated versions even if metadata is stripped or later JDK models admit every call in their bodies. The rule also refuses a handwritten `hashCode() { return 7; }`; a static method of that name and descriptor does not match. A call to `Object`'s own methods keeps L37's `IDENTITY` or the existing `UNKNOWN_EXTERNAL` as applicable; no admitted JDK row calls back into analysed code. A record's generated methods keep L39's `INVOKEDYNAMIC`: the lifter refuses them before this judgement. Likewise a lifter refusal for an `Object` parameter, `String` result, unresolved JDK call or any other reason is copied without a new checker reason (section 7). This rule adds no JVM operation or model value.

The fixtures read by KD1 to KD4 are `docs/notes/m6-t3a-text.md`, section 3. In particular `review/M6-T3a`'s `H#hashCode()I` and `Probe3cKt#hh` are accepted before M6-T3b and become `OBJECT_METHOD` and `UNKNOWN_EXTERNAL:review.H#hashCode()I`; its static `hashCode` and `hstatic` stay accepted. The reviewer's M6-T3b step re-pins those two lines. No accepted override is in the stored golden manifests measured by step 0 round 2; that statement does not include these two newer review pins.

### 6.2 Written fixtures that read the nullable/metadata text (rule 3 (c))

Owners derive headers again from these texts. This list is by construct: nullable declarations read ir-spec 6a; every compiler's maybe-null null test/check reads section 4; producers/consumers of flagged slots read 5.0; writes across a held path read the universal write rule. Callers read 5.1 and the callee closure even when the call is unreachable. A listed part can keep a refusal for another construct. Nothing here changes its header, golden, evidence or waiting line. The entries distinguish a flag, verdict/reason, recorded pin or resolution that moves from an unchanged control. Model readings are rederived where these changes admit a method or put M at a use; that alone does not assert different Lean bytes. A predicted admission below is a reading of these rules, not a measured implementation verdict. The owners rederive their records when M6-T1b, M6-T1c and M6-T1e implement the text.

Paths in the first lists are relative to `tests/fixtures/`; Java runs under javac and ECJ, Kotlin under kotlinc, listings under assembler. The existing NULL_ELEMENTS candidate records are explicitly handed to **M6-T1e** (5.0), whose test-writer/reviewer steps own their changed readings.

Existing files and their parts with the nullable-local/test, forbidden-row/return or callee construct:

- `java/ownership/OwnMaybeNullUse.java` — `may([IZ)I`, `testedFirst(I)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `java/ownership/OwnCalleeRejected.java` — `f(I)I`, `g(I)I`, `h(I)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `java/ownership/OwnCalleeAfterNpe.java` — `f(I)I`, `afterNpe(I)I`, `dead([II)I`, `afterNpeGood(I)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `java/ownership/OwnNullStoreRow.java` — `clear([[I)V`, `clearAt([[II)V`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `java/pitfall/PitNullNotAssumedLocal.java` — `maybeFresh(I)I`, `maybeFromParam([IZ)I`, `nullInLoop(I)I`, `nullTestOfMaybe([IZ)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `kotlin/ownership/OwnMaybeNullUse.kt` — `may([IZ)I`, `testedFirst(I)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `kotlin/ownership/OwnCalleeRejected.kt` — `f(I)I`, `g(I)I`, `h(I)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `kotlin/ownership/OwnCalleeAfterNpe.kt` — `f(I)I`, `afterNpe(I)I`, `dead([II)I`, `afterNpeGood(I)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `kotlin/ownership/OwnNullStoreRow.kt` — `clear([[I)V`, `clearAt([[II)V`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `kotlin/pitfall/PitNullNotAssumedLocal.kt` — `maybeFresh(I)I`, `maybeFromParam([IZ)I`, `nullInLoop(I)I`, `nullTestOfMaybe([IZ)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `java/pitfall/PitNullCompare.java` — `maybeLocal([IZ)I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.
- `java/pitfall/PitNullDefensiveCopy.java` — `copyMaybe([I)[I`, `copyOrNull([I)[I`. Text read: 4, 5.0, 5.1; rows/returns without a flag remain refused.

Existing review sets, with classes and exact recorded method selectors:

- `review/M3-T1a` — `Guards`: `whileNull([I)I`; `MergeLift`: `nullOne(Z[[I)I`; `NullShapes`: `loopMerge(I[I)I`, `retNull2()[[J`, `switchTyped(I[I[J)I`; `Nulls`: `joinOne(Z[I)I`, `loopNull(I)I`, `mixedSlot(I)I`, `nullIndex([[II)I`, `retNull(ZI)[I`, `switchNull(I[I[I)I`; `Refusals`: `objFromNull(Z[I)I`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.
- `review/M3-T1c` — `NullIf`: `loopExitNull([I)I`, `whileNotNull([II)I`; `NullTable`: `aastoreNull([[JI)V`, `flushNullVar(Z[C)I`, `nullUnderDupX2([[II)[I`, `returnNull()[[S`, `storeNullOneType(I)[J`, `storeNullThenLoadNull(I)[B`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.
- `review/M3-T3a` — `AllocAgain`: `keepNull(I)I`; `Closure`: `bad(I)I`, `badRet(I)I`, `cycB(I)I`; `DeadArm`: `deadNullReturn([I)[I`, `nullAfterAssign([II)I`, `nullStoreDead([[I[I)V`; `DeadCall`: `bad(I)I`; `Intrinsics`: `pick([II)I`, `pickTested([II)I`; `NullFlow`: `loopNull([II)I`, `maybeNullRowStore([[I[II)V`, `maybeNullTested([II)I`, `nullRowRead([[II)I`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.
- `review/M3-T3b` — `Callees`: `rejectedCallee(I)I`; `Lengths`: `nullThenFill([[I)V`, `retNull(I)[I`; `OverloadScalar`: `h(I)I`; `Switches`: `maybeNullArm([II)I`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.
- `review/M3-T4b` — `Snapshots`: `maybeNullUse([II)I`, `storeNullRow([[I)V`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.
- `review/M4-T3a` — `Paths`: `may([IZ)I`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.
- `review/M4` — `Rejects`: `retLoopNull(Lreview/JCell;I)Lreview/JBox;`. Text read: 4, 5.0, 5.1; construction/row/return controls keep their independent rules.

The caller parts also read the new callee verdict: `review/M3-T3a/Closure::{twoDead(I)I,cycA(I)I,nullArmCall(I)I,callerOfNullArm(I)I}` and `DeadCall::{deadArmCall([II)I,afterNpe(I)I,callerOfDead(I)I}`, and `review/M3-T3b/Callees::{caller(I)I,callerOfCaller(I)I}` and `OverloadScalar::g(II)I`. These include calls that are dead and cycles; only the implementation's final closure can decide which still lack a model.

The repeated allocation construct also reads event 3 (`review/M3-T3a`'s `AllocAgain`); the design's `prev` probes cover the nullable previous-iteration object. The write-rule census's stores in `OwnMoveRowTwice.moveTwice`, `OwnMoveIntoTwoRows.moveBoth`, `review/M4-T3a/Paths.moveTwice`, `review/M4/ShareStores.{twoRows,localAndRow,twoFields,twoObjs,dupStore}`, and `review/M4-T3a/ValueFinalWrites`'s `Seg.<init>` read section 4's write and covering rules: distinct constant slots/roots or a bare parameter path are not covered. The 17 calls in `docs/notes/m6-t1a-r2/wcensus.txt` read 5.1's summary effects. These are controls for the design's no-record-movement prediction, not a new acceptance result.

The nullable-declaration and pin inventory was derived by enumerating every tracked file under `tests/fixtures` with `git ls-files -z -- tests/fixtures`, without a suffix filter, and searching every listed file with `rg -l --null --text --hidden --no-ignore --pcre2` for a `T?` spelling, a nullable fact, a null constant/store, a `NULLABLE_FIELD`/`NULL_ELEMENTS` pin, the two-argument intrinsic or a control-character detail. The scan searched 18,595 tracked files and found 887 matching files; the manifest/IR census has 250 NULL-reason method/compiler records. Its exact expression, commands and per-class exclusions are in `docs/notes/m6-t1a-text-round3.md`; its source/pin ledger is `docs/notes/m6-t1a-text-round3-parts.tsv` (108 affected parts: the reviewer's 24 plus 84 more; seven unchanged controls). The reviewer's 24 parts are a required subset, not the search boundary. Compiler variants share an entry only when the selector and rule reading agree; a probe variant is named with its selector.

Tools that rederive these parts' IR or verdicts (`review/M1-S1`'s Goldens/Reemit, `M2-T2b`'s Linked, `M3-T1c`'s Judge, `M3-T6`'s reason map and the java-patch pin sets) also need the new flags and moved readings in the reviewer steps of M6-T1b, M6-T1c and M6-T1e; this part list is not the whole inventory of affected tools.

Existing Kotlin declarations, with recorded selectors and what moves:

- `kotlin/spec/KtIntrinsicsCheckNotNull.kt` — `bangIndex([II)I`, `bangSize([I)I`, `bangStore([III)V`, `bangTwice([II)I`, `bangLong([JI)J`, `bangByte([BI)I`, `bangRow([[III)I`, `bangLocal([II)I`. Text read: 6a, 4, 5.0, E1; the nullable parameter's IR flag, entry binding and model move; ACCEPT stays, with the check able to throw on a null input. `copyOfCall([I)I` is the unflagged control.
- `kotlin/ownership/OwnKtNullableField.kt` — `<init>()V`. Text read: 6a and 5.0; `w` gains its field flag, leaves DA, and the pinned NULLABLE_FIELD rejection becomes admitted; the model may hold `none` there.
- `kotlin/ownership/OwnNullFieldSetter.kt` — `set([IZ)V`. Text read: 6a and 5.0; `w` gains its flag, the stored value is `M((P(0)))`, and the recorded NULLABLE_FIELD becomes ALIAS_STORE (a borrowed owned path), after the same `write(q)`. No admission is claimed.
- `kotlin/ownership/OwnNullReturn.kt` — `nothing()[I`, `maybe(I)[I`. Text read: 6a, 5.0 and E2/E3; both returns gain their flag; NULL_ELEMENTS becomes admitted, with `none` for the null return and the conditional fresh-root result for `maybe`.
- `kotlin/spec/FieldDefaults.kt` — `NullArray#<init>()V`, `NullObject#<init>()V`, `nullArrayRead()I`, `nullObjectRead()I`. Text read: 6a, 5.0, 5.1 and E1/E2; `NullArray.w` and `NullObject.d` gain field flags and leave DA, both NULLABLE_FIELD constructor verdicts become admitted, and the callers' UNKNOWN_EXTERNAL of those constructors goes. The constructor/default-field and null-test models move. The scalar-only Defaults parts remain controls.
- `kotlin/ownership/OwnIdentityNullTest.kt` — `isNull([I)I`, `isSet([I)I`, `guard([I)I`, `boxNull(Lownership/Box;)Z`, `boxSet(Lownership/Box;)Z`. Text read: 6a, 4, 5.0 and E1; each parameter gains its flag and has `M((P(0)))` at entry, with snapshot tests/refinement in the model; ACCEPT stays.
- `kotlin/ownership/OwnNullCheckThenUse.kt` — `nt([I)I`, `ntElse([I)I`, `guardedWrite([II)V`. Text read: 6a, 4, 5.0 and E1; parameter flags, entry binding and models move, including the null branch and conditional write-back; ACCEPT stays.
- `kotlin/ownership/OwnNullGuardAssign.kt` — `guardAssign([I)I`. Text read: 6a and 4; the parameter flag and initial binding move, but the join of a parameter and a fresh root still has distinct paths and remains AMBIGUOUS_PATH.
- `kotlin/pitfall/PitObjEqualsLike.kt` — `sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z`. Text read: 6a, 4, 5.0 and E1; `b` gains its flag and the nullable value-class parameter's test/model moves; ACCEPT stays. The non-null and identity parts keep their independent rules.
- `kotlin/ownership/OwnCalleeAfterNpe.kt` — `dead([II)I`. Text read: 6a, 4 and 5.1; `a` gains its parameter flag as well as the closure change of `f(I)I` inventoried above. A dead call still counts in the closure.
- `kotlin/ownership/OwnTypeBoxed.kt` — `field(Lownership/Slot;)I`. Text read: 6a and 3; the recorded `Slot.boxed` field gains its flag, so the IR class record moves; Slot remains open (Integer), and UNSUPPORTED_TYPE stays. `param(Ljava/lang/Integer;)I` is a refused record with no flag-bearing parameter record.
- `kotlin/ownership/OwnTypeFinalFieldMutableObj.kt` — `f(Lownership/Holder;)I`. Text read: 6a and 3; the recorded `Holder.sb` field gains its flag, so the IR class record moves; StringBuilder still makes Holder open and UNSUPPORTED_TYPE stays.
- `kotlin/ownership/OwnKtLateinit.kt` — `<init>()V`. Text read: 6a and 5.0; unchanged control, no nullable mark and the DA obligation/NULLABLE_FIELD remain.
- `kotlin/spec/UnsupBoxing.kt` — `box(I)Ljava/lang/Integer;`, `unbox(Ljava/lang/Integer;)I`. Text read: 6a and 3; unchanged refused-record controls, with no params/ret slot on which the metadata fact can set a flag. Boxed types remain unsupported.

Review sources and their recorded pins/goldens (the pin's class name is retained where it differs from the source stem):

- `review/M3-T1a/Intrinsics.kt` (`IntrinsicsKt`) — `size([I)I`, `maybe([I)I`, `firstOrNull([I)I`, `whenNull([I)I`, `letSize([I)I`. Text read: 6a, 4, 5.0 and E1; their nullable parameter flags and IR/model pins move; the existing accepted verdicts stay.
- `review/M3-T1c/Kt.kt` (`KtKt`) — `firstOrNeg([I)I`, `lenOrZero([I)I`, `bang([I)I`, `elvisChain([I[I)I`, `whenNull([I)I`. Text read: 6a, 4, 5.0 and E1; parameter flags and model/IR pins move. The distinct-path join in elvisChain keeps AMBIGUOUS_PATH; the other four stay accepted.
- `review/M3-T4b/Arrs.kt` — `sizeOrNeg([I)I`. Text read: 6a, 4, 5.0 and E1; the promoted fixture's parameter flag and IR/model move; ACCEPT stays.
- `review/M3-T6/tools/probes/KtAlias.kt` — `deep([[II)[I` (`--deep`). Text read: 6a, 5.0 and 5.1; the return flag and null-return/recursive-result reading move. The row-alias store keeps ALIAS_STORE; the owner rederives the pin without changing its witness to suit the tool.
- `review/M4/KRejects.kt` — `KRHold#<init>()V`, `KRHold#getP()Lreview/KRPt;`, `KRHold#setP(Lreview/KRPt;)V`. Text read: 6a, 5.0 and E1/E2; `p`, getter return and setter value gain their flags. `expected/KRejects.kotlinc.txt`'s NULLABLE_FIELD@38 at the null store becomes admitted; getter/setter ACCEPT stays, with maybe-null read/copy/return/write-back models. These are moved pins/models, not unflagged controls.
- `review/M4/KRejects.kt` — `elvis(Lreview/KRBox;)I`. Text read: 6a and 4; `b` gains its flag, but joining the parameter and a fresh KRBox keeps the pinned AMBIGUOUS_PATH.
- `review/M4/KRejects.kt` — `KRPt#<init>(ILreview/KRHold;)V`. Text read: 5.0, 5.1 and E2 at `setP`; the setter's flagged slot and copy model move. The receiver leaves before `y` is written, so the independent value-class receiver NULLABLE_FIELD pin remains.
- `review/M4/KAccepts.kt` — `safeCall(Lreview/KABox;)I`, `bang(Lreview/KABox;)I`. Text read: 6a, 4, 5.0 and E1; parameter flags, test bindings and models move, while ACCEPT stays. These packages have an `M` at a use, so section 9's R11 byte-preservation condition no longer holds.
- `review/M4-T3a/ValueInitLeak.kt` — `Wrap#<init>()V`, `Pt#<init>(Lreview/Wrap;)V`. Text read: 6a, 5.0 and E2; `Wrap.pt` gains its flag, its default-null constructor is admitted when judged, and the class-record/copy boundary moves, using the existing Option field type. The recorded Pt receiver-leave-before-write NULLABLE_FIELD remains. Wrap's constructor is a written support member, not a selected golden method in this file.
- `review/M4-T3a/ValueInitOrder.kt` — `Wrap#<init>()V`, `Pt#<init>(Lreview/Wrap;)V`, `Late#<init>(Lreview/Wrap;)V`. Text read: 6a, 5.0 and E2; `Wrap.pt` and `Wrap.late` gain flags, their default-null constructor is admitted when judged, and the class records and null-field boundary move. The selected Pt/Late constructors remain accepted; their Ref-only stores retain section 9's byte preservation and the existing Option field types. Wrap's constructor is a written support member, not a selected golden method in this file.
- `review/M3-T1a/programs/Intrinsics.asm` — `ktTwoArg([I)I`. Text read: L29's exact new row and text-entry/origin guards; the pinned ldc/UNKNOWN_EXTERNAL refusal becomes the intrinsic's check.nonnull IR, admitted on this parameter, and its model moves.
- `review/M3-T1c/Refusals.asm` — `checkNotNullTwoArgs([I)I`. Text read: the same L29 row/guards; its promoted header and IR/manifest pins of ldc/UNKNOWN_EXTERNAL become check.nonnull and admitted. The other-descriptor/other-owner/text-placement parts keep their guards.
- `review/M5-T2a/expected/probes.txt` — `review.Nel2#f([I)V`. Text read: 7; the pins of raw U+0085 in UNKNOWN_EXTERNAL's detail become U+FFFD, including the later raw-detail/key account. The reason code, IR method id and callee list stay; the sanitized bytes determine detail order. M6-T1b's reviewer step owns this pin.
- `review/M5-T2c/tools/probes/PA.java` — `orNull([I[IZ)I`. Text read: 4, 5.2 and E2; the maybe-null arraycopy operand is refined at its emitted nonnull check, moving the NULL_ELEMENTS pin in `expected/probes.txt` to admitted and adding a model that preserves the null execution's NPE. The different-root arguments retain the alias rule.
- `review/M4-T1d/tools/probes1d.py` — `c30_m3_call_of_a_rejected_callee`: `p.G#bad(I)I`, `p.Box#<init>(I)V`; `c31_maybe_null_this_read_and_written`: `p.Box#<init>(II)V`; `p28_maybe_null_base`: `p.G#maybeBase(Lp/Box;I)V`; `v23_maybe_null_base_of_value_store`: `p.Pt#<init>(Lp/Pt;I)V`. Text read: 4, 5.0, 5.1 and E3; emitted checks refine the maybe-null base, moving the NULL_ELEMENTS pins/resolutions and the bad-callee closure. c31's read-before-DA and v23's write to another value-class instance keep their independent NULLABLE_FIELD rules; these are reason/model changes even where a rejection remains.
- `review/M5-F3a/expected/plant.tsv` (probes in `tools/F3aProbes.java`) — `F3aOwn#useMaybeTested(I)I`, `F3aOwn#useMaybe([IZ)I`. Text read: 4's two refinements and E3; the first joins null with a fresh allocation into `M((A(s)))` and refines it at the null test before its length, with a live-root placeholder on the arm that did not allocate. The second joins a parameter copy with null into `M((P(0)))`; the lifter's `check.nonnull` before the array load refines it, with NPE on the null execution. Both control pins (rows 59–60) move from REJECT NULL_ELEMENTS to ACCEPT and their models are rederived. The `own-off-null-elements-maybe-null-use` plant then changes neither part (rows 155–156 disappear; row 151's argMaybe, storeMaybe and the returns still catch it). M6-T1e's reviewer step owns the table's rederivation.

The text's own review set also pins today's lifter/checker readings in `review/M6-T1a/expected/verdicts.txt`; its metadata-reader facts already follow the approved design and stay as facts. Its changed verdict/model readings are named separately from those facts:

- `review/M6-T1a/probes/Probe1.kt` — `Probe1Kt#aliasK([IZ)I`, `Probe1Kt#nullRet(Z)[I`. Text read: 4, 5.0 and E2/E3; aliasK's separate copy groups require its own check on `y`, which refines it, and the flagged fresh-or-null return admits nullRet; the NULL_ELEMENTS pins become admitted.
- `review/M6-T1a/probes/Probe1.kt` — `Probe1Kt#bang([I)I`, `Probe1Kt#copyThenTest([I)I`, `Probe1Kt#ext([II)I`, `Probe1Kt#topNullable([I)I`, `Probe1Kt#withLet([I)I`. Text read: 6a, 4, 5.0 and E1; flags/entry bindings and snapshot-test/copy models move; the ACCEPT pins stay. `boxParam-Q7OERjk([I)I` is the unflagged underlying-array control; the open K and refused context-call records keep their independent refusals.
- `review/M6-T1a/probes/Probe2.kt` — `Probe2Kt#inner(Z)[I`, `Probe2Kt#outer(Z)[I`, `Probe2Kt#outerCast(Z)[I`. Text read: 6a, 4, 5.0, 5.1, E2/E3 and L29; inner's flagged fresh-or-null result is admitted; the ordinary outer's check refines the call result, so its callee refusal goes; outerCast's literal-message check becomes L29's intrinsic and its lifter refusal goes. In the `probe2-out5s` variant of outer, Strip removed the check, the return is unflagged, and the new call-result M is NULL_ELEMENTS: its pin changes reason without admission. Both variants' nullable result and check bodies/models are rederived.
- `review/M6-T1a/probes/Probe2.kt` — `Probe2Kt#passAlong([I)I`, `Probe2Kt#topNullable2([I)I`. Text read: 6a, 5.0 and E1/E2; caller and callee read the nullable argument's same flag and the null branch/write-back model moves; ACCEPT stays in both normal and stripped variants.
- `review/M6-T1a/probes/Probe2.kt` — `H#put([I)V`, `H#take()[I`. Text read: 6a, 4, 5.0 and E2; the parameter/field flags and read/check bindings move; ALIAS_STORE and ALIAS_RETURN of the borrowed owned path remain independent. Both normal and stripped variants are inventoried.
- `review/M6-T1a/probes/Groups.kt` — `F#clearV()V`, `F#condMove(I)I`, `F#condMoveThenRead(I)I`, `F#nullStoreReread()I`, `F#nullStoreJoin(Z)I`, `F#clearThenReread()I`. Text read: 4, 5.0, 5.1 and E2/E3; nullable-field null stores and conditional fresh moves become admitted; re-reads after a write make new groups, and clearThenReread's callee refusal goes. Their NULLABLE_FIELD/NULL_ELEMENTS/UNKNOWN_EXTERNAL pins, W and models move.
- `review/M6-T1a/probes/Groups.kt` — `F#nullStore()I`, `F#clearThenUse()I`, `F#storeBack()I`. Text read: 4's universal write before the effect and 5.0; nullStore and clearThenUse stale the held path, changing their pinned null/callee refusals to AMBIGUOUS_PATH. storeBack's pre-store operand remains ALIAS_STORE and the subsequent use gains AMBIGUOUS_PATH. Null stores and the clearing callee enter W even when a later use is refused.
- `review/M6-T1a/probes/Groups.kt` — `F#scalarStoreKeepsHold()I`, `F#twiceAcrossCall()I`, `GroupsKt#alenIdx([I[[I)I`, `GroupsKt#passToWriter([I)I`, `GroupsKt#reassign([I)I`, `GroupsKt#writer([I)V`. Text read: 6a, 4, 5.0, 5.1 and E1/E2; field/parameter flags and M-at-test/refinement/call-write-back models move; ACCEPT stays. A scalar element store covers no reference slot hold, and the read-only call preserves the hold.
- `review/M6-T1a/probes/Groups.kt` — `GroupsKt#condAlloc(I)I`, `GroupsKt#copyTestParam([IZ)I`, `GroupsKt#prevTestFirst(I)I`, `GroupsKt#twoLocals(I)I`, `GroupsKt#staleAssign(I)I`. Text read: 4's groups/refinements/allocation rule and E3; the first four gain the refinements and are admitted from their NULL_ELEMENTS pins, with live-root placeholders; staleAssign's allocation stales the old binding on one arm, so its NULL_ELEMENTS pin becomes AMBIGUOUS_PATH. The nullable parameter flag also moves in copyTestParam.
- `review/M6-T1a/probes/JGroups.java` — `JGroups#usual(I)I`, `JGroups#caller(I)I`, `JGroups#condAlloc(I)I`, `JGroups#prevTestFirst(I)I`, `JGroups#reassign([IZ)I`, `JGroups#twoLocals(I)I`, `JGroups#staleAssign(I)I`, `JGroups#nullStore()I` (javac and ECJ pins). Text read: 4, 5.1 and E3, without flags; usual, its caller, condAlloc, prevTestFirst, reassign and twoLocals are admitted by refinement; staleAssign keeps the stale path and changes to AMBIGUOUS_PATH; nullStore keeps unflagged-field NULLABLE_FIELD and gains AMBIGUOUS_PATH at the subsequent use after the universal write. The pinned verdict/reason/resolution/model readings move.
- `review/M4-T2b/tools/probes2b.py` — `d03_make_twice`: `p.G#makeTwice(Lp/Cell;Lp/Cell;I)V`. Text read: 4's universal write and 5.1; the second, refused store now contributes `P1.b` to the pinned W beside `P0.b`, even though ALIAS_STORE stays. `c03_result_moved_twice` (`p.G#moveTwiceMk([[I)V`) is a control: its second row write has the already-present wildcard shape. The unflagged argument/return and receiver-leave pins keep their independent rules.

Other search hits are controls, with recorded selectors: `kotlin/spec/UnsupStringParam.kt` — `none(I)Ljava/lang/String;`; `kotlin/spec/UnsupCollection.kt` — `noList(I)Ljava/util/List;`. Both are refused records without flag-bearing slots. The nullable String exception constructors in `OwnExnAppClass`, `ThrowAppExn` and `ThrowNameGrammar` are consumed by L35, not emitted constructor records. `CallNarrowExnCtorDrop`'s nullable Throwable arguments are casts of null, not nullable metadata on a selected member. `ArrNullLocal`, `ConstNull`, `PitNullLocalUse`, `PitBoundsOrder` and `JdkArraycopyBad`'s local `T?` alone never gives a flag: a constant Null still throws at its check; their existing same-compiler boundary stays. The null-element constructions (`UnsupObjectArray`, `UnsupPartialMulti`, `OwnNullElemsObjects`, `OwnNullElemsNew2D`, `OwnKtArrayInit`, Java twins and the review sets' `anewarray`/partial multianewarray parts) still fail the lifter's unchanged construction rule; element `T?` is not a slot flag. Unflagged fields and unflagged returns still refuse null. The search's pin/control account is in the note; a source containing `T?` is not, by itself, an unchanged-boundary claim.

**The four M6 fixture branches, read without merging.** The following inventory is of their written headers and constructs on 2026-10-13. Paths omit `tests/fixtures/`. It includes baseline controls where these rules leave the bytecode reading unchanged. Planned nullable files that are still unwritten are not claimed as fixtures. A later file is added to its owner's reading from these same texts.

Files at the branch snapshots, with header selectors:

- `M6-F1@1fa17634` · `kotlin/spec/UnsupCoroutine.kt` — `plainSuspend`, `suspendLong`. Text read: KN1/KN2 hidden suspend continuation; no fact, no new supported type.
- `M6-F1@1fa17634` · `kotlin/tricky/KtBangBang.kt` — `bangLen`, `bangSumLoop`, `bangTwoParams`, `bangStoreThenRead`, `bangLongElem`, `bangRowLen`, `bangCellValue`, `bangCellSet`. Text read: KN1/KN2 nullable parameters; groups and check refinement; 5.0 argument/field boundary.
- `M6-F1@1fa17634` · `kotlin/tricky/KtLetApplyAlso.kt` — `letInt`, `letLong`, `letArray`, `letNested`, `alsoWrite`, `alsoAccumulate`, `applyFresh`, `applyCell`, `runBlock`, `runReceiver`, `runLocalsTwice`. Text read: copy groups in inlined scope bodies; moves/calls; no new nullable mark.
- `M6-F1@1fa17634` · `kotlin/tricky/KtNamedArgs.kt` — `namedReorder`, `namedMixed`, `namedEvalOrder`, `namedEvalOrderSecond`, `namedLong`, `tick`, `weigh`, `scale`. Text read: KN1 JVM argument order; unchanged scalar/call effects.
- `M6-F2@03ab940f` · `java/ownership/OwnKtCtorPropParam.java` — `<init>([I)V`. Text read: KN1 constructor/field fact; borrowed-owned store remains ALIAS_STORE.
- `M6-F2@03ab940f` · `java/ownership/OwnKtDataClassCopy.java` — `moveRight`, `swapped`, `sumParts`, `Seg#copy(II)Lownership/Seg;`, `Seg#component1()I`, `Seg#component2()I`. Text read: KN1 generated ordinary-member lists; copies and call effects remain.
- `M6-F2@03ab940f` · `java/ownership/OwnKtDataClassEquals.java` — `sameEq`, `hashOf`, `shown`. Text read: KN1 member lists do not remove unsupported types/calls.
- `M6-F2@03ab940f` · `java/ownership/OwnKtDataCopyArray.java` — `<init>([I)V`, `copy([I)Lownership/OwnKtDataCopyArray;`, `withArray`, `dup`. Text read: KN1 constructor/copy lists; borrowed-owned store/return rules remain.
- `M6-F2@03ab940f` · `java/ownership/OwnKtGetterArray.java` — `getCells()[I`. Text read: KN1 getter return; borrowed-owned return remains ALIAS_RETURN.
- `M6-F2@03ab940f` · `java/ownership/OwnKtInteropField.java` — `size()I`, `head()I`. Text read: KN3 bytecode field proof, no nullable fact from platform types.
- `M6-F2@03ab940f` · `java/ownership/OwnKtLateinitRead.java` — `first()I`, `setUp(I)V`. Text read: KN3 absence of nullable mark; DA and null checks remain.
- `M6-F2@03ab940f` · `java/ownership/OwnKtNonNullTypes.java` — `sumTwo`, `addInto`, `rowSum`, `setRowCell`, `duplicate`, `totalOfCopy`. Text read: KN3 false flags; non-null checks; array rows still unflagged.
- `M6-F2@03ab940f` · `java/ownership/OwnKtPlatformJdk.java` — `copyThree`, `copyN`. Text read: KN3 platform lower bound; L29 checks; fresh call-result groups.
- `M6-F2@03ab940f` · `java/ownership/OwnKtSafeCallField.java` — `lenParam`, `lenField`. Text read: KN1/KN2 parameter/field flags; nullcmp groups; nullable field outside DA; Java twin has no flag.
- `M6-F2@03ab940f` · `java/ownership/OwnKtValFields.java` — `width`, `Span#length()I`, `Span#shifted(I)Lownership/Span;`, `Span#getLo()I`, `Counter#<init>(I)V`, `Counter#bump(I)V`, `Counter#first()I`. Text read: KN1 accessor/field facts; unflagged DA; constructor/call write rules.
- `M6-F2@03ab940f` · `java/ownership/OwnKtVarProperty.java` — `getW()[I`, `setW([I)V`. Text read: KN1 default-setter value; flag boundaries; ALIAS_STORE/ALIAS_RETURN remain.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtCtorPropParam.kt` — `<init>([I)V`. Text read: KN1 constructor/field fact; borrowed-owned store remains ALIAS_STORE.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtDataClassCopy.kt` — `moveRight`, `swapped`, `sumParts`, `Seg#copy(II)Lownership/Seg;`, `Seg#component1()I`, `Seg#component2()I`. Text read: KN1 generated ordinary-member lists; copies and call effects remain.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtDataClassEquals.kt` — `sameEq`, `sameOp`, `hashOf`, `shown`. Text read: KN1 member lists do not remove unsupported types/calls.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtDataCopyArray.kt` — `<init>([I)V`, `copy([I)Lownership/OwnKtDataCopyArray;`, `OwnKtDataCopyArrayKt#withArray`, `OwnKtDataCopyArrayKt#dup`. Text read: KN1 constructor/copy lists; borrowed-owned store/return rules remain.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtGetterArray.kt` — `getCells()[I`. Text read: KN1 getter return; borrowed-owned return remains ALIAS_RETURN.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtInteropField.kt` — `size()I`, `head()I`. Text read: KN3 bytecode field proof, no nullable fact from platform types.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtLateinitRead.kt` — `first()I`, `setUp(I)V`. Text read: KN3 absence of nullable mark; DA and null checks remain.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtNonNullTypes.kt` — `sumTwo`, `addInto`, `rowSum`, `setRowCell`, `duplicate`, `totalOfCopy`. Text read: KN3 false flags; non-null checks; array rows still unflagged.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtPlatformJdk.kt` — `copyThree`, `copyN`, `copyKt`. Text read: KN3 platform lower bound; L29 checks; fresh call-result groups.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtSafeCallField.kt` — `lenParam`, `lenField`. Text read: KN1/KN2 parameter/field flags; nullcmp groups; nullable field outside DA; Java twin has no flag.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtValFields.kt` — `width`, `Span#length()I`, `Span#shifted(I)Lownership/Span;`, `Span#getLo()I`, `Counter#<init>(I)V`, `Counter#bump(I)V`, `Counter#first()I`. Text read: KN1 accessor/field facts; unflagged DA; constructor/call write rules.
- `M6-F2@03ab940f` · `kotlin/ownership/OwnKtVarProperty.kt` — `getW()[I`, `setW([I)V`. Text read: KN1 default-setter value; flag boundaries; ALIAS_STORE/ALIAS_RETURN remain.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtDelegation.kt` — `readArr`, `readView`. Text read: KN1 delegated property has no field fact; accessors judged separately.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtEqualsOp.kt` — `sameSize`, `eq`, `ne`. Text read: KN3 does not remove identity/callee refusals.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtInitOrder.kt` — `Late#<init>()V`, `Early#<init>()V`, `LeftOk#<init>()V`, `Left#<init>()V`. Text read: unflagged DA and value-class receiver/write constraints remain.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtInner.kt` — `Pt#make`, `Pt$In#<init>(Lownership/Pt;I)V`, `Pt#viaInner`, `OwnKtInner$In#<init>(Lownership/OwnKtInner;I)V`, `OwnKtInner#make`, `OwnKtInner#viaInner`. Text read: KN1/KN2 hidden outer constructor argument; no constructor fact; ordinary field/store rules.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtLateinitIs.kt` — `ready`, `first`. Text read: KN3 false flag; L29 excludes other Intrinsics helpers; DA remains.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtLocalFun.kt` — `viaArray`, `inlineLambda`, `indexed`, `forEachIdx`, `viaVar`. Text read: KN1 hidden/captured values not guessed; copy/call controls.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtNothing.kt` — `direct`, `viaNothing`. Text read: KN2 no compared set for Nothing; no supported-type or exception admission.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtPair.kt` — `boundsArray`, `bounds`. Text read: KN2 does not grant a platform class a type; array/call-result controls.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtRequire.kt` — `guard`, `checkIt`, `need`, `needMsg`, `fail`. Text read: KN3 no new no-op intrinsic; checks/callees still need exact models.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtSpread.kt` — `total`, `direct`, `spread`, `spreadTwo`, `spreadMixed`. Text read: KN1 reads the vararg array type, not varargElementType; calls/copies.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtStdlibCall.kt` — `sumLoop`, `total`, `biggest`, `slice`, `clear`, `sameContent`. Text read: KN1 flags do not model ordinary platform calls; calls/write summaries.
- `M6-F4@3d975ba3` · `kotlin/ownership/OwnKtTopLevelVar.kt` — `capped`, `bump`, `peek`. Text read: KN3 static field has no flag slot; existing static refusal.
- `M6-F5@934da4d0` · `java/ownership/OwnExternalRefusedCaller.java` — `syncCopy([I[I)V`, `floatCopy(F[I[I)V`, `handlerCopy([I[I)V`, `syncMixed([I[J)V`, `syncNested([[I[[I)V`, `syncNulls()V`, `syncObject(Z[I[J[I)V`, `mergeLinked(Z[I[J[II)V`, `mergeMixed(Z[I[JI)V`, `mergeNulls(Z[I[J)V`, `mergeNested(Z[I[J[[I)V`, `plainCopy([I[II)V`. Text read: 5.1/section 7 call closure; no new platform model from metadata.
- `M6-F5@934da4d0` · `java/ownership/OwnIdentityCopyLinked.java` — `copyThenSame([I[II)Z`, `compareFirst([I[II)I`, `copyOnly([I[II)V`. Text read: 5.1 write summaries; no new identity admission.
- `M6-F5@934da4d0` · `java/ownership/OwnJdkConstPackage.java` — `score(I)I`, `load([I)V`, `scaled(I)[I`, `wipe([II)V`, `viaHelper(I)I`, `window([II)I`, `Mixer#mix(I)I`. Text read: read/call/store summary controls; no nullable flag on statics.
- `M6-F5@934da4d0` · `java/ownership/OwnJdkCopyOfFresh.java` — `snapshot(I)[I`, `snapshotRow(II)[I`, `dropped(I)I`, `independent(I)I`, `sameLength(I)I`, `emptyCopy()[I`, `twoCopies(I)I`. Text read: fresh call-result root/group; allocation rule; copy controls.
- `M6-F5@934da4d0` · `java/ownership/OwnJdkStaticFill.java` — `fillTable(I)V`, `fillRow(II)V`, `copyInto(I)V`, `shiftTable(I)V`, `shiftRow(II)V`, `clearViaWrapper(I)V`, `fillAny([II)V`, `readInto([II)V`. Text read: universal summary writes including S(F); unchanged STATIC_ARRAY_WRITE.
- `M6-F5@934da4d0` · `java/ownership/OwnStaticNonFinalRead.java` — `read()I`, `readPlus(I)I`, `readLong()J`, `tableAt(I)I`. Text read: no static-field flag or new static admission.
- `M6-F5@934da4d0` · `java/spec/StaticBatchMix.java` — `readClean(I)I`, `readPub(I)I`, `readPriv(I)I`, `BatchReader#peek(I)I`, `readMix(II)I`. Text read: KN3 no static flag; null row constant remains refused.
- `M6-F5@934da4d0` · `java/spec/UnsupArraycopyDead.asm` — `deadCopy([I[I)V`, `deadMixed([I[J)V`, `deadNulls()V`. Text read: 5.1/section 7 callee refusal remains for unlinked dead calls.
- `M6-F5@934da4d0` · `java/spec/UnsupNelDetail.asm` — `viaRejected([I)[I`. Text read: section 7 sanitized checker detail; no new reason code.
- `M6-F5@934da4d0` · `java/spec/UnsupNelDetailLifter.asm` — `viaFloat(I)I`. Text read: section 7 lifter-detail spelling remains the checker spelling.
- `M6-F5@934da4d0` · `kotlin/ownership/OwnExternalRefusedCaller.kt` — `syncCopy([I[I)V`, `floatCopy(F[I[I)V`, `handlerCopy([I[I)V`, `syncMixed([I[J)V`, `syncNested([[I[[I)V`, `syncNulls()V`, `syncObject(Z[I[J[I)V`, `mergeLinked(Z[I[J[II)V`, `mergeMixed(Z[I[JI)V`, `mergeNulls(Z[I[J)V`, `mergeNested(Z[I[J[[I)V`, `plainCopy([I[II)V`. Text read: 5.1/section 7 call closure; no new platform model from metadata.
- `M6-F5@934da4d0` · `kotlin/ownership/OwnIdentityCopyLinked.kt` — `copyThenSame([I[II)Z`, `compareFirst([I[II)I`, `copyOnly([I[II)V`. Text read: 5.1 write summaries; no new identity admission.
- `M6-F5@934da4d0` · `kotlin/ownership/OwnJdkConstPackage.kt` — `score(I)I`, `load([I)V`, `scaled(I)[I`, `wipe([II)V`, `viaHelper(I)I`, `window([II)I`, `mix(I)I`. Text read: read/call/store summary controls; no nullable flag on statics.
- `M6-F5@934da4d0` · `kotlin/ownership/OwnJdkCopyOfFresh.kt` — `snapshot(I)[I`, `snapshotRow(II)[I`, `dropped(I)I`, `independent(I)I`, `sameLength(I)I`, `emptyCopy()[I`, `twoCopies(I)I`. Text read: fresh call-result root/group; allocation rule; copy controls.
- `M6-F5@934da4d0` · `kotlin/ownership/OwnJdkStaticFill.kt` — `fillTable(I)V`, `fillRow(II)V`, `copyInto(I)V`, `shiftTable(I)V`, `shiftRow(II)V`, `clearViaWrapper(I)V`, `fillAny([II)V`, `readInto([II)V`. Text read: universal summary writes including S(F); unchanged STATIC_ARRAY_WRITE.
- `M6-F5@934da4d0` · `kotlin/ownership/OwnStaticNonFinalRead.kt` — `read()I`, `readPlus(I)I`, `readLong()J`, `tableAt(I)I`. Text read: no static-field flag or new static admission.
- `M6-F5@934da4d0` · `kotlin/spec/StaticBatchMix.kt` — `readClean(I)I`, `readPub(I)I`, `readPriv(I)I`. Text read: KN3 no static flag; null row constant remains refused.
- `M6-F5@934da4d0` · `kotlin/spec/UnsupNelDetail.kt` — `viaRejected([I)[I`. Text read: section 7 sanitized checker detail; no new reason code.
- `M6-F5@934da4d0` · `kotlin/spec/UnsupNelDetailLifter.kt` — `viaFloat(I)I`. Text read: section 7 lifter-detail spelling remains the checker spelling.

At these heads the new `KtNullableOption`, `KtElvis`, `KtSafeCall` and nullable ownership-pair files are still unwritten; so is the value-format class-name repro requested of M6-F5. The latter will read section 3's `UNSUPPORTED_TYPE` name guard; its missing-file status is a request to the owner, not a proposed fixture verdict. `KtBangBang` and `KtLetApplyAlso` above are already written. The reviewer's written `review/M6-T1a` probes (`Kn12`, `Kn2r3`, `Probe1`, `Probe2`, `Groups`, `JGroups`, `Clash`, `Clash2`, `Ctx`, `Mf1`, `Mf2`) read ir-spec 6a and section 4/5.0 directly; their exact members and forged variants are in that set's README and retained facts.

## 7. Reasons

Every reason is `{"code", "detail"?, "at"?, "line"?}`, the record of `docs/ir-spec.md` section 7, written in the order `code`, `detail`, `at`, `line`. The checker never sets `at`, since the IR holds no bytecode offsets; `line` is the line of the statement, absent when it has none. Reasons are a set, written in the order of the IR's V-RSN-2 with `at` always absent: by `line` ascending, the ones without a `line` first; ties by `code`, then by `detail` (the UTF-8 bytes, an absent `detail` first).

| Code | `detail` | Reported by | Evidence (`docs/fixture-format.md` 6.1 is the authority) |
|---|---|---|---|
| `ALIAS_STORE` | none | `params-borrowed`, `fresh-allocations` | `monitor` |
| `ALIAS_RETURN` | none | `params-borrowed`, `fresh-allocations` | `monitor` |
| `ALIAS_ARGS` | none | `call-sites`, `summaries` | `monitor` |
| `AMBIGUOUS_PATH` | none | `access-paths`, `merge-paths` | `none` |
| `NULL_ELEMENTS` | none | `null-elements`, `nonnull-params`, `call-sites` (a null argument); the lifter (`anewarray`, a partial `multianewarray`) | `none` |
| `NULLABLE_FIELD` | none | `field-nonnull` | `none` |
| `UNKNOWN_EXTERNAL` | the callee's id (`docs/ir-spec.md` 2.2) | `callee-models`; the lifter, for a callee that has no model | `none` |
| `UNSUPPORTED_TYPE` | the descriptor | `type-classes` (section 3: an open class, a flow between two classes); a marker method's entry-only rejection (5.1, 8); the lifter | `none` |
| `OBJECT_METHOD` | none | `object-methods` (6), a method-level own judgement, without `at` or `line` | `none` |
| `FIXPOINT_BLOCK` | the block's first function and n, R, N, Q, P, A counts | the mutual-block bound below, without `at` or `line` | `none` |

**Mutual-block bound (`FIXPOINT_BLOCK`, C2-T1w).** Form the functions of S* by the model's tail-form rule, including loops, outlines and the joins lifted from recursive functions. For each strongly connected block B of at least two functions, n is its number of functions and R counts occurrences of its functions' names in its bodies. J = nR. For each function f, s_f counts its body steps, including conditional heads and terminals, and b_f counts those steps except pure `let ... := ...` bindings whose text contains no `←`. N_f counts each step once and includes all tokens of the function's expressions, binding patterns (including `_`) and signature (each parameter name and type and the result type). Qualified or quoted names, literals and logical operators count as single tokens. Keywords, punctuation and comments contribute no tokens. Signatures, comments, `else` and `partial_fixpoint` contribute no steps. Let a_f be the number of parameters as written, including fixed parameters and any inserted Unit parameter. Let w_f be the number of top-level result components, with one for a non-product result, including Unit. N = Σ N_f, Q = Σ s_f², P = Σ b_f N_f and A = Σ a_f × max(a_f, w_f).

The block is within the bound exactly when J / 16,384 + N / 16,384 + Q / 8,388,608 + P / 1,048,576 + A / 131,072 ≤ 1, computed in integers without overflow. Equality is accepted. A method with a function in a block above the bound is rejected with `FIXPOINT_BLOCK`; its detail names the first function and gives n, R, N, Q, P and A. S* is computed again without it, and callers leave by `UNKNOWN_EXTERNAL`. Lifted marker records include closure reasons against this final S*, including records with their own reasons. Removing methods cannot enlarge a surviving block. A lone definition, including a self-recursive `partial_fixpoint` definition, is outside this rule; its existing per-function build limits remain. This is a model-size judgement, distinct from the analysis limits in section 1.

The checker computes the counts from validated IR and its resolutions with an independent tail-form interpreter. Counts are internal `Checked` data and add no serialized manifest fields or assumptions. The emitter independently counts every default-mode mutual command and compares it and its functions to those allowances before returning a package; a missing or smaller allowance is an internal `EmitException` naming the first function. The constants and their package-build measurements at half the default heartbeat count are recorded in `docs/notes/c2-t1w.md` and `docs/notes/c2-t1z.md`; `docs/naming.md`, "Recursion and the order of definitions", explains the margin. Verdict fixtures are C2-T1x's task; module tests cover the four ends and one past, an internal block, refusal propagation, and a lowered-count plant.

For a marker method's own entry, `UNSUPPORTED_TYPE` has exactly its marked parameter's descriptor as `detail`, without `at` or `line`. It is added only for a lifted marker record, beside independent own or closure reasons; it is absent from S and S* membership tests. `OBJECT_METHOD` is also without `at` or `line`, but it is an own reason and does remove the method from S. Both sort with the other reasons without `line`, by `code` then `detail`; closure reasons retain their call's `line`.

The checker sanitizes every control character in a generated `detail` to U+FFFD, by the lifter's spelling in `docs/ir-spec.md` 7 (including U+0085); compare/order the sanitized bytes. This changes no method id in the IR or callee list, and gives a valid V-RSN-1 detail rather than a raw control character.

The `detail` of an `UNSUPPORTED_TYPE` that the checker reports is the descriptor of the open class (`Lp/A;`), and for a flow between two classes the descriptor of the type of the place that receives the value. A method that names several open classes has one reason for each, and none has a `line`; the reason of a flow between two classes has the `line` of its statement, like every reason of section 5.

**What the checker does not report.** A method that the IR records as refused is `REJECTED` with the IR's reasons, copied as they are: the lifter's codes (`UNSUPPORTED_INSN`, `FLOAT`, `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `MONITOR`, `IRREDUCIBLE_CFG`, `UNSUPPORTED_TYPE`, `UNKNOWN_EXTERNAL`, `NULL_ELEMENTS`, `IDENTITY`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`, `UNRESOLVED_DISPATCH`, `CLINIT_SIDE_EFFECT`, `VERIFIER_CHOICE`), with their `detail`, `at` and `line`. The checker adds none to them: the checker does not look into a refused method. From M4 the lifter is the one component that reports each of these, where `docs/ir-spec.md` says:

| Code | Component | Where |
|---|---|---|
| `IDENTITY` | the lifter | `if_acmp<cond>` with no `null` operand (step 3, L37); `System.identityHashCode` and a call that resolves to `Object.hashCode()I` (step 1) |
| `MONITOR` | the lifter | `synchronized`, `monitorenter`, `monitorexit` (section 7 of the IR); the exception table of a `synchronized` block is `EXCEPTION_HANDLER` beside it |
| `MUTABLE_STATIC` | the lifter | a `putstatic` in a method that is not `<clinit>` (L38) |
| `STATIC_ARRAY_WRITE` | the lifter and, from M5, the checker | a store whose target derives from a static (L38), or an IR store/callee-summary write to S(F) (section 6) |
| `VERIFIER_CHOICE` | the lifter | ir-spec.md step 1's class row (L12), L31, L32 and L38.4; cautious, no detail, evidence none |
| `CLINIT_SIDE_EFFECT` | the lifter | extraction refusals in ir-spec.md L38, copied into the manifest |
| `UNRESOLVED_DISPATCH` | the lifter | an `invokevirtual` or `invokeinterface` whose selections give none or more than one method (L34, step 4) |
| `INVOKEDYNAMIC` | the lifter | an `invokedynamic`, and a call to a record's generated method (L39) |
| a `throw` of what the model has no rule for | the lifter | `UNSUPPORTED_INSN:athrow`, `UNSUPPORTED_INSN:new`, `UNSUPPORTED_TYPE:L<class>;`, `EXCEPTION_HANDLER` (L35, L31) |

`CLINIT_SIDE_EFFECT` is not reported in M4 (section 10): no M4 method reads a static. `docs/fixture-format.md` section 6.1 stays the table of codes and evidence, and M4-T3a adds no row to it: every code above is a row already. A code added here is a row added there in the same change, by a role that may edit it.

A fixture's `reason` is compared with these by `docs/fixture-format.md` 3.2: by the set of codes, and by `detail` where the fixture lists one. The checker's spellings are the ones above; the lifter's are `docs/ir-spec.md` section 7's.

## 8. The manifest

`achates check` writes one manifest document for each IR document. The manifest of a method is an *entry* of it.

**The document.** `{"schema": "achates-manifest/0.1", "ir_sha256": "<hex>", "methods": [<entry>, …]}`.
- `schema` is exactly `achates-manifest/0.1`. A reader that meets another string fails and names both, as for the IR.
- `ir_sha256` is the SHA-256 of the **bytes** of the IR document that the checker read, as 64 lower-case hexadecimal digits. It makes a manifest name its document (`docs/promise/soundness.md` section 1): `achates lean` refuses a manifest whose digest is not that of the IR file it is given (M3-T3c). The digest is of the file as it is on disk, not of a rewrite of it, so a document edited after `achates extract` wrote it (by hand, or by a script) does not match its manifest.
- `methods` has one entry for each method of the IR document, in the same order (ascending `id`).

**Marker entries (M6).** Every lifted marker method has `status: "REJECTED"`, even when it has a callable model in S*. Its `reasons` include `UNSUPPORTED_TYPE:<marker descriptor>` without offset or line, beside any other checker reasons. Like every rejected entry, it has no `lean`, `reads`, `writes`, `returns`, `assumes`, `externals`, `callees` or `hazards`. This keeps the approved requirement to list words for every reference parameter of an accepted entry: no accepted entry with a marker is created, and no comparison or word for its value is invented. No registry entry names it and the harness builds no marker input. An accepted caller's `callees` may name this marker method whose own entry is rejected. Its callers' words are their own; their transitive activation still includes this callee for every existing trigger, including `extracted_constants`, `closed_world` and admitted JDK `externals`. The declaration alone contributes no class to the leaf-class trigger.

**An entry** has these members, in this order, and no others:

| Member | `ACCEPTED` | `REJECTED` | Meaning |
|---|---|---|---|
| `id` | yes | yes | the method id (`docs/ir-spec.md` 2.2) |
| `lean` | yes | no | the name of the method's Lean function: the one that `docs/naming.md` ("Names") gives it, with the overload suffix that the document needs. It is the name the emitter writes, and `achates lean` compares the names over accepted entries and fails when they differ (M3-T3c); every accepted entry's `lean` must name its function in the package. A marker helper in S* with no accepted entry is no difference. A document for which `docs/naming.md` refuses a name has no manifest |
| `status` | `"ACCEPTED"` | `"REJECTED"` | |
| `reads` | yes | no | the names of the reference parameters whose arrays or objects the method may read, in parameter order, each at most once |
| `writes` | yes | no | the names of the reference parameters whose arrays, rows or objects the method may write, in parameter order |
| `returns` | yes | no | `{"kind": …, "updated": […]}` |
| `assumes` | yes | no | the words of `docs/promise/assumptions.md`, in the order below |
| `externals` | yes | no | the admitted JDK ids of the activation, sorted and without duplicates (5.2); `[]` through M4 |
| `callees` | yes | no | the lifted targets of every `call` of its IR (the JDK targets go in `externals`, 5.2), in a reachable statement or not (below, "Callees"), ascending (bytes of the ids), each once; a recursive call lists the method itself |
| `hazards` | yes | no | the flags below, in this order |
| `reasons` | no | yes | section 7 |

**`reads` and `writes`.** They are sets of parameters at the granularity of the claim. A *reference parameter* is a parameter of an array type or a class type, `this` included; the receiver of a constructor is not one, since it is the result, and is in neither list. `P(k)` is in `reads` when a reachable statement reads through a path rooted at it (a heap read of an element or a field, a `check.index`, an `alen`), or a reachable call reads through an argument bound to one (section 5.1, rule 4); and in `writes` when a reachable statement writes through one (a `store` of a scalar, a move or a copy into a slot or a field), or a reachable call writes through one. That is: `reads` holds the parameters that occur in a shape of `R`, and `writes` those that occur in `W` (section 5.1). Reachable means in a state other than `⊥`. A parameter that the method only passes through a null test, or `check.nonnull`s, is in neither. The names are the IR's parameter names (`docs/ir-spec.md` 2.5), so they depend on `-g`. `writes` may list a parameter that no execution writes: the model then returns it unchanged, which is the same value. **A parameter of a value class is never listed in `writes`**: the object of a value class is written by no accepted method but its own constructor through its own receiver, which is in no list (section 4, rule 4), so a manifest in which one occurs is a defect of the checker; it is listed in `reads`, `nonnull`, `unshared` and `disjoint` like any reference parameter. It never omits one that an execution writes: that is the claim's third bullet (`docs/promise/same-behavior.md` 3.1, items 2 and 3), and the monitor's rule (4) checks it for every unwritten parameter (PLAN §9.2). **They stay lists of parameters in M4.** The text of M3 said that M4 would make them lists of paths. It does not: the claim speaks of written parameters (`docs/promise/soundness.md` 3.3; `same-behavior.md` 3.1, item 2) and the model returns written parameters, so a list of paths would add nothing to what is promised, and every manifest of M3 would change. The finer information that call sites need, which part of a parameter's tree is read or written, is the summary of section 5.1: it is computed for every method and is no member of the manifest. A member for it is a later change, made when `achates scan` or a person needs one.

**`returns`.** `kind` is `"void"` when the method's return type is `V` and it is not a constructor; `"value"` when the result is a scalar or an object of a value class (a copy of its tree: it shares nothing owned); and `"fresh"` when the result is an array or an object of an owned class: the checker accepts such a result only when it is a fresh array or object that no parameter's tree holds (`ALIAS_RETURN`, `NULL_ELEMENTS`). A constructor is `"fresh"` too: its result is the object that it builds (`same-behavior.md` 3.4), and the receiver is in no list. `updated` is `writes`, in the same order: PLAN §6.3 returns exactly the written parameters after the result, and `docs/promise/soundness.md` 3.3 says that a manifest in which the two differ is a defect of the checker.

**`assumes`.** Exactly the words of `docs/promise/assumptions.md` section 4, in this order, each word once, with the parameter names of the IR:
1. `nonnull(p)` for every reference parameter, its first part waived when that parameter is `nullable` and its second part still covering unflagged fields and all rows, in parameter order (`this` first, for an instance method; a parameter of a value class is one, and so is listed in 1 to 3, since the words are for *every* reference parameter);
2. `unshared(p)` for every reference parameter, in parameter order;
3. `disjoint(p, q)` for every two distinct reference parameters, `p` before `q` in parameter order, the pairs in lexicographic order of the positions: `(0, 1)`, `(0, 2)`, `(1, 2)`;
4. `in_range(p)` for every parameter of type `Z`, `B`, `S` or `C`, in parameter order;
5. `clinit_ok`;
6. `extracted_constants`, exactly when a `load static` occurs in the method or its transitive callee closure, whether reachable or not (M5; scalar reads included; section 6);
7. `closed_world`, when the activation has a call that class-hierarchy analysis resolves, or names a leaf class (M4), or names a node of a closed hierarchy (M6; `docs/promise/assumptions.md` section 4). The activation is the method and every method that it calls, directly or not, whether the call can run or not: the closure of its `callees` (below). The checker computes these triggers from the IR alone, over that closure:
   - *a call that class-hierarchy analysis resolves*: a `call` with `dispatch` `cha`;
   - *a leaf class or node that the activation names*: the smallest set `N` of classes that holds the class of each parameter (the receiver `this` of an instance method and of a constructor included, though the receiver of a constructor is no reference parameter of the claim), of the result and of each local, when its type is a class type; the class of each `new`; the class of the method itself, when it is an instance method or a constructor; and the class of each field of a class type of each class in `N`; for each node in `N`, every class its permitted list names. The word is listed when `N` holds a leaf class or a node (sections 3 and 3.1). The type of a `const` is not counted: a reference `const` is `null`, which is no object, and what it is assigned to, passed to or stored in names the class.
   The second trigger can list the word for a class that the method never touches: `frameK` of example 21 reads one scalar of a final class and lists the word, because `Frame` has a field of a leaf class's type and the caller may hand it an object that holds one of a subclass (the objects reachable from an argument at entry are objects that the activation meets);
8. `no_stack_overflow`;
9. `no_oom`.

Items 5, 8 and 9 are always there. `clinit_ok` covers a `new` (`docs/promise/assumptions.md` section 2, decision "M3-T9d"), a call of a static method and, from M5, a `getstatic`; the checker adds nothing for a `new`, which the word already covers, and an instance call needs none (it initializes no class). The words are written as `docs/promise/assumptions.md` section 1 says (`name(a, b)`, one space after the comma). This is the order of PLAN §6.2's example (`nonnull`, `unshared`, `disjoint`, `clinit_ok`, `closed_world`, `no_stack_overflow`, `no_oom`) with `in_range` after `disjoint` and `extracted_constants` before `closed_world`. A word that a rule here needs and the file lacks is never invented: the method is refused and the need is filed (section 0).

**`hazards`.** The flags of the operations that tend to be modeled wrongly (PLAN D14), each at most once, in this order: `shift` (an `ishl`, `ishr`, `iushr`, `lshl`, `lshr` or `lushr`), `division` (an `idiv`, `irem`, `ldiv`, `lrem` or a `check.divisor`), `narrowing` (an `l2i`, `i2b`, `i2s`, `i2c`, `toByte`, `toShort` or `toChar`), `narrow-array` (a read or a write of an element whose type is `Z`, `B`, `S` or `C`: an `elem` whose `array` local has the type `[Z`, `[B`, `[S` or `[C`, as a leaf of an array of any number of dimensions; the read of a row of a `[[B` is the read of an element of type `[B` and is no such element) and, from M4, `narrow-field` (a read or a write of a field whose declared type is `Z`, `B`, `S` or `C`: a `field` place of such a field; the `putfield` narrowing of D10 is the operation that tends to be modeled wrongly). They are read from the IR with no analysis, in every statement of the method, reachable or not. They are information for `achates scan` and for reviewers and are no part of the claim.

**Callees.** The *callees* of a method are the `target`s of every `call` in its IR: a statement or the whole `value` of an `assign`, in `body` and every outline, whether reachable or not. A call after a certain exception or in a dead arm counts too, as in IR 7.1, so every call the emitter meets has a function. JDK targets are admitted terminal rows of 5.2, not program-callee edges.

S is the set of lifted methods whose own judgement (sections 3 to 6, with a marker absent as 5.1 says) found no reason. The *callable* methods are the largest subset S* of S such that every lifted callee of each member is in S* and each JDK call links to an admitted row. A cycle is callable when each member passes those conditions. A lifted method outside S* is rejected. An ordinary method outside S has exactly its own reasons: the closure adds none to it, as the checker adds none to a lifter refusal (section 7), so its reasons name the first judgement that failed, as far as the checker has looked (`docs/scan.md`, "Near-miss"). An ordinary method of S that is not in S* has exactly `UNKNOWN_EXTERNAL:<callee id>` at the `line` of each call whose lifted callee is outside S*, including calls in `⊥`. A marker method outside S* has its own reasons, if any, that `UNKNOWN_EXTERNAL` at each such call, and the entry-only marker reason (5.1, `R#copy$default`). Where another section says that a callee outside S* makes its callers `UNKNOWN_EXTERNAL` (5.1, 6, 11 and 12; `docs/naming.md`, "Which methods"), it means the callers to which this paragraph gives that reason. The identity and spelling of the reason are IR 7.1's; the checker sets no `at`. This closure is computed before the entry-only marker reason is added.

The *accepted entries* are exactly the ordinary (unmarked) methods of S*. A marked member of S* is a callable model with a rejected entry, as above. A marked method outside S* has no model and its callers are rejected in the same way as any other failed callee. The emitter writes a function and obtains its call information for every method of S*, and writes a registry entry only for an accepted entry (`docs/naming.md`, "Which methods"). The Kotlin intrinsics of L29 are not callees. No lifter refusal is judged by this closure as a body.

All existing transitive manifest triggers traverse the same call graph, marker methods included. `closed_world` is listed when the method or any transitive callee has `dispatch: "cha"` or names a leaf class or a node by item 7 of `assumes`, even when the caller names none (`callsInside`, example 21). The last marker declaration is omitted from that class set, not its receiver or any other parameter, local, field, `new` or call. The same traversal collects `extracted_constants` and JDK `externals` from marker callees. It lists no words for the marker method itself: only the accepted caller's parameters have parameter words, as the promise's "Callees" already requires.

**Form.** The text is UTF-8 with no byte-order mark, `\n` line ends, no tabs, no trailing spaces and one `\n` after the closing `}`. A string is escaped as `docs/ir-spec.md` section 9, rule 3. The members have the order above. The document, the `methods` array and each entry are written *expanded*: each member or element on its own line, indented two spaces for each enclosing container. `reasons`, when it is not empty, is expanded, and each reason is written *compact*. Everything else is compact: `{"kind":"void","updated":["m"]}`, `["m","n"]`, `[]`. Compact means no space and no line end outside strings, with `,` and `:` as separators. M3-T3c's goldens (`tests/fixtures/expected/manifest/`) pin this form.

**An example.** The manifest that the prototype of `docs/notes/ownership-v1/` writes for the seven methods of `OwnManifest.java`, cut to three entries. Apart from the digest, which is that of the IR file it was computed from, these are its bytes.

```json
{
  "schema": "achates-manifest/0.1",
  "ir_sha256": "<64 hexadecimal digits>",
  "methods": [
    {
      "id": "p.A#callsTwice(I)I",
      "lean": "p.A.callsTwice",
      "status": "ACCEPTED",
      "reads": [],
      "writes": [],
      "returns": {"kind":"value","updated":[]},
      "assumes": ["clinit_ok","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": ["p.A#twice(I)I"],
      "hazards": []
    },
    {
      "id": "p.A#put([I[I[IZCJ)V",
      "lean": "p.A.put",
      "status": "ACCEPTED",
      "reads": ["a","b","c"],
      "writes": ["a","c"],
      "returns": {"kind":"void","updated":["a","c"]},
      "assumes": ["nonnull(a)","nonnull(b)","nonnull(c)","unshared(a)","unshared(b)","unshared(c)","disjoint(a, b)","disjoint(a, c)","disjoint(b, c)","in_range(f)","in_range(h)","clinit_ok","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": [],
      "hazards": ["shift","narrowing"]
    },
    {
      "id": "p.A#rowAlias([[I)V",
      "status": "REJECTED",
      "reasons": [
        {"code":"ALIAS_STORE","line":7}
      ]
    }
  ]
}
```

(`put` is `if (f) { a[0] = b[0]; } else { c[0] = (int) h + (int) (w >> 3); }` with `boolean f`, `char h`, `long w`: `writes` is the union over both arms, `in_range` is for `f` and `h` and not for the `long`, and the `>>` and the `(int)` give the two hazards.)

**An example of M4.** The entries of five methods of the prototype `docs/notes/ownership-m4/` (its `own.manifest` for the cases of `cases.py`), with the `lean` names that `docs/naming.md` gives (M4-T4a decides the form for instance methods and constructors, and this example follows it) and the lines of an imagined source. The sources: `final class Box { int x; int[] w; }`, `Box(int x, int n) { this.x = x; this.w = new int[n]; }`, `void resetW(int n) { this.w = new int[n]; }`, `static void writeX(Box b, int[] a) { b.x = 1; int v = a[0]; }` and `static void interiorWriteX(Box b) { writeX(b, b.w); }`, `final class Sq { int s; int area() { return s * s; } }` called through an interface that only `Sq` implements, `static int viaCha(Sq q)`, and `static void copy(int[] a, int[] b) { a[0] = b[0]; }` called as `static void callCopySame(int[] a) { copy(a, a); }`.

```json
{
  "schema": "achates-manifest/0.1",
  "ir_sha256": "<64 hexadecimal digits>",
  "methods": [
    {
      "id": "p.Box#<init>(II)V",
      "lean": "p.Box.new",
      "status": "ACCEPTED",
      "reads": [],
      "writes": [],
      "returns": {"kind":"fresh","updated":[]},
      "assumes": ["clinit_ok","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": [],
      "hazards": []
    },
    {
      "id": "p.Box#resetW(I)V",
      "lean": "p.Box.resetW",
      "status": "ACCEPTED",
      "reads": [],
      "writes": ["this"],
      "returns": {"kind":"void","updated":["this"]},
      "assumes": ["nonnull(this)","unshared(this)","clinit_ok","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": [],
      "hazards": []
    },
    {
      "id": "p.G#callCopySame([I)V",
      "status": "REJECTED",
      "reasons": [
        {"code":"ALIAS_ARGS","line":14}
      ]
    },
    {
      "id": "p.G#interiorWriteX(Lp/Box;)V",
      "lean": "p.G.interiorWriteX",
      "status": "ACCEPTED",
      "reads": ["b"],
      "writes": ["b"],
      "returns": {"kind":"void","updated":["b"]},
      "assumes": ["nonnull(b)","unshared(b)","clinit_ok","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": ["p.G#writeX(Lp/Box;[I)V"],
      "hazards": []
    },
    {
      "id": "p.G#viaCha(Lp/Sq;)I",
      "lean": "p.G.viaCha",
      "status": "ACCEPTED",
      "reads": ["q"],
      "writes": [],
      "returns": {"kind":"value","updated":[]},
      "assumes": ["nonnull(q)","unshared(q)","clinit_ok","closed_world","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": ["p.Sq#area()I"],
      "hazards": []
    }
  ]
}
```

`Box.<init>` has no `reads`, `writes` or `assumes` word about `this`: the receiver is the object that it builds, and its `returns.kind` is `fresh`. `resetW` writes `this` and reads nothing of it: a store of a fresh array into `.w` needs only `check.nonnull`, no `check.index` and no read. `interiorWriteX` passes `b` and its own array `b.w` to a callee that writes `b.x` and reads `a[0]`: the places `b.x` and `b.w[*]` are two places of one tree, so the call is accepted (section 5.1, rule 3); its `reads` and `writes` are those of the callee's shapes at `b`. `viaCha`'s call has `dispatch` `cha`, so the word `closed_world` is listed. `callCopySame` passes one array twice to a callee that writes the first and reads the second: `ALIAS_ARGS`.

**An example of M4: leaf classes.** Five entries of the prototype for the cases of `cases.py` (`docs/notes/ownership-leaf.md`), in the same form. The sources: `class Ctr { int n; int[] w; }`, which no class extends, so a leaf class, with `Ctr(int n) { this.n = n; this.w = new int[2]; }` and `int next() { n = n + 1; return n; }`; `final class Frame { Ctr c; int k; }`; `static int frameK(Frame f) { return f.k; }`; `static int tickCha(Ctr c) { return c.next(); }`, whose call the lifter resolved by class-hierarchy analysis (`Ctr` is not final and `next` is not private or final: one selection, `dispatch` `cha`); `static void copyCtr(Ctr a, Ctr b) { a.n = b.n; }` and `static void callCopyCtrSame(Ctr a) { copyCtr(a, a); }`; `static int ctrSumNew(int n) { Ctr t = new Ctr(n); return t.n; }` and `static int callsInside(int n) { return ctrSumNew(n); }`.

```json
{
  "schema": "achates-manifest/0.1",
  "ir_sha256": "<64 hexadecimal digits>",
  "methods": [
    {
      "id": "p.Ctr#<init>(I)V",
      "lean": "p.Ctr.new",
      "status": "ACCEPTED",
      "reads": [],
      "writes": [],
      "returns": {"kind":"fresh","updated":[]},
      "assumes": ["clinit_ok","closed_world","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": [],
      "hazards": []
    },
    {
      "id": "p.G#callCopyCtrSame(Lp/Ctr;)V",
      "status": "REJECTED",
      "reasons": [
        {"code":"ALIAS_ARGS","line":20}
      ]
    },
    {
      "id": "p.G#callsInside(I)I",
      "lean": "p.G.callsInside",
      "status": "ACCEPTED",
      "reads": [],
      "writes": [],
      "returns": {"kind":"value","updated":[]},
      "assumes": ["clinit_ok","closed_world","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": ["p.G#ctrSumNew(I)I"],
      "hazards": []
    },
    {
      "id": "p.G#frameK(Lp/Frame;)I",
      "lean": "p.G.frameK",
      "status": "ACCEPTED",
      "reads": ["f"],
      "writes": [],
      "returns": {"kind":"value","updated":[]},
      "assumes": ["nonnull(f)","unshared(f)","clinit_ok","closed_world","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": [],
      "hazards": []
    },
    {
      "id": "p.G#tickCha(Lp/Ctr;)I",
      "lean": "p.G.tickCha",
      "status": "ACCEPTED",
      "reads": ["c"],
      "writes": ["c"],
      "returns": {"kind":"value","updated":["c"]},
      "assumes": ["nonnull(c)","unshared(c)","clinit_ok","closed_world","no_stack_overflow","no_oom"],
      "externals": [],
      "callees": ["p.Ctr#next()I"],
      "hazards": []
    }
  ]
}
```

`Ctr.<init>` lists `closed_world` because the activation names `Ctr`: the receiver of a constructor is no reference parameter, so it has no `nonnull(this)` or `unshared(this)`, but it is a class that the activation names (the object being built is a `Ctr` itself, except when a subclass's `super(…)` runs this constructor; the word leaves out the executions in which a subclass outside the analysed classes does). `frameK` reads a scalar of a final class and lists the word, because `Frame` has a field of a leaf class's type: an object reachable from the argument at entry is an object that the activation meets. `callsInside` has no class of its own and lists the word for its callee's `new Ctr`. `tickCha` lists it twice over, for its `cha` call and for `Ctr`, and the word is listed once. `callCopyCtrSame` is `ALIAS_ARGS`: the two arguments are one object of an owned class, and the callee writes `a.n` and reads `b.n` (section 5.1, rule 3), the shape of `f(L a, L b)` in the footprint example of the promise.

**M6's node trigger.** A node parameter, result, local, `new`'s class, instance method's class, or a node reached through the named-class closure above lists `closed_world`, including in unreachable statements, outlines and transitive callees. A plain injection into a node local therefore lists it too. A test or narrowing uses the same named-class rule; a variant-only test does not name ancestor nodes, and the operation alone adds no trigger. A variant type alone does not name its ancestor nodes: no closure over superclasses is defined by the promise. The word stays item 7, once, alongside CHA and leaf triggers. The five library exception classes of ir-spec 2.6.1 use `JExn` and the existing exception assumptions and standing conditions; they add no assumption word. The fixture inventory is [m6-t4a-fixtures.md](notes/m6-t4a-fixtures.md).

## 9. What the emitter reads

The Lean function of a callable method in S* is the value model of section 2, with the marker erased when present (5.1). The emitter (M3-T4b for arrays, M4-T4b for objects and calls) reads from the checker, for each method in S*, the *resolution*: the information that section 2 needs and the IR does not hold. It is the output of the same analysis as the manifest, never recomputed by another one.

**Callable information for a marker method.** The checker also supplies its function name (by the ordinary naming rules on the full id and document), its ordinary parameter types, its summary, and the `writes` and `returns` information derived by the rules of section 8 with the marker absent. From M12-T5d it also supplies the `assumes` list that section 8 gives a method of those ordinary parameters and that activation (`docs/promise/assumptions.md` section 4), the marker absent, by the computation of an accepted entry's list: the words of the method's row of `Ir.helpers` (`docs/naming.md`, "The package"), proof data for its callers' theorems. These are internal call information, not additional fields of a rejected manifest entry. They fix the emitted signature, return tuple and write-back just as an accepted callee's information does. No model or emission resolution is supplied for a method outside S*; its analysis summary can still be used when judging rejected callers (5.1).

**The resolution** has, for each statement of the method that uses a reference local (the uses of section 4), *in a reachable state* of section 5:
- the binding of each such local before the statement: `Null`, `M(p)`, or `Ref(p)` with the path `p` as a root and a list of IR expressions, as section 4 writes it. For a statement in the unreachable state there is no entry: the statement runs in no execution (the state `⊥` comes from a certain throw, a certain branch, `docs/ir-spec.md` section 4, or a junction that is not typed, section 4), and the emitter need not translate it. If it does, its calls have functions: the callees of section 8 count them;
- for a `store` of a reference into a row or a field: whether it is a *move*, and if it is, the root `A(s)` it places, or a *copy* (a value class);
- for each `call`: the binding of each reference argument, in the order of the callee's parameters, which is the path from which the callee's tree is read and to which the written parameters' trees are written back;
- for each allocation statement (`newarray`, `multianewarray`, `new`, and a `call` with an array or an object as its result): its root `A(s)`.

A statement is identified by its position in the text of the method (the body, or the body of an outline, and the indices of the arrays that lead to it).

**M6 resolution and emission (KN4 (e), E1 to E3).** The resolution also carries `M(p)` at the permitted tests and boundary uses of 5.0; other `M` uses are rejected. It carries a conditional move/copy or null store where 5.0 requires one. Every reference already has an `Option` Lean representation (`docs/naming.md`, arrays and M4 types); this adds no Lean type or IR node.

`docs/naming.md`'s existing Option conventions stay unchanged; E1 to E3 below supply the new emission rules for M6-T1e.

- **E1.** A nullable parameter's root is its `Option`, including `none`. Read a path for contents under a `Ref` binding only; C3 guarantees that execution's reference is present. The nullable field's `none` is a valid child absence, distinct from an unobserved constructor placeholder.
- **E2.** Tests read the local snapshot as before. At a boundary, an `M(p)` supplies `none` when its snapshot is `none`, and otherwise the current reference/tree at `p`. Write-back to an `M(p)` call argument, a move of `M((A(s)))`, or a copy of `M` into a value-class slot happens only in the present case. A store of `const null`, `Null` or a snapshot-absent `M` into a nullable field functionally writes `none` along the root path and hands the written root back. On the JVM these cases are a null argument/result/field or the corresponding object's value; no absent reference is dereferenced or moved.
- **E3.** If a root variable `A(s)` is live at a join/loop head on a path that did not run `s`, supply a `none` placeholder on that path. No statement reads its contents there: a `Ref` rooted at `A(s)` identifies this site's latest object and therefore proves the allocation has run. Event 3 prevents a previous iteration's object from being read as this one.

Packages with no `M` at a use remain byte for byte as before, including modules, imports and constants. No previously accepted method on record had a maybe-null binding at a use. The package preservation is judged on the inputs by content (R11), not inferred from their names.

**What the emitter owes.** It computes the value model of section 2 with these facts, in whatever way it likes. It must make these things hold, and the reviewer of M3-T4b judges them against this text:
- *Roots are not locals.* The value of a parameter's root is kept where an assignment to the parameter's local cannot hide it (`docs/ir-spec.md` 2.3 allows `a = b` on an array parameter). The updated parameters of the result are the roots' final values.
- *A path is read where it is used.* An expression of a path is evaluated in the state of the statement that uses the path, with the locals as they are then; section 4 guarantees that they are as they were when the path was made, on each execution. So the locals that a used path reads are live up to that use. That includes a reference local `x` read by an `alen` in the expression, and it is the case where the resolution does not help: the checker lets the path `(P(0), alen(x) & 1)` through when `x` is `Ref((P(k)))` where the path is made, and after a join `x` can be `{P(1), P(2)}` while the path is still one (`x = a; if (c) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; } t[0] = 7;`; section 11, example 9). At the statement that uses `t` the local `x` has no usable binding, and no resolution entry, since `x` is not a use of that statement. The emitter reads `alen(x)` from the local `x`, as the value that `x` holds at that statement on this execution (the length of the parameter's array that it was last assigned), and keeps that value for as long as a path reads it. It must not resolve the `alen` through a static binding of `x` (there is none), and it must not drop an assignment `x = b` because no use of `x` follows.
- *A write goes to the root.* A write through a local is a functional update of the root's tree, along the path (`docs/naming.md`, "Arrays (M3)": a store returns the new array).
- *A move copies the tree of `A(s)` into the slot*, and from then on every use of a binding rooted at `A(s)` is a use of the slot. A store of a value-class object copies its tree, and nothing is rebound.
- *A field is a step.* A read of a field is the child at the path of its base extended by `.f`, and a write of one is a functional update of the root's tree at that location (`docs/naming.md`, M4-T4a); a scalar field is narrowed as the type of the field says (`docs/ir-spec.md` section 1).
- *A call hands over copies and writes back.* Each reference argument is the tree at its path at the call; each parameter that the callee's callable information lists in `writes` gets the callee's returned tree written back at the same path, evaluated in the caller's state when the call returns and *before* the call's result is assigned to its target (section 2: "taken in the caller's state at that moment"): `int[] t = m[x & 1]; x = fill9(t);` writes back at `m[x & 1]` with the `x` of the call, and the assignment to `x` ends the paths that read it afterwards (section 4, event 1). No two write-backs overlap (section 5.1, rule 3b), so their order is free. A scalar result is a value, and an array or object result is a new tree, the root `A(s)` of the call statement. The callee's tuple is the one its callable information gives (PLAN §6.3); a marker callee has no marker component and no accepted manifest entry.
- *A constructor starts from a default-initialised object and returns the object that it built.* The receiver of a call of `<init>` is a root, a `new`'s `A(s)` or `this`; the call replaces that root's tree with the constructor's result. The receiver is never among the written parameters, and the default object holds a placeholder in each field of an array or class type that no accepted method observes (section 4, "Definite assignment"; `docs/naming.md`, M4-T4a, says what it is).
- *A `Null` binding is `none`*, and a `Ref` binding is a reference that is `some` where the value is needed (`docs/naming.md`).
- *Every check stays* (`docs/ir-spec.md` section 5, rule 3).

**How the emitter keeps them (M3-T4b; `docs/naming.md`, "Arrays, narrow types and the checker (M3)").** The emitter keeps each root it reaches contents through as a variable of the function (`«#P<k>»`, `«#A<n>»`), so that the control flow carries it like a local. A reference local is a variable too, and holds the reference as it was assigned (a snapshot, never rewritten by a write through another name): `check.nonnull`, `check.index`, `alen`, `nullcmp` and the copy `assign x (load y)` read it, because nullness and length are the identity of the object and no store changes either. The contents are read and written along the resolution's path of the statement, from the root. A statement with no entry in the resolution (the unreachable state) is written over the snapshot and never runs. The emitter runs the checker on the document and reads the resolution of the same analysis; it does not read the bytes of a manifest file.

**What M4 adds to how it is kept.** The roots of objects and the results of calls are variables of the function like the roots of arrays (`«#A<n>»` for each allocation statement), a field path is a projection from the root along the path, and a call is a monadic step that binds the callee's tuple and rebinds the written roots. M4-T4a (`docs/naming.md`) and M4-T4b (`frontend/emit`) write the forms; the reviewer of M4-T4b judges them against the list above.

## 10. What waits for a later milestone

Each is a rule of PLAN §7 or a construct that M4 does not take, because the IR, the lifter or the promise does not have it yet. The milestone that lifts the construct adds the rule and its fixtures to this file in the same change.

| Rule or construct | Reason code | From | Why it waits |
|---|---|---|---|
| a recursive field-type tree through a node | `UNSUPPORTED_TYPE` | M6-T4a-f1, with its own step 0 | A finite inductive's variants can contain another node recursively; its representation, footprint and `nonnull` reading need that design. Other open variant fields stay open by section 3 |
| outside section 3.1’s closed class trees: classes with a superclass other than `java.lang.Object` and `java.lang.Record`; a non-final class that an analysed class extends; abstract classes and interfaces as the type of a parameter, a local, a result or a field | `UNSUPPORTED_TYPE` | later, if a corpus asks | the promise defines the equality of an object only for a final class or a leaf class (`same-behavior.md` section 2), and the model has a structure for each such class and none for a hierarchy: an inherited field, a superclass constructor and a flow from a subclass need a representation (`docs/naming.md`) and a flow rule, and a parameter of a class that has an analysed subclass may be an instance of it, which the document shows and the model does not describe. L34's argument must first reach the receivers that it does not reach while the types are final and leaf classes (`docs/ir-spec.md` L34, *G1* and *G2*; `plan/M6.md`, "Carried from M4-T16a"). A non-final class that no analysed class extends is not waiting: it is a leaf class (section 3), taken under `closed_world`. A call through an interface to a final or leaf class that implements it is not waiting either: it is `dispatch` |
| constant objects, mutable or non-final statics, initializers outside L38's closed form, and nestmate-only table reads | `UNSUPPORTED_TYPE`, `MUTABLE_STATIC`, `CLINIT_SIDE_EFFECT`, `UNSUPPORTED_INSN:getstatic` as L38 decides | later, with a design | M5 takes primitive scalars and primitive-leaf arrays only. No static object is modeled, so section 8's leaf-class trigger gains no static-object case. Loops, companion/object creation, interfaces and other superclasses remain outside the constants form |
| two fresh roots at a join, such as `mk(n) ?: IntArray(0)` | `AMBIGUOUS_PATH` | later, if a corpus asks | 5.0 admits maybe-null with one path, not a choice of two roots; like a phi for an index, this needs a new path representation |
| a phi for the index of a path | | later, if a corpus asks | v1 refuses two paths that differ in an index expression |
| a manifest member for the summary of section 5.1 (`reads` and `writes` by path) | | later, if `achates scan` or a person asks | the claim needs written parameters only, and call sites compute the shapes themselves |
| a general call whose arguments overlap where the callee writes | `ALIAS_ARGS` | M13 (PLAN §14) | the exact equal-path primitive `arraycopy` model has 5.2's temporary-copy exception; other alias-tolerant summaries need a design against `assumptions.md` (`disjoint`) |
| `instanceof` and `checkcast` over a closed hierarchy; `closed_world` for a match | | M6 | the lifter refuses them (`docs/ir-spec.md` L36) |

`MONITOR`, `IDENTITY`, `MUTABLE_STATIC`, `UNRESOLVED_DISPATCH` and `INVOKEDYNAMIC` remain the lifter's codes. From M5 the checker also reports `STATIC_ARRAY_WRITE` for IR stores and summary writes through S(F); `CLINIT_SIDE_EFFECT` is the existing cautious extraction refusal passed through from L38, including its name and sharing guards; the version guard uses `VERIFIER_CHOICE`; its evidence kind remains `none` in fixture-format.md 6.1.

## 11. Examples

Source, the part of the IR that the rule reads (statement forms of `docs/ir-spec.md` 3.3, abbreviated: the checks before a heap read or a store are as L23 and L24 write them), and the verdict. The bindings are those of section 4.

**1. `params-borrowed`, accept: in place, reborrow, nested row.**
```java
static void inPlace(int[] a, int i, int x) { a[i] = x; }          // writes: a
static void reborrow(int[] a)               { int[] t = a; t[0] = 1; }   // t := a, store t[0]; t is Ref((P(0))); writes: a
static void rowWrite(int[][] m, int i, int j, int x) { m[i][j] = x; }
//   t1 := m[i]   → t1 is Ref((P(0), load i));  store t1[j] := x → write(P(0));  writes: m
static void tab(int[] t, int i, int j)      { t[i] = t[j]; }       // scalar elements: no reference moves
```
All `ACCEPTED`. `rowWrite`'s manifest: `reads: ["m"]`, `writes: ["m"]`, `returns: {"kind":"void","updated":["m"]}`, `assumes: ["nonnull(m)", "unshared(m)", "clinit_ok", "no_stack_overflow", "no_oom"]` for the parameters `m`, `i`, `j`, `x` (`i`, `j`, `x` are `int`: no word).

**2. `params-borrowed`, reject.**
```java
static void rowAlias(int[][] m)   { m[0] = m[1]; }       // t1 := m[1] → Ref((P(0), 1)); store m[0] := t1: not a fresh root → ALIAS_STORE
static void storeParam(int[][] m, int[] a) { m[0] = a; } // a is Ref((P(1))) → ALIAS_STORE
static int[] retParam(int[] a)    { return a; }          // ALIAS_RETURN
static int[] retRow(int[][] m)    { return m[0]; }       // ALIAS_RETURN
static void swapRows(int[][] m)   { int[] t = m[0]; m[0] = m[1]; m[1] = t; }   // ALIAS_STORE (m[1] to m[0])
```

**3. `fresh-allocations`.**
```java
static int[] fresh(int n)                    { return new int[n]; }     // t1 is Ref((A(s))); return: not rooted at a parameter → ACCEPT, returns "fresh"
static void moveRow(int[][] m, int i, int k) { m[i] = new int[k]; }     // store m[i] := t1, t1 = Ref((A(s))): the move; writes: m
static void moveThenWrite(int[][] m) { int[] t = new int[4]; m[0] = t; t[0] = 1; }
//   after the move t is Ref((P(0), 0)); store t[0] := 1 is write(P(0)) → ACCEPT
static void moveTwice(int[][] m)      { int[] t = new int[4]; m[0] = t; m[1] = t; }   // second store: t is Ref((P(0), 0)) → ALIAS_STORE
static int[] moveThenReturn(int[][] m) { int[] t = new int[4]; m[0] = t; return t; }  // ALIAS_RETURN
```
The copy of a parameter's elements (`int[] c = new int[a.length]; for (…) c[i] = a[i]; return c;`) is `ACCEPT`: every store is a scalar store into `A(s)`.

**4. `access-paths`, reject: a path ended before the use.**
```java
static void stale(int[][] m)   { int[] t = m[0]; m[0] = new int[2]; t[0] = 1; }
//   t := Ref((P(0), 0)); the move into m[0] covers (P(0), 0) → t stale; check.nonnull t → AMBIGUOUS_PATH
static void idx(int[][] m, int i) { int[] t = m[i]; i++; t[0] = 1; }
//   i := i + 1 mentions i → t stale → AMBIGUOUS_PATH
```
Accept: `int[] t = m[0]; m[1] = new int[2]; t[0] = 1;` (the constants 0 and 1 are two slots, nothing is covered), and a `t` that is dead when the store runs.

**5. `merge-paths`.**
```java
static void ifjoin(int[] a, int[] b, boolean c) { int[] t; if (c) t = a; else t = b; t[0] = 1; }   // t: {P(0)} ⊔ {P(1)} → AMBIGUOUS_PATH
static void loopRebind(int[] a, int[] b, int n) { int[] t = a; for (int i = 0; i < n; i++) { t[0]++; t = b; } }   // at the head t is {P(0), P(1)}: AMBIGUOUS_PATH
static void same(int[] a, boolean c)            { int[] t; if (c) t = a; else t = a; t[0] = 1; }  // one path: ACCEPT
```
`c ? m[i] : m[i]` is one path, and `c ? m[0] : m[1]` is two (AMBIGUOUS_PATH).

**6. `null-elements`.**
```java
static int[] mk(int n)     { int[] r = null; if (n > 0) r = new int[n]; return r; }   // r is M((A(s))); unflagged Java return → NULL_ELEMENTS; a flagged Kotlin nullable return admits it
static void clear(int[][] m) { m[0] = null; }                                         // NULL_ELEMENTS
static int[][] g(int n)    { return new int[n][]; }                                    // the lifter's NULL_ELEMENTS (anewarray / partial multianewarray)
static int[][] full(int n, int m) { return new int[n][m]; }                            // ACCEPT: multianewarray of every dimension
```

**7. `nonnull-params`.**
```java
static int first(int[] a)    { return a[0]; }                    // ACCEPT: a is Ref((P(0))) and nonnull(a) is in assumes
static int nt(int[] a)       { if (a == null) return 0; return a[0]; }   // ACCEPT: the nullcmp of a Ref is kept; the arm that returns 0 is analysed as it stands
static int may(int[] a, boolean c) { int[] t = c ? a : null; return t[0]; }   // ACCEPT: t is M((P(0))); check.nonnull t throws on null and refines its group on success
```
Kotlin: `fun total(a: IntArray): Int { var s = 0; for (x in a) s += x; return s }` has `Intrinsics.checkNotNullParameter(a, "a")`, which is `check.nonnull(a)`: a no-op on `Ref((P(0)))`, `ACCEPT`.

**8. `callee-models`.**
```java
static int f(int n)      { int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t[0]; }   // ACCEPT: nullcmp refines the one-path M; null returns 0, otherwise the fresh array is indexed
static int g(int n)      { return f(n) + 1; }                                                          // ACCEPT: f has a model
```
`f` and `g` are both in `S*` after the nullable consumer change. A caller of `g` keeps a model too. A callee with a forbidden null row store or an unflagged `return null` still leaves `S*` and its callers still report `UNKNOWN_EXTERNAL`. Two methods that call each other (`ev` and `od`, each `n == 0 ? … : other(n - 1)`) are both accepted when each is in `S`.
```java
static int afterNpe(int n)     { int[] r = null; int v = r[0]; return f(n) + v; }    // ACCEPT, callees include f even when this call cannot run
static int afterNpeGood(int n) { int[] r = null; int v = r[0]; return h(n) + v; }    // ACCEPT, callees: ["p.C#h(I)I"] (h in S*)
static int dead(int[] a, int n) { if (a == null) { return f(n); } return a[0]; }     // ACCEPT: f has a model (the dead arm is analysed as it stands)
```
In `afterNpe` the call follows a certain `NullPointerException`, so the state there is `⊥` and no execution runs it. It is a callee all the same (section 8, "Callees"): the method is accepted because `f` now has a model; a rejected callee would still reject it and its caller, and `afterNpeGood`'s manifest lists `h` whether or not an emitter translates the dead statement.

**9. `access-paths`, the length of an array in an index.**
```java
static void last(int[][] m, int x)       { m[m.length - 1][0] = x; }   // alen(m): m is Ref((P(0))), a parameter's own array: ACCEPT, writes: m
static void lenRow(int[][] m, int[][] n) { int[] t = m[0]; int[] u = n[t.length & 1]; u[0] = 1; }
//   alen(t): t is Ref((P(0), 0)), a row, not a parameter's own array: u is stale from the start → AMBIGUOUS_PATH
static void moveSlotLen(int[][] m)       { int[] t = new int[2]; m[t.length & 1] = t; t[0] = 1; }
//   the slot's index reads the length of the array that moves: the bindings that the move rewrites are stale → AMBIGUOUS_PATH
static void lenReassigned(int[][] m, int[] a, int[] b) { int[] t = m[a.length & 1]; a = b; t[0] = 1; }
//   a is a parameter's own array, so t has a path; then a is assigned, which ends it (event 1) → AMBIGUOUS_PATH
static void twoParams(int[][] m, int[] a, int[] b, int c) {
    int[] x = a; int[] t;
    if ((c & 1) == 0) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; }
    t[0] = 7;
}
//   x is Ref((P(1))) where each arm makes the path, so both arms make t = (P(0), alen(x) & 1): one path at the join → ACCEPT, writes: m.
//   x is Ref((P(1))) ⊔ Ref((P(2))) there, unusable and with no resolution entry at the store: the emitter reads alen(x) from the local x (section 9)
static int usedAfter(int[][] m, int[] a, int[] b, int c) {
    int[] x = a; int[] t;
    if ((c & 1) == 0) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; }
    t[0] = 7;
    return x.length;
}
//   the same join, and x is used (an alen) after it with two paths → AMBIGUOUS_PATH
```

**The examples of M4** use these classes, in the form of section 3: `final class Box { int x; int[] w; }` (an owned class), `final class Pt { final int x; final int y; }` (a value class), `final class Cell { Box b; int[][] m; int k; }` and `final class Wrap { Pt pt; int n; }` (owned classes: a field of an owned class, a field of a value class), `final class Seg { final Pt a; final Pt b; }` (a value class with fields of a value class) and `final class Hold { Seg s; int n; }` (owned: a field of a value class's type, for example 20), `final class Sq { int s; }` that implements an interface `Shape` with one method `int area()`, `class Base { int v; }` (open: `final class Derived extends Base { int d; }` extends it, so a record names it as its `super`; `Derived` is open too: another superclass), `final class Boxed { final Integer v; }` (open: a field of another type) and `final class Node { Node next; int v; }` (open: a cycle of field types). Example 21 adds the leaf classes: `class Ctr { int n; int[] w; }` (a leaf class: kind `class`, `super` `Object`, no record extends it, and mutable fields, so an owned class), `class LPt { final int x; final int y; }` (a leaf class that is a value class), `final class LWrap { LPt pt; int n; }`, `final class Frame { Ctr c; int k; }` and `final class Outer { Frame f; int z; }` (final classes that name a leaf class through a field), and the shapes that stay open: `class Mid { int v; }` extended by `class Tail extends Mid { int t; }`, `abstract class Abs { int v; }`, `class LBoxed { final Integer v; }` and `class LNode { LNode next; int v; }`. Every example is a method of one of them or a static method of a class `G`; the verdicts are those that the prototype of `docs/notes/ownership-m4/` computes for the same methods written as IR (`cases.py`; the note says how the prototype was checked against the JVM). The manifests are in section 8 where the example says so.

**10. `params-borrowed`, `this` and fields.**
```java
void setX(int v)                         { this.x = v; }                 // ACCEPT: reads: [], writes: [this]
int  get(int i)                          { return this.w[i]; }           // ACCEPT: t := this.w is Ref((P(0), .w)); reads: [this]
static void nested(Cell c)               { c.b.x = 5; }                  // ACCEPT: t := c.b is Ref((P(0), .b)); the write is at (P(0), .b, .x); reads: [c], writes: [c]
static void setW(Box b, int[] a)         { b.w = a; }                    // a is Ref((P(1))): not a fresh root: ALIAS_STORE
static void fieldFromField(Box a, Box b) { a.w = b.w; }                  // t := b.w is Ref((P(1), .w)): ALIAS_STORE
int[] getW()                             { return this.w; }              // t is Ref((P(0), .w)), rooted at a parameter: ALIAS_RETURN
Box   self()                             { return this; }                // this is Ref((P(0))): ALIAS_RETURN
static int[] retFieldOfParam(Box o)      { return o.w; }                 // ALIAS_RETURN
```
`nested` and `get` read through a field and write nothing that `ALIAS_STORE` sees: the stores are of scalars. A constructor that stores a parameter array into a field is `ALIAS_STORE` like `setW` (`this` is `Ref((P(0)))` there, and `a` is `Ref((P(1)))`).

**11. `fresh-allocations`, objects and fields.**
```java
void resetW(int n)                       { this.w = new int[n]; }        // the fresh array moves into .w: writes: [this]; ACCEPT
void resetWrite()                        { int[] t = new int[4]; this.w = t; t[0] = 1; }
//   after the move t is Ref((P(0), .w)); the scalar store is write((P(0), .w, [0])) → ACCEPT, reads: [this], writes: [this]
static void moveTwice(Box a, Box b)      { int[] t = new int[4]; a.w = t; b.w = t; }   // the second store: t is Ref((P(0), .w)) → ALIAS_STORE
int[] moveRet()                          { int[] t = new int[4]; this.w = t; return t; } // ALIAS_RETURN
static Box make(int n)                   { return new Box(n, n); }       // new, then the constructor's call: ACCEPT, returns: fresh, callees: [Box.<init>]
static void makeStore(Cell c, int n)     { c.b = new Box(n, n); }        // the object moves into .b: ACCEPT, writes: [c]
static void makeTwice(Cell c, Cell d, int n) { Box t = new Box(n, n); c.b = t; d.b = t; }   // ALIAS_STORE
static void makeThenWrite(Cell c, int n) { Box t = new Box(n, n); c.b = t; t.x = 9; }       // t follows the move: ACCEPT, writes: [c]
```

**12. `access-paths` and `merge-paths`, through fields and calls.**
```java
static void staleField(Box b)            { int[] t = b.w; b.w = new int[2]; t[0] = 1; }
//   t := Ref((P(0), .w)); the move into .w covers that path → t stale → AMBIGUOUS_PATH
static void ambig(Box a, Box b, boolean c) { int[] t = c ? a.w : b.w; t[0] = 1; }
//   t: {(P(0), .w)} ⊔ {(P(1), .w)} → AMBIGUOUS_PATH
static void resetRow(int[][] m)          { m[0] = new int[2]; }          // ACCEPT, writes: [m]; summary W = {m[*]}, R = {m}
static void setLeaf(int[][] m)           { int[] t = m[0]; t[0] = 7; }   // ACCEPT; summary W = {m[*][*]}, R = {m, m[*]}
static void callKills(int[][] m)         { int[] t = m[0]; resetRow(m); t[0] = 1; }
//   the call writes m[*] = (P(0), [*]); it covers t's path (P(0), [0]) → t stale → AMBIGUOUS_PATH
static void callKeeps(int[][] m)         { int[] t = m[0]; setLeaf(m); t[0] = 1; }
//   the call writes m[*][*], which has two steps and covers no path of one step → ACCEPT, writes: [m]
```

**13. `type-classes`.**
```java
static int  sumPt(Pt p)                  { return p.x + p.y; }           // ACCEPT: a value class; reads: [p]
static Pt   retPt(Pt p)                  { return p; }                   // ACCEPT: a value; returns: value
static void setPt(Wrap w, Pt p)          { w.pt = p; }                   // ACCEPT: the copy of a value; writes: [w]
static void setPtTwice(Wrap w, Wrap v, Pt p) { w.pt = p; v.pt = p; }     // ACCEPT: p is stored twice, a value is shared freely; writes: [w, v]
static int  valueField(Wrap w)           { return w.pt.x; }              // ACCEPT: reads (P(0), .pt, .x): reads: [w]
static int  useBase(Base b)              { return b.v; }                 // REJECT UNSUPPORTED_TYPE:Lp/Base;   (not final, and a record names it as its super: no leaf class)
static int  useDerived(Derived d)        { return d.d; }                 // REJECT UNSUPPORTED_TYPE:Lp/Derived; (another superclass)
static int  useTail(Tail t)              { return t.t; }                 // REJECT UNSUPPORTED_TYPE:Lp/Tail;   (no class extends it, but its super is Mid)
static int  useAbs(Abs a)                { return a.v; }                 // REJECT UNSUPPORTED_TYPE:Lp/Abs;    (abstract)
static int  useBoxed(Boxed b)            { return 0; }                   // REJECT UNSUPPORTED_TYPE:Lp/Boxed;  (a field of another type)
static int  useLBoxed(LBoxed b)          { return 0; }                   // REJECT UNSUPPORTED_TYPE:Lp/LBoxed; (a leaf class by its kind and its super, open by its field)
static int  useNode(Node n)              { return 0; }                   // REJECT UNSUPPORTED_TYPE:Lp/Node;   (a cycle of field types)
static int  newBase()                    { Base t = new Base(); return 0; }  // REJECT UNSUPPORTED_TYPE:Lp/Base;   (the local's type)
```
A flow of a `Cell` into a local that has the type `Box` (a document that the lifter did not write, or an interface's loophole) is `UNSUPPORTED_TYPE:Lp/Box;`: the descriptor of the place. `interface Shape` or `abstract class Shape` as the type of a parameter is `UNSUPPORTED_TYPE:Lp/Shape;`, `Object` and `String` as the type of a parameter are the lifter's (`UNSUPPORTED_TYPE`, `docs/ir-spec.md` section 7), and a `Pt` that is passed to two parameters of a call is no `ALIAS_ARGS` (example 15). A class that is not final is a type when no record extends it and its `super` is `Object`, and it passes every other test of section 3: example 21 has the accepts, `Ctr` and `LPt`. The reject here is the same code as for a final class that fails a test: the verdict does not say which test failed, and the entry's `detail` is the descriptor.

**14. `field-nonnull`.**
```java
Box(int x, int n)        { this.x = x; this.w = new int[n]; }            // ACCEPT: w is assigned a fresh array before the return; returns: fresh
Box(int x)               { this.x = x; }                                  // w is not in DA at the return → NULLABLE_FIELD
Bad(int x)               { int[] t = this.w; this.x = x; this.w = new int[1]; }   // a read of w while w ∉ DA → NULLABLE_FIELD
Bad(long x)              { this.w = null; }                               // a null stored into a field → NULLABLE_FIELD (and w is not in DA at the return)
Bad(boolean x)           { int h = this.helper(); this.w = new int[1]; }  // this is an argument of a call while w ∉ DA → NULLABLE_FIELD
Bad(byte x)              { this.w = new int[1]; int h = this.helper(); }  // ACCEPT: every field is assigned before the call
Box(int x, boolean f)    { this(x, 1); }                                  // ACCEPT: this(…) is a call of a constructor of the class: DA becomes every field
static void set(Box b, int c) { int[] t = null; if (c > 0) t = new int[1]; b.w = t; }   // t is maybe-null: NULLABLE_FIELD
static int  isNull(Box a) { if (a == null) return 1; return 0; }          // ACCEPT: a test of a Ref binding, which the checker needs nothing for
```
`Bad` has the fields `int[] w; int x` and the method `int helper() { return this.w[0]; }`, which is accepted by itself: the rule is about the constructor that calls it too early. A constructor with two paths, one that assigns `w` and one that returns early, is `NULLABLE_FIELD` at the early return. The scalar fields need nothing: they start at 0.

**15. `call-sites`.**
```java
static void fill(int[] a, int v)         { a[0] = v; }                   // reads: [a], writes: [a]; R = {a}, W = {a[*]}  (the `check.index` reads the array itself)
static void copy(int[] a, int[] b)       { a[0] = b[0]; }                // reads: [a, b], writes: [a]; W = {a[*]}, R = {a, b, b[*]}
static int  sum(int[] a, int[] b)        { return a[0] + b[0]; }         // reads both, writes none
static void callCopySame(int[] a)        { copy(a, a); }                 // W of the first = a[*]; R of the second = {b, b[*]}, both at a: they overlap → ALIAS_ARGS
static int  callSumSame(int[] a)         { return sum(a, a); }           // the callee writes nothing: ACCEPT, reads: [a]
static void copyRows(int[][] m)          { copy(m[0], m[1]); }           // the paths (P(0), [0]) and (P(0), [1]): two slots → ACCEPT
static void sameRow(int[][] m)           { copy(m[0], m[0]); }           // one slot → ALIAS_ARGS
static void sameRowVar(int[][] m, int i, int j) { copy(m[i], m[j]); }    // i may equal j → ALIAS_ARGS
static void freshAndParam(int[] a)       { copy(new int[3], a); }        // two roots (A(s) and P(0)) → ACCEPT, reads: [a]
static void freshTwice()                 { int[] t = new int[3]; copy(t, t); }   // ALIAS_ARGS
static void writeX(Box b, int[] a)       { b.x = 1; int v = a[0]; }      // W = {b.x}, R = {a, a[*]}
static void interiorWriteX(Box b)        { writeX(b, b.w); }
//   the written place is b.x = (P(0), .x); the other parameter reaches (P(0), .w, [*]): two fields → no overlap; one written argument → ACCEPT
static void writeBoth(Box b, int[] a)    { b.x = 1; a[0] = 2; }          // W = {b.x, a[*]}, R = {a}
static void interiorWriteBoth(Box b)     { writeBoth(b, b.w); }
//   rule 3a holds, but both arguments are written and the paths (P(0)) and (P(0), .w) overlap → rule 3b: ALIAS_ARGS
static int  readBoth(Box b, int[] a)     { return b.x + a[0]; }          // W = {}, R = {b.x, a, a[*]}
static int  interiorReadBoth(Box b)      { return readBoth(b, b.w); }    // the callee writes nothing: ACCEPT, reads: [b]
static int[] mk(int n)                   { return new int[n]; }          // returns: fresh
static void useMk(int[][] m, int n)      { int[] t = mk(n); m[0] = t; t[0] = 1; }
//   the call is an allocation site: t is Ref((A(s))); the store moves it into m[0]; then the scalar store → ACCEPT, writes: [m]
static void callNull(int[] a)            { int[] t = null; fill(t, 1); } // a Null argument → NULL_ELEMENTS
```
"Where the callee reads and writes" is in the summary of the callee (section 5.1), and that is the whole of what the call site knows: `copy` writes `a[*]` and reads `a`, `b` and `b[*]`, so `copy(m[0], m[1])` is two different places by the constants and `copy(m[i], m[j])` may be one place. `x.mul(x)` where `mul` writes `this.w[*]` and reads `y.w[*]` is `callCopySame`'s shape on objects: `ALIAS_ARGS`; `x.dot(x)` where `dot` reads only is `callSumSame`'s: accepted.

**16. `summaries`.**
```java
static void wrapCopy(int[] x, int[] y)   { copy(x, y); }                 // W = {x[*]}, R = {x, y, y[*]}: the callee's shapes at x and y
static void callWrapSame(int[] a)        { wrapCopy(a, a); }             // → ALIAS_ARGS: a callee of a callee writes
static void evenPair(int[] a, int[] b, int n) { if (n <= 0) return; oddPair(a, b, n - 1); }
static void oddPair (int[] a, int[] b, int n) { if (n <= 0) return; a[0] = b[0]; evenPair(a, b, n - 1); }
//   one component: whichever is analysed first sees an empty summary of the other, and when the rounds are over both have W = {a[*]} and R = {a, b, b[*]}
static void callEvenSame(int[] a)        { evenPair(a, a, 3); }           // ALIAS_ARGS: evenPair's summary has the write of its partner
static void fillRec(int[] a, int i)      { if (i >= a.length) return; a[i] = i; fillRec(a, i + 1); }
//   the recursive call passes one array: ACCEPT, writes: [a]
```
The two methods of the pair are accepted by themselves; the rejection is at the caller that passes one array twice.

**17. `dispatch`.**
```java
interface Shape { int area(); }   final class Sq implements Shape { int s; public int area() { return s * s; } }
static int viaIface(Sq q) { Shape s = q; return s.area(); }   // invokeinterface Shape.area; Sq is the only implementation: dispatch cha, target p.Sq#area()I
//   ACCEPT, reads: [q], closed_world in assumes (section 8, the manifest of viaCha)
static int viaClass(Sq q) { return q.area(); }               // invokevirtual Sq.area, Sq final: exact → ACCEPT, no closed_world
static int twice(Sq q)    { return viaIface(q) + 1; }        // the closure of its callees has a cha call: closed_world is listed here too
static int tickCha(Ctr c) { return c.next(); }               // invokevirtual Ctr.next; Ctr is a leaf class, not final, and next is neither private nor final: one selection, dispatch cha
//   ACCEPT, reads and writes [c], closed_world (once: the cha call and the leaf class both ask for it; example 21)
static int tickExact(Ctr c) { return c.next(); }             // the same call when `Ctr.next` is final (or private): dispatch exact. ACCEPT, closed_world all the same: the method names Ctr
static int tickAcc(Acc c) { return c.next(); }               // Acc has an analysed subclass AccSub that overrides nothing: one selection, dispatch cha, so the lifter writes the call
//   REJECT UNSUPPORTED_TYPE:Lp/Acc;  Acc is no leaf class (a record names it as its super), and the checker refuses the class, whatever the call
```
Two classes that implement `Shape` make the call `UNRESOLVED_DISPATCH` (the lifter's, and so the method's); the call of an abstract method that two classes override is the same, and so is a call through a class whose analysed subclass overrides the method (the selections give two methods). A call on a receiver of an open class is `UNSUPPORTED_TYPE` for the open class (example 13) and `UNKNOWN_EXTERNAL` for its callers.

**18. `identity`, `monitors`, `statics`, `exceptions`, `records`: what the lifter says and the checker passes on.**
```java
static int same(Box a, Box b)  { return a == b ? 1 : 0; }               // if_acmpeq of two references: IDENTITY (the lifter's)
static int isNil(Box a)        { return a == null ? 1 : 0; }            // ifnull or ifnonnull: a nullcmp; ACCEPT (the accept of `identity`)
static int sync(Box b)         { synchronized (b) { return b.x; } }     // MONITOR, and EXCEPTION_HANDLER for the block's exception table
static int counter; static void inc() { counter++; }                    // MUTABLE_STATIC (and UNSUPPORTED_INSN:getstatic for the read of counter)
static int check(int n)        { if (n < 0) throw new IllegalArgumentException("x"); return n; }   // ACCEPT: a throw of a modeled class; the String is dropped
record P(int a, int b) {}      static int h(P p) { return p.a() + p.b(); }   // ACCEPT: P is a value class (its super is Record)
static boolean eq(P p, P q)    { return p.equals(q); }                  // INVOKEDYNAMIC at the call (the record's generated equals)
```
For `identity`, `monitors`, `statics`, `exceptions` and `records` the entry's reasons are the lifter's, copied (section 7): none of these has a checker rule beyond the row of section 5 for `throw`, and none needs a word of `assumes`.

**19. A constructor and what it makes.**
```java
static int wrapUse(int n)      { Wrap t = new Wrap(n); return t.pt.y; }  // the constructor builds pt (a value, copied into the field) and n: ACCEPT, returns: value
```
`Wrap(int n) { this.pt = new Pt(n, 1); this.n = n; }` is accepted: the constructor of `Pt` builds a fresh object, `this.pt = t` is the copy of a value into a field, and both fields are assigned before the return.

**20. `field-nonnull`, `type-classes`: the receiver of a value class, and who may write a final field.** `Pt` has `final int x; final int y;`, `Wrap` has `Pt pt`, `G.retPt(Pt p)` returns `p` and `G.setPt(Wrap w, Pt p)` is `w.pt = p`. The verdicts are the prototype's (`cases.py`: `ptLeakFirst` to `segInner`).
```java
Pt(int x, Wrap w, long z)  { this.x = x; this.y = 1; w.pt = this; }              // ACCEPT: both fields are assigned before the receiver leaves (the copy into w.pt); writes: [w]; returns: fresh
Pt(int x, Wrap w, int[] z) { this.x = x; this.y = 1; G.setPt(w, this); }         // ACCEPT: the call that stores it comes after the fields; writes: [w]
Pt(int x, Wrap w)          { w.pt = this; this.x = x; this.y = 1; }              // NULLABLE_FIELD: a field is written after the receiver left (rule 5): w.pt.x is x on the JVM and 0 in the model
Pt(int x, Wrap w, int z)   { this.x = x; w.pt = this; this.y = 1; }              // NULLABLE_FIELD: rule 5 (a field assigned after the leak)
Pt(int x, Wrap w, short z) { Pt q = G.retPt(this); this.x = x; this.y = 1; w.pt = q; }   // NULLABLE_FIELD: the receiver leaves through a call that returns it (rule 5)
Pt(int x, Wrap w, char z)  { G.setPt(w, this); this.x = x; this.y = 1; }         // NULLABLE_FIELD: through a call that stores it (rule 5)
Pt(int x)                  { this(x, 0); this.y = 5; }                           // NULLABLE_FIELD: this(…) is a leave, and a callee may have kept the receiver (rule 5); no compiler writes it
Pt(long x)                 { this(0, 0); }                                       // ACCEPT: the chain alone
Pt(Pt o)                   { o.x = 7; this.x = 0; this.y = 0; }                  // NULLABLE_FIELD: a final field of another instance (rule 4); no compiler writes it
void setX(int v)           { this.x = v; }                                       // NULLABLE_FIELD: rule 4, a method that is not a constructor (the lifter refuses it first: L32)
static int readBack(Wrap w, int v) { Pt q = new Pt(v, w); return w.pt.x; }       // UNKNOWN_EXTERNAL: its callee Pt(int, Wrap) is rejected
Seg(Pt a, Pt b)            { this.a = a; this.b = b; }                           // ACCEPT: two copies of values
Seg(Pt a, Pt b, Hold h, long z) { this.a = a; this.b = b; h.s = this; }          // ACCEPT: the receiver leaves after both fields are in DA; writes: [h]
Seg(Pt a, Pt b, Hold h)    { this.a = a; h.s = this; this.b = b; }               // NULLABLE_FIELD: b is not in DA when the receiver leaves (rule 2), and is written after (rule 5)
Seg(Pt a)                  { this.a = a; Pt t = this.a; t.x = 5; this.b = a; }   // NULLABLE_FIELD: a write to a part of the receiver that is a value class (rule 4)
```
A value class's own object is complete when the constructor returns, so its caller copies it freely: `setPtTwice` (example 13) shares one `Pt` between two fields. `Pt(int x, Wrap w, long z)` is what javac writes for a constructor that registers `this` after its fields are set. `Pt(int x, Wrap w)` is what javac and ECJ also compile (kotlinc too, for an `init { w.pt = this }` before the property initializer): javac's definite assignment forbids a *read* of a blank final before it is assigned and not a store of `this`. The three constructors that no compiler writes (`this(…)` then a store, `o.x = 7`, a field written twice around a leak) are in `ValueCtorOther.asm` of the review set; the JVM runs them (`docs/notes/ownership-m4/FactsInit.java`, fact 10, and `tests/fixtures/review/M4-T3a/tools/Fact.java`).

**21. Leaf classes: `type-classes`, `dispatch`, `call-sites`, `field-nonnull`, and the word `closed_world`.** The classes are those of the list above example 10: `Ctr` and `LPt` are leaf classes, `Frame` and `Outer` final classes that name `Ctr` through a field. The verdicts are the prototype's (`cases.py`: `useCtr` to `lptLeakLast`; every method that is accepted and names a leaf class has `closed_world` in its `assumes`, which the examples say only where it is the point).
```java
// a leaf class that is a type: an owned class, as a final class with the same fields is
static int  useCtr(Ctr c)                { return c.n; }                 // ACCEPT: reads: [c]; closed_world: the parameter names Ctr
static void setCtr(Ctr c, int v)         { c.n = v; }                    // ACCEPT: writes: [c]; closed_world
Ctr(int n)                               { this.n = n; this.w = new int[2]; }   // ACCEPT: returns: fresh; closed_world (the constructor names Ctr)
Ctr(int n, boolean f)                    { this.n = n; }                 // NULLABLE_FIELD: w is not assigned (section 4)
int next()                               { n = n + 1; return n; }        // ACCEPT: reads and writes [this]; closed_world
int[] getW()                             { return this.w; }              // ALIAS_RETURN: a part of the receiver (example 10)
static Ctr makeCtr(int n)                { return new Ctr(n); }          // ACCEPT: returns: fresh; closed_world
static int tickCha(Ctr c)                { return c.next(); }            // ACCEPT: dispatch cha (example 17); closed_world, listed once
// the footprint: two leaf objects that are one
static void copyCtr(Ctr a, Ctr b)        { a.n = b.n; }                  // ACCEPT: reads: [b]; writes: [a]
static void callCopyCtrSame(Ctr a)       { copyCtr(a, a); }              // ALIAS_ARGS: one object of an owned class passed twice, the callee writes a.n and reads b.n
static void callCopyCtrTwo(Ctr a, Ctr b) { copyCtr(a, b); }              // ACCEPT: two arguments, `disjoint(a, b)` assumed
// fresh objects, moves and returns of a leaf class, as for a final one (examples 3 and 11)
static void storeCtr(Frame f, int n)     { f.c = new Ctr(n); }           // ACCEPT: the fresh object moves into .c; writes: [f]
static void storeCtrTwice(Frame f, Frame g, int n) { Ctr t = new Ctr(n); f.c = t; g.c = t; }   // ALIAS_STORE
static void storeParamCtr(Frame f, Ctr c) { f.c = c; }                   // ALIAS_STORE: a parameter's object into a field
static Ctr  retCtrField(Frame f)         { return f.c; }                 // ALIAS_RETURN
static void setFieldCtr(Frame f, int v)  { f.c.n = v; }                  // ACCEPT: t := f.c is Ref((P(0), .c)); reads and writes: [f]
// the word through a field, a callee, a local; and where it is absent
static int  frameK(Frame f)              { return f.k; }                 // ACCEPT: closed_world, though the method never touches f.c: Frame names Ctr by a field
static int  outerZ(Outer o)              { return o.z; }                 // ACCEPT: closed_world, two levels down
static int  ctrSumNew(int n)             { Ctr t = new Ctr(n); return t.n; }   // ACCEPT: closed_world (the new and the local)
static int  callsInside(int n)           { return ctrSumNew(n); }        // ACCEPT: closed_world, for the callee's class: the activation includes the callee
static int  callsInsideDeep(int n)       { return callsInside(n); }      // ACCEPT: closed_world, directly or not
static int  localNull(int n)             { Ctr t = null; return n; }     // ACCEPT: closed_world, the local's type alone
static int  scalarOnly(int n)            { return n; }                   // ACCEPT: no closed_world
static void finalOnly(Box b, int v)      { b.x = v; }                    // ACCEPT: no closed_world; a final class names no leaf class
// a leaf class that is a value class
static int  sumLPt(LPt p)                { return p.x + p.y; }           // ACCEPT: reads: [p]; closed_world
static LPt  retLPt(LPt p)                { return p; }                   // ACCEPT: returns: value
static void setLPtTwice(LWrap w, LWrap v, LPt p) { w.pt = p; v.pt = p; } // ACCEPT: a value is copied, never moved; writes: [w, v]; closed_world
static void setLPtX(LPt p)               { p.x = 1; }                    // NULLABLE_FIELD: rule 4 of section 4 (the lifter refuses it first: L32)
LPt(int x, LWrap w)                      { w.pt = this; this.x = x; this.y = 1; }              // NULLABLE_FIELD: rule 5 (the receiver left before its fields were assigned)
LPt(int x, LWrap w, long z)              { this.x = x; this.y = 1; w.pt = this; }              // ACCEPT: writes: [w]; returns: fresh; closed_world
```
Everything that example 3, 10, 11, 14, 15 and 20 say of final classes holds for a leaf class, rule by rule: the leaf rule changes which classes are types, and the manifest's `closed_world`, and nothing else. Two things differ in what the word means. (1) A leaf class's objects are of the class itself only on the executions that satisfy the word. Take `class Tagged extends Ctr` in a jar that was not given to Achates: `setCtr(new Tagged(), 1)` leaves a `Tagged` with `n` 1 on the JVM, and no model value equals it (`docs/promise/same-behavior.md` section 2); the word puts that execution outside `A`, and `setCtr` lists it. (2) The verdict is for the class path as it was. If `Tagged` were on the class path given to Achates, a record would name `Ctr` as its `super` and the same sources would be `UNSUPPORTED_TYPE:Lp/Ctr;` for every method that names `Ctr` (example 13, `useBase`). No fixture can show the word working: the harness builds the objects of the declared classes themselves (`docs/promise/assumptions.md` section 5), which is the promise's and not this file's to settle.

## 12. Choices that a reviewer should attack

- **Every forbidden use is a rejection.** Stale/multiple paths remain `AMBIGUOUS_PATH`; forbidden maybe-null values remain `NULL_ELEMENTS` or `NULLABLE_FIELD`. A non-stale one-path `M` is now admitted at the two tests and the flagged boundaries only. There is still no phi for indices or fresh roots: `c ? m[0] : m[1]` and `mk(n) ?: IntArray(0)` remain refused. Attack group refinement, every invalidation event and both sides of each nullable slot against C3/C4.
- **The arm of a `nullcmp` that is dead for a `Ref` binding is analysed**, as it stands, not as unreachable. It runs only on an execution outside `A`, but its statements keep their bindings, the emitter translates them, and the rules apply to them: `if (a == null) a = new int[1];` is `AMBIGUOUS_PATH` (two paths at the join). The cost is that this defensive pattern is rejected.
- **A junction that is not typed forms no path, and at a `Ref` operand it ends the state** (section 4, "Typed junctions";
  M6-T4b-f1). Unlike the dead `nullcmp` arm, which runs on executions outside `A`, such an arm runs on none: a narrowing passes only an
  object of its variant, and a field place, a slot and a parameter of a reference type take only an object of their class. Its
  statements after the junction are judged by nothing; the emitter's projection there is its fallback `none` (`docs/naming.md`,
  "Projection"). An `M` operand, a place of an interface type and a root of an open class do not end it, since null and other objects
  pass there. Attack the classes of a path: a root whose object can be of a class that its type does not give (a leaf class, a call's
  result, a constructor's receiver, a value copied), an open class among a root's classes, a field named alike in two classes or in two
  variants of one node, a move that rewrites through a slot of another class, an `M` operand on an execution where it is not null, and
  the node at the boundary (M6-T4e).
- **Null at an unflagged boundary stays refused.** `NULL_ELEMENTS` covers null rows and unflagged returns/parameters; `NULLABLE_FIELD` covers null in unflagged fields. A flagged boundary alone has 5.0's exception, and tests read the snapshot. Attack a flag's direction or a consumer that reads a different slot's flag.
- **Moves and rewriting.** A move rewrites every binding rooted at the moved root, so a local that holds a row of a fresh array before the array moves follows it. A binding that the move leaves rooted at nothing cannot exist.
- **The index rule.** `m[t.length & 1]` with `t` a row or a fresh array is `AMBIGUOUS_PATH` though a longer analysis could follow `t`; only `alen` of a parameter's own array is allowed in the index of a path (section 4). The prototype found this hole (decision "M3-T3a", item 4): look for another way for the meaning of a path to change that no statement of the method names.
- **`reads` and `writes` are by parameter,** and a write that is dead (the state `⊥`) is no write.
- **A callee outside the callable closure S* makes its callers `UNKNOWN_EXTERNAL`,** which is the lifter's reason for a callee that has no model, also when the call is in a statement that no execution reaches (the state `⊥`): the callees are read from the IR, not from the analysis (section 8, "Callees").
- **`alen(x)` in a used path is read from the local `x`** (section 9), and the checker gives `x` no binding at that statement when a join made it two paths. The stricter rule, a path with an `alen` is stale whenever `x` is not `Ref((P(k)))` at the use, would reject `twoParams` (section 11, example 9); v1 accepts it and puts the burden on the emitter, whose differential run (M3-T4b) must cover it.
- **No state is inherited, and a class that is not final is a type only as a leaf class** (section 3, `type-classes`; decision "M4-leaf"). The promise defines the equality of an object only for a final class and for a leaf class, and a leaf class needs `closed_world`. The cost that remains is real: an `invokevirtual` of a method that a class inherits, a call through an abstract class, a method of a class that an analysed class extends and `super.m()` have no accepted form, and a class that gets a subclass later turns every method that names it from accepted to `UNSUPPORTED_TYPE`. Attack it from both sides: find a program with an open class that the rules accept (a flow that class flow misses, a `this` of an open class that gets through, a class that looks like a leaf class and has an analysed subclass, one whose `super` is not `Object`), and say what a weaker rule would need (a promise row for a class with subclasses, and L34's argument repaired first: `docs/ir-spec.md` L34, *G1* and *G2*).
- **A leaf class is read from the records, and the word is listed by what the activation names** (M4-T16c; the adversarial question of its review: an accepted method whose activation meets an object of a subclass of a leaf class, outside the analysed classes, with no `closed_world` in its manifest). The argument to attack, route by route. An object of a subclass reaches an activation only through a place whose declared type is the leaf class or a supertype of it: (1) an argument, whose type is a parameter's, and the receiver `this` (the method's own class); (2) the object that a constructor builds, when a subclass's `super(…)` runs it (the constructor's own class); (3) a field read, whose declared type is the class of a field of a class that the activation names (the closure over fields); (4) the result of a call, whose type is the result's or a local's; (5) a `new`, which makes exactly the class that it names; (6) an array element, which is never an object (arrays of classes are refused); (7) a static field, which the lifter refuses until M5 (section 10, and M5 must then name the class of each static field that the activation reads); (8) a supertype as the declared type (an interface, `Object`, an abstract class), which the lifter or the type classes refuse for a parameter, a result, a local and a field, so no place of the activation has one. Each route has its type in the list of section 8, item 7, and the prototype plants a fault for each of the first three that the list can lose (`nocwctor`, `nocwfield`, `nocwlocal`) and finds the first two with objects of a subclass (`docs/notes/ownership-leaf.md`). The one dependence that no run of the prototype can show is the lifter's: that every analysed subclass of a member of kind `class` has its record (rule 4). Attack that from the lifter's side (`docs/ir-spec.md` 2.6), and attack the word from the checker's: a method that names a leaf class through something that section 8, item 7 does not list.
- **A leaf class with only `final` fields is a value class.** The type classes decide it from the records of section 3, as they do for a final class: `class LPt { final int x; final int y; }` is a value class, and `class Ctr { int n; }` is owned. Attack the combination of the leaf rule with rules 4 and 5 of section 4: a constructor of a leaf value class whose receiver is an object of a subclass (a subclass's `super(…)` runs it) writes final fields of that object, and the receiver may leave it before they are assigned. That execution meets an object of a subclass, which the word leaves out, so the rules of section 4 need nothing for it; look for one that is not left out.
- **A value class is copied, never moved.** The exemption of its objects from the forest rests on five things, and L32 is only the first: its fields are `final` and a `putfield` of one is linked only in a constructor of its class (L32: *any* constructor of the class, *any* receiver, any number of times: the pinned HotSpot runs `Pt(Pt o) { o.x = 7; … }` and a constructor that writes a field twice); a `store` into a field of a value class is accepted only in a constructor of that class through its own receiver (section 4, rule 4: the write to another instance, to a part of the receiver, to the object that the constructor has just made); in a constructor the receiver leaves (is copied into a field, passed to a call, `this(…)` included) only when its fields of array or class type are assigned (rule 2), and no field of it is written after that, nor `this(…)` called (rule 5), on any path; identity is refused everywhere (L37); and a value class has no field of an owned type. Look for a way to observe the sharing or to write a value after its constructor: a `synchronized` on it (refused), `==` (refused), a call to `hashCode` (refused), a final field written through `this` after `this` leaves the constructor by a route that `L` does not see (the receiver in a field of an object that the constructor builds and that is then stored; the receiver in an argument that is not a `load` of a local; a callee other than `this(…)` that writes the receiver: no callee writes a value-class parameter, by rule 4, and none can be called on a half-built receiver but a constructor of its own class), a second initialization of `this` (the verifier refuses it, rule 5 does too), a record with an array component (it is owned, not a value class). The cost is real and small: a constructor that calls a method on `this` before it has written its fields (`int k = this.peek(); this.y = 1;`) is rejected, though the callee only reads. The prototype's generator now writes the leaks (a copy into a holder, a call that returns the receiver, one that stores it, a call on it, at any point among the writes, inside a loop, with a field written twice, with a write to another instance, with `this(…)` anywhere) and shares one value-class object between a field of one argument and another argument on every second input; the generator that round 1 of the review met assigned every field before it let `this` out, and shared nothing.
- **The receiver of a value class leaves on a call, not on a use.** Any call that takes the receiver among its reference arguments is a leave, also a call whose callee only reads it (`this.peek()`): a summary has no word for "keeps", so the checker cannot tell a read from a keep. A leave is also `this(…)`. After a leave no field is written; that is stricter than needed when the callee provably does not keep the object, and the cost is the one of the previous bullet.
- **The independence rule of calls** (section 5.1, rule 3) is weaker than PLAN's "writes none of them" and stronger than the callee's own `disjoint`. Look for an execution in which two arguments overlap, the rule accepts, and the model differs from the JVM: a callee whose summary lacks a read (`check.index`, `alen`, a read through a call, a read of a field of a field), the abstraction of every index to `[*]` (it only loses precision), arguments that overlap through a *third* object (two arguments that are interiors of one fresh root), and an argument that is a path through a slot that the callee replaces. The prototype ran 216,553 accepted methods (two profiles of 4,000 documents, 10 inputs each) with no difference, and found every one of its 22 planted faults (`docs/notes/ownership-m4.md` section 5), among them the two clauses of rule 3 (`nowrittenclause`, `noaliasargs`), a call that does not end the paths it covers (`nocallkill`) and a call whose writes the caller does not record (`nocallwrite`); it generates no `long`, narrow or float values, and no more than 3 arguments.
- **Summaries are by shape, with every index `[*]`.** `m[0]` and `m[1]` in a callee become `m[*]`, so a callee that writes `m[0]` and reads `m[1]` is called with the same `m` for both arguments and rejected, though it is safe. That is the price of a summary that does not name the callee's locals.
- **A call is judged against the summary of a callee outside `S*`**, so a method can carry `ALIAS_ARGS` from the summary of a callee that has other reasons. The method is rejected either way (`UNKNOWN_EXTERNAL` for the callee), and its manifest is the same. A test writer who derives a header for such a part follows section 5.1, which says it.
- **The write-back replaces the whole tree of a written parameter.** The model returns the tree of each written parameter, not the part that the callee wrote (the claim speaks of written parameters, and the tuple of PLAN §6.3 is by parameter). Rule 3b keeps two written arguments from sharing a part, and the paths that the callee writes through are then the only things that change.
- **A constructor's receiver is a parameter of the analysis, an object under construction for the claim.** Its fields of an array or class type start unset, and `DA` is judged for the receiver by the path `(P(0))` alone: `u = this; u.w = …` is the same path, and a read through any other name is a read of the receiver. A constructor can pass `this.w` once it is assigned. Attack the leak: a constructor that gives `this` to a callee through a path that is not `(P(0))` (a local bound to it is that path), stores it (`ALIAS_STORE`), or lets another method see it before the return through a field of an object it builds; and the three reads that `DA` does not cover (a field of a sub-object, which is complete once assigned; the fields of a class that has a constructor with another `this`; a nested constructor call that receives `this` as an argument other than its receiver, which is rule 2).
- **`NULLABLE_FIELD` is judged per method.** There is no pass over the whole class: a method that stores null into an **unflagged** field is rejected itself, and an accepted constructor assigns every unflagged reference field. An object that comes in through a parameter has non-null unflagged fields by `nonnull(p)`, which the promise covers, whoever built it. Attack the gap between the two: a field that is non-null at entry only because a constructor that the checker accepted built the object, while another method of the class, which the checker rejected, ran on it earlier and left a `null` there. That execution has the `null` in a parameter's field at entry, which `nonnull(p)` excludes, so it is outside `A`.
- **`closed_world` is listed whenever the closure of the callees has a `cha` call or names a leaf class or a node**, also when the receiver's class is final and the call is exact in fact (an interface call to a final class that implements it), when the leaf class is never touched (`frameK`: a field type) and when only a callee names it (`callsInside`). The word only weakens the claim, which is sound, and the lifter does not use the receiver's class (L34). It is "exactly when a call of the activation is resolved by class-hierarchy analysis" in the sense of the IR's `dispatch`, or names a leaf class or a node in the sense of `assumptions.md` section 1: the promise says "no more and no fewer" (section 4), so a manifest that lists the word where neither holds is as wrong as one that lacks it.
- **The result of a call is a root of its own**, also for a value class, and a callable callee's result shares nothing with its arguments (`returns`). A part of a fresh root may be returned (`return g.b` where `g` is a fresh object): the rest of `g` is unreachable after the return, unless `g` was moved, in which case the path was rewritten to the slot and the return is `ALIAS_RETURN`.
- **`reads` and `writes` stay by parameter** (section 8): the summary is not in the manifest. A manifest consumer that wants the places has none.
- **The class-flow rule is nearly vacuous on the lifter's output.** It is written for a hand-made document and for a flow the verifier lets through; its `detail` is the descriptor of the place that receives the value, one of two choices.
