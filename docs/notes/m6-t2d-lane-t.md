# M6-T2d: lane-T gate before round 2

Builder, 2026-10-20. Repairs: `57b40d48a`; round-2 request:
`8117f4ba1`. This continuation follows the person's specific instruction
to keep the task under Tasks in progress, with round 2 next.

## Merge and rule 5

The lane checks passed: `nproc` 4, cpuset `0,2,4,6`, quota 4 cores,
7 GiB memory. Nothing else was timed beside this session's commands.
`git merge-tree --write-tree HEAD main` exited 0 with no conflict.
`git merge main` merged main's `2e6307c69` as `e4654d8ab`, without
resolving any conflict by hand.

Reading `git diff main -- STATUS.md` after the merge found only the
branch's own builder/reviewer lines. No line that main had removed came
back; no removal was needed. The header and other task sections were
main's. That reading was recorded in its own commit, `c89283723`.
Before it, the required foreground command ran once:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

It passed, exit 0, wall 161.475 s, with no known trace stop. The first
attempt to invoke a timing wrapper found `/usr/bin/time` absent before
Gradle started; the command above ran once using Bash's `time` keyword.
The commit hook's ordinary T0 passed: W8.7 s, C9.8, judged 9.8/240 CPU s,
f1.00, Q4/1. Logs: `m6-t2d-lane-t/root-rule5.log` and
`m6-t2d-lane-t/rule5-commit.log`.

## Once-only foreground gate

Command: `make gate`, on **`c89283723b81e274fc461c8c2598804c5bd3c40d`**,
with main at `2e6307c69ee9c7352e3111e29670f78192a8be52`.
**PASS, exit 0, total ok.** All 125 check rows / 102 review sets passed
(17 memoized). W615.0/1800 s, C2020.1 CPU s, f1.00 as printed,
judged **2004.1/2400 CPU s**, Q4/1. Wall time exceeded the 600 s budget;
judged CPU stayed within its share. No cap failure, cancellation,
wall-limit end or rerun.

- `JDK/Kotlin model closure (49 roots)`: ok, W1.4 s, C1.2 s; the fresh
  listing equals `docs/jdk-model-closure.txt` byte for byte.
- `review/M6-T2d`: **160 ok, 0 FAIL**, W11.7 s, C12.1 s, f1.14,
  judged 10.5 CPU s.
- `review/M5-T2d`: **568 ok, 0 FAIL**, W8.3 s, C7.4 s.
- Differential: 14,189 methods pass, 0 failures, 0 not modeled,
  0 errors, 2,805,442 rows, 0 mismatches (memoized).
- Evidence: 12,312 methods judged and passed, 0 pending, 0 failures.

The full table, including all probe readings, is
`m6-t2d-lane-t/gate-table.txt`, copied verbatim under this task's line in
STATUS. The full output is `m6-t2d-lane-t/gate.log.gz`.
`preflight.txt` and `after-gate.txt` retain the resources, heads and load:
the start/end 1-minute loads were 3.43 and 4.53; observations during the
run included 13.10 and 12.91. The run's own load-factor
readings are in its table. No other validation ran beside the gate.

The earlier module acceptance and two equal renders are recorded in
`m6-t2d-round2.md`. No code, comparison, fixture or budget was changed in
this continuation. Round 2 remains requested, with round 1 retained.
The architect's wording follow-up for F1 remains open.

After the final STATUS edit, the required foreground root Gradle command
ran once more and passed, exit 0, W0.591 s, with no known trace stop
(`m6-t2d-lane-t/root-final.log`). The ordinary commit hook's T0 remains
required for the result commit.
