# M6-T2d: lane-T gate before round 4

Builder, 2026-10-20. F7 repair `13661b3ef` and round-4 request
`ef331794f` are committed. The person allowed round 4 after rejected
(three rounds), to the operator on 2026-10-20 about 05:20 -0700,
R10 (c), as supplied in the continuation instruction. The task stays
under Tasks in progress for the gate and that review.

## Merge and rule 5

Lane checks: nproc 4, cpuset `0,2,4,6`, CPU quota `400000 100000`.
No other timed command runs beside validation; the process listing
contained only this agent and its launchers.
`git merge-tree --write-tree --name-only HEAD main` exited 0 with
only tree `405cebb9897c8c2ad5e77c10edabd66d55039cb2`, no conflict.
Main `afb69cb3e2e0e56f2d2477accf0b1981d98aad25` merged cleanly.

Read `git diff main -- STATUS.md`: the additions are only this task's
builder/reviewer lines, its earlier gate tables and its closed human
entry. No line removed by main was restored, so nothing needs
removing. Other tasks and the header are main's. This reading is
recorded in its own commit before the gate. The required command
before that commit runs once in the foreground:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

Logs and the gate record follow in `m6-t2d-round4-lane-t/`.

The merge commit is `0528fb6e8`. The required foreground root command
passed, exit 0, W162.606 s, with no known native-trace stop
(`root-rule5.log`). Explicit T0 and the ordinary hook decide the
rule-5 record commit next.

Explicit T0 passed: W15.9 s, C13.0 CPU s, f1.00,
judged13.0/240 CPU s, Q4/1, every row ok, no limit end
(`t0-rule5.log`).

The rule-5 reading is committed as `d05a0e81c`. Its ordinary hook's
T0 passed: W6.0 s, C7.3 CPU s, f1.00, judged7.3/240 CPU s,
Q4/1, every row ok, no limit end (`rule5-commit.log`).

## Once-only foreground gate

Command: `make gate`, on
**`d05a0e81c106bb8ce657cfff8f1b16c122460bea`**, with main at
`afb69cb3e2e0e56f2d2477accf0b1981d98aad25`.
**PASS, exit 0, total ok**: all **130 check rows / 107 review sets ok**,
24 memoized. W646.0/1800 s, C1974.8 CPU s, f1.00,
judged **1974.8/2400 CPU s**, Q4/1. Wall exceeded the 600 s budget;
judged CPU stayed within its share. No red row, cap failure,
cancellation, wall-limit end or rerun.

- `JDK/Kotlin model closure (49 roots)`: ok, W1.3 s, C1.2 s;
  the fresh listing equals the committed bytes.
- Unchanged `review/M6-T2d`: **212 ok, 0 FAIL**, W21.1 s,
  C18.1 CPU s, f1.08, judged16.6 CPU s.
- Unchanged `review/M5-T2d`: **568 ok, 0 FAIL**, W4.6 s,
  C3.8 CPU s.
- Differential: 14,212 methods pass in 1,350 units, 2,809,751 rows,
  0 failures, 0 not modeled, 0 errors, 0 mismatches, 0 timeouts or
  crashes; 14,212 memoized.
- Evidence: 12,375 methods judged and passed, 0 pending or failures;
  all 1,932 expected results equal, none stale, differing or missing.

Full table: `m6-t2d-round4-lane-t/gate-table.txt`, copied verbatim
under this task's STATUS line. Full output: `gate.log.gz`; exit code:
`gate.exit`. `gate-preflight.txt` retains the tested commit, main,
clean tracked tree, resources (7 GiB, four-core quota), starting load
1.95. `gate-load.txt` records load during the run, at intervals of at most 53 s
(maximum observed 15.17), more often than the required 600 s;
`after-gate.txt` retains the later resources and load. The tier's own
probe readings are in the table. Nothing else timed ran beside it.
No known native-trace stop occurred.

The earlier module acceptance and two equal renders remain recorded
in `m6-t2d-round4.md`. This session changes records only; the task
stays in progress with gate green on lane T; round 4 next, following
the person's specific continuation instruction. The review request
keeps `status: requested` and all three earlier rounds. R3-N1, R3-N2
and the round-2 wording item stay architect notes.

After the final STATUS edit, the required foreground root Gradle command
passed, exit 0, W0.500 s, with no known native-trace stop
(`root-final.log`). Retained rounds 1 to 3 compare byte for byte with
the review body before this session. Explicit T0 and the ordinary hook
still decide the result commit; no STATUS or build-file edit follows
the successful root command.

Final explicit T0 passed, exit 0: W6.0 s, C7.4 CPU s, f1.00,
judged7.4/240 CPU s, Q4/1, every row ok, no limit end
(`t0-final.log`). The result commit runs the ordinary hook's T0.
