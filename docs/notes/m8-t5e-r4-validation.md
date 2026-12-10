# M8-T5e: round-4 validation

Builder-trusted, 2026-10-26, branch `M8-T5e` from `5149701e1`, repairing
reviewer round 3 on `8d2eec471`. The person allowed round 4 on 2026-10-26
about 08:32 -0700. Scope: `M8-T5:plan/M8-tasks.md`, M8-T5e “A fourth
round”; decision `M8-T5b`, round 3, item 27; binding step 5 as amended.
Implementation/API inspection: `docs/notes/m8-t5e.md`, “Repair after
reviewer round 3”.

The only production changes are recursion-record reach roots and the
matcher-registry exception to the name test; matchers are still traversed.
No schema bytes, fingerprints or fixtures changed. Module tests pin
actual shared matcher use across an import, admission in both directions
with exact schema types and witnesses, the fuel sibling refusal at the
model's own `_f`, the partial-fixpoint sibling refusal at `even.mutual`,
and a binder whose first component is `_root_`. The round-3 object
setter/getter cases remain.

## Acceptance before the gate

All commands ran in the foreground; logs are under `build/m8-t5e-r4/`.

| Command | Result | Wall seconds |
|---|---|---:|
| `env -C lean lake build AchatesProof` | exit 0; all module tests pass | 0.936 |
| `tests/fixtures/review/M8-T5e/run.sh` | exit 0 | 5.461 |
| `make proofs` | exit 0 | 24.535 |
| `bash scripts/check-proof-statements.sh` | exit 0 | 0.009 |
| `bash scripts/exec-keywords.sh` | exit 0 | < 0.1 |

The reviewer set builds Controls, F4Objects and F5Shared, and refuses
F1Exn, F1Inv, F2Fn, F2Spec, F3Exn and F3Inv inside their attack commands.
`make proofs` audits 1,329 declarations: 771 with standard axioms,
21 with native dependencies listed separately. The checkout has no
prover statements; the combined snapshot below exercises all three branches.

The first module build found only a mismatched expected message in the
new qualified `_root_` binder test: the existing diagnostic names the
reserved root, not the full binder. Corrected the new expectation to the
actual specified diagnostic; no production rule changed for that check.

## Three-prover snapshot

Reconstructed inside this worktree at `build/m8-t5e-r4-snapshot`, using:

- `main`: `3866b1d33a622459b6f3d02f046ebc3d771ec829`
- `M8-T3a`: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`
- `M8-T3b`: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`
- `M8-T3c`: `c8f261e6e0f015c04062986ab9e5f57be85f9889`
- `M8-T5`: `f06138d54462f98fbe0a4d6f35c876ea7acc612a`

