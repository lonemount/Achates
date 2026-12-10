# M12-T5c: expected refusals without exported declarations

2026-11-04, builder-trusted, lane S1 (cores 12–15), 16 GB, no budget.
Clean starting tree: `9ee8708d2`; acceptance remains `8ffdfe94b` and the
suite's regenerated products remain `9ee8708d2`.

The only source changes replace `theorem <name>` with `example` in
`lean/AchatesProof/Tv/Tests.lean` for these three refusal tests:

- `IncompleteConstructorBoundaryFoundation.incomplete_constructor_is_refused`
- `MissingResultOriginFoundation.missing_result_origin_is_refused`
- `StaleConstructorResultFoundation.stale_constructor_result_is_refused`

Their binders, propositions, tactic bodies and expected forward/backward
messages are byte-for-byte unchanged. The refusal still has to occur with
the same message; no erroneous theorem is exported into the environment.
All 114 message guards are preserved. No audit, allowlist, fixture or other
test changes.

## Inspected Lean behavior and search

The Lean reference's [message-guard documentation](https://lean-lang.org/doc/reference/latest/Interacting-with-Lean/)
explains that `#guard_msgs` elaborates its command and compares the emitted
messages with the preceding docstring. It does not promise to roll back
that command's declarations.

The pinned v4.34.1 source confirms the relevant distinction:
`src/lean/Lean/Elab/GuardMsgs.lean`, `runAndCollectMessages`, calls
`elabCommandTopLevel` and collects its diagnostics;
`src/lean/Lean/Elab/MutualDef.lean:1195`, `elabMutualDef`, elaborates examples
inside `withoutModifyingEnv`. Thus the same failed proof can be checked
without leaving a declaration whose proof uses `sorryAx`.

Searched all `lean/AchatesProof/Tv/**` and the rest of `lean/AchatesProof/**`
for guarded named declarations and occurrences of `sorry`, `sorryAx` and
`axiom`, inspecting the source matches and the prover's complete listing
(`build/proofs/listing.txt`). Its only `sorryAx` dependencies were the
three names above. The other guarded theorem is
`AchatesProof.TemplateChecks.wrong_hash` (`TemplateChecks.lean:105`):
its proof is `True.intro`, and its expected error rejects an invalid
template attribute. It has no `sorryAx` dependency and is unchanged.
ScanTest's quoted source snippets are scanner input, not declarations
added to the library. No further repair was indicated.

## Validation

Full Tv.Tests and then `make proofs` run once each, in the foreground,
alone on the lane, through `scripts/lake.sh`. Logs and timing records are
under `build/m12-t5c-axiom-audit/`.
The first attempt to invoke a timing wrapper found `/usr/bin/time` absent
before starting Lean; the actual build uses Python's `subprocess.run`,
`time.monotonic` and `resource.getrusage(RUSAGE_CHILDREN)` for the record.

```sh
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.Tests
taskset -c 12-15 make proofs
```

| Run | Result | Wall seconds | CPU seconds | Peak child KiB |
|---|---|---:|---:|---:|
| Full Tv.Tests | pass, 154 jobs | 239.347167 | 393.091206 | 4,255,876 |
| make proofs | pass, all nine steps | 69.854090 | 89.229812 | 3,943,552 |

Tv.Tests reports the same four unused-variable warnings (`t2`/`t3` at
12459, 12511, 12609 and 12641). Every message guard matches. AchatesProof
builds 209 jobs, ProofRegression 219; all nine model products match the
emitter. The new complete listing contains none of the three removed
theorem names and no `sorryAx` dependency. The unchanged audit reports
15,466 declarations audited, 9,470 using standard axioms, then
`audit-axioms: ok`. The statement check reports 12 statements, 12 witnesses,
four templates, 54 IR entries and 54 Sem.tv theorems; `proofs: ok`.

PopTricks passes in the normal build; no isolated build or proofs rerun
was needed. Host one-minute load was 1.57 before proofs and 1.79 after.
No outside failure or M6-flake3 occurrence.

Evidence below is untracked; reproduction uses the two commands above.

| File under build/m12-t5c-axiom-audit/ | Bytes | SHA-256 |
|---|---:|---|
| tv-tests.log | 1,434 | c5a7ff9ce0ef228f388680068ff092545636463bbcb7134fa331da73fef7ca2b |
| tv-tests.time.json | 113 | 2b871a27d42e2a288474153dbb5325ebab01508bd92bb6e1dd8fa1f267493779 |
| make-proofs.log | 44,312 | b5f730daa0656ed18ee1a2f8fbd3b2581a87287d370739971a0bb2c53f95e5e3 |
| make-proofs.time.json | 203 | ae48ca96e03cb436eff4e855ef1963f0b7c2ce1d33da224c96baa3179294767f |

Explicit `taskset -c 12-15 make t0` passes: 23.9 s wall, C=29.4 s,
factor=1.71, judged=17.2/240.0 CPU s; every row is ok. No cold Gradle
limit, real test failure or MutationNativeTraceTest stop. Its log is
`build/m12-t5c-axiom-audit/t0.log`. The normal commit hook runs t0 again.

The brief routes the stage to the reviewer when proofs passes; acceptance
and the earlier isolated review sweep remain recorded at their original
commits. This repair does not repeat either sweep or run a gate.
