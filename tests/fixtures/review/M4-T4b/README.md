# Reviewer fixtures for M4-T4b

M4-T4b (builder-trusted) writes the emitter and the bridge for objects: `frontend/emit` (structures, `C.new`, instance methods, calls that
bind their components and write back, `throw`), `lean/AchatesExec/Bridge/Json.lean` (formats, `respondF`) and the overload suffix of M4 in
`LeanNames` and `FunctionNames`. The review is `docs/reviews/M4-T4b.md`. This set was filed at the reviewer step before round 1
(`plan/M4-tasks.md`, M4-T4b), where the second readings of the older sets learned the object forms; it holds what that step found.

**Property.** For every document, the five modules the product writes are what `docs/naming.md` gives for the facts the checker hands
the emitter (`docs/ownership.md` section 9), and the package they make computes what the JVM computes for every method the checker
accepts (`docs/promise/same-behavior.md` 3.1, 3.4).

| File | Role |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Seven checks, about 34 CPU s alone at load 2 (46 at load 22 before checks 6 and 7 were cut to 20 tables and 2 documents); `--deep` runs 300 random documents in check 2, 60 inputs per method in check 5, 300 tables in check 6 and 40 documents in check 7. |
| `tools/ctorwrites.py` | F2's IR document, written by hand from `docs/ir-spec.md` with review/M4-T4a's document DSL (`tools/mkdocs.py`), for the sources of `java/k`. |
| `tools/CtorWritesJvm.java` | F2's JVM side: each method of `java/k` called on the JVM, its outcome written as a line of `docs/value-format.md` (a constructor's object as `ok`, the written parameters in `post`). |
| `tools/ctorwrites2.py` | Round 1: the IR document of `java/k2`, by hand with the same DSL. |
| `java/k2/*.java` | Round 1: `Box` and `Holder`, `Deep` (owned classes), `Pair` (an owned class): six constructors that write declared parameters (two at once, through `this(…)` with permuted arguments, in a loop, on one arm of an `if`, before a `return` inside a loop, in an outlined body) and nine static callers (arguments at a field, an element, two paths below one root, a dropped construction). No marker. |
| `tools/objlines.py` | Round 1: inputs for every method the checker accepts (`cases`: an object of the declared class itself, the edges of each primitive type, a null in about one place of twelve, depth at most three) and their outcome lines by the IR's heap semantics (`heap`: the M4-T3a prototype's `HeapVM` through review/M4-T2b's `docs2b`). |
| `tools/JvmLines.java` | Round 1: the JVM's outcome line of each case, by reflection on the compiled program (any method, constructor or instance method; `post` at the written IR indices). |
| `tools/bridgecases.py` | Round 1: a Lean file that runs the bridge's dynamic reader and writer over `Ty.obj` schemas on ten fixed probes and review/M4-T15a's `codec2.py` generator, with that tool's verdicts, and three other readings for the power check. |
| `expected/k2-writes.txt` | Round 1: the manifest's verdict and `writes` of each method of `java/k2`, read off `docs/ownership.md` section 8 (a constructor's receiver in neither, each written declared parameter in parameter order). |
| `java/k/*.java` | F2's program: `Wrap` (an owned class), `Pt` and `Q` (value classes whose constructors write `w.n`, directly or in a loop), `Pt.use` and `Q.q` (callers that read `w` after the construction). No marker: a source of the set's tools, not a fixture. |
| `reads` | What the set reads (`docs/testing.md` section 7). |

The drivers are review/M3-T4a's `Flow` (`multi`: `objects`, `pins`, `builder`) with its `CheckerFacts` (the product checker's type classes,
manifest and resolution, handed to review/M4-T4a's `Reemit4` through its `Facts` interface), `objdocs.py` and `BuilderDocs`, and
review/M2-T3b's `Emit` (`objects`: emit, `lake build Gen`, one check module that calls each method's entry `«#call»` with the input line).

```
tests/fixtures/review/M4-T4b/run.sh [--deep] [<repo root>]
```

**The checks.**
1. **F1** (finding, red on the branch): the product's modules for each document of review/M4-T4a against its approved pins
   (`expected/<stem>/`), byte for byte. M4-T4a's verdict holds M4-T4b's emitter to them "unless the text changes first". `DropCall`
   differs: its `mk();` drops an object result, and "Roots and snapshots" numbers every allocation statement, "a call with an array or
   an object as its result" included, so the `new` after it is `«#A1»`; the product writes `«#A0»`, because the checker's resolution
   numbers only the calls whose result is assigned (the emitter takes `n` from it). M4-T4a's review recorded this reading (its F6) for
   M4-T2b's checker; it was not checked there. Either the checker numbers the dropped call, or `docs/ownership.md` and `docs/naming.md`
   say first that a dropped result is no allocation statement (and the M4-T4a pin moves with the reason). Until M4-T16d's leaf rule is in
   the checker of the branch, `All` and `LeafKind` (a leaf class) are judged against Reemit4 over the checker's facts instead.
