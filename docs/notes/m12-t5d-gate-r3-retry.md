# M12-T5d — qualifying gate for round 3 (2026-11-10)

Opened clean at `f346fac90`, branch M12-T5d, lane T, cores 0,2,4,6,
16 GB. Main `6fbdc3300` has no missing commit (`HEAD...main`: `200 0`),
so no merge. This session changes only status, review and evidence records.
The final source, goldens, fixtures, assumptions, comparisons, coverage,
limits and heartbeat settings are unchanged.

The operator explicitly authorized this retry: the previous gate's sole
failure, MutationDomainTest's `domain probe rows 52`, is one load-dependent
flake outside the task. Its row, diagnostic, owner and full table remain
in [the previous gate record](m12-t5d-gate-r3.md). The operator reports
three isolated forced reruns on unchanged image/source, each passing
(5 tests, zero failures), with no test, domain-probe or JDK change since
October 19. No repair was made here. The retry's domain suite passes all
five tests, zero failures/errors; all 44 Gradle Test tasks are EXECUTED or
NO-SOURCE. No MutationNativeTraceTest stop or M6-flake3 occurrence.

Both commands ran alone in the foreground, without command, environment,
worker, limit or option changes. A Python subprocess wrapper records
monotonic elapsed time and RUSAGE_CHILDREN user+system CPU. The gate waited
for host 1-minute load below 1 before starting; start/end loads 0.73 / 2.62.
Reproduce:

```sh
taskset -c 0,2,4,6 make proofs
taskset -c 0,2,4,6 make gate
```

| Command | Result | Wrapper wall / waited-child CPU s |
|---|---|---:|
| `make proofs` | Pass once; nine models match; 54 IR entries / 54 Tv theorems; axiom and statement audits pass; no stale products | 18.631986 / 28.995863 |
| `make gate` | All 202 check rows pass; aggregate CPU budget alone exceeded | 1299.463574 / 4819.697146 |

Gate accounting: wall 1298.3 s, CPU/judged 4783.9 s, factor 1.00,
Q=4/1, share 2400.0 s, budget 600 s, wall limit 1800 s. No failed,
cancelled, over-cap or wall-limit-stopped check. Gradle build passes
(759.2 s); generated code passes (646.7 s): 1738 packages, 764 recorded
passes and 974 built with no warning, every executable listing checked.
M12-T4 and M12-T5d both report zero failures. The gate's proofs row is
memoized; the standalone run above is fresh at this session's start.

This is a qualifying budget-only failure under CLAUDE.md and the brief;
no gate repeat. The complete table, including accounting and probe readings,
is appended under the round-2 response in
[the round-3 request](../reviews/M12-T5d.md). Every earlier review section
is preserved byte-for-byte, verified against the saved original (previous
body SHA-256 `0f3bac63564be0e94224f5b921429a0c64e29698e62c723e07b09116b26ea36a`).
The first line is now `status: requested (round 3)`; the current status entry
moves to Done this milestone. Reviewer approval remains pending.

Raw evidence remains under `build/m12-t5d-gate-r3-retry/`:

| Raw output | Bytes | SHA-256 |
|---|---:|---|
| `proofs.log` | 98,238 | `7ae9c2edaf3e305ae4077fe626c90621aab7404a5e5e21dd32a865a0daa8c67d` |
| `gate.log` | 3,942,582 | `05650d0511909bdc3c2ff02de6c5ecb9673c350f5c57da91e1be611d4c5e1c59` |

Exact commands, UTC times, all wrapper metrics, test-outcome evidence hashes
and the previous flake ruling are in
[m12-t5d-gate-r3-retry.json](m12-t5d-gate-r3-retry.json).
The ordinary commit hook runs t0 again; it is never bypassed.

Commit validation: explicit foreground `taskset -c 0,2,4,6 make t0` passes,
33.931326 wrapper wall / 38.329236 waited-child CPU s. Tier wall 33.3 s,
CPU/judged 36.9 of S=240.0 s, factor 1.00, wall limit 180 s; start load
0.36. No cold-Gradle cure or M6-flake3 stop. Raw `t0.log`: 2,578 bytes,
SHA-256 `4d1847b55cd7206602a3ff35a1372730d5cdf7e21e4a89e83e70ab220e06b0c5`.
The normal commit hook follows.
