# Review set M12-T7a: the statement's whole claim

The property (`plan/M12-tasks.md`, M12-T7a, items 1 to 3; `docs/reviews/M12-T7a.md`): a theorem `Sem.tv` that builds says
something about the method. The function has a value on every entry the JVM can reach inside A, the words are
`docs/promise/assumptions.md` section 4's for the method, and the semantics accepts every value `docs/ir-spec.md` section 1
admits.

`run.sh [<repo root>]` is the gate's part (about 30 CPU s); `run.sh --deep [<repo root>]` adds the rest (12 to 15 min of wall on four cores).
Each judged line is `PASS: ...` or `FAIL ...`; lines starting `evidence:` are printed and not judged. No timed assertion.
No file here carries the fixture marker: the sources are drivers of plants, judged by `run.sh` alone.

| File | What it is |
|---|---|
| `run.sh` | the driver: writes the documents and packages with the checkout's own `javac`, `achates extract`, `check` and `lean`, then judges |
| `src/real/a/*.java` | the lifter's document for `a.M#get(La/Abs;)I`: `a.Abs` is an abstract class and no node, `a.D` a final subclass that no method names (rule 4 of the class set gives it no record); `a.Run` prints the JVM's outcome of `get(new D(5, 7))` |
| `src/twin/a/*.java` | the same with `a.Abs` final: the checker accepts it and the emitter writes its package and theorem |
| `src/w/w/*.java`, `src/c/c/K.java` | the deep part's documents: a final class, a final class with a field of a leaf class, a variant, a node; a constructor, a reader and a writer |
| `src/q/q/*.java` | round 2: 14 corner classes and one method of `q.M` for each (a final class, a record, a leaf class, a node and a variant; a sealed class that is not abstract and its subclass, a sealed abstract class with a non-sealed subclass and its two subclasses, a class with an analysed subclass and that subclass, an abstract class that is no node, an interface) |
| `tools/classes.py` | round 2: writes the evaluation of `Sem.shapeOk` on every class record of `src/q`'s document and judges it, with the checker's verdicts, against the table the texts give (`docs/ownership.md` sections 3 and 3.1) |
| `tools/plants.py` | copies a package, edits the document's term (`Ir.lean`) or a theorem's words (`Tv.lean`), builds, and judges per theorem: `refused` (an error at exactly the named theorems, none elsewhere) or `builds` |
| `tools/words.py` | writes the batches of the words differential over the golden packages (`tests/fixtures/expected/lean`) |
| `lean/Axioms.lean` | round 2: `#print axioms` of the five theorems of `src/q` (judged: the three standard axioms only) |
| `lean/Witness.lean` | evidence on F1's plant: `accepts`, `Fn.apply` and `Sem.run` on the JVM's entry and on an object tagged with the abstract class; the theorem's axioms |

## What is judged

