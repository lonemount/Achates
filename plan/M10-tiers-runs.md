# M10-tiers: C1's and C2's test runs, as the records give them

Written for decision "M10-tiers" (`docs/decisions.md`; 2026-12-09, architect). Nothing was run for it. Four read-only sub-sessions of the architect read the records named at the head of each part, on the tree `2c7697fe6`, and wrote these tables. The architect checked citations against the records: `docs/runs/C2.md` lines 6994, 7129, 3262, 6831, 6855 to 6859 and 7024 to 7026, and part 1's rows 35 to 47. Each part is the sub-session's text, unchanged but for its first heading, which became the part's heading. "I" in a part is that sub-session.

Classes, in every part: **P**, a product defect that the run found first; **T**, a defect of test infrastructure (a harness, review set, fixture, catalog entry or patch, gate script or runner); **C**, run capacity (memory, disk, a wall-clock or tool limit, host load); **F**, a flake (not reproduced, or a race); **N**, nothing new. Decision "M10-tiers", item 1, holds the one summary table that cites these parts.

## Part 1: C1's runs (2026-10-11 to 2026-10-18)

Sources and their short names in the citation column:
`C1` = docs/runs/C1.md; `M5r` = docs/runs/M5.md; `M6r` = docs/runs/M6.md; `ST` = `git show f49cbd5c:STATUS.md` (Merge C1-S7);
`HM` = docs/notes/host-move.md; `RV` = docs/reviews/C1-S2-f3.md; `N5` = docs/notes/c1-s5-f1.md; `plan` = plan/C1.md;
`dec` = plan/archive/decisions-M0-M7.md; `G4a`/`G4b` = docs/runs/C1-S4-gate-attempt1.log / C1-S4-gate.log.

Walls are copied as the record gives them; "(= x h)" is my conversion of that number. CPU is the tier's `C=` (raw CPU s) where a table prints it.
"Counted" means I counted rows in a committed table (range cited); nothing was run.
Machines: OLD = wy-home-linux (i5-7600K, 4 cores, 12 GB); NEW = wy-home-dual, shape `--cpus=4 --cpuset-cpus=0,2,4,6`, 12 GB (C1:1522).
Classes: P product defect, T test-infrastructure defect, C capacity, F flake, N nothing new. Each run has one class: the first new thing it found.

### The runs

