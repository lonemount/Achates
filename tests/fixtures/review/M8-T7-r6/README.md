# M8-T7 final promise, independent round 6

These are Lean/check-harness inputs, not JVM verdict fixtures. They carry no
`// achates-fixture` marker (`docs/fixture-format.md` section 1 ignores `.lean`).
`achates evidence` does not judge this kind of input; the executable `run.sh`
checks the source-refusal property and (when M8-T5m is present) the proof cache
key instead. `key.sh [repo root]` is the cache regression alone. No wall-clock assertion is used.

- **F1:** `LinkedProbe.lean` prints one Lean diagnostic and declares an ordinary
  theorem. `run.sh [repo root]` puts it behind a directory symlink under
  `lean/ProofRegression/`, establishes that Lake builds it, and requires the
  source scan to refuse that file/link. Against main `bc1b72992` it exits 1:
  `scan_sources: 1 files admitted`, then `M8-T7-r6 FAIL F1`.
  The probe performs no file or process IO.
- **F2:** `ThrowOnly.lean` is a valid `equivModel` statement with witness `none`.
  It requires `AlgoWrapSum.sum none = .throw .nullPointerException`. It exposes
  the contradiction in proof-templates section 5's “No statement about a throw
  or a divergence as the required outcome.” It is a positive schema example;
  repair the prose, rather than making a valid schema instance fail.

Full reproduction, from the review worktree (all writes under `build/`):

```sh
mkdir -p build/m8t7r6-repro
# The checked main and package revisions, not a later main.
git archive bc1b72992 | tar -x -C build/m8t7r6-repro \
  --exclude=docs/reviews --exclude=docs/notes --exclude=tests/fixtures/review
for b in 9d034924e 132a3b71e c8f261e6e; do
  git archive "$b" lean/ProofRegression | tar -x -C build/m8t7r6-repro
done
git archive 52d8c0dd1 docs/promise | tar -x -C build/m8t7r6-repro
# Optional: reuse this worktree's Lake build cache; Lake rechecks dependencies.
cp -a --reflink=auto lean/.lake build/m8t7r6-repro/lean/
make -C build/m8t7r6-repro proofs > build/m8t7r6-clean.log 2>&1
cp tests/fixtures/review/M8-T7-r6/ThrowOnly.lean \
  build/m8t7r6-repro/lean/ProofRegression/
mkdir -p build/m8t7r6-repro/build/link-payload
cp tests/fixtures/review/M8-T7-r6/LinkedProbe.lean \
  build/m8t7r6-repro/build/link-payload/Probe.lean
ln -s ../../build/link-payload build/m8t7r6-repro/lean/ProofRegression/Linked
make -C build/m8t7r6-repro proofs > build/m8t7r6-planted.log 2>&1
```

Observed: the clean run passes with 12 statements and 12 witnesses. The planted
run also passes, with 13 statements and 13 witnesses: `ThrowOnly` is verified;
`Linked/Probe.lean` prints `M8_T7_R6_LINK_ELABORATED` during step 5, but neither
its module nor `untemplated` appears in `build/proofs/listing.txt`. Nine models
match the emitter in both runs. The human-readable review records the evidence
and the fixes' owners. Logs remain under `build/`.
