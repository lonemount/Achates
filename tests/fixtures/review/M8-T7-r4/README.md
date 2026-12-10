# M8-T7 round 4: pre-build refusal

Property: a proof-suite source that can register or run an elaborator is
refused before it is built (`docs/promise/proof-templates.md`, section 1).

Run from this worktree, on lane L1:

```sh
taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r4/reproduce.py --ref main
```

The driver reads the named revision's scripts and pinned toolchain into a fresh
directory under `build/`; it never edits that revision or another worktree.
It returns 1 with the two findings open, 0 after both refusals precede
elaboration, and 2 on an unrelated failure. There is no wall-clock assertion.
These are Lean/checker probes, not JVM verdict fixtures: `.lean` and the driver
carry no `achates-fixture` marker (fixture-format section 1).

- `Order.lean`: `scripts/proofs.sh` reaches its error before the source scan.
  The gate runs this script through `make proofs` before invoking the checker.
- `QuotedAttribute.lean`: Lean accepts the quoted attribute name, but the
  checker's tokenizer erases it; its callback reaches the error. The same file
  with unquoted `command_elab` is the positive refusal control.

Both Lean probes have only an elaboration-error effect, with no file or
process IO. The driver uses a minimal Lake package and an empty template doc
to isolate source refusal; neither failure depends on schema substitution.
The review also reproduced both on the full snapshot of main `122b00f3c`,
the M8-T5 amended doc, and the three prover branches. On that snapshot the
unmodified suite first built and passed with twelve statements and witnesses.

Observed on `122b00f3c`: the ordinary-attribute control was refused with
`nothing was built`; the order probe printed `M8_T7_R4_ORDER` and failed the
Lake build; the quoted-attribute checker reached `M8_T7_R4_QUOTED` and returned
2 (`lake build ProofRegression failed`), without a source refusal.
