# M8-T5n: native reduction names and configuration pins

Base: `bc1b72992` (`Merge M8-T5m`), checked on the first-parent line.
Scope: branch `M8-T5`'s `plan/M8-tasks.md`, M8-T5n; its binding note,
“The tree, the names and the configuration (round 7)” and Tests item 13;
`docs/promise/proof-templates.md` sections 1 and 5. No promise text changes.

## What the pinned Lean source establishes

Sources below are relative to
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`.

- `Init/Core.lean:2340–2396`: reducing `Lean.reduceBool c` or
  `Lean.reduceNat c` can run the compiled definition of `c`; deprecation
  is a warning, not a refusal. `Lean.ofReduceBool` and `Lean.ofReduceNat`
  refer to those constants in their types.
- `Lean/Meta/WHNF.lean:976–989`: `reduceNative?` recognizes the two
  constants applied to a constant and calls their native evaluators.
  `Lean/Meta/ExprDefEq.lean` also uses that reduction. A later axiom audit
  cannot prevent the earlier evaluation (promise-final-r6, F20).
- `Init/Prelude.lean:5329`: `Syntax.getId` returns the parsed `Name` of
  an identifier. `Lean/Data/Name.lean:43–49`: `Name.components` returns
  each component as a simple name, including numeric components. Testing
  those names handles qualification and quoted spelling without resolving
  `open`s or matching substrings.
- `Lean/Declaration.lean:483`: `ConstantInfo.value?` omits theorem and
  opaque values unless `allowOpaque := true`. The census explicitly uses
  that argument, as well as every declaration's type. `Expr.find?`
  (`Lean/Util/FindExpr.lean:19`) traverses the expression looking for the
  two constant names with `isConstOf`.
- `Lean/Elab/Tactic/BuiltinTactic.lean:315–316`: the builtin
  `contradiction` calls `MVarId.contradiction` and closes the goal. It
  runs Lean's own code, not code the file supplies. This is the list's
  existing criterion; M8-T7-r5 needs this kind.

## Implementation and measurement

`Scan.judge` checks identifier leaves before its node case, at every depth,
including below refused parents. Any whole component in
`nativeReductionNames` produces a refusal with the identifier's full parsed
name and `list = nativeReductionNames`. Atoms remain inert. The set is
`reduceBool`, `reduceNat`, `ofReduceBool`, `ofReduceNat`.

`ScanTest` imports `AchatesProof` and remeasures every constant in its
module environment. It adds the two reduction constants to those whose
type or value refers to either, then compares the set of last components
with `nativeReductionNames` in both directions. Failure names the measured
constants, components and configured set. An independent command over
`import AchatesProof` inspected 210,696 constants and printed:

```
Lean.ofReduceBool: type=true, value=false
Lean.ofReduceNat: type=true, value=false
nativeReductionNames=[ofReduceBool, ofReduceNat, reduceNat, reduceBool]
```

The module's guarded plants require identifier refusals, rather than a
refused parent or a parse error: the reviewer's trace-only Probe6, its
`have _h` inside `achates_theorem`, unqualified `reduceBool` under
`open Lean in`, rooted `Lean.reduceNat`, quoted `Lean.«ofReduceNat»`,
`Lean.reduceBool.eq_1` in `rw`, `Lean.ofReduceBool` in `simp`, and a
`def` that would hide the reduction behind an alias. `reduceBool_lemma`
and a string containing the name pass. Renaming and export fail by their
kinds (also by their identifier). A statement using `contradiction` passes.
All probes are strings, with no file or process IO; the only possible
runtime effect of the reviewer's plant is a trace message.

`BuildConfig/` contains exactly `lakefile.toml`, `lake-manifest.json`,
`lean-toolchain`, byte copies of `main`'s files. Comparison used
`git show main:lean/<name> | cmp - lean/AchatesProof/BuildConfig/<name>`
for each. Their enforcement before Lake's first run is M8-T5o's work.
No `check-*.sh` census needed an entry for these copies: `make t0` passed.

## Acceptance evidence

The required cold root Gradle command passed before the claim commit
`d7c115317`; there was no M6-flake3 stop. Claim `make t0`: 7.2 s; hook:
5.4 s. Implementation `make t0`: 8.2 s, all rows ok; final pre-handoff `make t0`: 5.6 s, all rows ok.
`env -C lean lake build AchatesProof` passed (66 jobs; `ScanTest` 13 s).
`scripts/exec-keywords.sh` passed.

Reproduction: `python3 docs/notes/m8-t5n/snapshot.py`. It uses `git show`
and `git ls-tree` to assemble the three prover branches and M8-T5's doc
under `build/m8-t5n-snapshot/`, overlays this worktree's library, and keeps
all build products and logs under `build/`. Pinned prover heads:

- M8-T3a: `9d034924e`; M8-T3b: `132a3b71e`; M8-T3c: `c8f261e6e`.
- M8-T5: `df0c21553750bff41ddde7b9922cc7392623ef8f`.

Every acceptance subprocess exited 0:

| Command | Wall seconds | Result |
| --- | ---: | --- |
| `check-proof-statements.sh --scan` | 5.77 | 39 files admitted |
| `lake build AchatesProof ProofRegression` | 5.06 | built |
| `make proofs` | 13.92 | models match, audit and decision pass |
| M8-T5's `M8-T7-r5/run.sh` | 17.42 | F1, F2, control pass |
| `exec-keywords.sh` | 0.08 | clean |

The listing: 39 modules, 536 suite declarations, 379 rangeless left out,
4 certificate axioms left to the audit, **24 verified, 0 refused**;
2,354 library declarations audited. Exactly 12 statement lines and 12
witness lines. The driver initially asserted nonexistent per-declaration
`verified` rows after all commands had passed; corrected it to read the
listing's verification header and checked that header and both counts
against the existing evidence, without repeating the successful tests.

Raw logs remain untracked. `build/m8-t5n-library.log`: 36,155 bytes,
SHA-256 `ce184b9c903b3a52fca72f5f419475029f5d57a94e9f0c579aed5d3dcc66f2d1`.
`build/m8-t5n-acceptance/proofs.log`: 41,275 bytes,
SHA-256 `fced77db0e5c7233481f01d6423c937a410fd02832dc44b05fcaea41c6b31c39`.

## Reviewer-owned expectation and the gate

`tests/fixtures/review/M8-T5l/run.sh` reports only `Lists.lean` failing:
`admittedKinds: unreviewed name Lean.Parser.Tactic.contradiction in the library`.
Kind, Closure and Loop pass. M8-T5n explicitly assigns the update of
`M8-T5l/expected/admittedKinds.txt` to the reviewer's round. The builder
leaves it untouched. The single foreground gate on lane T failed on that exact expectation,
with 61 ok rows, one failure and three cancellations (Gradle, M4-T1e,
generated-code build). Wall 722.8 s, judged 2,786.7 of 2,400 CPU s; no cap
or wall limit ended a step. This is not a budget-only pass and was not
rerun. Full table and probe readings: `docs/notes/m8-t5n-gate.md`.
Implementation `fea7b3481` is ready for review; acceptance of the gate
remains pending the reviewer-owned update and a complete subsequent gate.
