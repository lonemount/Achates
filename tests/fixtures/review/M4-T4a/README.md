# Reviewer fixtures for M4-T4a

M4-T4a (builder-trusted) writes `docs/naming.md`, "Objects, calls and exceptions (M4)", and the edits it makes to the sections above
it: how the emitter writes the structures of the classes, the field reads and writes along a path, `new`, the calls that hand trees
over and write them back, `throw`, the constructor, the overload suffix for every descriptor and the bridge by formats. A text, no
code. The review is `docs/reviews/M4-T4a.md`.

**Property.** The text is enough to write the emitter from: a second emitter written from the text alone, over the facts the text
says the emitter takes from the checker, writes Lean that builds against the runtime and computes what the JVM computes, and two
readers of the text write the same bytes. The set waits under its line in `STATUS.md` for the product; until then it judges the
second reading, and every reading it takes is pinned so that M4-T4b's emitter can be held to the same bytes (or the text changed
first).

| File | Role |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Seven checks, about 30 CPU s on a quiet machine, the four examples' Lake packages and one package of every document here (`All`) being most of it; `--deep` builds each document's package besides. |
| `tools/Reemit4.java` | The second emitter: the M3-T4a review's `Reemit3` with "Arrays, narrow types and the checker (M3)" and "Objects, calls and exceptions (M4)" read from the text of the branch (the structures, the names, the roots, the paths and the way up, the move and the copy, the calls and their write-backs, `throw`, the temporaries, the roots as variables of the control flow, the bridge). Written before the builder's Lean was opened; `-Dalt=<reading>` takes the other reading of a sentence the verdict names (`copyValueFirst`, `dfsStructuresOnly`, `wbDirect`, `newAlways`; round 2: `dfsArrayFields`, `dropCallUnnumbered`; round 3: `dfsArrayFields` on `TypesOrderArr2` too); `-Dtrace` counts the clauses that decided something. |
| `tools/Facts4.java` | A stand-in for what the emitter takes from the checker (`docs/ownership.md` sections 3, 8 and 9): the type classes (with the leaf rule of decision "M4-leaf"), the manifest entries (`lean`, `writes`, `returns`) over the call graph, the resolution (bindings, moves and copies, the roots of the allocations numbered in the order of the text). Not the checker: a document that would need a reason it does not model stops it. |
| `tools/Objects4.java` | The driver: `examples` (the m4-* documents cut from `docs/ir-spec.md`), `emit` (the documents here), `defs` (the builder's hand-written defs against the second reading's). |
| `tools/mkdocs.py` | The documents, in a DSL over the nodes of the IR text; `documents/*.ir.json` are its output, re-derived by the gate. `All.ir.json` is every document but `LeafFinal` in one (their packages are distinct): the one package the gate builds. |
| `tools/lean/B2.lean` | A stand-in for the library part of the bridge (the table "What the generated text needs from the library"), the builder's with `respondF` at the type of the table (a stub over lines): the generated `Bridge.lean` and `Main.lean` type-check against the contract. |
| `documents/` | The hand-written IR: `WriteBack` (a write-back through a field step and through a field and an element step), `CopyOrder` (a copy store whose two paths both have a step), `TypesOrder` (an open record with a field of an owned class), `LoopRoot` (loops and a recursion that carry an object root), `ThrowShapes` (a throw as a shared continuation, a loop that only throws or repeats, a throw beside a break and a return), `CallShapes` (the three ways a call binds its components, a narrow result, a fresh result, two write-backs into one root, a write-back whose path reads the call's target), `CtorShapes` (a class with no field and a constructor with no parameter, a record as a value class, a copy of a fresh value object, `this(…)`), `Narrow` (the four narrow field types and a `long`, narrow arguments and results), `LeafKind`/`LeafFinal` (one class of kind `class` and `final`), `Overloads` (the suffix for every descriptor), `NewUnkept` (a `new` whose root nothing reaches); round 2: `TypesOrderArr` (an open record with a field of an array of a class and a field of its own class, before the structures), `DropCall` (a `call` statement that drops an object result before a `new` that is kept), `RegionRoot` (an outlined block whose only exit is a return, and a loop with a break and a return, in methods that write `this`); round 3: `TypesOrderArr2` (a field of a two-dimensional array of a class on an open record, then a throwable record holding a field of a value class, before the structures). Every document is valid IR: check 1 runs `achates validate-ir` on `All` and `LeafFinal`. |
| `java/` | The Java sources the documents stand for (the IR derived by hand from them by section 6 of the IR text), each with a `Check` that prints the values; `java/examples/` the drivers of the four examples (their sources are cut from the IR text). |
| `lean/` | For each document with a source, the `#eval`s that run the second reading's functions on the same inputs. |
| `expected/` | The five modules of the second reading for every document and example (byte for byte), and the JVM's values. |
| `reads` | What the set reads (`docs/testing.md` section 7); `cli` since round 3 (`achates validate-ir` on the set's own documents). |

```
tests/fixtures/review/M4-T4a/run.sh [--deep] [<repo root>]
```

**Readings the pins take where the text leaves room** (the verdict lists them with the finding each is): a copy store reads the
slot's path first, then the value's (`CopyOrder`); the search of `Types` starts at every record and passes through the records that
get no structure (`TypesOrder`); a `new` whose root nothing reaches writes no `let «#A<n>»` line (`NewUnkept`); a constructor with
no declared parameter has the binder `_` in its entry, as a method with no parameter has in M3 (`CtorShapes`, `w.E`); the suffix of a
constructor with no parameter is `new__V` (`Overloads`); `.throw e` parenthesizes `e` when it is an application, as `.ok e` does
(`m4-throw`); the allocations are numbered in the order of the text over every allocation statement, reached or not (`NewUnkept`).
Round 2 (the text now says the seven above; check 7 pins its sentences): the search of `Types` does not go through a field of an array
of a class to its element class (`TypesOrderArr`, finding F5); a `call` statement that drops an array or an object result is an
allocation statement and takes a number (`DropCall`, F6: the words of the text and of `docs/ownership.md` 5.1 rule 6, for M4-T2b's
checker to follow or the text to change first).
Round 3 (the text now says F5's reading; check 7 pins its clause): the search follows a field of class type `L<c>;` only, at any
depth of array not (`TypesOrderArr2`: `[[Ls3/D;` is not followed), and goes through a throwable record to the class of its field
(`s3.E`, `s3.D`, `s3.C`); the formats of `Bridge` come in the same order.

**Since M4-T4b's reviewer step (2026-10-06).** `tools/Reemit4.java` is the object forms' reading of the older sets too: review/M3-T4a
judges every golden in full with it over the product checker's facts (`CheckerFacts`, check 7) and review/M4-T4b judges the product with
it on every document of M4. Against the product and the 992 goldens it was corrected in five places, none of which moves a pin of this
set (checks 1 to 7 pass unchanged): (1) the liveness of a statement's text ("Roots and snapshots": a heap access with a usable path reads
the root and the locals of the path's index expressions, not the base local; the snapshot is read by `check.nonnull`, `check.index`,
`alen`, `nullcmp` and the copy only; with no entry or a `Null` binding the statement reads the local itself), which the goldens of
`spec/ArrNested` and review/M3-T1a's `Multi` (an outer loop's index read by a row's path) and random documents needed; (2) a constructor's
result is `«#P0»` alone, so its returns read no written parameter and its entry's written list is `[]` ("A constructor has one
component ... and writes nothing else"; review/M4-T4b's F2 is about that sentence); (3) every temporary of a statement, its divisions and
lengths included, is numbered in the order its text writes it, and a path's index expression is rendered where its step is read (a length
in one is a new `len` at each use: review/M3-T4b's `Snapshots`), the place's path before the operation's index and value (review/M3-T4b's
`Checks`, line 55: `row1`, then `q1`, then the store); (4) a store with no usable path reserves its temporary and writes `let _ ←`
(review/M3-T1a's `Nulls`, line 117); (5) a `const null` stored into a row is the expression (review/M3-T3a's `NullFlow`). `ALT` is no
longer `final`, so that review/M3-T4a's `Flow multi` can set it per run.

**M5-T2c reviewer step (2026-10-09).** tools/Reemit4.java writes the call of an admitted row (naming.md, "Calls and imports"): `_root_.Jdk.<Class>.<model>` with the descriptor's types (arraycopy's two arrays of the one type of its source local), a narrow argument converted, an array read at its path, a void writer handing back its updated array alone and written back once (fill: the array, arraycopy: the destination: `jdkWritten`), copyOf's fresh result with a kept root; the rows stay out of the call graph and `callWrites`. All 1690 goldens are again this reader's in full (M3-T4a's check 7).

**Since M4-T4b's round 1 (2026-10-06).** Reading (2) follows the amended text: a constructor returns its receiver's tree first, then the
tree of each parameter in its `writes`, in parameter order ("Calls", "A constructor", "The result of a method"; the builder's fix of
review/M4-T4b's F2). Every `return` reads all these roots, a caller writes each back to its argument, and the entry puts the written
declared parameters in `post`. No constructor of this set writes a declared parameter, so no pin moved (checks 1 to 7 pass unchanged).

**Since M5-T1c's reviewer step (2026-10-09; `docs/reviews/M5-T1c.md`, "Reviewer step").** Reemit4 reads docs/naming.md, "Extracted
constants (`Consts`, M5-T1a)", "Reads and ownership": `assign x (load static F)` is `let x := <the read>` (review/M1-S1's
`Reemit.constRead`: the rooted field declaration, under `Java.ofBool`, `ofByte`, `ofShort`, `ofChar` for a narrow scalar), and a binding
whose root is `S(F)` (`#S<class>#<name>:<descriptor>`, from the checker's facts) is read from the global `_root_.«#constants».f_…` along
its path: "No function parameter or write-back component is added for a static", so S(F) is no kept root, no variable of the control flow,
no component; a write through it or a write-back to it is an exception (the checker accepts none). `Consts` is `Reemit.consts`. The
documents of this set hold no constant, so no pin moved (checks 1 to 7 pass alone, 38 CPU s). Four other readings for review/M5-T1c's
power probes: `-Dalt=constsNamespace`, `constsInlineEmpty`, `constsUpperHex` (in `Reemit.consts`) and `constsNoWiden` (here).

**M6-T1e reviewer step (2026-10-20).** `Reemit4` reads `M(p)` at a null test (`Binding.maybe`; a boundary use, which needs a flag, throws) and writes E3's placeholder (docs/ownership.md section 9) in the branch's form: in a method with an `M(p)` at a use, every kept allocation root is bound to its type's `none` after the parameters' roots (`-Dalt=e3Live`: only a root live at the entry). With review/M3-T4a's `CheckerFacts` it equals every Lean golden.

**M6-T1c reviewer step, F2 and O1 after round 2 (2026-10-22).** `Reemit4` writes docs/naming.md's new line, "A maybe-null path at a
boundary (M6, E2)", wherever an `M(p)` reaches a returned, stored (copy or move) or passed reference (`maybeLine`). The path's lines go
inside the `do` without their trailers, and the temporary is `maybe<n>` with the smallest free number. Any other use of the path still
throws, and so does a write-back to an `M(p)` argument (`writeBackTo`: F5, the text has no form for it). Two probes, `-Dalt=maybeRootTest`
and `-Dalt=maybeOutside`, are not the reading. A marker method whose rejected entry has the marker reason alone is in S\*
(docs/ownership.md 8, `Reemit.helperEntry`). It gets a function over its ordinary parameters, with the `writes` and `lean` of the checker's
callable information (`Facts.callable`, a default that Facts4 leaves null), and no Bridge or registry entry. When the facts say,
`Facts.callableIds` must equal the text's S\*. This set is unchanged and alone ok (W14.9 s); `--deep` ok (W31.4 s, 44.0 CPU s).

**M6-T1c reviewer step, F5 after round 2 (2026-10-22).** Builder-trusted's F5 text adds two entries to docs/naming.md, and `Reemit4`
writes both. "A maybe-null argument's write-back (M6, E2)" (`maybeWriteBack`): for an `M(p)` argument `x` with root `R`, the ordinary
write-back lines of case 3 (`writeBack`, numbered by the statement's namer) go inside
`let R ← if _root_.Java.isnull x then .ok R else (do S₁; …; Sₘ; .ok R)`. Only that line has the call's trailer. `writeBackTo` no
longer throws. "Allocation-root placeholders (M6, E3)" is the form Reemit4 already wrote since M6-T1e, now quoted from the text. Six
other readings are for review/M3-T4a's power checks: `-Dalt=wbRootTest` (the test on `R`), `wbOutside` (the reads down the path before
the conditional), `wbUnconditional` (no conditional), `e3Live`, `e3Always` (placeholders in every method) and `e3BodyOnly` (an `M(p)`
in an outline not counted). This set's documents hold no `M(p)`, so no pin moved. Alone: ok, W18.5 s, 30.1 CPU s. `--deep`: ok, W40.6 s, 68.8 CPU s.

**M6-T4c reviewer step on F3's text (2026-10-23).** Builder-trusted's `27b2ae271` gives docs/naming.md "Closed class trees" the bytes of
the injection, the test and the projection ("Inline spelling"), and `Reemit4` writes them from it: a typed node (a marked record) has its
inductive in `Types` after its variants, which the search visits from the node in the traversal through `permitted`, and no format in
`Bridge`; `test` wherever a test is an expression, with a further pair as an argument; `inject` at an `assign` of a class local into a
local of an ancestor node; `project` at an `assign` with `narrow: true`. A flow of one class into a local of another that is not a local's
value (a field, an element, a call's result, a typed `null`) is an exception: the text gives it no spelling. Nine readings the text rules
out, for review/M3-T4a's check 7: `-Dalt=f3<Form><Way>`, Form `Inj`, `Test` or `Proj`, Way `Layout` (each arm on a line of its own),
`Parens` (the injection's match with no pair of its own, no further pair around a test as an argument, the projection's nested match
with no pair) or `Type` (on the `let` binder; none on a test as an argument). This set's documents hold no closed tree, so no pin moved.
Alone: ok, W18.2 s, 28.5 CPU s.

**M6-T4e reviewer step before round 1 (2026-10-23).** Reemit4's Bridge writes a typed node's format (review/M1-S1's `Reemit.nodeFormat`,
docs/naming.md "Node boundaries (promise v4)"; `-Dalt=treeNoNodeFormat` leaves it out, M6-T4c's text). This set's documents hold no
closed tree, so no pin moved; review/M3-T4a's check 7 reads the seven goldens that hold one.

**M6-T4e reviewer step on F1's text (2026-10-23).** Builder-trusted's `65de28342` gives docs/naming.md "Paths through boundary nodes"
the bytes, and `Reemit4` writes them from it (`MethodEmitter.SumPath`, `boundary`): `⟦x⟧` of a path with a node at its root, at a
step's declared type or at its end is the sum-path read (`let viewK ← (helpers; h root)`: one typed helper per (current type, remaining
path) pair, shared across arms, declared after its dependencies, numbered in entry order; a node's match with the NPE arm and one arm
per constructor, an incompatible variant's `.ok none` with `_`, field and array steps, the empty suffix's conversion or identity); a
store through such a path is its read, the operation and the reconstruction (`let root ← (…)` from `some objK`/`some arrK`); a call's
write-back to such a path is the full read again (its result unused) and the reconstruction from the written result, projected back to
the caller's view when the declared parameter differs (also at a bare concrete root, `let R := ((match wbN …) : T)`); E2's maybe line
and guard hold these lines as they hold others. A class argument, a returned reference and a stored field value of another class are
injected at the declared boundary, with the further pair as `.ok`'s sole argument, a call argument or a field store's value (none as a
tuple component); a `null` constant crossing unequal class types is `((none : T))`. A concrete path whose end is not its local's tree
class, a projected write-back into a concrete path with steps and an element store of another tree class have no spelling: exceptions.
Nine readings the text rules out, for review/M3-T4a's check 7: `-Dalt=f1<Way>`, Way `Binder` (a read's incompatible helper names its
argument), `Order` (declarations in entry order), `Numbering` (a read's result after its helpers), `ArmsInline` (an incompatible arm calls
no helper), `ArmsNpe` (a node's none arm gives the absent view), `EmptyParens` (no further pair at the empty suffix), `EmptyMatch` (a
reconstruction's empty suffix matches the old argument), `InjParens` (no further pair around a boundary injection) and `NoReread`. This
set's documents hold no closed tree, so no pin moved.

**M6-T4e reviewer step after F2's repair (2026-10-23).** Builder-trusted's `1df073a30` drops the read again after a call, and
`Reemit4.writeBack` follows "After a call" as it now stands: through a node, the index texts evaluated again and the reconstruction from
the projected written result alone, from the scope's next free `view` number; on a node-free path, M4's write-back reading only down to
the last parent, even for a local of a closed tree's class, with the projected written result as the stored value, without a further
pair; a local's view other than the path's declared final type converted back to it with the further pair (an empty path: the root
rebound to the converted replacement, a `let`, no pair). The read of such a local at its node-free path still has no spelling, so that
conversion is reached only past an exception (no lifter writes the shape). `NoReread` is the text now and leaves; four readings the text
rules out: `-Dalt=f2Reread` (the full read again first, F1's text), `f2RereadNumbers` (its numbers reserved, no line), `f2LeafReread`
(a node-free path to a tree class read again, unused) and `f2ProjParens` (the projected value stored with a further pair). This set's
documents hold no closed tree, so no pin moved.

**M6-T4e round 2 (2026-10-23).** One more reading the text rules out, for review/M3-T4a's check 7: `-Dalt=f2IndexReuse`, a write-back
through a node taking the index texts of the argument's sum-path read (`MethodEmitter.readIx`, kept for this reading only) instead of
evaluating the index expressions again after the call ("For a path containing a node, evaluate its index-expression steps in path order,
then emit the reconstruction"); it differs only where an index holds a division's or a remainder's step. The plain reading is unchanged.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/Reemit4.java` writes review/M1-S1's Main. The 21 pins `expected/*/Main.lean` moved by the text's change alone: a script applied to each old pin (`import Ir` after `import Bridge`, main's body the three arms; asserted that nothing else changes), and review/M4-T4b then found the product's Main equal to each. Check 5's packages take the product's `Ir.lean` (`achates check` and `achates lean` on the same document; the examples' documents from ir-spec.md, as Objects4 reads them), because Main imports Ir and the second reading writes none; the roots gain `Ir`; `Tv` is not built. Run alone on the branch: exit 0.
