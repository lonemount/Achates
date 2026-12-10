# M12-T5b main sync — 2026-11-01

The tree was clean on `M12-T5b` at `d2b7c7cc7`. On lane S1 (cores
12–15, 16 GB, nothing timed), `git merge main` merged `e3586e1a9`
(M12-T6a and M12-T6b included) without conflict as `216f905ed`.

Foreground command:

```sh
scripts/proof-models.sh --check > build/m12-t5b-main-proof-models-check.log 2>&1
```

Exit **1**, only eight stale prover-owned products:

- `lean/ProofRegression/Models/java/tricky/AlgoAdler/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/AlgoCrcStep/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/AlgoGcdIter/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/AlgoNestedLoops/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/AlgoPopCount/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/AlgoPrecondition/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/AlgoWrapSum/Tv.lean`
- `lean/ProofRegression/Models/java/tricky/RecursionGcd/Tv.lean`

Every diagnostic says the file differs from the current emitter. The
shown differences include the translation-validation stage and coverage
headers. No product was edited or regenerated
in place. Owner: **prover** for these products. The hook stop below prevented the
routing commit; no next-owner marker was committed.

Script inspection: `scripts/proof-models.sh:24` includes `Ir` and `Tv` in
its five product modules; `:128–154` checks every suite directory,
regenerates into a temporary directory under `build/`, compares each
module, and returns 1 for stale products. Exit 2 is an operational error.
This check returned only the eight `Tv.lean differs` diagnostics, with no
missing file, golden, SOURCE, import, or command error.

Raw log (untracked): **3,064 bytes**, SHA-256
`3a7def1708d6e5b130f09c8c5af37594f49b740835f8e721830a4891189379e2`.

First foreground `make t0 > build/m12-t5b-main-t0.log 2>&1`: exit 2,
wall limit only, 180.1 s wall / 180 s limit, 601.5 CPU s, f=1.70,
352.0/240 judged CPU s, host load 4.72. Reached rows:

| Step | Result | Seconds |
| --- | --- | ---: |
| lake preflight | ok | 0.0 |
| lake callers | ok | 1.4 |
| content hash | ok | 1.8 |
| Gradle tests | OVER LIMIT | 172.4 |
| lake build AchatesExec | ok | 0.1 |

No named test/assertion failure or MutationNativeTraceTest stop in the
output; no M6-flake3 occurrence claimed. CLAUDE.md's explicit t0-limit
rule requires waiting for low 1-minute load and retrying unchanged.
Unchanged retry began after the 1-minute load fell to **1.32**:

```sh
make t0 > build/m12-t5b-main-t0-retry.log 2>&1
```

Exit 2, wall limit only again: 180.4 s wall, 299.5 CPU s, f=1.71,
175.0/240 judged CPU s, final host load 1.76. The same reached rows
were otherwise ok (Gradle OVER LIMIT at 172.7 s). No named test failure
or M6-flake3 evidence. The local daemon's two build failures say only
`Build cancelled while executing task ':frontend:cli:test'`.
Retry log: **3,547 bytes**, SHA-256
`febb50ff0ebc34caae6e2ca500c18e57dfe8b4fc53d1707281529bd67eb1048d`.

The normal commit hook is the next unchanged t0 attempt at low load;
the commit requires its passing result. Hook output:
`build/m12-t5b-main-commit.log`. No hook bypass, budget, share, limit,
fixture or product change.
Raw t0 log: **3,789 bytes**, SHA-256
`6a9c72dbb914f319ca58e15032e02d431d343e3ca335fded3d27ce02c940b2b3`.
No gate or review request in this short continuation.


## Commit hook stop

The normal commit attempt (no bypass) began at load **0.51**:

```sh
git commit -m 'M12: tv: sync main and record stale proof products (prover next)' > build/m12-t5b-main-commit.log 2>&1
```

Exit **1**, commit refused by its normal `make t0` hook. Wall limit again:
180.3 s wall, 299.3 CPU s, f=1.70, 175.6/240 judged CPU s, final host
load 1.31. Reached rows:

| Step | Result | Seconds |
| --- | --- | ---: |
| lake preflight | ok | 0.0 |
| lake callers | ok | 1.4 |
| content hash | ok | 1.8 |
| Gradle tests | OVER LIMIT | 172.7 |
| lake build AchatesExec | ok | 0.1 |

**Outside-task owner: builder**, untrusted CLI test execution/t0 tooling;
cause not established. No named assertion or MutationNativeTraceTest-only
stop appears, so no M6-flake3 occurrence is claimed. Stopped under the
person's explicit outside-task hook rule; no further retry or commit
attempt. The normal hook was never bypassed.

Raw hook log: **3,741 bytes**, SHA-256
`f9a77c5d06d6bbc9dbb1d312d5fcd73737908f483ba8e5662e6be33a96e74835`.

Final state: merge `216f905ed` committed; `STATUS.md` and this note staged
but uncommitted because the hook refused. All eight stale products
untouched. No routing commit, next-owner marker, gate or review request.
