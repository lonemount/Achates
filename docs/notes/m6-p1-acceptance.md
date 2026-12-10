# M6-P1: the port, the merge of `main` and the acceptance

Architect, 2026-10-19, in `wt/M6-P1` on lane T: `nproc` 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000, `memory.max` 7 GiB. The first merge window's item for M6-P1 (`plan/M6-tasks.md`, "Order", item 4.2: "the port; the merge by the architect; its acceptance gate"), after M6-P1-f1 merged into `main` (`1a87708d`). Three steps, in order, each in its own commit; nothing in `docs/promise/` changed.

## 1. The port (`f0dde0f2`)

`plan/M6-tasks.md` and `plan/M6.md` written as `git show main:<file>` (`1a87708d`), and `STATUS.md`'s "M6 task list" section as main's (32 lines out, main's 67 in; no other line of `STATUS.md`).

- *Main's files held this branch's lines,* as M6-S1 brought them: each of the 268 distinct lines that this branch added to `plan/M6-tasks.md` since the merge base `9ad4c4a1` is a line of main's file, word for word, and none of the 2 lines it removed is; it added none to `plan/M6.md`.
- *The hook's `make t0`:* ok, wall 8.5 s, C 7.9 CPU s, the Gradle step memoized.
- *`git merge-tree --write-tree --name-only main HEAD`:* exit 0, tree `6b773b56`, no conflicted file, so no plan file.

## 2. The merge of `main` (`e8b54ea7`) and the union reading (`941979cd`)

`git merge main` (parents `f0dde0f2`, `1a87708d`): no conflict. The plan files equal main's. `docs/promise/**` is byte for byte what the person's approval left (`git diff 2bc50bf2 HEAD -- docs/promise` is empty), and `make check-promise` passed after the merge (exit 0).

- *`STATUS.md` by rule 5* (`git diff main -- STATUS.md`): **no removed line**, two hunks of additions, both this branch's own: 77 lines under "Tasks in progress" (its 57 `M6-P1` lines, one sub-bullet of round 1's review, 19 blank lines) and 36 under "Needs a human" (its `M6-P1` entries). Every line of main's file is in the merged one; every merged line that main lacks is a line this branch added since the merge base, at most as often as on the branch; no line of the base that main removed came back. The header is main's, its 162 lines byte for byte (this branch never changed its header, so it has no superseded paragraph there). Nothing to remove, so the reading changed no line of `STATUS.md`.
- *`docs/decisions.md` (also a union file):* 330 entries, each whole (an entry's lines are its lines on `main` or on the branch, blank lines aside), no heading twice, both sides' order kept. One blank line was lost where this branch's last entry ("M6-P1, the person's approval") meets main's "M6-T4a-r1"; `941979cd` restores it, its only change.
- *Before `941979cd`:* `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` once in the foreground (decision "M4-S3", item 11): exit 0, quiet, wall 164 s. Then the hook's `make t0`: ok, wall 7.9 s, C 9.6 CPU s.

## 3. The acceptance, on `941979cd`

M6-P1's section, "Acceptance": `make check-promise` passes on the branch after the person's approval; one gate.

- *`make check-promise`:* exit 0.
- *`make gate`,* once, alone on lane T, with a clean tree and the normal `ACHATES_CACHE`: exit 0, **`total ok`**: wall 177.6 s (budget 600, limit 1,800), C 466.0 CPU s, f 1.00, judged 466.0 against the share S 2,400, Q 4/1. All **119 step rows ok, 96 of them review sets**; 62 memo hits (60 review sets, `gradle build` and the proof's reading of the reports). No set over its cap, nothing cancelled or ended by the limit, no rerun. The probe's factor read 1.00 to 1.13. The largest review sets by CPU: M3-T3b 19.2, C1-S5-f1 19.0, M3-T1c 14.2.
- *How it ran:* the Bash tool ends a call at ten minutes, and M6-P1-f1's gate on this lane had taken 727.6 s, so `make gate` ran under `setsid` with its output in a file under `build/` while this session waited in the foreground, in polls of at most ten minutes; it ended in the first poll.
- *The host's load beside it* (`/proc/loadavg` every 60 s, UTC; the last sample at its end): the rise is the gate's own.

```
2026-10-19T03:37:11Z 0.75 1.50 2.79 2/1137 19784
2026-10-19T03:38:11Z 1.80 1.73 2.79 2/1132 26396
2026-10-19T03:39:11Z 5.88 2.69 3.04 12/1198 131994
2026-10-19T03:40:09Z 7.23 3.69 3.37 1/1124 159158
```

The table, as printed, but one row name: the Lean build step's tool word is masked as `<lean build>` (the toolchain words that M5-T7d's census counts), as in `docs/notes/m6-s1.md`, section 7.

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.4   1796.9      0.3
achates fixtures lint                        ok                  0.6   1793.2      0.5
achates fixtures build                       ok                  1.3   1792.5      1.7
achates fixtures list                        ok                  0.4   1791.2      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1790.8      0.0
mutation runner self-test                    ok                 17.4   1790.7     45.3
deep verdict judge self-test                 ok                  0.3   1773.3      1.0
make check-promise                           ok                  0.0   1772.9      0.0
<lean build> AchatesExec AchatesProof conformance ok                  6.4   1797.8     21.1
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  2.8   1660.9      2.1
JDK model closure (35 roots)                 ok                  1.5   1654.0      1.1
make check-roles                             ok                  2.7   1679.7      1.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 21.0   1705.1     19.0     1.09     17.4         3/2ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 10.9   1706.8      9.4     none      9.4         2/1ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1707.9      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  1.9   1704.9      1.6
review fixtures: M2-T1a                      ok                  0.3   1708.6      0.2
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1708.1      0.0
review fixtures: M2-T1e                      ok                  0.2   1708.5      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.1   1695.7      0.1
review fixtures: M3-T1c                      ok                 14.1   1676.3     14.2     1.13     12.5       48/37ms
review fixtures: M3-T3a                      ok                  0.1   1695.3      0.0
review fixtures: M3-T3b                      ok                 17.7   1694.2     19.2     1.09     17.6         2/0ms
review fixtures: M3-T3c                      ok                  1.5   1708.6      1.3
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.4   1662.0      0.2
review fixtures: M4-F4                       ok                  0.3   1676.8      0.2
review fixtures: M4                          ok                  0.3   1661.3      0.2
review fixtures: M4-T15a                     ok                  0.1   1652.9      0.0
review fixtures: M4-T15b                     ok                  0.1   1661.6      0.0
review fixtures: M4-T16b                     ok                  0.3   1659.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.4   1660.8      0.2
review fixtures: M4-T1c                      ok                  0.1   1660.2      0.0
review fixtures: M4-T1d                      ok                  0.1   1695.1      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.4   1694.8      0.4
review fixtures: M4-T2b                      ok                  0.3   1707.2      0.2
review fixtures: M4-T3a                      ok                 22.8   1683.1     12.8     1.13     11.3       52/39ms
review fixtures: M4-T3b                      ok                  6.2   1659.5      3.1     none      3.1       24/21ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.5   1683.8      0.2
review fixtures: M4-T8e                      ok                  0.1   1707.4      0.0
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.4   1706.5      1.1
review fixtures: M5-t0warm                   ok                  7.2   1660.2      1.4     none      1.4       26/22ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1684.0      0.0
review fixtures: M5-T2a                      ok                  0.1   1695.5      0.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.3   1661.3      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.1   1653.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.7   1657.9      2.1     none      2.1       15/12ms
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                  0.1   1706.8      0.0
review fixtures: M6-T3a                      ok                 14.6   1676.3      8.1     1.13      7.1       48/37ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
build of generated code                      ok                 30.2   1708.6     37.5
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.9   1708.1      3.8
determinism check (extract, lean twice, cmp) ok                 23.1   1702.8     16.1
near-miss quick (11 programs, all compilers) ok                  1.1   1652.9      0.8
diff --profile quick, fixtures + generated   ok                 32.9   1678.2     77.7
evidence --all                               ok                 17.0   1645.1     62.4
coverage rule (achates coverage)             ok                  0.8   1790.8      0.8
licenses of the public fixtures (achates licenses check) ok                  2.3   1790.8      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     91.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     91.3  took   0.8  cpu   0.8  factor 1.02
  at    112.2  took   1.4  cpu   0.9  factor 1.09
  at    133.7  took   2.2  cpu   0.9  factor 1.13
  at    155.9  took   0.9  cpu   0.9  factor 1.06
total ok wall=177.6 budget=600 limit=1800.0 C=466.0 f=1.00 judged=466.0 Q=4/1 S=2400.0
```

## The record's commit

This note and the Done line in `STATUS.md`. `STATUS.md` was edited again, so the root Gradle command ran once more in the foreground before the commit: exit 0, quiet, wall 147 s. Then the hook's `make t0`.

## Next

`ops/finish M6-P1` (the operator), then M6-T2a after M6-T2d ("Order", item 4.2).
