# M8-T7 round 9 — a renamed witness

Round-10 recheck on main `de44c7e3d`: both the renamed and plain cases are
refused for the missing verified witness; the driver exits 0. M8-T5u's Lean
binding check and M8-T5v's encoded listing close this fixture's finding. The
driver now performs the required root preflight before creating scratch work;
its theorem and assertions are unchanged. The observations below describe
the original round-9 implementation.

Property: a statement admitted by the proof check has a real, verified witness
of its own precondition in its own module. Renaming another statement's witness
must not supply that witness.

F1 is `RenamedWitness.lean`. `zeroRemainder` proves the generated iterative GCD
returns its first input when its second is zero. Its witness is `(12, 0)`.
`falsePrecondition` uses the same model and `pre := fun _ _ => False`; its
exception-freedom theorem follows by contradiction, but it has no witness.
The only witness belongs to `zeroRemainder`. Its enclosing quoted namespace
contains literal tabs and newlines. These are legal Lean name characters,
admitted by the source scan, but the listing prints them as TSV delimiters.
The extra `witness` and `module` records make the shell count a witness for
`falsePrecondition` and overwrite module associations. No declaration proves
`False`, and no axiom or extra elaboration code is supplied.

Run from a checkout with the proof tooling built, or let the driver build it:

```sh
tests/fixtures/review/M8-T7-r9/run.sh [<repo root>]
```

The driver copies the pinned Lean package and its library build products under
`build/`, discards copied suite products, installs the fixture and one generated
model from the repository's goldens, and runs model comparison, schema-value
comparison, source scan, build, actual listing, the suite's axiom audit and
statement decision. The separate full `make proofs` run also audits the library.
It then changes only the quoted namespace to `PlainWitness` and repeats the
scan through decision. There are no timed assertions. Probe Lean code performs
no file or process IO. Exit 1 is the reproduced finding; exit 2 is a setup or
control error. A repaired checker must refuse the missing witness in both cases.

Observed on main `8110adfb8` and on M8-T5 `c419c037b` with the amended package:

```text
check-proof-statements: ok (2 statements, 3 witnesses, 4 templates in the doc)
check-proof-statements: REFUSED, theorem falsePrecondition has no witness: no declaration has achates_witness_of falsePrecondition
FAIL F1: a renamed witness made a false-precondition theorem pass without its own witness
```

The first line is the renamed case; the second is the plain-name control. The
driver exits 1. In a fresh main snapshot with the three M8-T3 prover diffs,
`make proofs` without the fixture passes with 12 statements and 12 witnesses;
adding this exact fixture also passes, now reporting 14 statements and 15
witnesses. All those passes include the axiom audit. The fixture should instead
make the latter invocation fail for the missing witness.

This is a Lean checker regression, not a JVM verdict fixture. The `.lean` file
and driver have no `// achates-fixture` marker (`docs/fixture-format.md` §1);
`achates evidence` has no evidence kind for this input. The gate's review-set
driver is the executable evidence. Nothing belongs in `TIMED_REVIEW_SETS`.

**M12-T7e (review round 2, 2026-11-13).** The driver started `scripts/check_statements.lean` with the suite's module
names alone. Since M12-T7e the lister refuses a `doc : Sem.Ir.Doc` of the suite that no `--manifest` names (the copy's
one model, `ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc`), so both cases ended at the listing, exit 2, before
the decision under test ran. The driver now hands the lister what the route hands it for the suite (`scripts/proofs.sh`,
step 7): for each model of the copy, `--manifest <Ir.doc> <manifest> <IR>` from its `SOURCE`, the paths under the copy.
Both cases, the control included, reach the decision and its missing-witness refusal again; the two checks and their
texts are unchanged. `--library` stays left out, as when the set was filed (the cap of 60 CPU seconds; the refusal is the
decision's on the suite's own records). The repair adds about 1.6 CPU seconds (the audit's own import of the model's `Ir`).
