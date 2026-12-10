# M7-S1: the gate (lane S1, 2026-10-24)

One `make gate` on lane S1 (cores 12–15, nothing timed beside it; the host's 1-minute load 2.6 at the end, 5-minute 6.3) on `eada9ff10` (the trim's commit), in the foreground. The log is `build/gate-M7-S1.log` (1535152 bytes, 16,701 lines, sha256 269225e1b1f0969a…), not committed; the command makes it again.

- **Total:** `total FAILED, over budget wall=1103.0 budget=600 limit=1800.0 C=4032.4 f=1.00 judged=4032.4 Q=4/1 S=2400.0 (wall over the budget)`.
- **Every step finished and ok:** 166 rows, 82 of them memoized, none `FAILED`, none `OVER CAP`, none ended by the wall-clock limit (1,800 s). `gradle build ok 1009.3 1794.7 5.5`: every Gradle `Test` task executed (`44 Test tasks: 42 executed, 2 no-source`), as M7-rerun's rule asks; the review sets ran beside it (the largest: M3-D2spike 97.9 s wall, mutation runner self-test 96.6 s).
- **The probe during the run:** quiet CPU 0.8, factors 1.75 to 2.08 from 327 s to 1,075 s (the per-set rows are judged with them); the total line's factor is the last reading, 1.00.
- **Reading:** a gate that fails only over its budget counts (CLAUDE.md, "Always"; PLAN §10.3 item 8): recorded here and in decision "M7-S1", item 9, and not rerun. The merge gate (`ops/finish M7-S1`) is the gate that must be green.