| Case | Part | Expected | Round 1 on `987102428` | Round 2 on `b1fa9b1d0` |
|---|---|---|---|---|
| the checker refuses the real method (`UNSUPPORTED_TYPE:La/Abs;`), accepts the twin, and the two documents differ by the kind of `a.Abs` only | gate | holds | PASS | PASS |
| the JVM returns 5 for `get(new D(5, 7))` | gate | holds | PASS | PASS |
| `C-twin`: the twin's emitted package | gate | builds | PASS | PASS |
| **`F1-real-document`**: the twin's package with the real document's term (what a checker that accepted the method and the emitter write) | gate | `a.M.get.tv` refused | **FAIL: it builds** | PASS |
| words differential and class scan, every 55th golden package (40) | gate | no `MISMATCH`, no `BADCLASS` | PASS | PASS |
| **`F1-param-abstract`**, **`F1-field-abstract`**, **`F1-class-with-superclass`**, **`F1-receiver-abstract`** | deep | refused | **FAIL: each builds** | PASS |
| `C-interface`, `C-recorded-subclass` (round 1's P3), `C-abstract-recorded-subclass`, `C-leaf-without-word` | deep | refused | PASS | PASS |
| `C-base-w`, `C-base-c`, `C-leaf-with-word` | deep | builds | PASS | PASS |
| ten word-list plants `W-*` (round 1's E2 on a node; a word dropped, added, repeated, reordered) | deep | refused | PASS | PASS |
| words differential and class scan, every golden package (2,184; 12,592 entries) | deep | no `MISMATCH`, no `BADCLASS` | PASS | PASS |
| **`F2-Round4e`**: the package of the golden `kotlinc/review/M6-T4e/Round4e` (75 class records, 22 nodes; 52 theorems, all built on `main`) | deep | builds | **FAIL: 35 of 52 at the default heartbeats' limit** | PASS |
| the checker and `Sem.shapeOk` agree with the texts on the 14 classes of `src/q` (4 exact-class types, 1 node, 9 that are no type) | gate | holds | not filed | PASS |
| `C-base-q`: the 5 theorems of `src/q`'s accepted methods; `lean/Axioms.lean`: they rest on `propext`, `Classical.choice` and `Quot.sound` alone | deep | builds; holds | not filed | PASS |
| `R-field-class-with-superclass`, `R-final-below-open-class`, `R-variant-below-unmarked-abstract`, `R-node-variant-open` (the repaired arm and the node's list: `reference signature metadata mismatch`) | deep | refused | not filed | PASS |
| `R-node-root-open`, `R-node-interface`, `R-node-unlisted-subclass`, `R-final-with-recorded-subclass` (a record whose object is accepted at the type and has no value: the tag checks through the shared table of F2's repair) | deep | refused | not filed | PASS |
| `R-node-unlisted-subclass-incomplete`, `R-final-with-recorded-subclass-incomplete` (the same beside a record whose chain is incomplete: the equations the table falls back to); `C-incomplete-chain` | deep | refused; builds | not filed | PASS |
| `R-instance-after-certificate`: a package's own `Sem.Abs` instance with no value on an object, declared after two theorems proved with the library's (F2's shared certificates) | deep | `c.K.get.tv` refused, the two before it build | not filed | PASS |

`BADCLASS` names an `achates_class` whose record is neither `Sem.plainClass` nor `Sem.variantClass`: the classes that F1's
repair refuses. None of the goldens' 971 declarations is one, so the repair refuses no package the emitter writes today.

Round 2's plants (`R-*`) are on unchanged documents of round 1 (`src/w`, `src/c`); `tools/plants.py <root> <work> deep
<case>,<case>` runs only the named cases on bases already built (an aid, not used by `run.sh`). The four node and
exact-class tag plants are refused with `metadata equation disagrees` (the shared table of complete chains) and their
`-incomplete` twins with `class metadata equation disagrees` (the equations): both routes of F2's repair refuse them.

## C2-T1n (reviewer, 2026-11-27): the plants on a document the tool wrote

C2-T1n's library reads the document's lists by their parts and their order, in preparation lines that the emitter writes above
the theorems for the document it emits (decision "C2-T1m", item 1 (a); decisions "C2-T1r" and "C2-T1zj"). `tools/plants.py`'s
cases edited `Ir.lean` under an unchanged `Tv.lean`, and 17 of the 31 failed under `--deep`: an old expectation of what a
hand-edited package can still build, not a fault of the branch.
- **A preparation line may stop** in a `refused` case, since it reads the changed record. The verdict is still over the
  theorems: exactly the named ones fail and every other closes. A theorem's lines are its own; a log that ends at Lean's cap of
  reported errors fails the case.
- **No case inserts a record.** An inserted record stopped the class list's order, and with it every theorem, so no case was
  judged on its own. The ten cases that need a record below or above another class take `src/x`: `src/w`'s document with
  `w.Base`, `w.Sub`, `w.V3` and `other.Unknown` as plain classes, each named by a method of its own (a record no method reaches
  is no valid document, V-CLS-2), and edit a kind or a superclass. The method that names the edited class is refused with the
  case's own theorem (its carrier is no plain class and no variant), so each case names both.
- **`C-leaf-with-word`** is the tool's package of `src/x`: `w.M#leafParam(Lw/Leaf;)I` carries `.closedWorld` and builds.
- **The incomplete chain is a real one.** `src/u` is `src/x` with `other.Unknown` below `java.util.Random` (no analysed class,
  so no record: ir-spec 2.6, rule 2). The checker refuses the one method that names it (`UNSUPPORTED_TYPE`); `C-incomplete-chain`
  is the tool's package of that document, which builds, the node's theorem included, and the two `-incomplete` cases edit it.
  A superclass rewritten by hand to a class with no record stops the chains the emitter prepared and the node's theorem with
  them, in the plant and in the control alike; the tool's own package of such a document does not, which is what counts.
All 31 cases pass on the branch (`C-base-x` and `C-base-u` beside the two older bases).
