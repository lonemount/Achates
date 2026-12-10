# M6-S1-f4 round-1 repair

> **Superseded in part by round 4** (`m6-s1-f4-round4-repair.md`, 2026-10-22): the wrapper no longer resolves the selected project
> itself, and no longer appends `-x`. This note records the round as it was.

Date: 2026-10-21. Lane S1: CPUs 12–15. Branch base for the repair:
`3a6f0c427` (`docs/reviews/M6-S1-f4.md`, round 1, F1). No gate ran on
this lane.

## F1 and the repair

`gradlew` used its own physical `APP_HOME` to decide whether to append the
prepared-checkout exclusion. Gradle instead chooses the build from its working
directory or from `-p`/`--project-dir`. Thus the checkout's wrapper added
`-x :frontend:cli:installDist` to the stand-in build used by
`scripts/prove-deep-verdict.sh`.

The wrapper now resolves the selected project directory physically and appends
`--no-configuration-cache -x :frontend:cli:installDist` only when both the
prepared root and the selected project are this checkout. A missing project
directory is left for Gradle to reject. Argument parsing stops at `--` and
covers `-p DIR`, `-p=DIR`, `--project-dir DIR`, and `--project-dir=DIR`.
The gate's own exclusion, R1, every build file, comparison, cap and budget are
unchanged. `docs/testing.md` section 7 now states this boundary directly.

The focused install self-test gained checks in both directions: another build
selected by the working directory or `--project-dir` is unchanged, while `-p`
selecting the prepared checkout from elsewhere retains the exclusion. No file
under `tests/fixtures/review/` was edited.

## Focused checks

All commands ran alone in the foreground.

| Command | Result | Wall s | CPU s |
|---|---:|---:|---:|
| `bash scripts/gate-install-test.sh` | PASS, 17/17 | 0.3 | — |
| `./gradlew -q -Pachates.t0=true :frontend:cli:test --tests 'achates.cli.MutationGateListingTest'` | PASS | 9.1 | — |
| `tests/fixtures/review/M6-S1-f4/run.sh` | PASS, 5/5 | 6.7 | — |
| `tests/fixtures/review/M6-S1-f4/run.sh --deep` | PASS, 5/5; whole prover 33/33 | 49.1 | — |

The new reviewer set was unedited. Its F1 route, its unset-variable control,
and guards 3a to 3c all passed.

## Every older review set that can reach the change

The census inspected every `tests/fixtures/review/*/run.sh` and the scripts it
calls. These eight older sets directly start this checkout's wrapper. Each ran
alone with the gate's prepared environment,
`ACHATES_INSTALL_READY_ROOT=<physical checkout>` and
`ACHATES_NO_REBUILD=1`. Other mentions are comments, probes not called by the
set, copies whose wrapper root differs, or `bin/achates` calls that cannot
rebuild in the prepared environment.

| Review set | Result | Wall s | Shell child CPU s |
|---|---:|---:|---:|
| M1-T2 | PASS | 7.364 | 19.070 |
| M1-T6 | PASS | 25.382 | 38.790 |
| M2-T1c | PASS | 5.881 | 13.131 |
| M2-T2a | PASS | 10.459 | 22.128 |
| M2-T2b | PASS | 25.335 | 44.193 |
| M3-T3b | PASS | 42.119 | 58.653 |
| M3-T12 | PASS | 72.778 | 34.218 |
| M5-t0warm | PASS | 4.832 | 3.712 |

No set exceeded the unchanged 60-CPU-second cap in these alone runs. The table
uses Bash `time`'s user plus system seconds for the command tree; it is a run
record, not a change to the gate's factor-based judgment.

Before the repair commit, decision M4-S3 item 11's exact foreground root
command passed quietly: W1.078 s, user 0.993 s, system 0.091 s. The explicit
`make t0` then passed every row: W12.1/180 s, C15.4/f1.69 = judged9.1/240 CPU
s, Q4/1. There was no `MutationNativeTraceTest` stop.
