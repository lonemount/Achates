# M8-T5i: zero-parameter schemas and reserved binder names

Implements `M8-T5`'s task entry `M8-T5i`, decision `M8-T5b`, round 4,
items 33 and 34, and binding design steps 3 and 6. The reference doc and
design were read from `M8-T5` at `b4d51dc379cd52b31f1859856190adc1a6c3a7a1`;
base `main` is `4d55f602e423921747ebfcb8e36b5005fbbe061e` (`Merge M8-T8d`).

## Implementation (task items 1 and 2)

- `Templates.lean` holds the doc's amended `loopInv` block byte for byte:
  the first conjunct binds `(hpre : $pre $args*)` after the parameter
  binders. Its fingerprint is
  `44fddaf6808f6b04cf36fe7b7dcbc5f204cb9f7fa9b71de0c8889e2c14f6fe8d`.
  The other three schemas and fingerprints are unchanged.
- One placeholder substitution table supplies the closed-hole identifiers,
  binder-type identifiers, witness identifiers and appended proof identifier.
  Binder validation searches that table, with a diagnostic naming the
  reserved placeholder. The table supplies the names used for syntax
  substitution and expression replacement; there is no separate deny list
  or prefix rule. Distinct names, `r`, `hpre` and `_root_` keep their checks.
- `Models.Funs.seven : JResult JInt := .ok 7#32` is a stand-in without
  parameters. All four schemas instantiate it with `pre := True`; all four
  have empty-input `achates_witness` commands and guarded `#check` output.
  `loopInv` has `post := fun r => r = 7#32` and `witness := ()`.
- The one- and two-parameter instances remain. A two-parameter consumer
  equality completes the four-schema matrix at arity two. The existing
  `loopInv` proof still introduces `a hpre r hr` in that order. A binder
  named `achatesInput` is admitted and used in its proof. `achates.pre`,
  `«achates.pre»` and `«achates.T1»` are refused naming the placeholder.
- No witness-command logic, hole validation, model provenance or reach
  rule changes. Parameter loops are empty at arity zero; the non-`loopInv`
  proof telescope introduces `hpre` alone.

## Inspected API and observed elaboration

Read the pinned Lean v4.34.1 sources
`Init/Data/ToString/Name.lean` (`Name.toStringWithSep`, `toStringWithToken`,
`toString`) and `Lean/Data/Name.lean` (`Name.getString!`). A quoted dotted
identifier is a single name component, whereas an unquoted dotted
identifier has multiple components. `Name.toString (escape := false)`
reads both spellings as the table's placeholder string; this implements
the task's refusal of both forms from the same table.

As the design allows, Lean pretty-prints `loopInv`'s unused `hpre` binder
as an arrow. The zero-parameter `#check` result is
`(True → ∀ (r : JInt), seven = JResult.ok r → r = 7#32) ∧ ∃ r, seven = JResult.ok r`.
The one-parameter `honestInv` output remains the previous arrow form;
the two-parameter `checkedInnerBinders` output uses that form too. Guarded
checks record these actual outputs. No implementation obstacle or
unforeseen design change was found.

## Acceptance and snapshot (task item 3)

The cold foreground command required by decision `M4-S3`, item 11,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, passed.
The claim's explicit `make t0` passed (7.1 s); its commit hook passed (5.5 s).

- `env -C lean lake build AchatesProof`: exit 0, including `TemplatesTest`.
- `make proofs`: exit 0, 24.60 s wall; 1,344 declarations audited, 771 use
  standard axioms; native dependencies listed separately; audit clean.
- `bash scripts/check-proof-statements.sh --self-test`: exit 0, 6.95 s.
- `bash scripts/check-proof-statements.sh --doc build/m8-proof-templates.md`:
  exit 0, 0.73 s; schema values checked against the branch's doc; no suite
  statements on this checkout.
- `bash scripts/exec-keywords.sh`: exit 0.

The source snapshot at `build/m8-t5i-snapshot` uses the base `main` above,
with `lean/ProofRegression/` overlaid from:

- M8-T3a: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`.
- M8-T3b: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`.
- M8-T3c: `c8f261e6e0f015c04062986ab9e5f57be85f9889`.

