# review/C2-T1n — the validation check's capacity, restored by construction

The reviewer's set for C2-T1n (decision "C2-T1m", item 1, as the decisions to "C2-T1zj" amend it): `TvEmitter` writes
library commands above the theorems of `Tv.lean`, each over a bounded part of the document, and `achates_tv` reads what they
computed. No file here carries the fixture marker: the generators, the judge and `tools/kinds.lean` are tools of `run.sh`, and
`probes/Uni.java` is its input.

    bash tests/fixtures/review/C2-T1n/run.sh [--deep] [<repo root>]

**The property.** Every theorem `<fn>.tv` that builds states what the validation check builds from the manifest and the
document and is checked by the kernel with the three standard axioms; the commands add `_tv_data_<n>` definitions and lemmas
without a declaration range, never an axiom, an option or a realized equation of a model; a document of valid IR whose
methods the emitter marks covered builds and validates; above the validation's bounds a record is `document.size` or
`call.component`, with no theorem, and the check accepts the package uncovered.

| Part | Tier | What | Judge |
|---|---|---|---|
| 1 | gate | the text of `lean/AchatesProof/Tv/*.lean`: no option but the linters' and `autoImplicit`, no heartbeat call, no trusted evaluation, no `keyByteLimit`; an auxiliary lemma only under `commitIfNoEx` with `Elab.async` off | `judge.py static` |
| 2 | gate, deep | **F1 (round 1).** `tools/gen_handles.py`: a class named `callee:rv.M` beside a marker helper that calls `rv.M#t(I)I`. Gate: no handle installed twice. Deep: the package builds, 3 of 3 validate, as the plain twin's; the twin's package under the `Ir.lean` of an edited document: the two theorems the edit makes false fail, the third closes | `judge.py handles`, the check, `judge.py axioms` |
| 3 | gate | the document's bounds, emitted only (`tools/gen_bounds.py`): 512 theorems and 513; 2,048 class-side names and 2,049 | `judge.py bound` |
| 4 | deep | `probes/Uni.java`: names that sort one way by UTF-8 bytes and the other by UTF-16 units, a cycle among them: 7 of 7 validate | the check |
| 5 | deep | the cycle part at the validation's bound, `expected/cycles.tsv`: four faces within (the real shape, two corners, the width limit) validate; seven one past have `call.component`, their callers uncovered, the check accepting the package | `judge.py records`, the check |
| 6 | deep | `tools/gen_tree.py 8 40`: an activation of 329 methods (two parts and their join), 329 theorems (joined checks): all validate | the check |
| 2, 4 to 6 | deep | the declarations of each built `Tv` module (`tools/kinds.lean`) | `judge.py kinds` |

**Sizes.** Every input is within decision "C2-T1zb"'s envelope: a block of at most 16 functions, a method of at most 40
statements or 48 locals, a body of at most forty calls. The documents at the document's bounds are emitted and not built
(decision "C2-T1zh", item 5). A method of 300 calls in one body reached the default heartbeats in its own walk at the review
(a measurement, in the review file): the tree has the same activation at forty calls a body.

**Round 1 (2026-11-27): F1.** `TvEmitter` names the list of a method's activation `active:<id>:<n>` and the list of a callee
scope `active:callee:<id>:<n>`. A class may be named `callee:<class>` (ir-spec 2.2), so the two strings can be one, the
library refuses the second (`tv.active.duplicate`), and the package of an honest document does not build. Part 2 holds it.

**Round 2 (2026-11-27): repaired.** The callee scope's owner is `#callee:<id>` (`6f9fc90e9`); no method id begins with `#`
(ir-spec 2.2: the class is not empty and holds no `#`). Part 2 passes at both tiers, and the set is green on the branch.
