# Objects, calls and exceptions in generated code: how the text of M4-T4a was checked

Written by builder-trusted, M4-T4a (2026-10-06). The text is `docs/naming.md`, "Objects, calls and exceptions (M4)", with the small edits that it makes to the sections above it (the package table, "Names", "Overloads", the temporaries, "Control flow (M2)", "Arrays, narrow types and the checker (M3)", "The entry and the registry", "What the emitter does not do"). This note says what was inspected before the text was written, what the hand-written Lean of `docs/notes/naming-objects-m4/` shows, what the text leaves to M4-T4b, and where a reader could take it two ways. No code, test, golden, fixture or promise file changed.

## 1. What was read, and what it fixed

| Source | What it fixed in the text |
|---|---|
| `docs/ir-spec.md` 2.6, 3.1 to 3.3, L30 to L35, the M4 examples | the nodes that the emitter writes, the class records, the constructor as a method with `this` first (L33), `throw` as a class alone (L35), a call's `dispatch` as no part of the model |
| `docs/ownership.md` 2, 3, 5.1, 8, 9 | the value model (an object is a structure value, a tree at a root, a call hands over copies and writes back), the type classes (the structure is for a value or owned class, never by `kind`), what the emitter reads (the resolution, a callee's `writes` and `returns`), the placeholder that §9 leaves to this text |
| M4-T1e's `docs/naming.md` ("Fields (M4)", "Exceptions") and `lean/AchatesExec/Java/Field.lean`, read on its branch with `git show` | `Java.getfield`/`putfield` and the narrow variants take an `Option C`, a projection `fun c => c.f` and an update `fun c v => { c with f := v }`; a reference is `Option C`; `JExn.sub` builds a class from its superclass; a message is no term |
| M4-T15a's `docs/value-format.md` section 5, read on its branch | an object is a JSON object by field name; no class in the value; `null` where an object is read; `post` holds the whole object; a constructor's `args` hold the declared parameters only and its outcome value is the built object |
| `Heap.java`, `Translator.java` and the goldens of M3 (`OwnNestedRowWrite`, `OwnFreshMoveIntoRow`) | what M3 already does for arrays, so that M4 generalises it rather than inventing a second form: the roots, the path read down and the way back up, the snapshot locals, the order of the lines |

## 2. The names (Lean 4.34.1, `Probe1.lean`, `Probe3.lean`, `Probe5.lean` to `Probe8.lean`)

What `structure S where a : Nat; b : Bool` declares under `S` on the pinned Lean: `_sizeOf_1`, `_sizeOf_inst`, `casesOn`, `ctorIdx`, `mk`, `mk._flat_ctor`, `mk.inj` (not for a structure with no field), `mk.injEq`, `mk.noConfusion`, `mk.sizeOf_spec`, `noConfusion`, `noConfusionType`, `rec`, `recOn`, and the projections `a`, `b`.

Three clashes follow, each probed:

1. **A record's accessor is the field's name.** `record P(int x)` has the field `x` and the method `x()`. With the structure at `r.P`, the projection `r.P.x` and the function of the method `r.P.x` are one name: `invalid declaration name `x`, structure `r.P` has field `x`` (`Probe5.lean`). A rule that renames the method (a suffix on every accessor) would change a name that the manifest, the registry and every golden carry; a rule that renames the fields has the same cost for every class. Neither is needed if the structure lives where no method can.
2. **A method called like the structure's own declarations.** A method `rec`, `mk` or `casesOn` next to the structure at `r.Q`: `` `r.Q.rec` has already been declared `` (`Probe6.lean`).
3. **A field called like them.** With the structure at a place where methods cannot meet it, a field `rec` or `mk` still fails: `constant has already been declared 'r.Q.«#T».rec'` for `rec` (`Probe7.lean`) and `Invalid field name `mk`: This is the name of the structure constructor` for `mk` (`Probe8.lean`).

The text's answer is one rule for both places: the structure is `C.«#T»` and a field is `«#<name>»`. Every name that Lean declares for the structure is under `«#T»`, where a method cannot be (no component of a name from the IR holds a `#`, `docs/ir-spec.md` 2.2), and a field cannot be one of them either, because it has a `#`. `Probe3.lean` builds a class with the fields `rec`, `mk`, `casesOn` and the methods `mk`, `rec`, `casesOn`, `noConfusion` side by side.

*Alternatives that were weighed.* (a) Fields written as the class declares them, with the names above renamed by a list that a test derives from the installed Lean, as rule 4a's list is. It reads better (`c.x`), and the list is one more file that a Lean update can make stale; a field that the list missed would be a build error, never a wrong model, but a record with a field `rec` would not build. (b) The structure at the class's own name with a suffix on the conflicting methods: rejected for the reason in item 1. The text takes the prefix because it needs no list and no probe of the installed Lean, and it costs only the look of `c.«#x»`, which appears in the projection lambdas, the structure and the codec and nowhere else.

The C backend and the link take the quoted names: `Funs3.lean` and `Main.lean` have `p.A.«f_[IJ_V»`, `p.A.«g_Lp/A$B;_V»`, `p.A.«g_Lp/A;I_V»` and the structures `p.«A$Sq».«#T»`, and `lake build main` builds and runs the executable.

## 3. The forms, built and run

`docs/notes/naming-objects-m4/run.sh` builds a scratch package in `build/naming-objects-m4` (the five-module shape of `LeanPackage` plus the stand-in of section 4) and runs it. `jvm-check.sh` extracts the Java sources of the examples from `docs/ir-spec.md`, compiles them with `javac` and runs a driver. The Lean was written by hand from the text, method by method, with the resolution that the checker would give worked out by hand (a root for each reached path, the `A(n)` of a `new`, the receiver `«#P0»` of a constructor). It is not the emitter's output: the control flow of M2 and M3 (loops, join points) is written as that text says only where an example has it (`jp1` in `set`, `make`, `useFlag`), and `fill`'s loop is one store.

| Example | Methods | What it exercises | Model | JVM |
|---|---|---|---|---|
| `m4-objects` | `new_II_V`, `new_I_V` (`this(x, 4)`), `first`, `get`, `set`, `twice`, `use`, `make` | a constructor that stores a scalar and a fresh array into its receiver (a move), a constructor that calls another (`this(…)`), reads of a field of each kind, a store into an `int`, a `byte` and a `boolean` field (`putfield`, `putfieldB`, `putfieldZ`), instance calls, a `new` whose constructor call comes after a join | `new(7,3)`: `x=7`, `w` of length 3, `f=false`, `b=0`; `new(7)`: `w` of length 4; `make(-5)`: `x=5`, length 2; `set(300)`: `x=300`, `f=true`, `b=44` | the same four lines |
| `m4-dispatch` | `Sq.new`, `Sq.area`, `viaIface`, `viaClass` | a value class (`final int s`), a call with `dispatch` `cha` and one with `exact`, a name with a `$` | `viaIface(7)` = 49 | 49 |
| `m4-throw` | `app`, `bare` | `throw` of an application class and of a predefined one, in the arm of an `if` and as the continuation of an arm that returns | `app(0)` throws `p.A$MyExn` with the chain `RuntimeException`, `Exception`, `Throwable`, `Object` | the same class and superclass |
| `m4-args` | `flag`, `small`, `useFlag`, `useByte`, `mk`, `fill`, `viaArrays` | a `boolean` and a `byte` argument (`Java.toBool`, `Java.toByte`), an array result and a write-back to its root | `useByte(300)` = 45, `viaArrays(4)` = 3, `useFlag(3)` = 1 | 45, 3, 1 |
| `Funs2.lean` `count.loop0` | | a loop that carries an object root and a `putfield` in a `partial_fixpoint` function | `count` of 10 turns = 10 | |
| `Probe4.lean` | `q.In.incr`, `q.Out.go` | a write-back at a path that goes through a field and then an element (`(P0, .rows, [i])`) and one through a field (`(P0, .inn)`), a callee that returns a value and writes `this` (the tuple `JInt × Option S`) | `go` on a row 1: result 4, `inn.x` 4 → 5, `rows[1][0]` 1 → 9 | |

Every file builds with no warning.

**Where the hand-written Lean is not the text's form** (the review's finding F3, round 1: a second emitter written from the text gives the same defs for 18 of the 21 defs of the four examples, `-- line` trailers dropped, and these differ). They are slips of the Lean, not readings of the text. The Lean is left as it is: what it shows is the values it gives, and the review's set compares these two files with the second reading's defs and pins the three that differ (a change of the Lean would move that pin, which is the reviewer's to move):
- `p.A.make` (`Funs.lean`) binds the bare root directly, `let «#A0» ← _root_.p.A.new_II_V «#A0» s2 2#32`. The text's case 3 of "Calls" binds the component to a temporary and rebinds the root, `let wb1 ← …` and `let «#A0» := wb1`, which is the form the text's own example shows and section 5 below says it takes (one form, no case that skips the temporary). The same call in `Funs2.lean` (`viaArrays`) has the text's form.
- `p.A.fill` (`Funs2.lean`) is the loop of the Java source written as one store, as the paragraph above says; the text's form is the function `p.A.fill.loop0` that the loop is, with the root `«#P0»` as the last parameter, and a function that calls it.
- `p.A.flag` (`Funs2.lean`) writes the two returns of the `if` as `.ok 0#32` and `.ok 1#32`; the text's form shares the continuation, the code after the `if` that two places lead to, as a join point `jp1` ("Continuations and join points").
- `p.A.count.loop0` (`Funs2.lean`) takes `(«#P0») (i) (n)`; "Roots and snapshots" and "Loops and outlined blocks" order the parameters of a region as the method's parameters, then its locals, then the roots, so the loop of a method `count(int n)` of a class `t.Counter` is `t.Counter.count.loop0 («this») (n) (i) («#P0»)`. The Lean there is a stand-alone loop over a root, which shows that a `putfield` in a `partial_fixpoint` function builds and runs, and it stands for no method of the text.

## 4. The bridge, and what is only a stand-in

`B2.lean` stands in for the library additions that M4-T4b writes in `lean/AchatesExec/Bridge/Json.lean` (the table "What the generated text needs from the library" in `docs/naming.md`): `Ty.obj`, `Val.obj`, `Val.nullObj`, `Fmt`, `Ty.fmt`, `FieldFmt`, `Fmt.obj`, `ArgsF`, `CompsF` and a `respondF` that takes `Val`s instead of a line (there is no JSON in it). `Bridge.lean` is the generated text of the codec of `p.A` and of the entries of `set` and `new_II_V`, character for character as the text gives them with `B2` for `Bridge`. It type-checks against the stand-in and the round trip is right: an object whose members are in another order is read, `set(5)` gives `x=5, f=true, b=5`, and the constructor's entry gives `{x=7, w=arr3, f=false, b=0}`.

What this does not show: the reader and the writer of `Ty.obj` and `Val.obj` (value format section 5), the proof of the round trip, and `Ty.toType` for the new constructor of `Ty` (the typed layer by `Ty` has no Lean type for an object; the stand-in gives `Unit`, and M4-T4b chooses). Those are M4-T4b's. The design is `Fmt`, a Lean type bundled with its format type and conversions, because `Ty.toType` cannot name a structure that the generated package declares: the runtime is compiled before the package exists. The alternative, an interpretation of class names passed to `Ty.toType`, needs the same conversions and one more parameter on every function of the layer.

## 5. Decisions the text takes where M4-T1e or the plan left room

- **A reference to an object is `Option S`**, as M4-T1e wrote ("A reference to it is `Option C`"); a field of a class type has that type and its zero is `none`; this is the placeholder that `docs/ownership.md` section 9 left to this text. A field of an array type is `JArrayRef T'`, which is `Option (JArray T')`, for the same reason (the operations of M3 take it).
- **A constructor takes its receiver.** `C.new this x n : JResult (Option S)`: M4-T3a's value model has the constructor start from "the tree it was handed, a default object or the object so far" (`this(…)`), so a function that built its own zero object could not be the callee of `this(…)`. The caller makes the zero object (`C.«#zero»`), and the entry of a constructor supplies it as well. The constructor's result is its receiver's tree, which is what `same-behavior.md` 3.4 calls the constructed object.
- **A call binds its components to temporaries and writes back after.** The write-back's path may read the call's target (`x = fill9(t)` writes back at `m[x & 1]`, `docs/ownership.md` section 9), so the target is assigned after the write-backs, and the result is held in `res<n>` when there is a write-back. For the bare root a direct binding (`let «#A0» ← callee …`) would be shorter, and it would be the only case that skips the temporary; the text takes one form.
- **A write-back reads its path again.** Two written arguments in one root (`f(m[0], m[1])`) make the second write-back go into the root that the first one made; a path read before the call would undo it.
- **`throw` is `.throw` of a closed term.** `JExn.sub "<name>" <superclass term>` is written where the `throw` is. A definition for each exception class would have to be put in a module and ordered, and the term is short (the chain ends at a predefined class in at most a few steps).
- **The overload suffix is the descriptors, verbatim.** M3's letters (`Z`, `I`, `J`) are the descriptor's own, so no golden changes; arrays and classes are the descriptor's `[` and `L…;`, and the quoting rule of "Names" writes the component between guillemets. Reading it two ways is impossible because a descriptor is self-delimiting and `_` is no start of one. What can still give two methods one Lean name is a rename (`unsafe` and `un_safe`) or a method that is literally called `f_I_I`, and the rule that refuses a document with two methods of one Lean name catches it.
- **A dummy of a class type** is `(_root_.Option.none : T)` like an array's. M3's text listed only the scalar dummies (`0#32`, `0#64`, `false`) while its emitter already writes the typed `none` for an array; the sentence now says both.

## 6. Where a second reader could differ, and how the text answers

These are the places that a second emitter written from the text alone would have to read, and where the text is fixed on purpose:

1. *The order of the structures in `Types`*: a depth-first search, a class written when the search leaves it.
2. *Which roots are variables*: the list of statements that reach contents (a heap read or store, a move or copy, a call's reference arguments, a `return` of a reference) plus the written parameters, the root of a `new` and a constructor's `«#P0»`.
3. *The lines of a write-back and the numbers of `fld`, `row`, `obj`, `arr`, `wb`, `res`*: the order in which the text of the statement writes them.
4. *`⟦x⟧` for a local that has no usable path*: the local itself; this is also the form of an unreachable statement.
5. *Where `let «#A<n>» := x` goes after a call*: right after the binding of `x` when the callee writes nothing; after the write-backs when it does.
6. *Quoting*: a name with a `#` is always between guillemets, a field's string literal is the class's own spelling, and the four words of rule 1 are escaped in a string and a comment as the registry's ids are.

The review of round 1 (`docs/reviews/M4-T4a.md`) found three sentences of the text that read two ways, and the text now says which reading it takes, the one that the review's pins take: 7. *The order of the two path reads of a copy* ("A move copies the tree", "Temporaries"): the slot's path first, then `t`'s, then the operation. 8. *A `new` whose root nothing reaches* (the `new` row, "Which roots the function keeps") writes no `let «#A<n>»` line, and *the number `n`* ("Roots and snapshots") is the checker's, over every allocation statement of the method, so an unreached root leaves its number unused. 9. *The search that orders the structures* ("The structures"): it starts at every record, those that get no structure included, visits each once, and writes only the classes that get a structure. The review's four other readings, where the text was silent and the pins took one, are now sentences too: `.throw e` is parenthesized when `e` is an application ("Exceptions"); a constructor with no declared parameter and an overload is `new__V` ("Overloads"), and an entry that reads nothing from the line binds the product to `_` ("The bridge for objects"); a loop or an outlined block whose only exit is a `return`, in a method that writes a parameter, hands the root back with the value, and a join function takes a root that is live after it ("For the control flow").

## 7. Findings for others

- **M4-T4b.** The library contract is the table in `docs/naming.md` ("What the generated text needs from the library"). `LeanNames` and `FunctionNames` change together under `OwnNamesAgreeTest` for the constructor's `new` and the suffix of every descriptor. The emitter reads the type class of each class from the checker (`docs/ownership.md` section 3) and must not read `kind`; a module test emits a document whose class has kind `class` and is otherwise final-shaped (the brief of M4-T4b). The text asks for a structure only for value and owned classes, so the checker must expose the classification to the emitter.
- **M4-F5b.** Overload pairs of narrow, array and class types have the names `f_[IJ_V` (quoted) and `f_Lp/A;_V`; the test writer can derive them from the text.
- **`docs/ownership.md` section 9** says that `docs/naming.md` (M4-T4a) "says what" the placeholder is: it now does. Nothing to change there.
- **M4-T1e's "Not defined yet" paragraph** in "Runtime" still says that the bridge reads no object until M4-T15a and M4-T4b; it stays true until T4b merges. T4a does not edit it, so that the two branches do not conflict.

## 8. How to repeat it

```
docs/notes/naming-objects-m4/run.sh          # the Lean: builds in build/naming-objects-m4, prints the #eval results and the probes
docs/notes/naming-objects-m4/jvm-check.sh    # the JVM's values for the same examples
```

`run.sh` needs M4-T1e's `Java.Field`: it takes `lean/AchatesExec/Java/Field.lean` when the task has merged, and `git show M4-T1e:…` as a scratch module until then.
