# M8-T5q: native-reduction refusal diagnostics

Base: `36586939d` (`Merge M8-T5o`), checked on the first-parent line.
Scope: branch `M8-T5`'s `plan/M8-tasks.md`, M8-T5q; decision
"M8-T5b", round 8, item 79; `docs/promise/proof-templates.md` section 1
on that branch. No promise text changes.

`Refusal` retains the matched native-reduction component separately from
the subject and list. The existing predicate over parsed name components
now uses `find?` to retain its first match. Its membership and traversal
are unchanged. Formatting prints `<identifier> in nativeReductionNames
(the component <c>)`; the three allow-lists still print `<subject> outside
<list>`. The four lists and the census are unchanged.

Pinned Lean v4.34.1 sources inspected under
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`:

- `Init/Prelude.lean:5329`: `Syntax.getId` returns the parsed name, rather
  than the raw spelling. Quoted spelling therefore needs no new parsing.
- `Lean/Data/Name.lean:43–49`: `components` returns simple component names
  in left-to-right order. Retaining the first match reports the actual
  component even for qualified names, suffixes or several matching components.
- `Init/Data/List/Basic.lean:1617–1621`: `find?` returns `some` at the first
  element satisfying the predicate, and `none` only when none matches.

The new `#guard_msgs` block pins the full positioned diagnostic for all
four components, including a rooted quoted identifier, a suffixed name,
and a name with two matches. The strings are parsed, never elaborated.
Neither `ScanTest.lean` nor `tests/fixtures/review/M8-T5n/run.sh` at this
base contains the old-line expectation described in the task entry:
`rg -n 'outside nativeReductionNames'` on each returns no matches. The
review set is reviewer-owned; no fixture is edited. The reviewer should
check that set and pin the new line in its round, as item 79 requests.

Reproduction: `python3 docs/notes/m8-t5q/acceptance.py`. The driver refuses
an existing `build/m8-t5q/`, calls the existing snapshot preparation script
with this worktree's library and scripts, reads the three prover branches
and M8-T5's template document with git, and runs `make proofs`. It requires
twelve statements and witnesses and 24 verified declarations, then runs
the full proof pipeline on separate copies containing round 6's trace-only
`Probe6.lean` and the native step inserted into the real CRC proof
(`ProbeRB.lean`). Both must stop at the scan with the new diagnostic,
before step 5, without a trace or an olean for the probe. The Lean probes
perform no file or process IO.

## Acceptance (2026-10-27)

Implementation: `5c221e7c6`. `env -C lean lake build AchatesProof` exit 0,
66 jobs; `ScanTest` rebuilt in 14 s. The cold root Gradle command passed
before claim `e842dc80f`, with no M6-flake3 stop. Claim `make t0`: 7.1 s,
hook 5.5 s; implementation `make t0`: 8.3 s, hook 5.7 s; all green.

The driver pinned these heads (full hashes in `build/m8-t5q/revisions.json`):
M8-T3a `9d034924e`, M8-T3b `132a3b71e`, M8-T3c `c8f261e6e`, and M8-T5
`90f742679`. Its base `main` was `36586939d`.

| Command or scenario | Exit | Wall seconds | Result |
| --- | ---: | ---: | --- |
| snapshot preparation | 0 | 0.164 | worktree library/scripts; three prover branches and branch doc |
| snapshot `make proofs` | 0 | 18.476 | 39 files admitted; 12 statements, 12 witnesses; 24 verified, 0 refused |
| `Probe6.lean`, full pipeline | 1 | 7.065 | refused at step 2, before the suite build |
| `ProbeRB.lean`, full pipeline | 1 | 5.828 | refused at step 2, before the suite build |

The axiom audit passed (2894 declarations); the statement check passed
against all four templates. Both probes produced no trace, no step 5,
and no olean for the probe. Their decisive lines:

```text
scan_sources: REFUSED, lean/ProofRegression/Probe6.lean:6:36: Lean.ofReduceBool in nativeReductionNames (the component ofReduceBool)
scan_sources: REFUSED, lean/ProofRegression/ProbeRB.lean:28:29: Lean.ofReduceBool in nativeReductionNames (the component ofReduceBool)
```

Raw logs remain untracked under `build/m8-t5q/`:

| Log | Bytes | SHA-256 |
| --- | ---: | --- |
| `proofs.log` | 44206 | `f45010cc447d2e0fb317f837ec39d0a7e5bcb3f75e7a05c4c3cb283f614232a5` |
| `Probe6.log` | 34611 | `82b8c6126e3c63fc69fc85406e6753f620697a63e336ec20aa50e43b57c5f2d7` |
| `ProbeRB.log` | 34613 | `e78e089ea72ddef831457158a6f55d67ae4364c3ad2b45da5337f2333550d8e0` |

The one foreground `make gate` finished with all 174 step rows green
(103 ran, 71 memoized; all 150 review sets green, M8-T5n included), over
budget only: wall 1356.1 s, judged CPU 5034.7 of 2400 s. No cap or limit
ended a step. It counts under the project rule and is not rerun. The
unchanged table, probe readings, command, size and checksum of the raw
log are in [m8-t5q-gate.md](m8-t5q-gate.md).
