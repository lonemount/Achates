# C2-T1o: separate generated `sem-diff` and `tv` rows

Builder, 2026-11-19, branch `C2-T1o`, lane S2 (cores 16 to 19), 16 GB. The lane-T `make gate` is deliberately left to the task's later gate session. No cost comparison was made; the per-unit time and memory fields below are required row output.

## Rows and commands

The former combined row is now two rows after near-miss, in this order:

```text
bash scripts/generated-tv-sem.sh sem-diff
bash scripts/generated-tv-sem.sh tv
```

The deep tier calls those exact commands. `DEEP_GENERATED_TV=later` changes only the second row to `LATER`; unset or empty keeps both, and another value exits 2 before the gate portion. `DEEP_GENERATOR=later` skips both as `LATER`; an affected route that did not run the generator skips both as `AFFECTED`.

For C2-T1l, the tier is `DEEP_MUTATION=later DEEP_GENERATED_TV=later JOBS=6 make deep`; its generated semantic row therefore runs `bash scripts/generated-tv-sem.sh sem-diff`. The next line runs `bash scripts/generated-tv-sem.sh tv` on that same generator state, with the `JOBS` value C2-T1m item 2 (b) derives from C2-T1n's peak measurement.

Each command reads the seed, count and chunk in `build/gen-step` and every exact saved unit, IR and manifest. The semantic worker only runs `achates diff --sem`; the validation worker only builds `Types Consts Funs Ir Tv`, validates, lists and audits. Each has its own pass memo namespace under the unchanged dependency hash inputs. A failed or interrupted unit is not memoized. The default report roots are separate, so the `tv` row cannot clear the semantic results.

The first output line gives the unit, compared-method and document-method counts. Each finished worker writes a tab-separated line immediately: unit, result, wall seconds, CPU seconds and aggregate peak RSS in KiB for that worker's process tree. Bash's `time` keyword provides wall and CPU; the wrapper samples only that worker and its descendants for RSS. An initial acceptance run exposed a children-file read that sampled the wrapper alone; the final code and runs use the repaired descendant walk.

## Count-50 acceptance

The generator command was:

```text
bash scripts/gen-step.sh --count 50 --seed 20261119
```

It exited 0: 8,633 of 8,633 methods passed in six units, 1,726,215 rows, zero mismatches, timeouts, crashes, errors or stopped batches. The saved packages hold 1,503, 1,508, 1,503, 1,508, 1,553 and 1,558 document methods (ECJ c0000/c0001, javac c0000/c0001, kotlinc c0000/c0001); every longest call cycle is 2.

`bash scripts/generated-tv-sem.sh sem-diff` exited 0. Its standard summary repeats 8,633 passes, 1,726,215 rows and zero mismatches/errors. All six unit result files were written. In the final non-memoized run, unit wall time was 12.680 to 13.104 s, CPU 14.92 to 15.75 s and peak RSS 844,504 to 981,120 KiB.

`bash scripts/generated-tv-sem.sh tv` exited 1, classified as the already recorded validation-automation capacity, the result the branch's `main` library gives before C2-T1n:

| Unit | Document methods | Result phase | Wall s | CPU s | Peak RSS KiB |
|---|---:|---|---:|---:|---:|
| `gen/ecj/s20261119/c0000` | 1,503 | `lake build Types Consts Funs Ir Tv` | 1,865.562 | 1,879.17 | 133,988 |
| `gen/ecj/s20261119/c0001` | 1,508 | same | 1,867.023 | 1,875.68 | 144,160 |
| `gen/javac/s20261119/c0000` | 1,503 | same | 1,861.039 | 1,876.33 | 137,524 |
| `gen/javac/s20261119/c0001` | 1,508 | same | 1,951.565 | 1,969.95 | 142,136 |
| `gen/kotlinc/s20261119/c0000` | 1,553 | same | 1,957.729 | 1,955.86 | 136,024 |
| `gen/kotlinc/s20261119/c0001` | 1,558 | same | 1,968.917 | 1,962.29 | 142,220 |

Every package log begins its decided errors with deterministic `timeout at whnf`, maximum heartbeats 200,000, and ends at the unchanged 100-error cap. The summary is six packages, zero accepted methods/theorems reached, six failures, zero memoized. This is no Java/IR semantic discrepancy and changes no heartbeat, timeout, count, comparison or result rule. Owner: C2-T1n (`builder-trusted`), already planned by decision "C2-T1m".

## Tests and impact

- `bash scripts/generated-tv-sem.sh --self-test`: all cases pass. It checks a pass memo and a retried failure for each row; a `tv` run never calls semantic diff; every semantic result remains when every `tv` unit fails and when the `tv` row is stopped; an earlier `tv` pass survives the stop; progress and scope headings are present.
- `bash -n scripts/generated-tv-sem.sh scripts/gate.sh`: pass.
- `bash scripts/gate.sh --self-test`: all 27 generated-row route assertions pass (whole, affected without a generator unit, affected with one; unset/empty/later/invalid values and row order), and its generated-row script assertion passes. The whole self-test exits 1 on one unchanged proof-source stand-in assertion outside this task: `lake: REFUSED, the statement lister's imports do not resolve on its search path: /cache/elan/toolchains/leanprover--lean4---v4.34.1/lib/lean/Init.olean`; then `audit-axioms: no header line`; then `self-test FAIL: check_statements.lean keeps the module in two private declarations of one user name, and audit-axioms.sh accepts the two distinct records`. C2-T1c recorded the same proof-source diagnostic class; no trusted proof path is changed here.
- The first `make t0` after the script change reached its 180 s limit in the Gradle step with no reported test failure. The unchanged T0 Gradle/install command from `scripts/gate.sh` exited 0 in the foreground; the next `make t0` exited 0 (`wall=14.2`, judged 10.5/240 CPU s). The checkpoint commit's hook also passed.

Impact command:

```text
rg -l 'generated-tv-sem|tier_deep|DEEP_GENERATOR|generated programs' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools
```

It selected `M2-T1d`, `M2-T2a`, `M3-T13a`, `M3-T4a` and `M6-S1-f4`. Every `run.sh .` and `run.sh --deep .` exited 0. Shallow wall seconds were respectively 16, 12, 58, 57 and 36; deep wall seconds 52, 25, 208, 232 and 115. No review set is red.

