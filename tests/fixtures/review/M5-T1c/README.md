# Review set M5-T1c: the emitter for extracted constants

The task (plan/M5-tasks.md, M5-T1c; `docs/reviews/M5-T1c.md`): `frontend/emit` writes `Consts.lean` from the document's `constants`
record (docs/ir-spec.md 2.7), the read of a `static` place (3.1) and the frozen root S(F) on paths (docs/ownership.md 2, 6, 9), as
docs/naming.md, "Extracted constants (`Consts`, M5-T1a)" says. A document without constants keeps its bytes.

**The property.** For every valid document with constants, the five modules the product writes are what docs/naming.md gives for the
record and for the facts the checker hands the emitter, and the package computes what the JVM computes for every method the checker
accepts: Consts from the record alone (the triple's UTF-8 in lower-case hex, the literals at the boundary type and width, every array node
once in postorder with `by decide`, the field `Option.some` of its root); a scalar read at the access width (`Java.ofBool`, `ofByte`,
`ofShort`, `ofChar`); a frozen path read from the rooted global, never a parameter, a root variable or a write-back component.

**How it is judged** (`run.sh [--deep] [<root>]`, about 26 CPU s alone; `--deep` about 310):

| check | what |
|---|---|
| 1 | `tools/gen5c.py` writes the documents (seeds 1 to 3, `--deep` 1 to 20, and `edges`) and the Java program of each; `achates check` validates two (all with `--deep`); the verdicts of g1 and edges are `expected/verdicts.txt` (seven methods the checker must refuse: a table returned, written, written through a callee, read by a callee it is handed to, and a local rebound between two tables, a table and a parameter, or in a later turn of a loop; the eighth, a table rebound to `null` on one arm and read after its check (`rb38`), is accepted since M6-T1a's text: the check refines `M((S(F)))`) |
| 2 | the product against review/M4-T4a's Reemit4 over the checker's facts (review/M3-T4a's `Flow objects`, `CheckerFacts`), all five modules byte for byte, on every document; Reemit, Reemit2 and Reemit3 block by block (`Flow blocks`: Consts whole by `Reemit.consts`, the records that read a constant left to Reemit4); four other readings (`-Dalt=constsNamespace`, `constsInlineEmpty`, `constsUpperHex`, `constsNoWiden`) each change the bytes |
| 3 | for every accepted method, six inputs (review/M4-T4b's `objlines.py`), the JVM's outcome lines (review/M4-T4b's `JvmLines` on javac's classes: `<clinit>` makes the values the record holds), and the product's package built against `lean/` and asked through each entry (review/M2-T3b's `Emit objects`): every line equal; fixpoint mode (`--deep` fixpoint and fuel, every document) |
| 4 | `tools/consts5c.py`, a reverse reading that shares nothing with Reemit4: each built package's Consts and Funs parsed back against the record (names decoded, literals, child references, the order, `by decide` on the nodes only, the reads' conversions, no root variable or signature for a constant), and a document without constants keeps the M1 text; seven planted errors in copies (`tools/plant5c.py`: order, child, upper, native, nowiden, node, leaf) are each named |
| 5 | the power of check 3: planted reads and literals in the built package of `edges` change the answers (`widen` in the gate; `bytemin`, `bool`, `intmax` too with `--deep`) |

**The documents** (`tools/gen5c.py`): holders `g<s>.H0`, `g<s>.H1`, sometimes the nested `g<s>.H0$In` and the reader `g<s>.R` itself;
scalars of the six types and narrow returns; an element at the end of a chain of rows for every leaf type and up to three dimensions; a
row's length; sums over every row in nested loops (`int`, `long`, `byte`); a row and a table handed to read-only helpers; a parameter
written from a table's values and through a callee that writes it beside a borrowed row; a fresh array of copied scalars returned; `P(0)`,
`A(0)` and two frozen roots in one method with a row kept across the rebinding of its table's local to `null` and back (the missing
independent fixture the builder's request names); joins that bind one path on both arms; a switch over a table's value; recursion over a
table; a join point in a recursive method; `continue`; an outlined block that reads a constant. `edges` (package `c6`): every leaf type at
both ends of its range, field names with a combining mark (`é<k>`) and supplementary letters (`𝔸Z`), a holder `Hπ` and `H𝔸`, a nested
holder, N = 1024 in one class, rows of length 0, a three-dimensional `boolean` table in the reader's own class.

| file | what |
|---|---|
| `run.sh` | the checks above |
| `tools/gen5c.py` | the documents and their Java |
| `tools/consts5c.py` | the reverse reading of check 4 |
| `tools/plant5c.py` | the plants of checks 4 and 5 |
| `expected/verdicts.txt` | the checker's verdicts on g1 and edges |
| `reads` | what the set reads of the tree |

The second readings it runs are the older sets', taught the constants at this task's reviewer step (`docs/reviews/M5-T1c.md`,
"Reviewer step"): review/M1-S1's `Reemit.consts`, `constRead`, `m5Record`; review/M4-T4a's Reemit4 (the static read, S(F) on paths);
review/M3-T4a's `CheckerFacts` (S(F)); review/M3-D2spike's `ObjNames` (Consts in the model; check 7 there uses `tools/gen5c.py`).
No file carries the fixture marker: the set waits with the constants tasks (STATUS.md, "Waiting fixtures") and is judged by `run.sh`.
