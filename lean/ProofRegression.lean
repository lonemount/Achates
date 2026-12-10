/-!
# ProofRegression

The proof regression suite (M8): the provers' theorems about emitted models, and the models they are about
(`docs/proof-regression.md`). This library is off the executable path (D7): `lake build` builds `AchatesExec` only;
`make proofs` builds this library. Modules live under `ProofRegression/` and are picked up by the `globs` in
`lakefile.toml`, so this root needs no imports.
-/
