# M8-T7 promise final, independent round 3

These are Lean command/check scenarios, not JVM verdict fixtures. No file carries
`// achates-fixture`; `achates evidence` does not judge Lean statement commands.
The package review is `docs/reviews/promise-final-second-r3.md`.

Run from the repository root, on lane L1:

```
taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r3/reproduce.py
```

The driver makes an isolated source snapshot under `build/`, using `main`'s Lean
library and checks, the three prover branches' `lean/ProofRegression/` diffs, and
the working branch's template document. It records the exact input commits.
It never changes a worktree's product files. Expected after repairs: exit 0.
On main `80972075a`, package `f06138d54`, and prover heads `9d034924e`,
`132a3b71e`, `c8f261e6e`, it exits 1 with exactly three failed expectations:

- F1: the actual prover suite builds (71 jobs), but four `bv_decide` auxiliaries
  are reported as untagged statements. The three affected source modules are
  `Adler32`, `Crc32Step`, and `PopTricks` (M8-T3b).
- F2: `ZeroArgs.lean` fails parsing the instantiated `loopInv` schema, at the
  empty binder list after `∀`. `Controls.lean` checks zero parameters with
  `exnFree` and `funCorrect` successfully.
- F3: `BinderName.lean` rejects `achatesInput`, which the package does not reserve.
  The same declaration with binder `x` is the third successful control.

Additional probes (also run in the review's scratch snapshot):

- `Weak.lean` builds: a singleton precondition and an always-true postcondition.
  Both are admitted instances disclosed by section 5, not new findings.
- `MissingWitness.lean` builds; listing its module and passing that listing to the
  statement check must refuse `_vacuous` for lacking a witness.
- `ReachesModel.lean` must fail elaboration with `hole reach rule`.

For these probes, copy them under the scratch snapshot's
`lean/ProofRegression/`, with `Models.lean` installed as
`lean/ProofRegression/Models/ReviewR3.lean`. Build the individual module targets
with `lake build ProofRegression.<module>`, except `ReachesModel`, which is an
expected failing `lake env lean ProofRegression/ReachesModel.lean` invocation.
The listing command is:

```
lake env lean --run ../scripts/check_statements.lean ProofRegression.MissingWitness
```

Read that output using the snapshot's `scripts/check-proof-statements.sh
--listing <absolute listing> --schemas <snapshot>/build/proof-schemas`.
No timeout or timed-set registration is needed. The diagnostic driver reports
failures against the specified contract; it is not added as a gate `run.sh` in
this promise-only review.
