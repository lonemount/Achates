# M8-S1: the gate on lane S1 (2026-10-29)

`make gate` on branch `M8-S1` at `bf5f37b37` (the hand-off's commit; `main` `e4f1215e9` is its base), lane S1 (cores 12–15), nothing timed beside it; started 20:06:14 UTC, ended 20:24:56 UTC; the host's 1-minute load rose from 0.2 at the start to 14.5 at 20:16 (other lanes' work), the probe's factor 1.68 to 2.31.

**Verdict line:** `total FAILED, over budget wall=1120.4 budget=600 limit=1800.0 C=4157.7 f=1.68 judged=2474.8 Q=4/1 S=2400.0 (wall over the budget)`.

**Reading (CLAUDE.md's rule):** failed only over its budget. All 190 rows `ok` (90 memoized: passed before on this tree); no set over its cap; nothing ended by the wall-clock limit (no `OVER LIMIT`, no cancelled step); `gradle build` ok at 1,025.8 s wall (`44 Test tasks: 42 executed, 2 no-source`); `proofs` memoized; `make check-promise` ok. The longest rows: `gradle build` 1,025.8 s; `diff --profile quick, fixtures + generated` 137.0 s; `review fixtures: M6-T2a` 113.5 s; `review fixtures: M6-T4e` 103.3 s (ok; its open flake entry stays as it is); `review fixtures: M6-T6` 97.2 s; `mutation runner self-test` 93.0 s. The run counts and is not rerun; the merge gate (`ops/finish`) runs every step again.

**The log:** `build/s1/gate.log` of that session, 1592881 bytes, sha256 d288c7579f016e21… (not committed); the command above makes it again.
