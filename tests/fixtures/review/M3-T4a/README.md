# Reviewer fixtures for M3-T4a

M3-T4a (builder-trusted) writes the ten open points of the M2-T6a review (`docs/reviews/M2-T6a.md`, "What the text does not say")
into `docs/naming.md`, "Control flow (M2)", and presents `partial_fixpoint` as the form and fuel as the named fallback ("Fuel (the
fallback of D2)", "Sealed definitions"). No code, golden, fixture or promise file changes. The review is `docs/reviews/M3-T4a.md`.

**Property.** The text of "Control flow (M2)" is enough to write the emitter from: a second emitter written from the text alone gives
the product's five Lean modules byte for byte, on the goldens and on control-flow shapes the goldens do not reach. And the text on
fuel says what decision "D2 sealed" (items 3 and 5) says: `partial_fixpoint` is the form and what `achates lean` writes, fuel an
option of the emitter that `achates lean` does not offer, and "Sealed definitions" keeps its rule.

| File | Role |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Six checks, about 34 CPU s alone on the gate's C1 JVMs (every JVM one at a time with `-XX:ActiveProcessorCount=1` since the M3-T4b reviewer step: at once, in the agent container's two-CPU quota, they accounted three times that): (1) every Lean golden against the second emitter; (2) the random control-flow documents of the emitter's own tests (`frontend/emit`'s `RandomFlow`, compiled here from its source and driven by reflection), emitted by the product in-process and by the second emitter (700 documents; `--deep`: the builder's 12,000); (3) 30 programs of `achates gen` through `javac`, `achates extract --closure` and `achates lean`, the structurer's shapes; (4) power: the M2-T6a reviewer's `Reemit2`, the reading of the text as it was, differs from the product on the same documents; (5) the other reading of "in the same block" differs from the product; (6) text pins on `docs/naming.md` for the fuel and sealed paragraphs. |
| `tools/Reemit3.java` | The second emitter: `../M2-T6a/tools/Reemit2.java` with the paragraphs the branch changed read again from the text of the branch (the places of a statement and a last statement's continuation; the parameters of a local join point and of a join function under the liveness of the whole method; "leads into a cycle" and the queue of the join numbers; the switch's temporaries; spellings compared as written; the walk of the depth-first search). Written without the builder's note's section 3 or its `Reemit2.diff`. `-Dtrace` prints how often each clause decided something; `-Dalt=jpWhole` is the probe of check 5, not the reading. |
| `tools/Flow.java` | The driver: `goldens <expected> <reserved>`, `random <from> <to> <methods> <reserved> <out>`, `dirs <root> <reserved>`; `-Dsecond=Reemit2|Reemit3` picks the second emitter. A difference is saved with its IR and both texts. |
| `documents/` | M4-T16e reviewer step: `Mixed1-3.ir.json`, IR documents whose cycles pass through a method with a body of M3, lifted from `src/Mixed1-3.java` (check 9). |
| `documents/m6t/` | M6-T4c's reviewer step after the triage dry run: `Trees.ir.json`, lifted from `src/Trees.java` with the entries in `Trees.entries` (six closed trees and two classes around them, check 11) |
| `documents/m6n/` | M6-T4e's reviewer step on F1's text: `Example1v`, `Example1o`, `Example2` and `Nulls.ir.json` (and since the step after F2's repair `Example3.ir.json`), by hand (`src/examples.py`) over docs/naming.md's example trees; `Paths.ir.json` lifted from `src/Paths.java` (javac; since M6-T4e round 2 also a division's index at a write-back through a node, JDK models' and a constructor's write-backs) and `PathsK.ir.json` from `src/PathsK.kt` (the install's kotlinc), with the entries beside them (check 7 (h) to (k)) |
| `reads` | What the set reads (`docs/testing.md` section 7): the CLI, `docs/naming.md`, the goldens, the three tool files it compiles with, the generator's three sources, the emitter's token list, `lean/lean-toolchain` (`achates lean`). |

```
tests/fixtures/review/M3-T4a/run.sh [--deep] [<repo root>]
```

**What the evidence covers.** With `-Dtrace`, on the 12,000 random documents and the goldens every clause of the changed paragraphs
decides something: a last compound statement with two places or more (no join point of its own), join functions numbered inside the
code of a join function after the functions that were waiting, a join function that leads into a cycle only through a jump to one
that does, local `jp` numbers starting again in a join function, a join function that is an ordinary `def`, a parameter of the
loop passed along unread, a switch default numbered before `selN`, a variable renamed because its written spelling is a class's
first component, two local join points in one block walked last defined first. The random documents are not the structurer's
(check 3 and the goldens are); they have no arrays, fields or objects (M3-T4b's constructs).

**Since M4-T4b's reviewer step (2026-10-06; `plan/M4-tasks.md`, M4-T4b: the re-emitters learn the object forms from the text, on this
branch's hand-written documents; the sets run on the real goldens at M4-T2a's activation).** Reemit3 learns them two ways:
- through review/M1-S1's `Reemit` (`Types` by its own type classes, the formats of `Bridge`, the names of M4, a record of M4 outside this
  reader): check 1 judges object goldens block by block from the activation on, and check 8 runs review/M1-S1's `tools/m4/ObjectsBlocks.java`
  with Reemit3 against the product on the spec's six M4 examples and review/M4-T4a's 17 documents (23 the same; 9 records, 31 formats);
- through review/M4-T4a's `Reemit4`, the object forms' reading of the text, fed what the emitter reads from the checker
  (`tools/CheckerFacts.java`: the product checker on the same bytes, its type classes, manifest and resolution through `Reemit4.Facts`; the
  resolution's statement addresses walked over the maps of the JSON reader, a path's index expression written by the IR writer's own node
  writer): check 7 judges every golden in full with it (992 of 992, the bodies of M3 included, which check 1 judges block by block), with a
  planted golden seen (review/M3-T4b's `Checks`, its unreachable store bound to `arr2`).
`tools/Flow.java` has the modes `goldens4`, `objects`, `pins` and `multi` (several in one JVM: the set's CPU); `tools/objdocs.py` writes the
documents of M4 (the spec's examples, the M4-T2b probes, the M4-T3a fixtures, random documents of the M4-T3a author's generator), and
`tools/BuilderDocs.java` the builder's (frontend/emit's test classes). The full comparison of the product with Reemit4 on every corpus, and
the review's findings, are review/M4-T4b's. The set 42.8 CPU s alone at load 12 to 15 (the step adds about 5 CPU s).

**M5-T2c reviewer step (2026-10-09).** tools/Reemit3.java writes a call of an admitted scalar row as `_root_.Jdk.<Class>.<model>` and keeps the rows out of its call graph (naming.md, "Calls and imports"); every golden is again the second emitter's, block by block, and in full by Reemit4.

**Since M4-T16e's reviewer step (2026-10-08; the activation stopped on check 1).** The new goldens of review/M4-T16c's `LeafRoutes` (javac,
ecj) put `mutA` and `mutB` in one `mutual ... end` group; `mutB` builds a `Ctr`, a body of M4 this reader does not write, and the reader had
left such a method out of the call graph ("in no block"), so it wrote `mutA` alone, with `_root_.` on its call and no `partial_fixpoint`.
The text decides for the product: "Recursion and the order of definitions" makes the blocks the strongly connected components of the graph
of the functions that call each other, all of them, and a component of two or more is a `mutual ... end` with `partial_fixpoint` on each;
"Names that Lean reads in its own way" names the functions of the block without `_root_`. The repair, in Reemit3 and in review/M2-T6a's
Reemit2 (the same flaw: review/M2-T6a's check 1 failed on the same two goldens):
- a method the reader does not write is one node of both graphs (its function and its loops, outlines and joins: only its own function is
  called from outside them, and it reaches each of them), with an edge to every method a call node of its record names; so the functions
  of the reader's in a cycle with it are in a cycle (join functions, reserved spellings, bare names), and their block is known;
- such a mixed block is not written into `Funs`; review/M1-S1's `Reemit.judgeGroups` judges it as a whole against the golden: one
  `mutual ... end` group holds the reader's functions with the reader's texts, each method of the block the reader does not write, and those
  of its loops, outlines and joins whose golden text names a function of the block (directly or through another of them), each ending in
  `partial_fixpoint`, nothing else, in the order of naming's list, one blank line between two. Check 1 (Flow goldens), check 8
  (ObjectsBlocks) and review/M2-T6a's M2Goldens call it.
Check 9 holds the repair: `documents/Mixed1-3.ir.json` (lifted with `achates extract --closure` from `documents/src`; cycles through
methods with arrays: the LeafRoutes shape, a block with a join function of the reader's and a loop of the other method's, a loop of the
other method's outside the block) go through the product in-process; Reemit3 and Reemit2 read its text the same (4 mixed blocks), each of
25 planted groups is seen (nine kinds: the group flattened, a call in it rooted, two members swapped, a `partial_fixpoint` removed at either
end, a function of no cycle moved in, a block of its own moved in, the blank line removed, the last member moved out), and the old reading
(`externalsOutside`) differs on all three. On the scratch activation all nine checks pass (1,443 goldens, 759 by blocks; two mixed blocks).

**Since M5-T1b's reviewer step (2026-10-09; `docs/reviews/M5-T1b.md`, "Reviewer step").** The checker has the root `S(F)` of an extracted constant since M5
(`docs/ownership.md` 2). `CheckerFacts.root` throws on it ("a construct of M5 reaches a check written for M4"): it has no index and would
otherwise print as `A0`, the first allocation, and Reemit4 has no static root until M5-T1c's reviewer step. No lifted document reads
a constant until M5-T1d, so no verdict moves. Every other check unchanged.

**Since M5-T1c's reviewer step (2026-10-09; `docs/reviews/M5-T1c.md`, "Reviewer step").** `CheckerFacts.root` writes `S(F)` in Reemit4's
form (`Reemit4.staticRoot`: `#S<class>#<name>:<descriptor>`, which no local's name and no `P<k>`/`A<n>` can be) instead of throwing, and
`Reemit3` writes `Consts` through review/M1-S1's `Reemit.consts`. Checks 1 to 9 unchanged; the set passes alone, 50 CPU s at load 13.
review/M5-T1c's check 2 runs `Flow objects` (Reemit4 over these facts) and `Flow blocks` on documents with constants.

**What the gate reads, and what `--deep` reads (M5-t0cost-f2, 2026-10-11; `docs/reviews/M5-t0cost-f2.md`).** Checks 1 and 7 read every
golden, and the goldens grow with every fixture: 532 packages at this review, 1,869 at M5's end, when the gate part read 51 to 55 of the
cap's 60 CPU s. Since M5-t0cost-f2 the gate reads, in those two checks, a list whose size does not grow with the corpus:
- *Check 1* (`Flow goldens`) and *check 7* (`Flow goldens4`, in `Flow multi`) each judge `GATE_GOLDENS` (500, in `run.sh`) of the IR
  goldens, picked by `Flow.pick` (`-Dpick=500` on their JVMs): the 500 whose SHA-256 of `M3-T4a:`, the mode (`goldens` or `goldens4`), `:`
  and the path under `tests/fixtures/expected/ir` (UTF-8, `/` between names) is the smallest, in unsigned byte order; all of them when there
  are no more than 500. The mode in the hash gives the two checks different documents, and the set's name another set that samples the tree
  by the same rule.
- *Still over the whole tree in the gate* (names only, no document read): the listing must hold as many IR goldens as there are Lean
  packages (`Funs.lean`), at least 532, and no IR golden without its package (`skipped 0`, counted over the listing). Each check prints
  `goldens listed N, picked K` (check 7: `goldens in full listed N, picked K`), and `run.sh` requires N to be the count of packages and K the
  bound.
- *Checks 2 to 6, 8 and 9* read fixed lists (seeded random documents, 30 generated programs, `docs/naming.md`, the spec's M4 examples,
  review/M4-T4a's documents, `documents/`), unchanged. The planted golden of check 7 is one document, read whole.

`--deep` (`make deep`, no cap) gives no `-Dpick`: both checks read every golden, as before, with the counts above. Every check, comparison
and verdict runs in both modes, and `reads` is unchanged.

Where the gate part's CPU goes (alone, at a host load of 9 to 11, `times` between the checks of a copy of `run.sh`, 300 goldens per check):
the tools' compile 3.5 CPU s, check 1 1.4, check 2 20.8 (the 720 random documents, a fixed count), check 3 7.6, check 4 6.9, check 5 2.6,
checks 7 to 9 3.0. The walks of the goldens were the part that grew, at about 3 ms a golden for both checks: 50.8 CPU s alone before the
bound, 44.1 after it (500 per check). Check 2 on C2 instead of C1 costs more (35.4 against 20.5), so the JIT mode stays.

**M6-T1e reviewer step (2026-10-20).** `tools/CheckerFacts.java` maps the resolution's `M(p)` to review/M4-T4a's `Reemit4.Binding.maybe`; with Reemit4's E3 placeholder, check 7 sees every golden equal again.

**M6-T1c owner update (2026-10-21).** `Reemit3.resultType` writes the argument of `JResult` in parentheses when it is an application (`_root_.JResult (_root_.JArrayRef _root_.JInt)`): `OwnNullReturn#nothing`, accepted since M6-T1c's flags, is the first accepted method with an array result and no body of M3, and the reader wrote `JResult _root_.JArrayRef _root_.JInt` (not Lean). Check 1 then equals all 1,956 packages. Check 7 does not: Reemit4 stops (`IllegalStateException`, E2's boundary) on `OwnNullReturn` and `KRejects` (`KRHold#setP`), whose goldens now hold E2's `let maybe<N> ← if _root_.Java.isnull … then .ok _root_.Option.none else (do .ok …)`; `docs/naming.md` gives no form for it, so the reader is not written from the text there, and the gate's pick of 500 does not hold either package (`--deep` fails): `docs/reviews/M6-T1c.md`, F2.

**M6-T1c reviewer step, F2 and O1 after round 2 (2026-10-22).** Check 10 is new; checks 1 and 7 read M6-T3b's marker helpers and E2's
boundary line. `documents/m6/` holds three documents lifted from `src/*.kt` (kotlinc, `achates extract --compiler kotlinc --closure` with
the ids in `<Doc>.entries`; `--deep` lifts them again and wants the same bytes). It is a directory of its own, so check 9's `mixed`, which
reads the `.ir.json` files directly in `documents/`, does not see them. `tools/Flow.java` adds the mode `m6 <reserved> <out> <files>`: the
product's five modules in-process against review/M4-T4a's Reemit4 over the checker's facts (in full) and against Reemit3 given the
checker's manifest (in full, or block by block when a record has a body of M3 or later). `Flow multi` now also runs `goldens` and `m6`,
and `-Dalt=markerRejected` sets review/M1-S1's `Reemit.OLD_MARKERS` for its group. `tools/CheckerFacts.java` gives Reemit4 the checker's
callable information (`Checked.callable`: `lean`, `writes`). Check 10 (b) reads, in every gate, the three goldens that hold these forms:
kotlinc `OwnNullReturn` and `review/M4/KRejects` (a maybe line), and `KRejects` and `OwnKtDataCopyArray` (a helper inside and outside S\*).
Those three are copied into a root of their own, because the gate's pick of 500 may leave them out. `M6WriteBack` is F5's fixture.
docs/naming.md gives no form for E2's conditional write-back to an `M(p)` argument, so Reemit4 writes none and the check fails until the
text has it. Alone: W20.0 s, 24.1 CPU s (one FAIL, F5). `--deep`: checks 1 and 7 give 1992 same, 0 different (W129.4 s, 188.5 CPU s).

**M6-T1c reviewer step, F5 after round 2 (2026-10-22).** docs/naming.md now gives E2's conditional write-back and E3's entry
placeholders (builder-trusted's F5 text), and review/M4-T4a's Reemit4 writes them, so `M6WriteBack` is `reemit4 same`. The document
now also holds the F5 step's shapes: two field steps (`fillDeep`), two `M(p)` arguments in one call and an ordinary one before an `M(p)`
one (`passTwo`), a result after the write-back (`passCount`, and `passMake` with a kept root), an `M(A(0))` argument (`passLocal`), a
constructor's (`passNew`), a loop's (`passLoop`), an outline's (`passOutlined`: the call nested 34 levels deep is the method's only `M(p)`
and the structurer outlines it, ir-spec 3.5), and a JDK model that kotlinc checks first (`jdkFill`). 19 methods, 0 refused. It is lifted
from `src/M6WriteBack.kt` with `--deep`'s commands. Check 10 (c) adds six readings, and each one is seen: the write-back's test on the
root (`wbRootTest`), its reads outside the `do` (`wbOutside`, on `fillDeep`), no conditional (`wbUnconditional`), placeholders only for
a root live at the entry (`e3Live`, on M6Read and M6WriteBack), placeholders in every method (`e3Always`, on M6Marker and on `KRejects`)
and none for an `M(p)` only in an outline (`e3BodyOnly`, on `passOutlined` alone). (d) pins the five sentences of the two entries. Alone: all checks pass, W32.6 s, 40.3 CPU s (HEAD's copy took 39.8 on the
same host). `--deep`: checks 1 and 7 give 1995 same, 0 different (W195.9 s, 308.3 CPU s).

## Since M6-G4's reviewer step on the review sets (2026-10-20)

A document fixture's IR golden (under `document/`, `docs/fixture-format.md` section 15) has no Lean package. `Flow goldens` and
`goldens4` take it out of the listing and count it on a line of their own, "document goldens N, with a Lean package K". A package at
its path is stale and counts as a difference. `run.sh` wants N at least 8 and K 0 in checks 1 and 7, and a plant (a Lean package at
`DocStaticRead`'s path) must be seen. Before this, `goldens listed` counted 8 more than the packages, and the 8 counted as `skipped`.
`docs/reviews/M6-G4.md`, "Step 6".

**M6-T1c reviewer, round 3 (2026-10-22, O2).** `--deep` check 1 was red on `main` since M6-F5's merge: "goldens same 2021, different
2", both M6-F5's `UnsupClassNameGrammar` (`kotlinc/kotlin/spec`, `assembler/java/spec`). Its reader (review/M1-S1's `Reemit`, with
`Reemit3`) gave a structure and a Bridge format to the classes that section 3's class-name guard opens. With the guard in
`Reemit.typeClasses` check 1 gives "goldens same 2023, different 0" and check 7 "goldens in full same 2023, different 0". The gate
form judges a pick of the goldens (the smallest SHA-256s), which leaves the two packages out. `docs/reviews/M6-T1c.md`, "Round 3".

## M6-T4c's reviewer step after the triage dry run (reviewer, 2026-10-23; `docs/reviews/M6-T4c.md`, "Sets after the dry run")

Triage's dry run of M6-T4c's activation (`docs/runs/M6.md`, "M6-T4c — dry run", mismatch 1) found check 1 red on three of the 500
goldens the gate's rule picks there (`assembler/review/M6-T4c/ParamJoin`, `ecj` and `javac/review/M6-T4c/SlotStale`): review/M1-S1's
`Reemit.typeClasses` stopped at a variant that is a type ("its Types form and order are docs/naming.md 'Closed class trees', which this
reader does not write"), as the step before round 1 left it. The goldens are the text's: no finding.

`Reemit` (review/M1-S1, which Reemit3 writes `Types` and the formats of `Bridge` with) now reads the trees from the texts:
docs/ir-spec.md 2.6.1's rule on the records (`closedTrees`: the marked records must be exactly the nodes of the closed trees),
docs/ownership.md 3.1's type classes (a variant typed by the final-class rule with a node as its superclass and no field on its chain of
nodes; a node typed when no node of its whole tree declares a field and every variant of that tree is typed; section 3's guard on a
node's name too), and docs/naming.md "Closed class trees" (`structureOrder`, `types`, `formats`): the search visits a node's variants
in the traversal through `permitted` after its field types and writes its inductive after their structures, an open node visits them
and writes nothing; a node is `inductive N.«#T» where` with one case `«#v<i>» (value : _root_.V.«#T»)` per variant in that order, after
its binary-name comment, and has no zero object and no format. One more correction from the text: section 3's scalars are Z, B, S, C,
I and J, so a `float` or `double` field makes a class open (the reader took every one-letter descriptor as a scalar; no golden had a
final class with such a field, and `documents/m6t`'s open tree `OaNode` has one).

Check 11 (the header) holds it: `documents/m6t/Trees.ir.json` (six trees: a node named before its variants with a list against the
names' order, an intermediate node, variants with fields of a final class and of another tree's variant, an open tree by a `float`
variant and one by a node's field, each node named before its variants, and an intermediate node beside an open variant) through the
product in-process, Reemit3 block by block (`Types` whole); the product writes four inductives with nine cases there. Seven readings
the text rules out (`Reemit.TREE_ALT`, set per group by `Flow multi`) each differ there: the variants in name order, the inductive
before its variants, an intermediate node as a case of its parent, the marks not read (a closed tree read as open), a node's fields not
read and a node typed by the variants below it (an open tree read as closed), an open node visiting no variant. The goldens with a
marked record are read by check 1's reader in every gate (on the branch review/M4's `KRejects`, whose node declares a field, so a node's
fields not read differs there; after the activation also review/M6-T4c's seven, on which the marks not read and the inductive first
differ). (d) pins the five sentences of naming the reader is written from. `--deep` lifts the document again.

Check 7's reader (review/M4-T4a's `Reemit4`) still stops at a tag test ("its Lean form is docs/naming.md 'The test' (M6), the
activation step's"): after the activation the gate's pick holds two of review/M6-T4c's goldens (ParamJoin, SlotJoinK) and check 7 is
red there, `--deep` on all seven. docs/naming.md gives the injection, the test and the projection only as multi-line examples, and the
goldens write them on one line with the type as an ascription, so a reader from the text cannot give their bytes: the review's F3, for
builder-trusted's text first (`docs/reviews/M6-T4c.md`, "Sets after the dry run").

**M6-T4c reviewer step on F3's text (2026-10-23).** builder-trusted's `27b2ae271` gives docs/naming.md "Closed class trees" the bytes
the emitter writes ("Inline spelling": one physical line, `((match e with | …) : T)`, the nested match in its own pair, the type in the
expression, the arms in the source node's order and the destination's constructor number on a rewrap, the binders `value`, `payload`
and `_`; a further pair around a test as an argument; the line comment after the whole line; ten example lines over the example tree).
Check 7's reader, review/M4-T4a's `Reemit4`, is brought to it from the text: a typed node's inductive in `Types` after its variants (the
search visiting them from the node) and no format for a node; the test wherever it is an expression; the injection at an ordinary flow
of a class into an ancestor node and the projection at a narrowing, each a local's value. A flow of one class into a local of another
that is no local's value (a field, an element, a call's result, a typed `null`) has no spelling in the text and stops the reader; the
lifter writes none (the read goes to a local of its own class first).

Check 7 holds it: (c) `documents/m6f/Forms.ir.json` (lifted from `documents/m6f/src/Forms.java`: one tree whose cases are in neither
the names' order nor the intermediate node's numbering, each form at a local's value, a condition's operand, `toBool`'s argument and a
result's component, a test of a variant above and beside it, projections to a variant, to a node and from the intermediate node) and
`documents/m6f/Example.ir.json` (by hand, over the text's example tree `m6-tree`, locals `a`, `m`, `s`, `t`, `x`, no source lines)
through the product in-process against Reemit4 in full; (d) the text's ten example lines are lines of both emitters' `Funs` for
Example (`Flow examples`); (e) nine readings the text rules out, each of the three forms written another way (the layout: each arm on
a line of its own; the parentheses: none around the injection's match, none further around a test as an argument, none around the
projection's nested match; the type's place: on the `let` binder, none on a test as an argument), `Reemit4`'s `-Dalt=f3<Form><Way>`,
each differ on Forms; (f) check 11's goldens with a marked record in full in every gate, and the readings of a form on each of them that
holds it (none on the branch; after the activation review/M6-T4c's seven hold injections and tests as arguments, none a projection);
(g) the sentences of "Inline spelling" read, pinned. `--deep` lifts Forms again. Each reading taken as the text in a copy of the
review directory turns the whole set red (docs/reviews/M6-T4c.md, "F3 after the text repair").

**M6-T4e reviewer step before round 1 (2026-10-23).** Check 11 is brought to M6-T4e's text: `documents/m6t` gains part 7 (a final
class holding a typed node, a variant holding another tree's node, a cycle between two trees, a recursive tree; `Trees.ir.json` lifted
again, 13 entries, all accepted, `closed_world` exactly at `nhold` and `gv`, which reach a node through a field), so the product writes
five inductives and eleven cases and, since M6-T4e, a format for each typed node (25 formats, block by block equal to Reemit3);
`treeNodeFieldOpen` joins the readings that differ on documents/m6t; `treeNoNodeFormat` differs on each of the seven goldens with a typed
tree by check 7's reader in full ((f); block by block a missing block is no difference); (d) pins naming's new sentences (no zero object;
the node format from promise v4; its form, cases, pack/unpack, layout and order) and that M6-T4c's "no ... object format" is gone.

Check 7's reader (review/M4-T4a's `Reemit4`) writes no path through a boundary node (M6-T4e's docs/naming.md "Paths through boundary
nodes") and no boundary injection: after group B's activation the gate's pick holds two of review/M6-T4e's goldens (`ecj` Boundary4eJ,
`kotlinc` Boundary4e) and check 7 is red there at `Funs`, (f) on all six. The text describes the sum-path helpers but gives no line,
gives the injection's further pair as an argument for the test alone, and no sentence gives the re-read of the argument's path that
the goldens write before a call's write-back: the review's F1 (`docs/reviews/M6-T4e.md`, "Sets after the dry run"), for builder-trusted.
The reader is brought from the repaired text, with plants (a node boundary's `Funs` block written another way); until then the
activation waits.

**M6-T4e reviewer step on F1's text (2026-10-23).** Builder-trusted's `65de28342` gives "Paths through boundary nodes" the bytes (the
read and reconstruction lines, the helpers' form, order and numbers, the empty and incompatible suffixes, a node's match, field and
array steps, the boundary injections' further pair, the full read again after a call, the source lines), and check 7's reader writes
them (review/M4-T4a's README). Check 7 gains: (h) `documents/m6n` (four documents by hand over the text's trees, `Paths` lifted with
javac, `PathsK` with kotlinc) in full against the product; (i) the paragraph's fourteen example lines (`Flow paths`): each is a line of
both emitters' `Funs` for the Example documents with its `view` numbers moved by one constant (the text gives each example's numbers
from a start of its own), a helper declaration inside a line moved to start at `view1`, the three injection lines read with the written
root `«#P<k>»` as the text's operand `a`, and a block the product writes as a run (the lines after a call, and the equal-type and S-to-A
pairs, which are its read again and reconstruction) a run in Reemit4 too; (d) keeps the ten lines before that paragraph; (j) nine readings
the text rules out (`-Dalt=f1<Way>`) each differ on `Paths`, and in (f) on exactly the goldens with a marked record that hold their part
(none on the branch; after the activation three to six of review/M6-T4e's six); (k) fifteen sentences pinned. `--deep` writes the four
documents and lifts the two again. Each reading taken as the text in a copy of the review directory turns the set red (docs/reviews/M6-T4e.md,
"F1 after the text repair").

**M6-T4e reviewer step after F2's repair (2026-10-23).** Builder-trusted's `1df073a30` drops the read again after a call: "After a
call" now reconstructs a path through a node from the scope's next free `view` number with no read first, and gives a node-free path's
write-back (M4's, from the last parent, even for a class of a closed tree: the written result stored as it is, or projected back from
the parameter's type without a further pair; a view other than the path's declared type converted back with that pair; an empty path
rebound). Check 7's reader follows (review/M4-T4a's README); check 7 gains `Example3` (by hand, "After a call"'s trees: the nonempty
path's call and reconstruction, viaField, viaVariantField, viaDeep) in (h) and (i), now 26 example lines; `Paths` (javac) gains
viaField, viaVariantField, viaDeep and two written arguments in one call (a node path, then a node-free one), `PathsK` (kotlinc) E2's
guard around a projected node-free write-back. The reading `f1NoReread` is the text now and leaves; four readings the text rules out
come in, `-Dalt=f2Reread` (F1's text: the full read again before a write-back through a node), `f2RereadNumbers` (its numbers reserved,
no line), `f2LeafReread` (the product before the repair: a node-free path to a tree class read again, unused) and `f2ProjParens` (the
projected value stored with a further pair); each differs on `Paths` (j), and in (f) on exactly the goldens with a marked record that hold
its part (`tools/holds4e.py` for LeafReread). (k) pins "After a call" as it stands and wants the sentence of the read again absent. Each
reading taken as the text in a copy turns the set red (docs/reviews/M6-T4e.md, "Check 7 after F2's repair").

**M6-T4e round 2 (2026-10-23).** A gap of check 7 brought: no document held a write-back through a node whose index is evaluated with
a step, so a reader that took the argument read's index texts after the call (no index evaluated again) gave the same bytes everywhere
(`callRow`'s `i & 1` reads the same either way). `Paths` (javac, 21 entries) gains `divRow` (a division in the index of a row passed to
a callee that writes it: "evaluate its index-expression steps in path order, then emit the reconstruction", a new `qK` step after the
call), `fillRow` (a remainder's index, the row written by the JDK model `Arrays.fill`), `copyRow` (`System.arraycopy`'s destination
through a node) and `ctorNode` (a constructor that writes its argument read through a node: the new object's write-back, then the
argument's reconstruction). The reading `-Dalt=f2IndexReuse` (the argument read's index texts reused) differs on `Paths` (j) and, by
`tools/holds4e.py --index`, on no golden on the branch or a scratch activation, since none holds the part (f).

## M6-F1b's reviewer step on the new goldens (reviewer, 2026-10-23; STATUS.md, "M6-F1b reviewer")

Triage's lane-T gate on M6-F1b (`d3f1577ab`, `docs/runs/M6-F1b-gate.log.gz`) stopped at three checks of this set, on the goldens of the
task's 37 files: checks 1 and 7 raised `call of java.lang.Long#compareUnsigned(JJ)I which has no model` (and `Integer#compareUnsigned`,
`kotlin.ULong#constructor-impl`, `kotlin.UInt#constructor-impl`), and the power check of the typed trees read `same 11, different 18` for
`-Dalt=treeInductiveFirst`, pinned `same 1, different 28`.

**The property.** The second emitters from the text give the product's bytes on every golden, and each power check differs where the
text it plants away is load-bearing, never a count lowered to match.

**(a) The rows of the M6 table (check 12).** review/M1-S1's `Reemit.JDK_M6`: the fourteen rows of docs/naming.md "Unsigned boundaries and
external rows (M6)" with their models and modules, written from the table, so Reemit3 (I and J) and Reemit4 (all, the narrow UByte and
UShort rows with the boundary conversions and `bN`) write them. A caller of the UByte or UShort row is a record of M4's descriptors
(`Reemit.m4Record`), which check 1's reader does not write; Reemit3 now refuses such a row if one ever reaches it. Check 12: (a) every
golden whose document calls a row (15: `JdkUnsignedInt`/`Long` under the three compilers, `KtUnsignedTypes`, `KtUnsignedAdd`, `Compare`,
`Conv`, `DivRem`, `ForRange`, `InRange`, `Mul`, `Shift`), by check 1's reader and check 7's in every gate (the gate's pick holds 6 of them
for check 1 and 2 for check 7); (b) a planted golden per row (`M6_PLANTS`: each call of the row in one golden written in a wrong form:
the other row of the quotient or remainder, the signed `compare_i` for an unsigned comparison and the reverse, the other row of the same
result, `i2l` inline for `toUnsignedLong`, an identity left out as a fourth no-op): check 7's reader sees all fourteen, check 1's the twelve
of I and J and only they; (c) the sentences and the fourteen table rows pinned. With the readers, check 1 gives 2080 same, 0 different over
every golden, and check 7 2075 same, 5 different: finding F1.

**F1 (builder-trusted; the product, or the text).** In `kotlinc/kotlin/tricky/KtUnsignedAdd`, `KtUnsignedConv`, `KtUnsignedForRange`,
`KtUnsignedMul` and `KtUnsignedShift` (Funs.lean), each of the 18 calls of `Jdk.Kotlin.ubyteConstructor` (11) and
`Jdk.Kotlin.ushortConstructor` (7), the only rows with a narrow result, is `let t1 ← _root_.Jdk.Kotlin.ubyteConstructor (…)` then
`let t1 := _root_.Java.ofByte t1`. docs/naming.md gives `let b1 ← …` then `let t1 := _root_.Java.ofByte b1`: "Calls (M4)", case 2
("for a result of type `Z`, `B`, `S` or `C`, `let bN ← callee args` and `let x := Java.ofBool bN` (`Java.ofByte`, `Java.ofShort`,
`Java.ofChar`)"), the table row of `assign x (call ...)`, and "Calls and imports" ("Reuse the existing call/root forms of 'Objects, calls
and exceptions (M4)'"); the M6 section adds only "callers bind the fallible call once with `←`". Every ordinary callee's narrow result
in the goldens is `bN` (`NamesOverloadNarrow.pack_B_B`, `CallNarrowArgs.inc`, `JdkNarrowArgs.inc`, ...). Nothing else differs. The
Lean is equivalent (a shadowed binder), but the bytes are not the text's. Reemit4 keeps the text's form; check 7 and check 12 (a) stay red
on these five goldens until the emitter writes `bN` there (then triage's goldens), or builder-trusted writes the other form into the text
(then this reader follows it). The gate's pick for check 7 holds none of the five, so only check 12 (a) shows it in the gate.

**(b) The typed trees (check 11).** The other reading agrees on ten of M6-F1b's goldens (`ObjInstanceofSealed`, `ObjSealedParam`,
`ObjSealedResult` under the three compilers, `KtSealedWhenElse`) because each names every variant before its node (`Circle`, `Rect` <
`Shape`; `Counter`, `Flag` < `Item`; `Blank`, `Empty`): the search starts at the records in the order of the document, so the variants
are written before it reaches the node, and the inductive at the start of the node's visit and the inductive after its variants are
then the same place. The goldens are right; the reading cannot be seen there. So `-Dalt=treeInductiveFirst` is now held to exactly the
goldens where a node's visit reaches a variant not visited before: `tools/trees1b.py` is a second reading of the search from the text
alone (it takes which classes are written from the golden's Types.lean, holds its order to that file, and fails the set otherwise), and
says 18 of the 29 (the sets compared, not the counts). The power over every typed tree comes from a reading that breaks the sentence
"writes its inductive after their structures" wherever the variants were written: `-Dalt=treeInductiveBefore` (review/M1-S1's Reemit:
each typed node's inductive moved in front of the first structure of its variants) differs on `documents/m6t/Trees` and on each of the
28 goldens with a typed tree, by check 1's reader. `-Dalt=treeOpen` still differs on each of the 28.

**Observation O1 (no finding).** K's module is `AchatesExec.Jdk.Kotlin`, and "in class-name order" has no class name for it (its rows'
JVM classes are kotlin.UInt, ULong, UByte, UShort, jvm.internal.Intrinsics and UnsignedKt). This reader orders it by its `<Class>`,
`Kotlin`, as the product does (`import AchatesExec.Jdk.Integer`, `Kotlin`, `Long` in `KtUnsignedCompare`, `KtUnsignedDivRem`,
`KtUnsignedShift`); the binary-name reading would put it after every `java.*` module. The text could say so.

**Runs (lane S1, load about 1).** The set alone, gate form: before the step exit 1 at the triage's three checks (W46 s); after, exit 1 at
check 12 (a) only (F1), W45 s, about 54 CPU s alone, as before the step; checks 1 and 7 same 500 each. `--deep` alone: exit 1 at check 7
(2075 same, 5 different) and check 12 (a), both F1; check 1 2080 same; 185 checks ok; W213 s, about 337 CPU s. The sets that compile
`Reemit.java` (M1-S1, M3-D2spike, M3-S1, M4-T4a, M4-T4b, M5-T1c) pass; M2-T6a and M6-T1c fail on M6-F1b's goldens the same way with
the committed tools (observation O2 in STATUS.md).

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). Reemit3 and Reemit4 take review/M1-S1's Main (the gate's 500 of 500 Main differences). `tools/CheckerFacts.java` reaches `IrWriter.node` on an instance with the projection flag off (M12-T4 made the writer's methods instance methods; the full text is what `IrWriter.text` writes), where it called a static method with a null receiver (a NullPointerException on 43 goldens and check (h) once Main was right). Run alone on the branch: exit 0.