2. The documents of M4, the product against Reemit4 over the checker's facts, byte for byte: the spec's six M4 examples, the builder's
   four documents of this branch (frontend/emit's `ObjectPathsRunTest#document`, `NodesOfM4Test#objects`, `#calls`, `#throwing`),
   review/M4-T4a's 17 documents, the M4-T2b probes, the 13 M4-T3a fixtures and 30 random documents of the M4-T3a author's generator
   (`--deep`: 300). 187 the same, none different, one invalid document of the generator left out, and the two that the product refuses
   (M4-T2b's limit probe `j02`, no manifest, and its pinned crash of the checker `n03`).
3. Power of check 2: `-Dalt=copyValueFirst` (CopyOrder) and `-Dalt=wbDirect` (m4-objects) change the bytes.
4. **F2** (finding, red on the branch): a constructor that writes a field of another reference parameter. `docs/ownership.md` section 8
   lists such a parameter in the constructor's `writes` and `updated` (only the receiver is in neither), and the checker accepts it
   (review/M4-T3a's `ValueLeaveRoutes` has six such constructors, "ACCEPT, writes h" or "writes w"). `docs/naming.md` ("Calls", "A constructor", "The
   result of a method") says that a constructor "has one component, the tree of its receiver, and writes nothing else", and the product
   writes exactly that: the constructor's function returns `«#P0»` alone, its entry's written list is `[]`, and a caller binds
   `let wb1 ← C.new …` and writes no `w` back. So the model of every accepted method of `java/k` differs from the JVM:
   `k.Pt#<init>(Lk/Wrap;I)V` and `k.Q#<init>(Lk/Wrap;I)V` answer `"post":[]` where the JVM's line (the manifest's `updated`) has `w`;
   `k.Pt#use(Lk/Wrap;I)I` answers `703` with `w.n = 7` where the JVM answers `303` with `w.n = 3`; `k.Q#q(Lk/Wrap;I)I` answers `w.n = 7`
   where the JVM leaves `2`. Either fix closes it: the model gives a constructor the components of PLAN §6.3 (the receiver's tree, then
   the written parameters) and its callers write them back, or the checker rejects a constructor that writes another parameter (a method
   the checker rejects is not asked here).

**Round 1** (2026-10-06). The builder fixed both: the checker numbers a dropped call with an array or object result (`Scan`), and a
constructor returns its receiver's tree, then the tree of each written declared parameter, which its callers write back and its entry puts
in `post` (`docs/naming.md` amended with it). Check 1's count was the reviewer step's slip (17 documents, the two with a leaf class counted
as the same whichever way they are judged): it now takes the number of documents of review/M4-T4a. Check 2's reading (`Reemit4`) follows
the amended text. Round 1's own findings and checks are below the reviewer step's.

**Round 1's checks** (all pass on the branch; no finding):
5. `java/k2` against the JVM: the checker accepts its 15 methods with the pinned `writes`; the IR's heap semantics equals the JVM on every
   input both finish (the hand-written IR is javac's program); the product's package equals the JVM on every row (177 in the gate).
6. The Lean bridge's object reader and writer equal the text's reading on every case: `unknown-member` before `missing-member` in an
   object, an object's members written in its class's order, `null` objects at any depth, a `long` field as a decimal string, the 32-level
   bound in `args`, `ok` and `post`; three other readings (`missingFirst`, `lineOrder`, `depth33`) each differ from the bridge.
7. Random documents of the M4-T3a author's generator: every accepted method's bridge lines (the product's entry `«#call»`) equal the IR's
   heap semantics.

**What passes and what does not break it** (the reviewer step's evidence; the full account is in `docs/reviews/M4-T4b.md`): the product
equals the second reading over the checker's facts on all 992 goldens (review/M3-T4a check 7) and on every document of check 2; the
readings of the text that the M1 to M3 readers take (`Types` by their own type classes of `docs/ownership.md` section 3, the formats of
`Bridge`, the overload suffix of M4) equal the product on 141 documents (review/M1-S1, M2-T6a, M3-T4a); the product's packages compute the
JVM's values and bridge lines (review/M2-T3b check 5); every `_root_.Java` name it writes for objects is sealed (review/M3-D2spike check 6).