| # | id | tier and line | date, host/cores | wall (CPU) | result | class: what it found | rerun: share its change could not affect | citation |
|---|---|---|---|---|---|---|---|---|
| 1 | C1 step 1 (C1-S1) | gate | 2026-10-11; Q=4/1 (before the move) | 271.9 s (C 791.2) | green | N | — | C1:3,10 |
| 2 | C1 step 2, start 1 | deep: whole (`DEEP_MUTATION=later make deep`) | 2026-10-12 07:15:27Z; OLD, 4 cores | "about ninety seconds" | stopped: the session ended and the container with it, during `fixtures build`; nothing judged | C: the Bash tool's 10-minute cap on a foreground command (the operator's error) | — | C1:33 |
| 3 | C1 step 2, run 1 (2nd start) | deep: whole | 2026-10-12 07:16:58 UTC; OLD, nproc 4, 12 GiB | 717.9 s (C 2,209.8) | red: `gradle tests without the paths t0's key leaves out` FAILED at 224.7 s; no deep step started | T: harness key gap, `scripts/gate.sh` `GRADLE_LEFT_OUT` omits `docs/promise` that `:frontend:license:test` reads (C1-S2-f1) | start 1 judged nothing | C1:35,37,153,175; C1:1529,1538 |
| 4 | C1 step 2, run 2 | deep: whole | 2026-10-12 08:54:29; OLD, nproc 4 | 1,521.1 s (C 4,110.2) | red: `keys: kept results against fresh runs` FAILED (568.9 s, 1,380.6 CPU s); no deep step started | T: keys proof `keys_rows` read the diff report by position, naming rows by two wall-time columns (C1-S2-f2) | from the start after a fix to `scripts/gate.sh` only; 61 rows `ok (memoized)`, 50 ran, 1 failed (counted, C1:189-309); in run 1 every row before the red was ok | C1:180,184-186,298-301,309; C1:1539 |
| 5 | C1 step 2, run 3 | deep: whole | 2026-10-12 13:33:42 -0700 to 2026-10-13 11:08:40 UTC; OLD, nproc 4, 12 GiB | 52,495.9 s (= 14.58 h) (C 155,322.0 = 43.1 CPU h). Generator 31,593.6 s / 112,183.1 CPU s; diff deep 2,485.7 / 9,050.7; deepTest 1,669.2; conformance deep 395.6 / 1,396.5; near-miss 50 programs 48.6 / 152.4 | green, 293 rows, none FAILED | N: generator 846,546 methods, 151,287,282 rows, 0 mismatches; diff deep 14,157 methods, 0 mismatches; conformance 125 ops, 0 failed | from the start after C1-S2-f2 (gate.sh), the sweep's set fixes and C1-S2-f4 (text); 63 rows memoized (counted, C1:425-740); the 3 self-checks run 2 had passed ran again: 290.8, 142.3, 59.6 s (were 262.0, 146.9, 75.9) | C1:403-411,536-539,713-717,740; C1:298-300 |
| 6 | C1-S2-f3, operator's sweep | review fixtures --deep (62 sets with a `--deep` form) + `gate.sh --prove-reads` over every declared set | 2026-10-12, ended 12:47:56; at `6f7cd58a`; host not stated (before the move) | not recorded (the sweep's start is not in the sources) | red: the 5 failures the brief named, then 9 more `--deep` failures; `--prove-reads` failed for 2 sets | T: review sets out of date after merged changes, 14 brought to today's form (C1:1540; RV: 4 + 9 class (a)), plus `review/M2-T2b --deep` (600 graphs against the gate's 150) red: a contradiction between two spec texts, `docs/ir-spec.md` L21 vs 13.1; product followed 13.1, no output changed (C1-S2-f4) | first sweep of the sets' deep modes since early October | RV:9-11,167-171; plan:374-388; C1:1540-1541 |
| 7 | C1-S2-f3, whole `--deep` of M3-T18 | review fixtures --deep | 2026-10-12; host not stated | 1,922 s | red, one FAIL | T: set out of date (`RunCatalog --check-patches` pins after M5-F3b, M5-F3b-f2) | first whole run (the sweep had not reached it) | RV:287-299 |
| 8 | C1-S2-f3, whole `--deep` of M5-F3a | review fixtures --deep | 2026-10-12; host not stated | 566 s | red, one FAIL | T: set out of date (`dumps5`, 6 failures after M5-T1d activated a fixture) | first whole run | RV:289-291,300 |
| 9 | C1 step 3, checks + preflight (C1-S3) | mutation: `--check-planting --one-per-path --tier quick` | 2026-10-17 08:28:17-08:31:13 UTC; NEW, 1 job | 2 min 56 s (with the checks) | green, 8 `planting` lines ok | N | — | C1:792,799,803 |
| 10 | C1 step 3, quick | mutation quick, `--targets all`, 242 entries | 2026-10-17 08:31:13-11:11:24 UTC; NEW, 1 job | 2 h 40 min 11 s (CPU not recorded) | exit 2, report written: 199/242 = 82.23 %, 2 survived, 21 n/a, 20 harness errors | T: the harness read parts that a trusted check stopped before any run (F1/F2) as harness errors, 15 entries of kinds (b), (d), (e) (C1-S5-f1, opened `ef648c1a`); the report did not name the unit in error, kind (c); 2 survivors = no oracle compared the manifest's `assumes`/`externals` | 0 of 242 from the memo | C1:800,817,821-825,833-844; C1:1547; docs/decisions.md:2851 |
| 11 | C1 step 3, deep | mutation deep, `--targets all`, 242 entries | 2026-10-17 11:11:24-23:57:54 UTC; NEW, 1 job | 12 h 46 min 30 s (CPU not recorded) | exit 2, report written: 198/242 = 81.82 % | N: same kinds as quick; one row differs, `own-summary-drop-callee-writes` a harness error at deep only, later read as the (c1) reply-framing defect, "a class that already has its fix" (M6-P1 round 17) | 0 of 242 from the memo; deep control's computed count not printed | C1:801,817,827,850; C1:1263; dec:14298 |
| 12 | C1-S4 test writer, session 2 | mutation quick, `--only` the 6 n/a entries, `--jobs 1` | 2026-10-18; host not stated | not recorded | 4 caught, 1 reaches plant as harness error kind (e), 1 still n/a | N | scoped to the entries | ST:1660-1666 |
| 13 | C1-S4 test writer, session 3 | mutation quick, `--only` 5 ids, `--jobs 1` | 2026-10-18; host not stated | not recorded | exit 0, 5 caught | N | scoped | ST:1646-1652 |
| 14 | C1-S4 test writer, step 4 experiment | mutation quick, `--only` the 2 survivors, `--jobs 1` | 2026-10-18; host not stated | not recorded | both survived, as at step 3 | N | scoped | ST:1654 |
| 15 | C1-S5-f1 acceptance (c), attempt 1 | mutation quick, 11 entries, `--jobs 2`, detached | 2026-10-18; NEW | not recorded | stopped: the detached process ended at the tool's background-process cleanup; no report | C: session/tool lifetime | — | N5:376-392 |
| 16 | C1-S5-f1 acceptance (c) | mutation quick, 11 entries, `--jobs 2` | 2026-10-18; NEW, nproc 4, 12 GiB | W1503.721 s (shell user 2,623.042 + sys 661.855) | exit 2, reports written: 7 caught, 4 (c2) harness errors, 0 survivors | N (the fix as intended) | 0 of 11 from the memo; attempt 1 produced nothing | N5:424-429; M5r:47084-47090 |
| 17 | C1-S5-r, checks + preflight | mutation preflight | 2026-10-18 05:51:07-05:54:24 UTC; NEW, 1 job | 3 min 17 s | green | N | — | C1:926-927,931 |
| 18 | C1-S5-r, quick | mutation quick, `--only` 21 ids | 2026-10-18 05:54:24-06:21:10 UTC; NEW, `--jobs 2`, load peak 9.04 | 26 min 46 s | exit 2, report written; 17 moved to caught; joined 216/242 = 89.26 % | N: 4 (c2) rows, their first units named: the value format's own limits, kept as harness errors by the person's answer (A) | 21 of 242 entries rerun, 221 rows step 3's byte for byte; 0 of 21 from the memo | C1:928,960,968-974,986,1003,1029 |
| 19 | C1-S5-r, deep | mutation deep, `--only` 22 ids | 2026-10-18 06:21:10-07:23:09 UTC; NEW, `--jobs 2` | 1 h 01 min 59 s | exit 2, report written; joined 215/242 = 88.84 % | N: the (c1) unit named (worker line "not an outcome of ([CI)V"); class known (row 11) | 22 of 242 rerun; 0 of 22 from the memo | C1:929,933,972,978,1003 |
| 20 | C1-S4-r, checks + preflight | mutation preflight | 2026-10-18 09:29:35-09:32:46; NEW | 3 min 11 s | green | N | — | C1:1176-1177 |
| 21 | C1-S4-r, quick | mutation quick, whole, 242 entries | 2026-10-18 09:32:46-11:32:06; NEW, `--jobs 2`, load peak 8.60 | 1 h 59 min 20 s | exit 2, report written: 226/242 = 93.39 %, 90 % line met | N: 10 rows n/a to caught by C1-S4's new fixtures (test side) | whole tier after a change of 19 new fixture parts + 6 catalog entries; 10 rows moved, "no other row changed status" (232 of 242 unchanged); 0 of 242 from the memo | C1:1141-1148,1178,1196-1202,1300 |
| 22 | C1-S4-r, deep | mutation deep, `--only` 11 ids | 2026-10-18 11:32:06-12:29:52; NEW, `--jobs 2` | 57 min 46 s | exit 0; final joined deep 225/242 = 92.98 % | N | 11 of 242 rerun; 10 moved, 1 stayed n/a; 0 of 11 from the memo | C1:1180,1223,1244 |
| 23 | C1-S4-r pre-run, M3-T3c | review fixtures --deep (`review/M3-T3c/run.sh --deep`) | 2026-10-18 09:15 UTC; NEW | 13 m 20 s real (30 m 00 s user, 1 m 48 s sys) | green | N | one set | C1:1157 |
| 24 | C1 step 6 (C1-S6) | affected deep (`AFFECTED_SINCE=1323f209 make deep AFFECTED=1`) | 2026-10-18 13:09 UTC to 19:11:25Z; NEW, nproc 4, 12 GiB, alone | 21,710.3 s (= 6.03 h) (C 52,580.4; judged 50,802.4, f=1.03). Generator 20,582.3 s / 49,081.4 CPU s | red: generator FAILED (3 mismatches = JVM timeouts against a model result; 32 `preparing class layouts timed out`); near-miss 50 did not run | C: host stall during the generator step (JVM calls past 2,000 ms / 60 s); no load sampled; the 3 timed-out rows answer in about 0.2 s on a JVM alone (javac twins); all 35 pass in M6-G14 (last row) | conformance 125/125 and diff 14,170/14,170 read from the store; deepTest 33 of 139 Gradle tasks executed (13 cache, 93 up-to-date); gate portion 66 of 112 rows memoized; generator 0 memoized (fresh seed): 20,582.3 of 21,710.3 s | C1:1309-1320,1328-1331,1458,1478,1487,1494-1511,1550 |
| 25 | C1-S6 shrink attempt | rerun of one generated method (`achates diff --method ... --generated 9999 --gen-seed 20261018`) | 2026-10-18; NEW | 580 s | stopped: killed by triage before it reached the method | T: `diff --method` on a generated set regenerates and rebuilds the whole seed's set; `achates reduce` does not exist (F-S6-3); it also rewrote the step's `build/gen` outputs (F-S6-4) | the whole 9,999-program set rebuilt to reach 1 method | C1:1518,1689-1690 |
| 26 | C1-psirace measurement | 10 runs of `MutationNativeTraceTest` (`--no-build-cache`) | 2026-10-18; cores 8,10 (cpu.max 200000), load 1.8-4.5 | not recorded (about 53 s run 1, about 47 s each run 2-10; 47-75 s a run) | 0 failures in 10 | F: `descriptorRace` in `mutation/NativeTraceProbe.java` (the first hit was C1-S4-f1's hook t0, not a run here) | a first attempt of runs 2-10 restored run 1 from the build cache, ran nothing, discarded | C1:865,869-878,892; ST:1670 |
| 27 | C1-S2-f1 | gate | 2026-10-12; Q4/1 (OLD) | W509.9 s (C 1,518.0) | green | N | — | ST:529; M5r:39097,39252 |
| 28 | C1-S2-f2, gate 1 | gate | 2026-10-12; Q4/1 | W596.2 s (C 1,561.6) | green (reviewer then rejected F1, F2 on the code) | N | — | ST:527; M5r:39417 |
| 29 | C1-S2-f2, gate 2 | gate | 2026-10-12; Q4/1 | W607.0 s (C 1,641.0) | green, wall over the budget only | N | after the F1/F2 repair in `gate.sh`: 69 fresh, 40 memoized of 109 rows | ST:525; M5r:39592 |
| 30 | C1-S2-f4, round 1 | gate | 2026-10-12; Q4/1 | W479.2 s (C 1,329.4) | green | N | text-only change (`docs/ir-spec.md` L21); 64 fresh, 45 memoized of 109 rows | ST:523; M5r:39598,39733 |
| 31 | C1-S2-f4, round 2 | gate | 2026-10-12; Q4/1 | W474.0 s (C 1,467.6) | green | N | text-only change; 70 fresh, 39 memoized of 109 rows | ST:513; M5r:39878 |
| 32 | C1-S2-f4, round 3 | gate | 2026-10-12; Q4/1 | W470.0 s (C 1,467.1) | green | N | as row 31: 70 fresh, 39 memoized | ST:511; M5r:40019 |
| 33 | C1-S2-f4, round 4 | gate | 2026-10-12; Q4/1 | W458.3 s (C 1,459.5) | green | N | as row 31: 70 fresh, 39 memoized | ST:509; M5r:40160 |
| 34 | C1-S2-f4, round 5 | gate | 2026-10-12; Q4/1 | W476.0 s (C 1,465.4) | green | N | as row 31: 70 fresh, 39 memoized | ST:507; M5r:40303 |
| 35 | C1-host trial (`newhost-qualify.sh`) | gate ×2 + 7 deep self-checks | not dated (store copied during step 2 run 3; reports received 2026-10-13); NEW shape | gate 52.0 s (C 84.4), again 46.5 s (C 57.3); self-test 98 s, check-gradle-reads 17, check-keys-reading 5, prove-t0-key 143, prove-gradle-lock 79, prove-deep-verdict 28, prove-keys 291 s | green | N | "most steps kept by the copied store"; the second gate repeats the first on one tree | HM:57-71,98 |
| 36 | C1-host report (a) | gate on an empty result store | received 2026-10-13; NEW shape | 1,365.8 s (C 4,691.2; build of generated code 2,367.5 CPU s) | red: `review fixtures: M5-cpubudget` FAILED on check 12 | T: `scripts/GateSupervisor.java`'s daemon row low on NEW (zombie leader with an empty cmdline), display only (C1-host-sup) | every review set fresh, none memoized | HM:99-102,116-119,584-587; ST:2278 |
| 37 | C1-host report (b) | gate + self-checks under `--cpus=4` alone | received 2026-10-13; 20 visible CPUs, Q 4 | gate 64.5 s (C 80.9); prove-t0-key 217 s; prove-keys 350 s; others not recorded | green | N | — | HM:103-106 |
| 38 | C1-host report (c) | gate + self-checks on slow cores 12-15 | received 2026-10-13 | gate 82.6 s (C 101.9); prove-keys 501 s; others not recorded | gate green; `--self-test` exit 1; `--prove-t0-key` exit 1 | N: the self-test's fixed CPU-0 mask was foreseen (failed the same way on OLD). Not classified in the record: 1 of 102 `:frontend:conformance:test` tests failed in `--prove-t0-key`'s scratch build | — | HM:91,107-112,136 |
| 39 | C1-host-sup acceptance | review fixtures: `review/M5-cpubudget` (6 `reap.sh --only 12` + 3 whole `run.sh .`) | 2026-10-13; NEW cores 8,10, Q2/1 | whole runs W44.349 / 44.426 / 44.432 s; the 6 others not recorded | 9/9 pass | N | 9 runs of one set's check 12 | ST:1878 |
| 40 | C1-codecache-f1 | gate | 2026-10-14; NEW cores 0,2,4,6 | W389.0 s (C 1,296.8) | green | N | 94 fresh, 15 memoized of 109 rows | ST:505,1835; M5r:45557-45565,45724 |
| 41 | C1-host-probe, gate 1 | gate | 2026-10-15 12:46:37 UTC; NEW shape | W165.4 s (C 406.4) | red: `review/M5-cpubudget` 5 checks; M5-T10b cancelled | T: the review set's checks 6 and 7 assumed OLD's quiet CPU 1906 ms (repaired by the reviewer) | — | HM:248-262,410; ST:2087 |
| 42 | C1-host-probe, gate 2 | gate | 2026-10-15; NEW shape | W210.8 s (C 521.2) | green | N | after the review set's repair: 46 of 109 rows memoized | ST:1836; HM:573 |
| 43 | C1-S4 test writer, step 4 | gate | 2026-10-18; Q4/1 | W175.1 s (C 385.5) | green, every row ok (311) | N | "on the unchanged tree" | ST:1659 |
| 44 | C1-S4-f1, acceptance (d) | gate | 2026-10-18; NEW, cpuset 0,2,4,6, load 1.03 | 196.5 s (C 526.0) | red: `evidence --all` FAILED (3 witnesses of `review/M3-T1c/Refusals.asm`) | N: the branch's own weave change; acceptance (b)'s `evidence --all` had already shown the same 3 failures | — | M5r:47047-47068,47114,47141 (this table sits under the next heading, C1-S5-f1's) |
| 45 | C1-S5-f1, acceptance (d) | gate | 2026-10-18; NEW, cpuset 0,2,4,6 | W530.1 s (C 1,089.3) | green, 110 rows ok | N | — | ST:1673; M5r:47096-47099,47274 |
| 46 | C1-S4 triage step 2, gate 1 | gate | 2026-10-18; Q=4/1 | 211.2 s (C 640.0) | red: `review fixtures: M3-T6` (no result for 19 new fixture pairs) | N: known before it ran; the test writer had recorded that the new files had no goldens yet | — | ST:1599,1653; G4a:5112,5146 |
| 47 | C1-S4 triage step 2, gate 2 | gate | 2026-10-18; Q=4/1 | 314.9 s (C 835.5) | green | N | after the goldens were written: 85 rows ran, 26 memoized (counted, G4b:14593-14719) | ST:1599; G4b:14719 |
| — | M6-G14 (after C1's close; an M6 task, outside the totals) | generator step at scale (seed 20261018) + near-miss 50 | 2026-10-18 15:13-15:44 -0700; NEW lane T, load 5.6-7.9 | "about 31 minutes" | green; near-miss 150 exact-code rejections, 0 failures | N: closes F-S6-1 (row 24) as environmental | 846,553 of 846,588 methods memoized; only the 35 that failed in row 24 ran | M6r:2643-2652,2668 |

### Totals (rows 1-47, the runs inside C1's window)

Hours are the recorded seconds summed, divided by 3,600. Six runs have no recorded wall (rows 6, 12, 13, 14, 15, 26) and are not in any sum.
Row 2's "about ninety seconds" is counted as 90 s.

| class | runs | wall with a recorded number | runs with no wall recorded |
|---|---:|---:|---:|
| P | 0 | 0 | 0 |
| T | 9 (rows 3, 4, 6, 7, 8, 10, 25, 36, 41) | 16,449.2 s = 4.57 h | 1 |
| C | 3 (rows 2, 15, 24) | 21,800.3 s = 6.06 h | 1 |
| F | 1 (row 26) | not recorded | 1 |
| N | 34 | 125,782.5 s = 34.94 h | 3 |
| all | 47 | 164,032.0 s = 45.56 h | 6 |

By line (same rows; a row's whole wall goes to its line):

| line | runs | wall (h) | classes found |
|---|---:|---:|---|
| deep: whole (rows 2-5) | 4 | 15.23 | C, T, T, N |
| mutation deep (11, 19, 22) | 3 | 14.77 | N, N, N |
| affected deep (24) | 1 | 6.03 | C |
| mutation quick, whole or by entry (10, 18, 21) | 3 | 5.10 | T, N, N |
| gate (rows 1, 27-34, 40-47; 35-38 incl. their self-checks) | 21 | 2.74 | T (36, 41), rest N |
| review fixtures --deep (6, 7, 8, 23) | 4 | 0.91 (row 6 not recorded) | T, T, T, N |
| mutation quick, scoped (12-16) | 5 | 0.42 (4 not recorded) | N, N, N, C, N |
| mutation preflight (9, 17, 20) | 3 | 0.16 | N |
| rerun of one generated method (25) | 1 | 0.16 | T |
| review fixtures, one set (39) | 1 | 0.04 | N |
| test class ×10 (26) | 1 | not recorded | F |

- Total wall of C1's runs with a recorded number: 164,032.0 s = 45.56 h (47 runs; 6 more not recorded). Two runs make up 27.36 h of it: step 2 run 3 (14.58 h, row 5) and step 3's deep line (12.78 h, row 11). Row 24 (affected deep) is 6.03 h, of which 5.72 h is the generator step.
- CPU recorded: row 5 C = 155,322.0 s (43.1 h); row 24 C = 52,580.4 s (14.6 h); rows 3 and 4 C = 2,209.8 and 4,110.2 s; the gates' C as in the table. CPU of the mutation lines: not recorded, except row 16 (shell user + sys 3,284.9 s).
- Calendar span: 2026-10-11 (step 1 and its gate, C1:3,10; Merge C1-S1 at 12:06 -0700) to 2026-10-18 (row 24 ended 19:11:25Z = 12:11 -0700, C1:1313; Merge C1-S7 at 13:49:53 -0700, `git log` on main). 8 calendar days.

### P findings: none by any run

- No run in C1 found a product defect. C1's report: "Real bugs of the product found by C1's tiers (conformance, differential, monitor, near-miss, generator): **none**" (C1:1552). Both deep runs and every mutation line found 0 conformance and 0 differential mismatches and 0 monitor violations on the unmutated tool (C1:1528-1532). The mutation lines measure the suites' strength. Their findings are T: the harness's reading, the report's detail, and oracle gaps.
- Product findings of C1 that no run found: **C1-N1, C1-N7, C1-N8**, lifter over-refusals (extra reasons on a method that is refused anyway). They are sound: P, false reject/coverage. They came from the reviewer's probe walks in C1-S2-f4's rounds (C1:1542; plan:392,396-400). Those rounds started from row 6's red on `review/M2-T2b --deep` (600 graphs), which was a contradiction between two spec texts, with the product right. So the line nearest to them is **review fixtures --deep** (one set's 600-graph mode), through a reviewer's walk, not a tier verdict.
- Which lines found anything first (T): the deep route's own self-checks (rows 3 and 4, both in the gate portion, before any deep step), review sets' `--deep` (rows 6-8), mutation quick (row 10), an empty-store gate and a gate (rows 36 and 41, both on a review set's machine dependence), and a shrink attempt (row 25). Deep steps proper (generator, diff/conformance deep, deepTest, near-miss 50) found nothing first; their one red (row 24) was C, not reproduced in M6-G14.

### Not in the table (no run record of that kind in the sources, or outside the brief)

- **Merge gates:** C1 has 25 `Merge C1-*` commits on main, from C1-S1 (2026-10-11) to C1-S7 (2026-10-18). Their `ops/merge` gate tables are not in these sources, and the merge commits carry no body. Not recorded.
- **Hook `make t0` runs and acceptance self-checks.** Examples: C1-S2-f1's first acceptance stopped at G2's cost, `--check-gradle-reads` 57.1 s / 61.1 CPU s against its 30 s stop (M5r:39068-39079); C1-S4-f1's two `evidence --all` runs of about 13.5 s (M5r:47053-47056); reviewers' reproductions (RV). C1-codecache was first found by an M6 branch's hook t0, not a C1 run (C1:1545).
- **Gates of M5 tasks run during C1's window** (M5-mutdeep-f2, M5-F3b-f2/f3, ...): not C1 tasks.
- **C1-N1's deep runs** (2026-10-21, M6 commits; `docs/runs/C1-N1-deep*.log`, M6r:6789): after C1's close.

## Part 2: C2's deep tier and checkpoint steps (2026-11-16 to 2026-12-09)

Citations: **R** = `docs/runs/C2.md`, **DT1** = `docs/runs/c2-t1l/deep-table-run1.txt`, **SA** = `plan/archive/C2-status-archive.md`, **CT** = `plan/archive/C2-tasks.md`, **CP** = `plan/archive/C2.md`, **DC** = `plan/archive/decisions-C2.md`, **PL** = `PLAN.md`. Host is wy-home-dual (i5-13600K) unless noted (R:1334, R:2877, R:6572). Hours are the recorded seconds / 3600. "Counted" means rows counted in the cited committed table, not estimated.
Classes: **P** product defect found first here, **T** test-infrastructure defect, **C** run capacity, **F** flake, **N** nothing new.

| # | id (run) | tier / line | date; cores, memory | wall (CPU) | result | class: finding | rerun: work the change could not affect | cites |
|---|---|---|---|---|---|---|---|---|
| 1 | C2-T1a (pre-run of the review part, head `cbf4ba7c2`) | gate (payload's first line) | 2026-11-16 ~19:41Z to 11-17 17:48Z; lane S2, cores 16-19, 16 GB | 1,803 s (0.50 h); C 4,501.2 s | stopped by the 1,800 s wall-clock limit | C: cold `lake build` still progressing at the limit | - | R:1334, R:1357, R:1375 |
| 2 | C2-T1a | review part: `--prove-t0-key` | same | 517 s (0.14 h) | red rc 1 | F: one `:frontend:emit:gateTest` failure in a scratch copy, test unnamed (report deleted); ok in C2-T1j; log fix by C2-T1g | - | R:1358, R:1377, R:3192 |
| 3 | C2-T1a | review part: `--prove-gradle-lock`, `--prove-deep-verdict`, `--prove-tool-key` | same | 123 + 53 + 1,992 s (0.60 h) | green | N | - | R:1359, R:1360, R:1362 |
| 4 | C2-T1a | review part: `--prove-keys` | same | 477 s (0.13 h) | red rc 1 | T: stale plant (`imul` rename) and `lake_lib` hid Lake's output | - | R:1361, R:1379 |
| 5 | C2-T1a | review part: `--prove-reads` | same | 35,048 s (9.74 h) | red rc 1 | T: `review/M2-T6a`'s declared reads stale (new fixture output undeclared) | - | R:1363, R:1381 |
| 6 | C2-T1a | review fixtures --deep, 118 sets | same | 39,028 s (10.84 h), summed: 116 green sets 38,963 s + 28 + 37 | red: 2 of 118 | T: `M4-T15b` plant text stale vs `HeapMonitor.java`; `M6-F6` corpus-size pin stale (2192 vs 2193) | - | R:1364, R:1365, R:1369, R:1371, R:1383, R:1385 |
| 7 | C2-T1d (step 1, run 1, head `73716d373`) | deep: whole (`DEEP_MUTATION=later JOBS=6`) | 2026-11-18 07:05Z to 10:31Z; cores 0-17, 44 GB | 12,374 s (3.44 h); CPU 75,624.3 s (21.0 h); `tv` row 10,968.1 s (CPU 69,893.5) | red at fixtures' `tv`, 4 of 2,193 packages; every later row unrun | **P**: validation check (`TvCheck/Input.lean:103`) refused control-char ids before skipping `REJECTED` rows: 4 honest packages refused (false reject); repaired C2-T1k | first deep of C2; 18 review sets fresh, the rest read back | R:2877, R:2890, R:3117, R:3125, R:3128, R:3143, SA:149, DC:83 |
| 8 | C2-T1j (the lines C2-T1d left unrun, each alone, head `173e1cf1b`) | gate | 2026-11-18 11:14Z to 11-19 08:53Z; 12 cores, 32 GB, other sessions on the host | 1,094 s (0.30 h); C 3,154.4 s | green (over wall budget only) | N | - | R:3155, R:3186 |
| 9 | C2-T1j | deeptest | same | 833 s (0.23 h) | green | N | - | R:3187 |
| 10 | C2-T1j | conformance --profile deep | same | 333 s (0.09 h) | green, 139 ops | N | - | R:3188 |
| 11 | C2-T1j | diff --profile deep | same | 2,831 s (0.79 h) | green, 20,607 methods, 0 memoized | N | - | R:3189 |
| 12 | C2-T1j | sem-diff --profile deep | same | 1,469 s (0.41 h) | green | N | - | R:3190 |
| 13 | C2-T1j | near-miss (50) | same | 30 s | green | N | - | R:3191 |
| 14 | C2-T1j | five `--prove-*` | same | 729 + 130 + 48 + 550 + 497 = 1,954 s (0.54 h) | green | N | - | R:3192-3196 |
| 15 | C2-T1j | review fixtures (`--review-deep-sets`) | same | 6,452 s (1.79 h) | red: `M12-T7e` | T: the set's `git grep` is empty in the `git init` scratch copy | - | R:3197, R:3221 |
| 16 | C2-T1j | generator (seed 20261118, 1,200 units) | same, 1-min load median 12.5, max 25.1 | 39,430 s (10.95 h) | red | C: 17 row timeouts + 7 `tableSum` loads over 60 s under host load; 0 value mismatches in 344 M rows (closed as load by C2-T1q) | - | R:3198, R:3216, R:3227, R:3294 |
| 17 | C2-T1j | generated `tv` + `sem-diff` (`generated-tv-sem.sh`) | same | 23,534 s (6.54 h) | stopped by the operator (rc 143) | N: 85 of 1,200 units, all `fail` at the Lean heartbeat limit: the capacity C2-T1c had already recorded (fixed by C2-T1n) | - | R:3199, R:3231 |
| 18 | C2-T1q (rerun of row 16) | generator, seed 20261118 resumed | 2026-11-19 10:18Z to 10:54Z; cores 0-17, 44 GB, quiet host | 2,147 s (0.60 h) | green | N | 1,726,455 of 1,726,479 methods read back, 24 ran; 1,177 of 1,200 units read back whole | R:3245, R:3255, R:3259, R:3262 |
| 19 | C2-T1zn acceptance 1 (builder task, not a checkpoint step) | generated `tv` covering row, small (`--count 50`, `--whole-units 2`, 2 jobs) + gen-step | 2026-11-27; lane S1, cores 12-15, 16 GiB | 356.259 + 16,348.944 s (4.64 h); CPU 1,257.756 + 34,441.962 s | green | N | 0 memo hits | R:4743, R:4751, R:4757, R:4761 |
| 20 | C2-T1zn round 1 replay | same | 2026-11-27; S1 | 42.016 + 16.709 s | red: plan refused before any worker | T: covering plan refused its shapes (12 repeated shapes under 2 identities per ecj/javac; kotlinc R class at `nullableLet`): decision C2-T1zp | gen: all 8,624 methods memo hits | R:4787, R:4790-4792, R:4794-4800 |
| 21 | C2-T1zn acceptance 2 (decision C2-T1zp) | same | 2026-11-28; S1 (host `achates`) | 365.418 + 14,937.065 s (4.25 h); CPU 1,294.222 + 32,027.723 s | green | N | 0 memo hits | R:4815, R:4822, R:4829-4832 |
| 22 | C2-T1zn round 3 | same | 2026-11-28; lane T, cores 0,2,4,6, 16 GiB | 7.67 + 8,148.41 s (2.27 h); CPU 17,010.86 s (cover) | green | N | gen on keyed results | R:5204, R:5207, R:5215 |
| 23 | C2-T1zn round 4 | same | 2026-11-28/29; lane T | 7.85 + 8,395.77 s (2.34 h) | green | N | gen all memoized | R:5516, R:5520, R:5526 |
| 24 | C2-T1l run 1 (step 1 again, head `bd7e9262d`) | deep: whole, line 1 | 2026-11-29 02:09Z to ~11-30 20:56Z; cores 0-17, 56 GB | 32,116 s (8.92 h); CPU 195,964.1 s (54.4 h); `tv` 13,859.0 s (CPU 90,039.2) | red at `review fixtures --deep: M3-T1a` | T: the set drew JVM inputs over each method's stated bound (C2-T1zs) | whole step after C2-T1d's red (CT:10); 186 of 356 ok rows memoized (counted) | R:6581-6582, R:6661, R:6847, DT1:373, SA:110 |
| 25 | C2-T1l run 1 | line 2: deeptest | same | 977 s (0.27 h) | red rc 1 | C: `:frontend:cli:deepTest` Java heap OOM at 512 MiB (C2-T1zt: 1 GiB) | - | R:6663, R:6853, R:6173, SA:109 |
| 26 | C2-T1l run 1 | line 2: conformance deep | same | 9 s | green | N | - | R:6664, R:6854 |
| 27 | C2-T1l run 1 | line 2: diff deep | same | 1,764 s (0.49 h) | green | N | 0 memoized | R:6665, R:6855 |
| 28 | C2-T1l run 1 | line 2: sem-diff deep | same | 1,516 s (0.42 h) | green | N | 0 memoized | R:6666, R:6856 |
| 29 | C2-T1l run 1 | line 2: generator (seed 20261129, 6,000 units) | same | 29,794 s (8.28 h) | green, 0 timeouts | N | fresh seed | R:6667, R:6857 |
| 30 | C2-T1l run 1 | line 2: near-miss | same | 30 s | green | N | - | R:6668, R:6858 |
| 31 | C2-T1l run 1 | line 2: generated sem-diff | same | 13,827 s (3.84 h) | green | N | - | R:6669, R:6859 |
| 32 | C2-T1l run 1 | line 3: generated `tv` covering row (seed 20261129) | same | not recorded (no exit line; lines 1-2 sum 80,033 s of the run's span) | stopped by the operator at 467 ok, 112 failed ecj documents | **P**: TV library completeness gaps, classes J (J1, J2) and C (`Walk.lean`; no theorem built, no soundness bug), repaired C2-T1zr; class D's 2 errors also in this log (C2-T1zu) | stopped because the repair "changes every unit's key" | R:6582, R:6670, R:6886, SA:108, SA:105 |
| 33 | C2-T1l run 2 (head `d5fbea74e`) | deep: whole, line 1 | 2026-12-01 01:30Z to 09:53Z; cores 0-17, 56 GB, load 11-20 in the review part | 30,140 s (8.37 h); CPU 177,433.6 s (49.3 h); `tv` 12,107.8 s (CPU 76,451.3) | red at `review fixtures without left-out paths: M12-T7m` (473.0 s) | F: two timing checks "did not come back"; not reproduced; ok in run 4 (102.0 s) | whole step after C2-T1zs, -zt, -zr; 184 of 263 review rows memoized; `tv` 0 memoized | R:6581, R:6584, R:6661, R:6675, R:6691, R:6722, R:6831, R:6906, R:7057 |
| 34 | C2-T1l run 2 | line 2 by the payload | same | none (ran nothing) | not run | T: the payload's awk wants two spaces before `FAILED`; the operator ran line 2 after line 3 | - | R:6637 |
| 35 | C2-T1l run 2 | line 3: generated `tv` covering row, 10 units at once | 12-01 09:53Z to 12-04 02:21Z | 232,106 s (64.5 h) | red: `d0430` in each compiler (3 of 1,707) | **P**: TV library class D, `model condition differs` (division lookup, `Walk.lean`); no soundness bug; repaired C2-T1zv (its 2 errors were already in run 1's log) | whole row: run 1's units keyed before the repair | R:6664, R:6675, R:6863-6870, R:6908, SA:104, SA:105 |
| 36 | C2-T1l run 2 | line 2: deeptest | 12-04 02:23Z to 22:22Z | 917 s (0.25 h) | green | N | - | R:6667, R:6853 |
| 37 | C2-T1l run 2 | line 2: conformance deep | same | 10 s | green | N | rows memoized | R:6668, R:6854 |
| 38 | C2-T1l run 2 | line 2: diff deep | same | 255 s (0.07 h) | green | N | 20,754 of 20,754 memoized | R:6669, R:6855 |
| 39 | C2-T1l run 2 | line 2: sem-diff deep | same | 158 s (0.04 h) | green | N | 12,133 memoized | R:6670, R:6856 |
| 40 | C2-T1l run 2 | line 2: generator (seed 20261204) | same, load 1.00-11.78 | 55,452 s (15.40 h) | red | F: 60 row timeouts (46 JVM, 14 model) in 48 units, 0 mismatches; none recurred in run 3 | fresh seed, 0 memoized | R:6671, R:6857, R:6907, R:6944 |
| 41 | C2-T1l run 2 | line 2: near-miss | same | 41 s | green | N | - | R:6672, R:6858 |
| 42 | C2-T1l run 2 | line 2: generated sem-diff | same | 15,124 s (4.20 h) | green | N | 1,726,332 of 1,726,332 memoized | R:6673, R:6859 |
| 43 | C2-T1l run 3 (head `f90f509fc`) | deep: whole, line 1 | 2026-12-05 01:29Z to 05:27Z; cores 0-17, 56 GB | 957 s (0.27 h); C 2,787.9 s | red at `lake build` (344.4 s); later rows never ran | F: Red A, `Tactic.olean` ENOENT, a second writer in the tree (race), not reproduced, unrepaired | after C2-T1zv | R:6929, R:6933, R:6940, R:6951 |
| 44 | C2-T1l run 3 | line 2a by the payload | same | none | not run | T: the same awk pattern, a second time | - | R:6934, R:6942 |
| 45 | C2-T1l run 3 | line 2b: generator (seed 20261204) | same | 4,518 s (1.26 h) | green | N (clears row 40) | 5,952 of 6,000 units read back, 48 ran | R:6935, R:6944 |
| 46 | C2-T1l run 3 | line 2b: near-miss | same | 68 s | green | N | - | R:6936, R:6944 |
| 47 | C2-T1l run 3 | line 2b: generated sem-diff | same | 8,615 s (2.39 h) | green | N | 1,726,332 memoized | R:6937, R:6944 |
| 48 | C2-T1l run 3 | line 3: generated `tv` covering row | same | 107 s | red at its plan, no unit run | T: Red B, the plan's proof inputs hash `-- line N` comments (fails closed), unrepaired | - | R:6938, R:6946, R:6954 |
| 49 | C2-T1l run 4 (head `0718d91e0`) | line 0: `lake.sh build` alone | 2026-12-05 06:12Z to 12-08 11:52Z; cores 0-17, 56 GiB | 739 s (0.21 h) | green | N | - | R:6994, R:6998, R:7009 |
| 50 | C2-T1l run 4 | deep: whole, line 1 | same | 39,828 s (11.06 h); CPU 206,155.3 s (57.3 h); `tv` 12,114.0 s (CPU 77,728.7) | red at `review fixtures --deep: M6-F6` (48.2 s) | T: the set's corpus-total pin stale again (2,193 vs 2,328 documents; C2-T1zw) | no code change since run 3 (R:7007); 188 of 378 ok rows memoized; `tv` 0 memoized | R:6999, R:7011, R:7015, R:7045 |
| 51 | C2-T1l run 4 | line 2a: deeptest | same | 939 s (0.26 h) | green | N | - | R:7000, R:7020 |
| 52 | C2-T1l run 4 | line 2a: conformance deep | same | 9 s | green | N | rows memoized | R:7001, R:7021 |
| 53 | C2-T1l run 4 | line 2a: diff deep | same | 248 s (0.07 h) | green | N | 20,754 memoized | R:7002, R:7022 |
| 54 | C2-T1l run 4 | line 2a: sem-diff deep | same | 147 s (0.04 h) | green | N | 12,133 memoized | R:7003, R:7023 |
| 55 | C2-T1l run 4 | line 2b: generator (seed 20261129) | same | 3,586 s (1.00 h) | green | N | 6,000 of 6,000 units read back, none ran ("the wall is the read-back") | R:7004, R:7026 |
| 56 | C2-T1l run 4 | line 3: generated `tv` covering row | same | 234,140 s (65.04 h); unit CPU sum 2.344 M s | green, 1,707 of 1,707, 498,355 theorems | N | whole row: run 2's memos keyed before the class-D repair | R:7005, R:7028, R:7035, R:7040, R:6917 |
| 57 | C2-T1l run 4, red row alone | review fixtures --deep: M6-F6 | 2026-12-08; cores 12-15, 8 GB | 78 s | green | N | only the red row (PL:86, item 14 (a)) | R:7045, R:7048 |
| 58 | C2-T3 (step 3), first | `make proofs` in the foreground | 2026-12-08 12:00Z to 12:20Z; lane L, 16 GB | about 20 min (12:00:19Z to 12:20:21Z) | stopped by the tool's background limit, no verdict | C | - | R:6966-6967 |
| 59 | C2-T3, detached start | `make proofs` | 2026-12-08 "04:33" | 0 s, rc 127 | did not start | T: payload called the missing `/usr/bin/time` | - | R:6974 |
| 60 | C2-T3, detached | `make proofs` | 2026-12-08; lane L, cores 8-11, 16 GB | 700 s (0.19 h); peak 5,040,009,216 bytes | green, 54 of 54 validated | N | - | R:6974, R:6983, R:6984 |
| 61 | C2-T4 (step 4) | corpora: `eval-corpus --profile deep`, 7 libraries | 2026-12-08; lane S1, cores 12-15, 16 GB | 1.94 + 490.23 s (0.14 h); user 987.2, sys 100.6 | green (2 harness failures) | N: both failures are M7-T7's known findings | 0 memoized (cold) | R:7065, R:7071, R:7072, R:7093-7095 |
| 62 | C2-T2d (step 2, head `dcab186f8`) | mutation: `lean-build` | 2026-12-08 13:56Z on; lane T, cores 0,2,4,6, 16 GB | 799 s (0.22 h) | green | N | - | R:7113, R:7120 |
| 63 | C2-T2d | mutation: `--check-patches` (review/M3-T18 --deep) | same | 6,030 s (1.68 h) | green (116 of 116; 6 pins as pinned) | N | - | R:7121, R:7182 |
| 64 | C2-T2d | mutation: `--check-planting`, quick | same | 1,470 s (0.41 h) | green, 10 of 10 | N | - | R:7122 |
| 65 | C2-T2d | mutation quick, all targets | same | 14,433 s (4.01 h) | rc 2 with report, 279 of 302 | T: test gaps (4 `tvcheck` survivors, 3 quick-only) and a new harness misread (`own-off-alias-return-params-borrowed`) | - | R:7123, R:7152, R:7157, R:7172, R:7194 |
| 66 | C2-T2d | mutation deep, first | same, 16 GB | 41,172 s (11.44 h) | stopped by OOM after 246 entries, no report | C: `RunCatalog` Java heap over a whole deep run (record: harness, owner builder) | - | R:7124, R:7135 |
| 67 | C2-T2d | mutation deep, rerun | 2026-12-09 08:01Z to 10:21Z; 32 GB | 5,938 s (1.65 h) | rc 2 with report, 282 of 302 | N | 291 of 302 verdicts from the first run's memo, 11 ran | R:7113, R:7126, R:7129 |
| 68 | C2-T2d | mutation `--check-tv`, quick | same | 2,427 s (0.67 h) | rc 2 with report | T: 20 of 26 `sem` entries read as harness errors (a mutant library that does not build) | 0 of 80 from memo | R:7127, R:7214, R:7216 |
| 69 | C2-T5 (step 5) | `make check-promise`, forms script | 2026-12-08; head `dcab186f8`; host not recorded | not recorded | green (exit 0) | N | - | R:7236, R:7239, R:7240, SA:97 |

**Not runs of this survey** (checked): R:4119 C2-T1zg and R:4436 C2-T1zi are gates. R:5824 C2-T1x holds gates and golden updates. R:5858 C2-T1zn is the post-review gate. C2-T1zn's gates are at R:4855, R:5236 and R:5550; its covering runs are rows 19-23. R:6165 C2-T1zt holds focused `deepTest` heap checks and gates; one of those gates stopped on `No space left on device` (R:6180).

### Totals per class (69 rows; walls as recorded, in seconds; row 32 and row 69 have no recorded wall)

| class | runs | wall s | wall h |
|---|---:|---:|---:|
| P | 3 (row 32 unrecorded) | 244,480 | 67.91 |
| T | 13 (rows 34, 44 and 59 took 0 s) | 169,974.7 | 47.22 |
| C | 5 | 84,584 (row 58 as its recorded 12:00:19Z to 12:20:21Z, 1,202 s) | 23.50 |
| F | 4 | 87,066 | 24.18 |
| N | 44 (row 69 unrecorded) | 416,921.6 | 115.81 |
| **all** | **69** | **1,003,026.3** | **278.62** |

The builder's C2-T1zn covering acceptances (rows 19-23) account for 48,626.1 s (13.51 h): 4 N, 1 T. Without them: 64 runs, 954,400.2 s (265.11 h); P 67.91 h, T 47.20 h, C 23.50 h, F 24.18 h, N 102.32 h.

By run: C2-T1a 79,041 s (21.96 h, R:1334 "about 22 h"); C2-T1d 12,374 (3.44 h); C2-T1j 77,960 (21.66 h); C2-T1q 2,147 (0.60 h); C2-T1l run 1 80,033 (22.23 h) plus line 3 not recorded; run 2 334,203 (92.83 h); run 3 14,265 (3.96 h); run 4 279,714 (77.70 h, R:6994 "77.7 h", with the 78 s row); C2-T3 1,902 (0.53 h); C2-T4 492.17 (0.14 h); C2-T2d 72,269 (20.07 h, R:7129).
By line (sums of the rows above): generated `tv` (rows 17, 32, 35, 48, 56) 489,887 s (136.08 h; row 32 unrecorded); the two whole covering rows (35, 56) alone are 466,246 s (129.5 h, 46 % of all). Generator (16, 18, 29, 40, 45, 55): 134,927 s (37.48 h). Deep line 1 (7, 24, 33, 43, 50): 115,415 s (32.06 h), of which the fixtures' `tv` rows took 49,048.9 s (13.62 h; R:3117, DT1, R:6722, R:7011). Review part (rows 2-6, 14, 15, 57): 85,722 s (23.81 h). Mutation: 72,269 s (20.07 h). Generated sem-diff (31, 42, 47): 37,566 s (10.44 h). Deeptest, conformance, diff and sem-diff deep run alone: 12,415 s (3.45 h). Gates, lake, proofs, corpus, near-miss: 6,199 s. These lines sum to 954,400.2 s; the C2-T1zn acceptances (rows 19-23, 48,626.1 s) make up the rest.

**Calendar span.** First run started 2026-11-16 about 19:41Z (C2-T1a, R:1334). Last run ended 2026-12-09T10:20:47Z (C2-T2d, R:7113). That is about 22.6 days. Step 1 alone ran from 2026-11-18T07:05:27Z (R:2877) until it was green on 2026-12-08 (row 57, SA:102). The plan's estimate for C2 was "1–2 days" (CP:1).

### P findings (all three from translation validation; none from any other line)

1. **Validation check id rule, a false reject.** Found by the deep tier's row `translation validation of fixture packages` (C2-T1d, row 7; R:3117, R:3143). Repaired by C2-T1k under decision C2-T1i (SA:149, DC:83).
2. **TV library completeness gaps, classes J (J1, J2) and C.** Found by line 3, the generated `tv` covering row (C2-T1l run 1, row 32; R:6886). Diagnosed by C2-T1zq (SA:108) and repaired by C2-T1zr (SA:106).
3. **TV library class D (`model condition differs`).** Recognized in line 3 of run 2 (row 35; R:6874-6877, R:6908). C2-T1zu also found its 2 errors in run 1's partial log (SA:105). Repaired by C2-T1zv (SA:104).

Lines that found no product defect in C2:
- generator: three seeds of about 1.73 M methods each, 0 value mismatches (R:3198, R:6857);
- diff and sem-diff at deep;
- conformance;
- near-miss;
- corpus;
- `make proofs`;
- mutation, where the survivors are test gaps (R:7231).

The heartbeat capacity seen in row 17 was found first by C2-T1c, a builder task. The TV gap O4/F3/F4/O6 was found by review, not by a run (SA:183).

### Whole reruns after a repair, and the work their change could not affect

- **C2-T1l run 1** (rows 24-32). The whole step ran again after C2-T1d's red, as the measured-tree rule requires ("the whole `make deep` after a red one", CT:10). Many product repairs had merged by then (R:6584). Line 1 read back 186 of 356 ok rows (counted, DT1). diff and sem-diff deep were fresh (3,280 s, R:6855-6856). Rows the repairs could not affect: **not recorded**.
- **C2-T1l run 2** (rows 33-42, 92.83 h). The whole step ran again after C2-T1zs (review sets), C2-T1zt (the CLI `deepTest` heap) and C2-T1zr (`Walk.lean`) (R:6584).
  - Read back: 184 of 263 review rows (R:6831). Conformance, diff and sem-diff deep took 423 s, all memoized (R:6854-6856). Generated sem-diff took 15,124 s with all 1,726,332 memoized (R:6859). That is 15,547 s (4.32 h) of read-back lines.
  - Run fresh: the fixtures' `tv` (12,107.8 s, 0 memoized), the generator's new seed (55,452 s, a fresh seed by design) and line 3 (232,106 s, keys moved by the `Walk.lean` repair, R:6582).
  - The hours of rows that none of the three repairs could affect are **not recorded**: there is no per-row attribution of the keys.
- **C2-T1l run 3** (rows 43-48, 3.96 h), after C2-T1zv (R:6929). The generator ran 48 of 6,000 units (4,518 s). Generated sem-diff took 8,615 s with everything memoized (R:6944). Lines 1 and 3 stopped early on Red A and Red B.
- **C2-T1l run 4** (rows 49-57, 77.70 h). This was not after a repair: only two record commits lie between run 3's head and run 4's (R:7007). Red A and Red B were stepped around, not fixed (R:7053).
  - Line 1 read back 188 of 378 ok rows (R:7011).
  - The fixtures' `tv` (12,114 s) and line 3 (234,140 s) ran whole. `lean/AchatesProof` had moved since run 2 (R:6948), and run 3's line 1 and line 3 never got that far.
  - Line 2b read back all 6,000 units in 3,586 s (R:7026), and line 2a read back 404 s of rows.
  - The red row `M6-F6` alone was then run again in 78 s (row 57; R:7045, R:7048). That was the only use of "only the red row runs again" (PL:86, the person's item 14 (a), 2026-12-04, after runs 1 and 2).
- **Not whole reruns.** Row 18, C2-T1q: 24 of 1,726,479 methods ran, 2,147 s (R:3262). Row 67, C2-T2d deep rerun: 11 of 302 entries ran, 5,938 s (R:7129).

## Part 3: C2's `make gate` runs

Sources: `docs/runs/C2.md`; `plan/archive/C2-status-archive.md`; `STATUS.md` (C2-S1); the notes and reviews these point to (`docs/notes/c2-*.md`, `docs/reviews/C2-*.md`); each task's diff to `main` (`git diff <Merge C2-x>^1 <Merge C2-x>`). `docs/runs/M12.md` has no `C2-` line. This survey ran nothing. The deep-tier tables (`tier deep`, C2-T1d and C2-T1l) are not gates and are left out.

**Terms.** Lanes: T = cores 0,2,4,6; S1 = cores 12-15; S2 = 16-19; L = 8-11 (all 4 cores, 16 GB, unless noted). "Total" quotes the gate's `total` line. **F** = fresh step-seconds: the sum of the `seconds` column over rows that are not `ok (memoized)` (accounting rows left out; computed). Rows run four at a time beside `gradle build`, so F is larger than the wall time. **G** = `gradle build` + `gradle child-JVM tests, alone (solo)`. Decision "M7-rerun" (`docs/decisions.md:3723-3728`) reruns these in every gate. **NR** = the part of F in rows the task's own diff cannot reach (computed by the rule under the table). "sets" = `review fixtures` rows. Result classes: **P** product defect found first here, **T** test-infrastructure defect, **C** capacity/limit, **F** flake, **N** nothing new.

| task, run | date, lane | wall s; CPU (`total` line) | rows: total / ok / memo / other; largest rows (s) | what the task changed (its diff to main) | rows the change could reach vs. fresh rows it could not reach (computed) | result | citation |
|---|---|---|---|---|---|---|---|
| C2-T1a, operator's run (one gate in a detached batch) | 11-16/17, S2, cold worktree, main | 1801.8; C 4501.2, f 1.68, judged 2672.9, `wall-clock limit` | table not printed; gradle 1002.9 ok; lake build still running at 1735.9 s (2237 CPU) | none (main `cbf4ba7c2`) | none; cold Lake build | C (limit, progressing) | docs/runs/C2.md:1357,1375 |
| C2-T4a, run 1 | 11-17, T | stopped by the Bash tool's 10-min background limit (rc 143) | no verdict | class-path parse (frontend/cli 6, review/M6-T2a) | - | no verdict (agent tool limit) | docs/notes/c2-t4a.md:69 |
| C2-T4a, run 2 | 11-17, T | 474.7; C 1481.3, judged 1478.4 (`total FAILED`) | gradle FAILED(1) at 465.6; proofs and set M12-T9 cancelled | same | gradle (cli) reached; the 2 failing tests are outside the diff | **red** gradle build: ToolImageRoutesTest 35.8 s, CutReplyTest[23] 45.3 s; both pass alone. **F** | docs/notes/c2-t4a.md:70-75; archive:197 |
| C2-T4a, merge gate 1 | 11-16 19:48 | not recorded | M6-G3, M6-S1-f4 cancelled | same | set M6-T2a pinned the behaviour the change made | **red** set M6-T2a (pin of the old reading; re-pinned by the reviewer). **T** | archive:162 |
| C2-T4a, merge gate 2 | 11-16 20:21-20:27 -0800 | about 6 min (times only) | - | same | - | **red** gradle: `s11TwoStarts` 30.0 s. **F** | archive:192 |
| C2-T2a, gate | 11-17, T, cold worktree | 1800.5; C 5264.2, judged 5264.2, `wall-clock limit` | 214 / 72 / 32 / 4 OVER LIMIT + 106 not started; lake 1010.8, proofs 686.7 (stopped by the limit), gradle 655.7, mutation self-test 111.6, sets 1796.1 | mutation jobs (frontend/cli 10, RunCatalog, gate.sh) | reach: G 655.7, mutation self-test, diff, evidence, 18 impact sets (75.2). NR = lake 1010.8 + proofs 686.7 + tool 172.7 + sets 1720.9 = **3591.1 of F 4534.8 (79 %)** | C (limit, progressing; counts) | docs/runs/C2.md:84-96,101-350 |
| C2-T1c, gate | 11-17, T | 1715.9; `total FAILED, over budget ... C=5906.7 f=1.00 judged=5906.7` | 220 / 185 / 35 / 0; proofs 927.1, gradle 781.0, gen code 101.8, determinism 100.8, diff 93.2, sets 3841.2 | generated tv/sem-diff deep row (gate.sh, gen-step, generated-tv-sem, frontend/cli 3) | reach: G 781.0, diff, gen code, 7 impact sets (372.3). NR = proofs 927.1 + tool 252.8 + sets 3468.9 = **4648.8 of 5997.2 (78 %)** | over budget only | docs/runs/C2.md:369,388-681 |
| C2-T1e, measurement gate | 11-17, S1, cold worktree | 1800 (limit); CPU 4954 | not kept; gradle waited on a child `lean` for over 20 min | none (triage) | - | C (limit); the record says "not a gate result" | docs/runs/C2.md:699,703 |
| C2-T7a, gate | 11-17, T | 1498.0; `... C=5493.6 f=1.01 judged=5396.4` over budget | 220 / 181 / 39 / 0 (table not printed); proofs 905.7, gradle 745.7, diff 155.7, determinism 130.3, gen 94.4, mutation 51.4, set M8-T7-r5 131.0 | milestone token parse (frontend/cli 9, coverage 4, fixture 12) | reach: G, coverage, fixtures, 30 impact sets. NR over the printed rows = proofs + diff + determinism + gen + mutation = **≥1337.5** (sets not split in the record) | over budget only | docs/runs/C2.md:727-745 |
| C2-T7a, merge gate 1 | 11-16 21:52-22:01 -0800 | about 9 min | - | same | - | **red** gradle: `s11TwoStarts` 30.2 s. **F** | archive:192 |
| C2-T7a, merge gate 2 | 11-16 22:16-22:25 -0800 | about 9 min | - | same | - | **red** gradle: ToolImageRoutes, CutCall [3] [4], ImmutableRoutes (all at their 30 s waits). **F** | archive:192 |
| C2-T2b, 1st | 11-17, T | 467.1 | gradle, proofs and set M12-T7m cancelled | tvcheck kind (RunCatalog, KLines, self-test catalog, frontend/cli 1) | the impact grep did not select M3-T13a | **red** set M3-T13a: RunCatalog's self-test named a missing `scripts/other.sh`. **T** (in the change) | docs/runs/C2.md:41,43 |
| C2-T2b, 2nd | 11-17, T | 1496.0; `... C=5120.9 judged=5120.9` over budget | 220 / 178 / 42 / 0 (table not printed); proofs 811.1, gradle 731.4, diff 199.0, determinism 82.0, mutation 67.1 | same + repair | reach: G, mutation, 21 impact sets + M3-T13a. NR over the listed rows = proofs + diff + determinism + 7 listed sets (494.6) = **≥1586.7** | over budget only | docs/runs/C2.md:42,45,54 |
| C2-T1f, 1st | 11-17, T, cold library | 1800.4; `C=5433.5 judged=5433.5`, `wall-clock limit` | 214 / 125 / 29 / 4 limit + 56 not started; proofs 830.7, lake 768.4, gradle 445.9 | solo step (build-logic, test tags in 6 frontend modules, gate.sh) | reach: G. NR over the printed (non-set) rows = lake 768.4 + proofs 830.7 + tool 139.3 = **≥1738.4** | C (limit, cold library; counts) | docs/runs/C2.md:766,1007-1031 |
| C2-T1f, 2nd | 11-17, T | 670.5; `total ok ... C=1941.0 judged=1941.0` | 221 / 79 / 142 / 0; gradle 498.0, solo 86.3, sets 853.8 | same | reach: G 584.3, 8 impact sets (127.0). NR = tool 30.3 + sets 726.8 = **757.1 of 1468.5 (52 %)** | ok | docs/runs/C2.md:768,777-1002 |
| C2-F1, gate | 11-17, T | 1440.8; `C=4988.7 judged=4988.7` over budget | 221 / 178 / 43 / 0; proofs 889.3, gradle 616.9, gen 103.1, solo 88.0, diff 61.2, sets 2704.9 | catalog entries (mutation/catalog.toml, CATALOG.md) | reach (per the record): mutation, M3-T18, M4-F4, gradle, proofs, 20 impact runners (276.8). NR = tool 259.7 + sets 2428.1 = **2687.8 of 4606.9 (58 %)** | over budget only | docs/runs/C2.md:1042-1046,1051-1328 |
| C2-T2c, round 1 | 11-17, T | 1431.7; `C=4890.0` over budget | 221 / 178 / 43 / 0; proofs 850.4, gradle 623.1, solo 106.4, lake 38.0, sets 2676.4 | 19 patch files (mutation/patches/tvcheck) | reach: patch-reading sets (286.5), mutation; G only through data. NR = lake 38.0 + proofs 850.4 + tool 240.2 + sets 2389.9 = **3518.5 of 4587.2 (77 %; 93 % with G)** | over budget only | docs/runs/C2.md:1418-1424,1429-1706 |
| C2-T2c, round 2 | 11-18, T | 1246.2; `C=4279.7` over budget | 222 / 179 / 43 / 0; gradle 595.9, proofs 153.4, solo 86.5, sets 2680.3 | one reviewer patch + main merged (gate.sh) | reach: as round 1 + set C2-T2c. NR = proofs 153.4 + tool 236.2 + sets 2403.2 = **2792.8 of 3803.6 (73 %; 91 %)** | over budget only | docs/runs/C2.md:1711-1717,1722-1992 |
| C2-T1b, gate | 11-17, T, no AchatesProof build | 1588.1; `C=3939.5 f=1.06 judged=3688.6` over budget | 221 / 70 / 151 / 0; lake 1058.1, gradle 665.8, solo 144.4, mutation 144.0, sets 796.8 | review/M4-T15b, review/M2-T6a only | reach: the 2 sets (28.5). NR = lake 1058.1 + tool 387.0 + sets 768.3 = **2213.4 of 3052.1 (73 %; 99 % with G 810.2)** | over budget only | docs/runs/C2.md:2000-2004,2009-2250 |
| C2-T1g, gate | 11-17, T | 1555.8; `C=5414.8 judged=5409.4` over budget | 221 / 185 / 36 / 0; proofs 848.0, gradle 619.9, solo 109.5, sets 3210.2 | gate.sh only (the logs of the proofs) | reach: keys row (10.4), 3 sets (53.5). NR = proofs 848.0 + tool 330.8 + sets 3156.7 = **4335.5 of 5128.9 (85 %; 99 %)** | over budget only | docs/runs/C2.md:2256-2264,2269-2551 |
| C2-T1h, gate | 11-18, T | 1710.4; `C=5698.4 judged=5619.7` over budget | 221 / 185 / 36 / 0; proofs 897.7, gradle 668.2, solo 105.8, sets 3573.6 | gate.sh, gate-install-test.sh, review/M6-r12-f1 | reach: install and keys rows, 7 sets (327.4). NR = proofs 897.7 + tool 350.6 + sets 3246.2 = **4494.5 of 5606.4 (80 %; 94 %)** | over budget only | docs/runs/C2.md:2574-2580,2585-2871 |
| C2-T1j, operator's run (in a batch) | 11-18, 12 cores, 32 GB, main | 1093.6; `total ok ... C=3154.4 judged=3154.4 Q=12/1 S=7200.0` | every step ok; table not printed | none (main) | - | ok (over the wall budget only) | docs/runs/C2.md:3186,3214 |
| C2-T1k, 1st | 11-19, T | 1013.9; `total FAILED ... C=3154.5 judged=3151.3` | 23 / 19 / 0 / 1 FAILED + 3 cancelled; gradle 991.8, sets 602.4 | check id rule (frontend/lift, lean/AchatesProof) | the change reaches every row class | **red** gradle (`:frontend:lift:test` RefusedCallAnalysisTest, 8 s child-JVM wait at load about 26; fixed by a `solo` tag). **F** | docs/notes/c2-t1k.md:188-219,224-282 |
| C2-T1k, 2nd | 11-19, T | 1800.4; `C=6725.3 f=1.06 judged=6338.6`, `wall-clock limit` | 215 / 123 / 89 / 1 limit + 2 not started; gen code 1568.8 (limit), proofs 1211.7, gradle 763.4 | same + solo tags | reaches all | C (busy host 14.10, progressing) | docs/notes/c2-t1k.md:348-381; reviews/C2-T1k.md:189-406 |
| C2-T1p, gate | 11-19, T | 872.8; `total ok ... C=2378.0` | 223 / 62 / 161 / 0; gradle 625.5, solo 104.4, diff 102.4, gen 101.7, sets 790.0 | review/M12-T7e only | reach: M12-T7e (33.5). NR = tool 372.7 + sets 756.5 = **1129.2 of 1892.7 (60 %; 98 %)** | ok | docs/runs/C2.md:3298-3300,3307-3561 |
| C2-T1o, gate | 11-19, T | 1545.0; `C=5331.8` over budget | 223 / 186 / 37 / 0; proofs 816.4, gradle 648.1, solo 133.6, gen 125.4, sets 3050.3 | gate.sh + generated-tv-sem.sh (deep row split) | reach: 5 impact sets (146.7). NR = proofs 816.4 + tool 336.7 + sets 2903.6 = **4056.7 of 4985.2 (81 %; 97 %)** | over budget only; C1-S5-f1 printed `ok` beside 6 FAIL lines (seen later by the operator) | docs/runs/C2.md:3567-3569,3576-3858; archive:193 |
| C2-T1s, gate | 11-19, T | 1569.8; `C=5404.9` over budget | 223 / 184 / 39 / 0; proofs 858.2, gradle 650.4, gen 171.6, solo 131.0, sets 2945.5 | IR Lean writer (frontend/ir), review/C2-T1s | reaches all | over budget only; the same false `ok` in C1-S5-f1, found by reading the log. **T** (on main before; to C2-T1t) | docs/notes/c2-t1s.md:222-232,256-541 |
| C2-T1t, gate | 11-19, T, cold library | 1559.1; `C=3827.8` over budget | 223 / 78 / 145 / 0; lake 995.4, gradle 573.4, solo 145.5, mutation 132.7, sets 928.7 | 7 review sets only | reach: the 7 sets (162.3). NR = lake 995.4 + tool 373.8 + sets 766.4 = **2135.6 of 3016.8 (71 %; 95 %)** | over budget only | docs/runs/C2.md:3863-3865,3872-4116 |
| C2-T1w, 1st | 11-21, T | 708.4; `total FAILED ... C=2665.8` | 42 / 38 / 0 / 1 FAILED + 3 cancelled; gradle 630.0, sets 709.4 | mutual-block bound (frontend/own 20, emit 5, fixture 1) + 10 sets | reaches all | **red** set M3-T12: its pinned `achates.*` literals of the tests; the task added `"achates.emit."` (M3-T12 was outside the impact grep). **T** | docs/notes/c2-t1w.md:1971-2018,2023-2095 |
| C2-T1w, 2nd | 11-21, T | 1411.0; `C=4875.6` over budget | 224 / 171 / 53 / 0; proofs 842.5, gradle 610.8, solo 115.1, sets 2457.4 | same | reaches all | over budget only | reviews/C2-T1w.md:42-327 |
| C2-T1w, 3rd | 11-21, T | 749.8; `total FAILED ... C=2784.7` | 58 / 54 ok (memo not given) / 1 FAILED + 3 cancelled | round-1 repair | reaches all | **red** set C2-T1w: still the four-measure form after decision C2-T1za. **T** | docs/notes/c2-t1w.md:2345-2395 |
| C2-T1w, 4th | 11-21, T | 924.8; `total FAILED ... C=3534.8` | 114 / 110 ok (memo not given) / 1 FAILED + 3 cancelled; gradle 633.3 | same | reaches all | **red** set M5-T1a: pinned count of the fixture-format §6.1 rows (22, now 23). **T** | docs/notes/c2-t1w.md:2397-2447 |
| C2-T1w, 5th | 11-21, T | 916.1; `C=2883.0` over budget | 225 / 112 / 113 / 0; gradle 603.1, solo 140.5, sets 1287.9 | same | reaches all | over budget only | docs/notes/c2-t1w.md:2449-2470; reviews/C2-T1w.md:745-1005 |
| C2-T1zg, gate | 11-24, T | 1640.8; `C=5960.4` over budget | 226 / 189 / 37 / 0; proofs 950.0, gradle 648.1, gen 105.4, solo 96.5, sets 3495.3 | generator default chunk (gen-step.sh, gate.sh) | reach: gen code + diff (177.9), M6-T6-act (23.6). NR = proofs 950.0 + tool 144.8 + sets 3471.7 = **4566.5 of 5512.7 (83 %; 96 %)** | over budget only | docs/runs/C2.md:4119-4130,4141-4433 |
| C2-T1zi, gate | 11-24, T | 1298.6; `C=4611.5` over budget | 226 / 182 / 44 / 0; gradle 614.4, proofs 174.3, solo 90.8, sets 2872.1 | words audit (scripts/check_statements.lean), review/M12-T7k | reach: proofs 174.3, M12-T7k (38.8). NR = tool 288.1 + sets 2833.3 = **3121.4 of 4039.8 (77 %; 95 %)** | over budget only | docs/runs/C2.md:4436-4448,4461-4738 |
| C2-T1x, triage 1st | 11-27, T | stopped by the tool's 10-min background limit (rc 143) | no verdict | goldens and evidence of 60 fixtures (expected/**), fixtures | reaches all | no verdict (agent tool limit) | docs/runs/C2.md:5830 |
| C2-T1x, triage 2nd | 11-27, T | 419.6; C 1636.7, f about 1.10 | 1 FAILED, 3 cancelled (gradle, set C2-T1s, gen code) | same | reaches all | **red** set M12-T4 (its model lacked C2-T1n's validation bound). **T** | docs/runs/C2.md:5830-5831 |
| C2-T1x, triage 3rd | 11-27, T | 759.3; C 2957.9, f about 1.13 | 1 FAILED, 3 cancelled | same | reaches all | **red** set M3-T6: the first batch's 30 fixtures had no goldens (a gap in the change). **T** | docs/runs/C2.md:5836 |
| C2-T1x, triage 4th | 11-27, T | 550.3; C 2125.0, f about 1.08 | 1 FAILED, 3 cancelled | goldens committed | reaches all | **red** set M3-T3c (its model had no `FIXPOINT_BLOCK` rule). **T** | docs/runs/C2.md:5845-5848 |
| C2-T1x, triage 5th | 11-27, T | stopped by the tool limit (rc 143) | no verdict | set models repaired | - | no verdict (agent tool limit) | docs/runs/C2.md:5855 |
| C2-T1x, triage 6th | 11-27, T | 591.7; C 1742.6, f 1.00, judged 1742.6, exit 0 | every step ok or memo ok; gradle 487.1, solo 92.1 | same | reaches all | ok | docs/runs/C2.md:5855 |
| C2-T1n, 1st | 11-27, T | 321.4; `total FAILED ... C=1223.2` | 19 / 15 / 0 / 1 FAILED + 3 cancelled | validation capacity (lean/AchatesProof 140, emit, expected 1748) | reaches all | **red** set M8-T5n: 43 of the task's TV unit-test modules lay outside `AchatesProof.ScanTest`'s import closure, so the native-reduction census did not measure them. **P** (trusted Lean, in the change) | docs/notes/c2-t1n.md:13852-13910 |
| C2-T1n, 2nd | 11-27, T | 1800.5; `C=7036.3 judged=7036.3`, `wall-clock limit` | 219 / 93 / 20 / 4 limit + 102 not started; proofs 1365.3, gen code 1317.2, gradle 654.7, diff 224.6 | same + census imports | reaches all | C (busy host 11.62, progressing) | reviews/C2-T1n.md:140-450 |
| C2-T1n, 3rd | 11-27, T | 1502.9; `C=5328.5` over budget | 227 / 198 / 29 / 0; gradle 662.2, gen 338.6, proofs 215.7, sets 3054.8 | round 2 | reaches all | over budget only | reviews/C2-T1n.md:644-942 |
| C2-T1x, builder round 1 | 11-28, S2 | 1511.6; `C=5299.3 f=1.70 judged=3113.5` over budget | 228 / 95 / 133 / 0 | GoldenDocumentsTest (frontend/own test) | reaches all | over budget only | reviews/C2-T1x.md:95-106 |
| C2-T1x, builder round 3 | 11-28, S2 | 731.3; `total FAILED ... C=2860.2` | set M8-T7-r5 OVER CAP; gradle, set C2-T1s and diff cancelled | round-3 patch | reaches all | **red** M8-T7-r5 OVER CAP (125.6 CPU s at factor 1.97 = 63.7 judged against its 60.0 cap). **C**. `gradle build` was cancelled by a stall diagnostic with `:frontend:cli:test FAILED` and no test named; the record does not classify it | reviews/C2-T1x.md:272-275; archive:82 |
| C2-T1x, builder round 4 | 11-28, T | 812.8; `C=2853.9` over budget | 228 / 95 / 133 / 0; gradle 591.1, solo 90.4 (partial table) | round-4 patch | reaches all | over budget only | reviews/C2-T1x.md:381-392 |
| C2-T1zn, step-7 gate | 11-28, T | 1582.9; `C=5708.5` over budget | 228 / 184 / 44 / 0; proofs 1020.6, gradle 608.6, gen 139.1, solo 91.5, sets 3034.8 | covering set (generated-tv-cover.sh, frontend/cli 11, review/C2-T1zn) | reach: G 700.1, sets C2-T1zn and M1-T1d (19.9). NR = proofs 1020.6 + tool 399.9 + sets 3014.9 = **4435.4 of 5155.5 (86 %)** | over budget only | docs/runs/C2.md:4855-4906,4907-5199 |
| C2-T1zn, round 3 | 11-28, T | 1313.7; `C=4651.7` over budget | 228 / 184 / 44 / 0; gradle 620.8, proofs 211.7, sets 2807.4 | repairs | as above. NR = proofs 211.7 + tool 365.4 + sets 2786.6 = **3363.7 of 4099.7 (82 %)** | over budget only | docs/runs/C2.md:5236-5247,5276-5507 |
| C2-T1zn, round 4 | 11-29, T | 1545.9; `C=5545.3` over budget | 229 / 185 / 44 / 0; gradle 691.3, gen 395.1, proofs 252.2, sets 3226.0 | repairs | as above. NR = proofs 252.2 + tool 678.1 + sets 3201.4 = **4131.7 of 4951.0 (83 %)** | over budget only | docs/runs/C2.md:5550-5561,5585-5817 |
| C2-T1zn, after review | 11-29, T | 749.1; `C=2538.9` over budget | 229 / 77 / 152 / 0; gradle 600.3, solo 90.3, gen 86.9, sets 862.7 | none since round 4 | as above. NR = tool 318.3 + sets 855.6 = **1173.9 of 1871.7 (63 %)** | over budget only | docs/runs/C2.md:5858-5876,5906-6161 |
| C2-T1zr, 1st | 11-30, T | 1800.4; `C=6482.0`, `wall-clock limit` | 223 / 133 / 87 / 1 limit + 2 not started; gen code 1568.2 (limit), gradle 805.1, proofs 175.0, sets 3243.6 | TV walk (lean/AchatesProof 1), review/C2-T1zr | reaches all (counted that way) | C (load 12.43, progressing) | docs/notes/c2-t1zr.md:415-458,471-769 |
| C2-T1zr, 2nd | 11-30/12-01, T | 1810.2; `C=5360.2`, `wall-clock limit` | 223 / 70 / 152 / 1 limit (evidence, started with 25 s left); gen 1505.8, gradle 699.4 | same | reaches all | C (load 8.37) | docs/notes/c2-t1zr.md:772-801,814-1109 |
| C2-T1zr, 3rd | 12-01, T | 657.2; `total ok ... C=1573.2` | 230 / 37 / 193 / 0; gradle 431.5, solo 90.5, evidence 52.8 | same | reaches all | ok | docs/notes/c2-t1zr.md:1112-1138,1151-1401 |
| C2-T1zt, lane L | 11-30, L | 1723.4; `total FAILED ... C=6104.2 f=1.16 judged=5253.2` | 82 / 78 / 0 / 1 FAILED + 3 cancelled; gradle 935.6, diff 316.4, gen 269.8, sets 2640.2 | deep-test heap (frontend/cli 1 build file) | reach: G. NR = tool 804.8 + sets 2640.2 = **3445.0 of 4380.7 (79 %)** | **red** set M5-T10b-port: `No space left on device` in /tmp. **C** | docs/runs/C2.md:6167-6187,6190-6275 |
| C2-T1zt, lane T | 12-01, T | 1095.9; `C=3392.9` over budget | 229 / 144 / 85 / 0; gradle 599.7, proofs 205.8, solo 141.2, sets 1660.6 | same | reach: G 740.9. NR = proofs 205.8 + tool 304.5 + sets 1660.6 = **2170.9 of 2912.0 (75 %)** | over budget only | docs/runs/C2.md:6278-6296,6302-6567 |
| C2-T1zv, 1st | 12-04, T | 385.0; `total FAILED ... C=1501.5 f=1.13 judged=1321.7` | 20 / 16 / 0 / 1 FAILED + 3 cancelled | division lookup (lean/AchatesProof 5), review/C2-T1zv | reaches all | **red** set M8-T5n: the new `ReferenceDivisionTests` module lay outside ScanTest's closure. **P** (same kind as C2-T1n's 1st) | docs/notes/c2-t1zv.md:564-591,604-635 |
| C2-T1zv, 2nd | 12-04, T | 1803.3; `C=5025.9`, `wall-clock limit` | 224 / 94 / 87 / 4 limit + 39 not started; gen 1549.4 (limit), gradle 953.0, proofs 127.6, sets 3666.2 | + census import | reaches all | C (load 10.97, progressing) | reviews/C2-T1zv.md:1062-1074,1079-1305 |
| C2-S1, hand-off | 12-09, L | 1112.8; `total FAILED, over budget ... C=4081.4 judged=4081.4` | every step ok; table not in the repo | token M10 (STATUS.md) after C2-S1-r's 5 sets | - | over budget only | STATUS.md:35 |

**Rule for NR (computed).**
- A row counts as reached when the task's diff touches what it runs:
  - review sets: the sets the diff edits, plus the sets the record's impact rule selected;
  - `proofs`: lean/**, the PROOFS_PATHS scripts, goldens, or where the record says so (C2-F1);
  - the tool rows (gen code, determinism, diff, evidence, mutation, conformance, keys, install, ...): when the record ties them to the change;
  - G: when the diff touches Gradle-module sources (for a data-only diff, the table gives the share both without and with G).
- A diff to frontend/{own,emit,ir,lift}, lean/AchatesProof or goldens counts as reaching every row ("reaches all", NR 0).
- `lake build` above 1 s is a cold library in the worktree, and is counted as not reached.
- What is not reached ran because its memo key moved, at the granularity the key has:
  - tool steps: the whole checkout minus docs, plan and agents (`scripts/gate.sh:978,1155-1170`);
  - `proofs`: every byte of lean/, plus PROOFS_PATHS, plus the install key, which covers the main sources of every Gradle module (`scripts/gate.sh:777-789,1662-1693`);
  - sets: their declared reads (`scripts/gate.sh:1150-1153,1367-1369`);
  - Gradle: never memoized (M7-rerun).
- The impact rule itself missed sets twice (C2-T2b: M3-T13a; C2-T1w: M3-T12), so "not selected" is the record's own reach, not proof that a set cannot be reached.

### Totals

- **Gate runs recorded: 59.** 52 have a wall time, together **64,183.2 s = 17.83 h**. Not in that sum:
  - 3 runs stopped by the agent's tool limit, with no verdict;
  - 4 merge gates, which have minute times only.
- Of the 64 `Merge C2-*` commits on main, only the 4 red merge gates above are described in the files read.
- Results:
  - 5 ok;
  - 25 over budget only;
  - 9 ended by the wall-clock limit: 4 cold libraries (C2-T1a, C2-T2a, C2-T1e, C2-T1f 1st) and 5 busy-host runs after lean/AchatesProof changes. Each is counted under the cold-library or busy-host reading; C2-T1e's is recorded as a measurement only;
  - 17 red;
  - 3 with no verdict.
- **Share of gate seconds in rows the change could not reach** (34 gates with complete tables; step-seconds, not wall): F = 131,203.5 s, NR = 62,769.5 s = **47.8 %**. Counting G as not reached in the 10 data-only gates as well: 70,175.3 s = **53.5 %**.
  - In the 20 gates whose diff is narrow (cli, scripts, mutation, patches or review sets): **76.9 %** of F (81,603.4 s), or **86.0 %** counting G.
  - The 14 gates whose diff is in the pipeline, Lean or goldens: NR 0 by the rule.
- **Where F went** (34 tables):

  | row class | seconds | share of F |
  |---|---:|---:|
  | review sets | 72,220.5 | 55.0 % |
  | … of which sets the change named | 2,301.6 | 1.8 % |
  | G (Gradle, always fresh: 522.0 to 991.8 s in each of the 32 gates where it ran) | 23,732.8 | 18.1 % |
  | other tool rows | 18,464.9 | 14.1 % |
  | proofs | 13,679.6 | 10.4 % |
  | cold Lake builds | 3,105.7 | 2.4 % |

- `proofs` ran fresh with no reachable input in 12 gates, 153.4 to 1,020.6 s each, **7,820.0 s** in all (C2-T2a, C2-T1c, C2-T2c ×2, C2-T1g, C2-T1h, C2-T1o, C2-T1zg, C2-T1zn ×3, C2-T1zt T).
- `build of generated code`:
  - **1,317 to 1,569 s** in the five gates after a lean/AchatesProof change that recorded it (C2-T1k 2nd, C2-T1n 2nd, C2-T1zr 1st and 2nd, C2-T1zv 2nd);
  - 47.6 to 395.1 s in every other table;
  - it is the step the limit ended in 3 of those 5 gates.

### Every red gate row, with its class

| gate | row | class |
|---|---|---|
| C2-T2b 1st | set M3-T13a (harness self-test named a missing script) | T, in the change |
| C2-T4a merge 1 | set M6-T2a (pin of the reading the change replaced) | T |
| C2-T4a run 2 | gradle build: ToolImageRoutes, CutReply | F |
| C2-T4a merge 2 | gradle build: `s11TwoStarts` | F |
| C2-T7a merge 1 | gradle build: `s11TwoStarts` | F |
| C2-T7a merge 2 | gradle build: ToolImageRoutes, CutCall, ImmutableRoutes | F |
| C2-T1k 1st | gradle build: RefusedCallAnalysisTest | F |
| C2-T1w 1st | set M3-T12 (pinned test literals) | T |
| C2-T1w 3rd | set C2-T1w (set behind decision C2-T1za) | T |
| C2-T1w 4th | set M5-T1a (pinned row count) | T |
| C2-T1x triage 2nd | set M12-T4 (model behind the bound) | T |
| C2-T1x triage 3rd | set M3-T6 (goldens missing from the change) | T |
| C2-T1x triage 4th | set M3-T3c (model behind the bound) | T |
| C2-T1n 1st | set M8-T5n (census closure) | P |
| C2-T1zv 1st | set M8-T5n (census closure) | P |
| C2-T1x builder round 3 | set M8-T7-r5 OVER CAP at factor 1.97 | C |
| C2-T1x builder round 3 | gradle build cancelled | not classified in the record |
| C2-T1zt lane L | set M5-T10b-port: disk full in /tmp | C |

- Rows the limit ended (all C, counted): proofs, gen code, evidence, keys and some sets, in the 9 limit gates above.
- One defect showed in no red row: set C1-S5-f1 printed `ok` over 6 FAIL lines in C2-T1o's and C2-T1s's gates. It was found by reading the log; T, on main before.
- **Gates that found a product defect: 2 of 59.** C2-T1n 1st and C2-T1zv 1st, both by the same set, M8-T5n's census-closure check, on new trusted Lean test modules of the task itself. No red row in C2 was a wrong verdict or value from the pipeline.
- **N: 0.** The task's own change met all 8 T rows: set pins or models it moved, its own harness self-test, and goldens left out of it.

### How the gate reports memo hits today

- In the table, a hit is a row whose result is `ok (memoized)`, with `0.0` seconds and `-` for the limit and CPU (`scripts/gate.sh:245-246,519-520`). The log prints `== <step> (memoized: passed before on this tree)`.
- There is no count line and no "seconds saved" figure. The `total` line's C and judged sum only the CPU spent, so a hit adds 0.
- Records count hits by hand ("178 `ok`, 43 `ok (memoized)`"). Over the 34 tables, 2,216 of 6,665 rows (33.2 %) were hits. Per gate this ranged from 0 (red gates that stopped early) to 193 of 230 (C2-T1zr 3rd).
- Memos inside a step show only in that step's own summary line, never in the table: the per-method D8 memo of diff, conformance and evidence (`...; N memoized`, e.g. docs/runs/C2.md:3189), and per-file fixture compiles.
- The store is `$ACHATES_CACHE/gate` (default `<cwd>/.achates-cache`; `scripts/memo.sh:3-13`). Only a pass is stored.
