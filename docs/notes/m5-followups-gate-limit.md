# M5-followups: the gate at its wall-clock limit, a second instance of M5-cpubudget-f1's finding

2026-10-09, architect, branch `M5-followups` at `c66cc3c4` (plan, `STATUS.md` and `docs/decisions.md` changed; no code, fixture or golden). One foreground `make gate`.

**Result: FAILED at the wall-clock limit, exit 2.** The last line, the supervisor's:

```
total FAILED, wall-clock limit wall=1807.7 limit=1800 C=unavailable f=unavailable Q=unavailable S=unavailable tier=gate
```

As in M5-T4's gate (`git show M5-T4:docs/notes/m5-t4-gate-limit.md`), **no table was printed**. This time no shell error was printed either. This is finding (2) of decision "M5-followups", and M5-cpubudget-f1 is its task. The gate was not rerun.

## Recovered table

Recovered as decision "M5-followups", item 5, says, from the background steps' directory that survived (`/tmp/tmp.jxVsmdbRc3`; ignored, not committed): `.name`, `.start`, `.done` (return code, microseconds), `.cpu` (milliseconds), `.hit`, and the queue's `q<n>.name`. A slot is the first 16 hex digits of the SHA-256 of the step's name; all 15 slots match. **These rows are recovered observations, not the tier's table.** The tier's CPU C, its factor and its verdict's numbers were not printed, and they cannot be rebuilt from these rows: C is the whole container's.

Start is the second at which the step started, counted from the first background step's start.

| Step (background) | Result | Wall s | CPU s | Start s |
|---|---|---:|---:|---:|
| lake build AchatesExec AchatesProof conformance | ok (0) | 75.3 | 59.0 | 0.0 |
| coverage rule (achates coverage) | ok (0) | 16.5 | 1.8 | 42.4 |
| licenses of the public fixtures (achates licenses check) | ok (0) | 29.4 | 4.3 | 42.6 |
| build of generated code | ok (0) | 454.7 | 72.2 | 553.2 |
| determinism check (extract, lean twice, cmp) | ok (0) | 457.2 | 39.0 | 553.9 |
| conformance --profile quick | ok (0) | 58.5 | 7.1 | 554.2 |
| review fixtures: M0-T5 | ok (0) | 230.0 | 23.5 | 554.5 |
| review fixtures: M5-t0warm | ok (0) | 259.3 | 3.2 | 613.1 |
| review fixtures: M4-T3b | ok (0) | 86.4 | 7.7 | 785.8 |
| golden IR and Lean of the fixtures | ok (0) | 30.6 | 4.4 | 872.4 |
| make check-roles | ok (0) | 0.5 | 0.1 | 872.7 |
| JDK model closure (35 roots) | ok (0) | 20.1 | 1.9 | 873.6 |
| near-miss quick (11 programs, all compilers) | ok (0) | 5.9 | 1.2 | 893.9 |
| diff --profile quick, fixtures + generated | ok (0) | 319.4 | 134.6 | 1,008.4 |
| **evidence --all** | **ended by the limit** (started, no `.done`) | about 467 | no reading | 1,328.0 |

- **Memoized** (a `.hit` marker; the log prints "memoized: passed before on this tree"): `gradle build` and 64 review sets: M0-T3b, M0-T4, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T6, M2-S1, M2-T1a, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T3a, M2-T3b, M2-T6a, M3-D2spike, M3-R2, M3-S1, M3-T11, M3-T12, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T3a, M3-T3b, M3-T3c, M3-T4a, M3-T6, M4, M4-F2, M4-F4, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T3a, M4-T4a, M4-T4b, M4-T6, M4-T8e, M5-F3a, M5-F4, M5-T1-f2, M5-T1a, M5-T2a, M5-T2b, M5-T2d, M5-T7b, M5-cpubudget, M5-diffmemo.
- **Every queued step was started or memoized.** No set was over its cap: the three sets that ran used 23.5, 3.2 and 7.7 CPU s, against 60.
- **Not reached:** the timed sets, M1-T4b and M3-T2, which run alone after the pool.
- **The foreground steps before the pool** printed no failure: install, fixtures lint, build and list, the forbidden keywords, the mutation runner's self-test, `make check-promise`. The pool stops at the first failure (`bg_report_failed`), and it ran on.
- The quick differential: 11,509 methods in 1,189 units, 11,509 pass, 2,368,665 rows, 0 mismatches, every comparison memoized.
- **Probe:** 29 readings, factor 1.00 to 1.16 (`probe.log`, column 5).
- **Host load** (`/proc/loadavg`, 1 minute): 12.9 just before the gate; 86.9, 74.8 and 74.5 at the three waits that followed; 65.7 after it. The container has 4 CPUs.

## The step that the limit ended

`evidence --all` started once the differential had ended. It ran for about 467 s, its time left of L (its `.limit`), and was ended at the limit. On record it takes 76 to 97 s of wall time and about 106 to 111 CPU s (`docs/runs/M5.md`).

Its output file is empty, because it prints only at its end, and no record holds its CPU at the limit. So **whether it was still making progress cannot be read from the records**. The rule needs exactly that reading, and TL3 of M5-cpubudget-f1 gives it. So this gate is **not** claimed to count under the "busy host" case. The merge gate must be green in any case.

That one result was then refreshed by its own command (`plan/M5-tasks.md`, "Every task": one result, never a whole tier). `bin/achates evidence --all` ran alone in the foreground on the same tree, while the host's 1-minute load was 66.8 falling to 41.9:
- exit 0, wall 245.0 s, CPU 113.6 s (user 101.1, sys 12.5);
- 1,690 evidence results equal to `tests/fixtures/expected/evidence`, 0 differ;
- 10,927 methods judged, 10,927 pass, 0 fail.

The branch changes none of evidence's inputs (fixtures, goldens, the CLI). `main`'s merge gates passed the same step.

Triage: copy this record to `docs/runs/M5.md`, marked recovered.