Reproduction: `git archive <main ref> lean scripts docs/promise Makefile`
into that directory; overlay each prover's `git archive <ref>
lean/ProofRegression`; replace `lean/AchatesProof/` with this worktree's
library, copy `lean/.lake` as a build cache, and write the recorded M8-T5
commit's `docs/promise/proof-templates.md` there. Commands below run there,
with Lake commands in its `lean/`. Enumerate the library and suite modules
as `scripts/proofs.sh` does. The exact driver is
`build/m8-t5e-r4-snapshot.py` (checksum recorded with the raw evidence).

| Command | Result | Wall seconds |
|---|---|---:|
| `lake build AchatesProof ProofRegression` | exit 0 | 4.862 |
| `bash scripts/check-proof-statements.sh --doc docs/promise/proof-templates.md` | exit 0 | 3.770 |
| `lake env lean --run ../scripts/print_axioms.lean <all library and suite modules>` | exit 0 | 26.521 |
| `bash scripts/audit-axioms.sh <snapshot-axioms.log>` | exit 0 | 0.002 |

**No refusal on M8-T3a, M8-T3b or M8-T3c.** The statement check passes
12 statements and 12 witnesses; the audit passes 1,538 declarations,
948 with standard axioms and 24 with native dependencies separately.

## Gate

One foreground `make gate`, lane T, affinity `0,2,4,6`,
`cpu.max = 400000 100000`. No allocation, budget, share, limit, probe
setting or input count is changed. No other test command runs beside it.
Raw log and synchronous invocation metadata: `build/m8-t5e-r4/gate.log`
and `gate.json`.

This note and STATUS supply the T1 accounting for operator/triage to
record in `docs/runs/M8.md`, outside the builder-trusted allowlist.

**Accepted over budget only; no rerun.** Started **2026-10-26T15:38:05.484037+00:00**,
finished **2026-10-26T15:52:30.834549+00:00**, outer `make` exit **2**.
All **170 step rows ok**, **146 reviewer sets**, **65 memoized**;
no set over its cap, cancellation or wall-clock limit stop. Gradle reports
**44 Test tasks: 42 executed, 2 no-source**. `proofs`, M8-T1b,
M8-T5e and all 1,638 generated packages pass (130 recorded, 1,508 built).
No M6-flake3 occurrence.

Gate wall **864.2 s**, CPU **3233.9 s**, lowest probe factor **1.00**,
judged CPU **3233.9 s**, four-core share **2400.0 s**; wall limit
**1800.0 s**. The failure is total budget only and counts under
CLAUDE.md / AGENTS.md and the authorized fourth-round entry.
Wrapper wall is **865.350 s** including outer setup.
Probe factors range **1.00–1.15**.
Host load before: `0.85 1.11 0.61 2/1149 1579`; after: `6.41 7.99 5.70 1/1132 436050`.
Sampled one-minute host load reached 12.36 while workers continued
completing tests. Allocation and all cost settings stayed unchanged.
The complete table, accounting, probe readings and deciding total are in
`docs/reviews/M8-T5e.md`, “Round 4 (builder-trusted, 2026-10-26): requested”.


## Raw evidence (not committed)

Logs remain under `build/`. Reproduce with the commands above and the
recorded refs; the logs themselves are not committed. The gate log is
larger than 1 MB; its complete deciding table is committed in the review
request. The snapshot driver extracts only into `build/` and invokes all
commands synchronously, without creating a worktree or changing branches.

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5e-r4/acceptance.json` | 331 | `ee964bdf3bfd028667e6030fe7de71278526e709d2d6a09b1f95fdb6d4b1fc52` |
| `build/m8-t5e-r4/gate-table.txt` | 18986 | `e5d5de43c3f0212b9be9a5f18eda9ee3158bd073906f55b16dabc52b73230e25` |
| `build/m8-t5e-r4/gate.json` | 350 | `599ccb59fdcaff702b89b3c7093d13adba2254a9bf7bea9a88dd966423a5f194` |
| `build/m8-t5e-r4/gate.log` | 1643314 | `34f5e139d769057d20ea64837b3138df522a047407cb094e2fbfc3307bc0efa7` |
| `build/m8-t5e-r4/library.log` | 33320 | `d9ff84729d400b1e384540e23a9f22dd929cbdf2f75416f4d410c670f62eae35` |
| `build/m8-t5e-r4/library.time` | 35 | `3848220cab343d7594d4042eb40109eccb0d8517a1371d4487ee31d453d408a0` |
| `build/m8-t5e-r4/load-samples.jsonl` | 186 | `1c10fb8ab5d0b57221f9515019174494bb72234f0a1e0a1c34678b0e14794863` |
| `build/m8-t5e-r4/proofs.log` | 35704 | `e2e2d6d6eb686dfa2d67007e0088341fcfcc850123cf542f38b090c564711ede` |
| `build/m8-t5e-r4/review.log` | 18 | `024525d5c5453988e0d9f477f167d8638b9e2bcf4bcd4dfcb3e3db41ad98272d` |
| `build/m8-t5e-r4/statements.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5e-r4-snapshot/build/m8-t5e-r4/audit.log` | 2662 | `c650e03933b7e52a992f8cdc4e914be77297ee71f5e6c5dab690c8cdde22f21e` |
| `build/m8-t5e-r4-snapshot/build/m8-t5e-r4/axioms.log` | 104380 | `9787008aecaf6137fc38a77f90af1c8a97744ab320c713409ee3a0eadbad6a12` |
| `build/m8-t5e-r4-snapshot/build/m8-t5e-r4/build.log` | 36810 | `844f9c96554aab04b3301d0ff13fb10dd1276188c01468f8aa0951edaf1da094` |
| `build/m8-t5e-r4-snapshot/build/m8-t5e-r4/refs.json` | 280 | `94721132c3a6721213badd6547e22671f0432967ad003152603033347a4e46ea` |
| `build/m8-t5e-r4-snapshot/build/m8-t5e-r4/results.json` | 4521 | `98d1e213adfa85ebfc1bb7d361e6547f6fba0bf36ab848870721322b9bfab23f` |
| `build/m8-t5e-r4-snapshot/build/m8-t5e-r4/statements.log` | 81 | `30189466b2990240bac3e77de04a66a6d77c6be6b10a5ba94ba79e7a60be7290` |
| `build/m8-t5e-r4-snapshot.py` | 2171 | `aed1548d6635906a6f2f66908123f914ee150f9e9e8b126fe5069cb3056e303f` |
| `build/proofs/axioms.txt` | 74490 | `3cab319ad7a72365cf288cab37c125273ebb3eb74bf7eb91bf69e968793a7e8f` |
| `build/m8-t5e-r4/t0.log` | 2170 | `2294b9361dcb2f645fd9491c2cd19c348d18743731cc0d2be0e731293a68bb66` |
| `build/m8-t5e-r4/t0.json` | 164 | `3ba79c5f52419ba4e03a5e8ebcd18485e4ff3eb3d0a37fe4a81bde4b88c2bc71` |

## Final commit check

Final explicit `make t0` exits 0, wrapper wall 9.220 s.

```text
total ok wall=8.6 budget=60 limit=180.0 C=10.7 f=1.00 judged=10.7 Q=4/1 S=240.0
```

The commit runs the unchanged pre-commit hook, including its own `make t0`;
no hook is bypassed.
