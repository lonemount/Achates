# M6-S1-f4 round-2 repair

> **Superseded in part by round 4** (`m6-s1-f4-round4-repair.md`, 2026-10-22): the wrapper no longer resolves the selected project
> itself, and no longer appends `-x`. This note records the round as it was.

Date: 2026-10-21. Lane S2: CPUs 16–19. Branch base for the repair:
`c862aa741` (`docs/reviews/M6-S1-f4.md`, round 2, F2). No gate ran on
this lane.

## F2 and the repair

The wrapper read Gradle's spaced and equals forms of the project-directory
option, but not its attached short-option form, `-p<dir>`. It therefore kept
the working directory as the selected project. From the checkout,
`-p<stand-in>` incorrectly got the checkout's `installDist` exclusion and
failed at configuration; from elsewhere, `-p<checkout>` failed to get the
exclusion and planned a second writer of the prepared install.

The wrapper now handles the attached form with
`-p?*) achates_project_dir=${achates_arg#-p} ;;`. The arm follows the existing
`-p=*` arm, so `-p=<dir>` continues to select `<dir>`, not `=<dir>`. The
focused install self-test has one case in each direction. No review set,
comparison, build file, budget, cap or gate command changed.

## Focused checks

All commands ran alone in the foreground.

| Command | Result | Wall s | Shell user + sys s |
|---|---:|---:|---:|
| `bash scripts/gate-install-test.sh` | PASS, 19/19 | 0.7 | — |
| `tests/fixtures/review/M6-S1-f4/run.sh` | PASS, 9/9 | 18.337 | 15.485 |
| `tests/fixtures/review/M6-S1-f4/run.sh --deep` | PASS, 9/9; whole prover | 56.098 | 116.569 |

The reviewer's set was not edited. Its F1 route, controls and guards remain
green, and round 2's checks 4a and 4b now pass.

## Every older review set that can reach the change

The reach census is unchanged from the round-1 repair. These eight older sets
directly start this checkout's wrapper. Each ran alone with the gate's prepared
environment, `ACHATES_INSTALL_READY_ROOT=<physical checkout>` and
`ACHATES_NO_REBUILD=1`.

| Review set | Result | Wall s | Shell user + sys s |
|---|---:|---:|---:|
| M1-T2 | PASS | 7.262 | 19.073 |
| M1-T6 | PASS | 21.409 | 35.147 |
| M2-T1c | PASS | 5.482 | 12.718 |
| M2-T2a | PASS | 10.142 | 21.734 |
| M2-T2b | PASS | 25.525 | 45.096 |
| M3-T3b | PASS | 44.508 | 61.937 |
| M3-T12 | PASS | 60.332 | 36.011 |
| M5-t0warm | PASS | 5.133 | 4.012 |

The CPU column is Bash `time`'s user plus system seconds for the command tree;
these direct alone runs do not perform the gate's factor-based cap judgment.

Before the repair commit, decision M4-S3 item 11's exact foreground root
command passed quietly: W1.137 s, user 1.095 s, system 0.081 s. There was no
`MutationNativeTraceTest` stop.