Reproduce by extracting `git archive <main> lean scripts docs/promise
Makefile` under `build/`, then `git archive <prover> lean/ProofRegression`
for each branch. Copy this branch's `lean/AchatesProof/` and
`lean/AchatesProof.lean` over the snapshot, and copy `lean/.lake` as a build
cache. Write the recorded M8-T5 commit's `docs/promise/proof-templates.md`
to that path in the snapshot. Copy only the expected IR/manifest files
named by each model's `SOURCE`. All commands run synchronously; no worktree
or branch is created. For the snapshot's `make proofs`, set `ACHATES_CLI`
to this worktree's absolute `bin/achates` path.

| Snapshot command | Exit | Wall seconds |
|---|---:|---:|
| `env -C lean lake build AchatesProof ProofRegression` | 0 | 4.86 |
| `make proofs` (including regeneration and axiom audit) | 0 | 29.79 |
| `bash scripts/check-proof-statements.sh --doc docs/promise/proof-templates.md` | 1, expected M8-T5h refusals only | 4.39 |
| `bash scripts/exec-keywords.sh` | 0 | 0.07 |

Both M8-T3c `loopInv` statements (`AlgoNestedLoopsTriSum.lean`,
`AlgoBinSearchSearch.lean`) elaborate with their proofs unchanged.
The values step accepts the amended schemas. The listing still treats
these four certificate axioms as statements with no `achates_template`:

- `lean/ProofRegression/Adler32.lean`:
  `ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_11`
  and `ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_5`.
- `lean/ProofRegression/Crc32Step.lean`:
  `ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step._native.bv_decide.ax_11`.
- `lean/ProofRegression/PopTricks.lean`:
  `ProofRegression.PopTricks.popTricks_counts_set_bits._native.bv_decide.ax_9`.

These are exactly the task entry's expected M8-T5h refusals. No prover
statement or proof is refused; no prover session 4 opens. The snapshot's
axiom audit passes: 1,553 declarations, 948 use standard axioms, with the
certificate dependencies listed separately.

The single foreground lane-T gate on implementation `d20b16aea` completed
with all 170 steps OK (71 memoized), over budget only: wall 1,366.1 s,
judged 5,056.7 of 2,400.0 CPU s. No set over its cap, no step ended by the
limit, no observed M6-flake3 stop. It counts and is not rerun. Full table,
probe readings, raw log size/checksum and command:
[m8-t5i-gate.md](m8-t5i-gate.md).

Raw acceptance evidence is untracked; commands and snapshot reconstruction
are above. The snapshot driver runs as `python3 build/m8-t5i-snapshot.py`
after the library build; its command list is the snapshot table above.

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5i-library.log` | 33320 | `5580c702b41a925d05e1e9d0698ac367b7a70d55258df78860109b23f5e20383` |
| `build/m8-t5i-proofs.log` | 35746 | `7883e229d22e4affea99ce688c1606bbecbb24072edb71b895bbb60e7b2a8d46` |
| `build/m8-t5i-statements-self.log` | 37 | `5e592e25a5063bd4e547defb5654c50d59d8c8a6bd2e12843c0ce7cb86baf7e8` |
| `build/m8-t5i-statements.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5i-snapshot/build/m8-t5i/build.log` | 36810 | `01be7f8247743d02dbd87eddb462331ffb14c32feb7e58c9ba56359814cb9513` |
| `build/m8-t5i-snapshot/build/m8-t5i/proofs.log` | 36914 | `e92226127cbb60b8229a7eee245074ab9027f1e8084ba0146593c9389f2b4d77` |
| `build/m8-t5i-snapshot/build/m8-t5i/statements.log` | 807 | `8f58b32aee1518e6ae32877f1d437436842234efc4a2b7240e29cb4fb37434df` |
| `build/m8-t5i-snapshot/build/proofs/axioms.txt` | 104380 | `2fc7679b84d1abc7997383e37fb396e5fca399abab520f3836009a3de22124aa` |
| `build/m8-t5i-snapshot.py` | 2656 | `98a8e1a5ac0980458917492ba24c90a90b6ff12fc002b2a42f9b7bbcaec93939` |
