# M6-T2d: lane-T gate before round 3

Builder, 2026-10-20. The round-2 F5/F6 repair `4b4bbba13` and final
round-3 request `bcbfcfd6d` are committed. The task stays under Tasks in
progress, following the person's specific continuation instruction;
round 3 is next, the last.

## Merge and rule 5

Lane checks: nproc 4, cpuset `0,2,4,6`, CPU quota four cores. No other
timed command runs beside this session's validation. The process listing
before validation contained only this agent and its launchers.
`git merge-tree --write-tree HEAD main` exited 0, with no conflict.
Main's `fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041` merged as
`e273907387d0e5cf7ee81b64648ddb989e1f2d02`, without hand resolution.

Read `git diff main -- STATUS.md`: only this task's builder/reviewer
lines and its previous gate table are added. No line removed by main
was restored, so nothing needs removing. The header and other tasks'
sections are main's. This reading is recorded in its own commit before
the gate. The required foreground command before that commit is:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

The required root command passed, exit 0, W161.655 s, with no known
native trace stop. Log: `m6-t2d-round3-lane-t/root-rule5.log`.
The ordinary hook's T0 decides the commit. Gate results follow after
that separate rule-5 commit.

Explicit T0 passed: W8.0 s, C9.8 CPU s, f1.00, judged9.8/240 CPU s,
Q4/1, every row ok, no limit end (`t0-rule5.log`). The ordinary commit
hook's T0 passed: W6.1 s, C7.5 CPU s, f1.00, judged7.5/240 CPU s,
Q4/1, every row ok, no limit end (`rule5-commit.log`). The rule-5
reading is committed as `7069ebb6a`.

## Once-only foreground gate

Command: `make gate`, on
**`7069ebb6a79a05769ec0021d6ec7137ef1e8fd1c`**,
with main at `fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041`.
**PASS, exit 0, total ok**: all **128 check rows / 105 review sets ok**,
18 memoized. W623.5/1800 s, C2031.8 CPU s, f1.00,
judged **2031.8/2400 CPU s**, Q4/1. Wall exceeded the 600 s budget;
judged CPU stayed within its share. No red row, cap failure,
cancellation, wall-limit end or rerun.

- `JDK/Kotlin model closure (49 roots)`: ok, W1.2 s, C1.2 s. The fresh
  listing equals `docs/jdk-model-closure.txt` byte for byte.
- `review/M6-T2d`: **200 ok, 0 FAIL**, W18.2 s, C17.5 CPU s, f1.16,
  judged15.0 CPU s.
- `review/M5-T2d`: **568 ok, 0 FAIL**, W4.2 s, C3.9 CPU s.
- Differential: 14,212 methods pass in 1,350 units, 2,809,751 rows,
  0 failures, 0 not modeled, 0 errors, 0 mismatches, 0 timeouts or
  crashes; 14,212 memoized.
- Evidence: 12,362 methods judged and passed, 0 pending, 0 failures;
  1,922 expected results equal, 0 stale, differing or missing.

The complete table is `m6-t2d-round3-lane-t/gate-table.txt`, copied
verbatim under this task's STATUS line. Full output:
`m6-t2d-round3-lane-t/gate.log.gz`; exit code: `gate.exit`.
`gate-preflight.txt` retains the tested head, main, clean tracked tree,
lane resources (7 GiB, four-core quota) and starting load (2.44).
`gate-load.txt` retains observations during the run, including 14.11,
13.55 and 12.27; `after-gate.txt` retains the later resources and load.
The tier's own probe readings are in the table. No other validation ran
beside the gate. No known native trace stop occurred.

The earlier module acceptance and equal renders remain in
`m6-t2d-round3.md`. No source, fixture, comparison or budget changed in
this continuation. The task remains in progress with gate green on
lane T; round 3 is next, the last. The review request keeps
`status: requested` and both earlier rounds. The architect's
7.2/N12/KU3 wording follow-up stays open.

After the final STATUS edit, the required foreground root Gradle command
passed, exit 0, W0.721 s, with no known native trace stop
(`root-final.log`). Explicit T0 and the ordinary hook still decide the
result commit; the hook is unchanged.

Final explicit T0 passed, exit 0: W6.0 s, C7.4 CPU s, f1.02,
judged7.3/240 CPU s, Q4/1, every row ok, no limit end
(`t0-final.log`). No STATUS or build-file edit followed the successful
final root command. The result commit runs the ordinary hook's T0.
