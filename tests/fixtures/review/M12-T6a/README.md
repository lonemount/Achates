# M12-T6a review set (round 1)

The property (`docs/reviews/M12-T6a.md`): a product in the suite is exactly what the tools generate, and the checks pass only when
every `Sem.tv` theorem says what the entry requires. `run.sh [<repo root>]` runs eight plants alone, each a line `PASS:` or `FAIL <plant>:`,
and exits 1 on any FAIL; the evidence of a run is under `build/m12-t6a-review.*/` (the plant's directory, its outputs, the tools' logs).
About 22 s wall and 28 CPU-s alone (lane S2, load 5 to 9); no timed assertion. **M12-T9 (2026-11-12, lane L, load 5.9, alone):**
on branch `M12-T9` the worker replays the library once for a run, and the set as it stood stopped at its control run (exit 2: the
stand-in root had no `lean/AchatesProof/TvCheck/Main.lean` for the worker's digest, and the stand-in Lake printed the listing for
the replay's call). The stand-in root now holds that source and the stand-in Lake answers the replay's call with a line of the form
of its ok line, as the stand-ins of `scripts/tv-build.sh --self-test` do; in P7, the one run on the real root, a stand-in on the
worker's `TV_LAKE` seam answers that one call (matched by its whole argument list, counted: any number but one is a `FAIL`) and
passes every other call to the real `scripts/lake.sh`. `make proofs` (step 5a) and `tests/fixtures/review/M12-T9` check the replay.
Every plant as before: eight plants (nine `PASS` lines), 26.6 s wall, 36.3 CPU-s (29.5 + 6.8). Needs `bin/achates` built, `javac` of the pinned JDK and
`lean/.lake` with AchatesProof built (`scripts/lake.sh --check` first, as the other sets do).

| plant | what it plants | expected | round 1 |
|---|---|---|---|
| P1 | `lean/.lake/build/{lib/lean,ir}/…/Gone/Tv.{olean,c}` with no `Gone/Tv.lean` | `scripts/proofs.sh` refuses both by name at step 0, builds nothing | pin, passes |
| P2 | one root, four models from copied goldens: a hand-edited `Tv.lean` plus a `Notes.md`, a missing `Ir.lean`, products stale against their goldens (AlgoAdler's goldens under AlgoGcdIter's products), a directory with no `SOURCE` | `proof-models.sh --check` names every defect in one run | pin, passes |
| P3 | stand-in `achates affected` lists `javac/a` of a, b, c; then nothing | `tv-build.sh --affected-since` runs the subset (exit 0); with nothing affected, an empty table (exit 0) | F1 |
| P4 | stand-in Lake kills the worker of `javac/b` during its build, `JOBS=1` | exit 1, `javac/b` named, every selected unit has a row | F2 |
| P5 | a copy of `scripts/`; the key with `proof-suite.sh`, the root's `docs/promise/proof-templates.md` and `bin/achates` changed | each change moves `tv-build.sh --key` | F4 |
| P6 | `tools/X.java`, package `_root_.Ir`, lifted with `achates extract` and `check`, then `proof-models.sh --update` | the product keeps `id := "_root_.Ir.X#f(I)I"`; only ` _root_.Ir.doc "` becomes the model's | F5 |
| P7 | a real package from AlgoGcdIter's goldens, its `Funs.lean` given `theorem hidden.tv : Sem.tv … := sorry`, handed to `tv-build.sh` by a stand-in `achates lean` | the package fails at the worker's axiom audit (the validation check and the decision are stand-ins that pass) | F3 |
| P8 | a hand-written `UsesTv.lean` that imports a model's `Tv` module beside the real AlgoGcdIter products | `check-proof-statements.sh --scan --products-checked` admits it | F6 |

`tools/X.java` is a helper program (no fixture marker): a legal Java package whose binary names carry the text `_root_.Ir.`.
