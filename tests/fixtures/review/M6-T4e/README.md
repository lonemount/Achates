# Review set: M6-T4e (a node at the boundary, after promise v4)

Group B's review set (plan/M6-tasks.md, "Waiting lines at the switch"): its parts waited on STATUS.md's line
`tests/fixtures/review/M6-T4e/` · M6-T4e until group B's activation (`70b2914af`), which removed the line and wrote their goldens
and evidence results. Filed at the reviewer step before round 1 (docs/reviews/M6-T4e.md, "Step before round 1"); no verdict of the
review is given there. Round 1 adds `Round4e.kt` and `Round4eJ.java` (docs/reviews/M6-T4e.md, "Round 1"); round 3 adds check 3
(`tools/paths4e.py`, `expected/paths4e.tsv`; docs/reviews/M6-T4e.md, "Round 3").

**The property** (docs/ownership.md 3.1, "The boundary (promise v4)" and "Repeated property reads (N14)"; docs/naming.md, "Node
boundaries (promise v4)"; docs/value-format.md 15; docs/fixture-format.md 9.1; promise v4, `same-behavior.md` section 2's node row): a
supported node of a closed class tree is a type at a parameter (`this` included), a result and a field; its value is the exact variant,
so the model and the JVM agree on the class as well as the fields, and two variants with no field are two values; the input builder
makes a node parameter or field as each variant in turn; what the text still refuses stays refused for its own reason.

| File | What |
|---|---|
| `Boundary4e.kt` | kotlinc. review/M6-T4a's boundary probe (`kt/Seal4.kt`) brought to M6-T4e's text: tests and narrowings of a node parameter (`tag`, `mid`, the empty variants `B` and `D` in `empty`), a node result (`same`, `up`), a node field (`unbox`, `H#getS`), an owned node parameter narrowed and written (`bump`: the post-state keeps the variant), a node's own method (`W#g`, its `this` a node), all ACCEPT with `diff+monitor`; `retNode` REJECT `AMBIGUOUS_PATH` (two fresh roots at a join, ownership 10's row; a plain final value class is refused the same way); `fieldIs` REJECT `UNSUPPORTED_INSN:checkcast` (N14: kotlinc reads the getter twice) |
| `Boundary4eJ.java` | javac and ECJ: the same forms; `fieldTwice` is N14's Java form (two reads of a final field) |
| `Round4e.kt` | kotlinc, round 1 (docs/reviews/M6-T4e.md, "Round 1"): paths through boundary nodes (equally named fields of two types, two and three node levels, an index step after a node, a generic field erased to a node, a field-type DAG across two trees), fresh variants moved into node fields, write-backs through node parameters, fields and a node's `this`, nullable node boundaries (`as?`, `!!`), value and mixed trees, Kotlin's nested and `object` variants, review/M6-T4b's O17 (a call's result typed by a node, narrowed, written, moved, written again): 45 ACCEPT with `diff+monitor`; stale bindings to a replaced node field REJECT `AMBIGUOUS_PATH`; open trees (a `double` field, a recursive tree, a cycle between two trees, a variant holding an intermediate node of its own tree) REJECT `UNSUPPORTED_TYPE` |
| `Round4eJ.java` | javac and ECJ, round 1: a node's static method (ACCEPT, no `closed_world`) and constructor entry (REJECT `UNSUPPORTED_TYPE` of the node), a callee's write through a node field, an intermediate node's field, a node's methods calling each other; a variant's method that class-hierarchy analysis selects for a node receiver (REJECT `UNSUPPORTED_TYPE` of the variant: a downward class flow) |
| `run.sh` | lint and build (`--with-waiting`, kept since the activation: it judges the same files), then `achates evidence --with-waiting` on each file: 11, 20, 54 and 20 parts judged, all pass; then check 3 (below). `run.sh --deep` adds check 3's JVM runs |
| `tools/paths4e.py`, `expected/paths4e.tsv` | check 3 (round 3): the node paths that docs/fixture-format.md 9.1's default builder does not reach, read on the activation's stored rows. Depth 3 skips `C` under `G.h.s` (`deep`); a node field takes the variant of its field seed (the root seed plus its declaration index), so `YA` never holds `ZV` (`dag`), `HW2.p` and `HW2.q` are never both `WC` (`callTake`), the nullable `HN.s` is never `A` (`nulField`), and an inner node's second variant never comes under its parent's (`mixT`, `asq`, `setS`; Round4eJ's `deepM` under javac and ECJ). 49 hand lines, inside the manifests' words, with the JVM's outcomes pinned (`achates jvm-run`, read equal to the model's at round 3); the gate portion runs the differential's own package (the one of `build/fixtures-lean` whose modules equal the golden Lean; step 2 builds it) and wants the pins byte for byte, with one plant (`deep`'s inner `TC` made `TE`); `--deep` runs the JVM again against the pins |

Notes from writing it (kotlinc 2.4): an `else if` chain of two `is` tests on one subject compiles to a typeSwitch (INVOKEDYNAMIC, KS5),
so the files use successive `if` statements or a test nested in a `then` arm. A variant with constructor parameters gets defaults so
that it has the no-argument constructor the default builder calls (9.1).

By hand on the branch (`build/`, not committed): the model and the JVM on the lines `{"review4e.B":{}}` and `{"review4e.D":{}}` give
1 and 2 for `empty`, `same` returns each line's class, `bump`'s post is `{"review4e.Cnt":{"n":5}}` and `{"review4e.Fix":{"k":1}}`; the
model refuses `{"review4e.M":{}}` (an intermediate node) and two members with `unknown-member`, `{}` with `missing-member`,
`{"review4e.B":null}` with `type-mismatch`, untagged `{"x":5}` with `unknown-member`, as section 15 says.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/paths4e.py`: the differential's package is the one whose seven modules equal the goldens. Run alone on the branch: exit 0.
