# Reviewer fixtures for M1-S2

M1-S2 (triage) committed the goldens of the four fixtures the M1-S1 review filed (`tests/fixtures/review/M1-S1/{DivKept,
LeanNames,DeepBool,Mixed}.java`: 4 IR documents and 20 Lean modules under `tests/fixtures/expected/{ir,lean}/javac/review/M1-S1/`,
commit `9d6931a`) and M1's acceptance record (`docs/runs/M1.md`). The review is `docs/reviews/M1-S2.md`.

No program broke the change, so this directory holds no fixture with the `// achates-fixture` marker; `run.sh` is a driver
(`docs/fixture-format.md`: drivers carry no header). It keeps two things in the gate, with the M1-S1 reviewer's judge
(`../M1-S1/tools`: a second lifter from `docs/ir-spec.md`, the M1-T1a reviewer's `Canon`, a second emitter from `docs/naming.md`):

1. The four goldens exist and are what the documents give for the fixtures (`4 fixtures judged, 0 without goldens, 0 failures`).
   `../M1-S1/run.sh` only lists a fixture whose golden is missing, since a current milestone's goldens are triage's to write;
   now that they are written, losing one fails here.
2. The judge is not vacuous on them: one planted error per golden, in a scratch copy, makes it fail that fixture. Since
   M2-T2c `Mixed`'s `viaHelper` is a call the M2 lifter models (the judge lists it as outside its M1 reading, and the wanted
   summary says so), and the plant in `Mixed`'s IR is a wrong constant in the record of its closure callee `Helper#twice`.

```
tests/fixtures/review/M1-S2/run.sh [<repo root>]
```

**M4-T2a reviewer step (2026-10-07).** `Mixed#inst(I)I`, an instance method of a leaf value class, is lifted and accepted from M4
(its part is `milestone: M4`, ACCEPT): the M1-S1 judge lists it outside its M1 reading as it does `viaHelper`, so the wanted summary says
`2 methods of M2 outside this reader`.
