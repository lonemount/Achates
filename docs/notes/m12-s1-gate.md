# M12-S1: the gate after the hand-off's commit

Decision "M12-S1", item 8. One `make gate`, alone, on lane T (cores 0,2,4,6; this container 16 GB), on `3a4c0a8e6` (the hand-off's commit on `main`'s `03e3dbd5f`), 2026-11-16 18:00:24 to 18:18:17 UTC; the 1-minute load 1.22 at the start, 3.29 at about 9 minutes, 3.36 at the end. Command: `make gate` (by `build/s1/gate.sh`, which prints the start, the end and `/proc/loadavg`, run detached and waited on by its pid). Raw log: `build/s1/gate.log`, 3,222,319 bytes, sha256 `b91664324fd0fdb84a9861779aca4e1b381d3da3e306125370e30d62e481cbc5`; over 1 MB, not committed.

**Reading (CLAUDE.md's rule): it failed only over its budget, so it counts and is not rerun.** Every one of the 220 rows is ok (183 memoized, 37 fresh); no set is over its cap; nothing was ended by the wall-clock limit.

The lines that decide:

```
total FAILED, over budget wall=1072.5 budget=600 limit=1800.0 C=2645.3 f=1.00 judged=2645.3 Q=4/1 S=2400.0 (wall over the budget)
44 Test tasks: 42 executed, 2 no-source
gradle build                                 ok                566.8   1791.2      4.2
lake build AchatesExec AchatesProof conformance ok                917.4   1797.6   1165.7
make check-promise                           ok                  0.1   1777.3      0.0
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  2.5   1780.0      0.6
semantics sentence citations                 ok (memoized)       0.0        -        -
proofs                                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 0.8): factor 1.00 at 0.0 s, 1.05 at 1025.9 s, 1.09 at 1046.8 s, 1.00 at 1072.5 s
```

The wall went to the Lean library's cold build (917.4 s, 1,165.7 CPU s) and the Gradle build (566.8 s); the fresh review sets were M0-T5, M12-T5d, M12-T7a, M12-T7d, M12-T7f, M6-S1-f4 and the quick ones of M2 to M5.
