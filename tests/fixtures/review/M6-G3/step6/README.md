# M6-G3: the reviewer's step on the review sets (records)

The reviewer's step on the review sets (`docs/notes/m6-g3.md`, section 7, step 6, and section 8), 2026-10-20, lane L2, on branch
`M6-G3` after triage's mutate line (`ba56aac37`). The verdict and what each record shows are in `docs/reviews/M6-G3.md`, "Reviewer step
on the review sets". This directory is no set: it has no `run.sh` and no file with the fixture marker. The set changes are in the sets
themselves (`review/M3-T6`, `review/M5-T1d-d3`, `review/M2-T6a`, `review/M3-T18`, `review/M3-D2spike`, `review/M3-S1`,
`review/M5-T1-f2`), each with its plant.

| File | What it is |
|---|---|
| `sets.sh` | Every set's `run.sh` once, alone, one after another, with exit, wall, CPU (user + sys) and the 1-minute load: `sets.sh <root> <out> [set...]` |
| `m5t1f2-pre.sh` | Step 0's `r3/m5t1f2.sh` turned round: the reader before UD1 (`ClassFiles.java` of `fbc3c8e6`) as the control, the branch's as UD1; every mutant of `review/M5-T1-f2`'s count "stopped under another rule" read by `r3/tools/cut.py` |
| `records/sets.tsv` | The 104 sets, after this step's changes: all exit 0 |
| `records/check-patches.txt` | `review/M3-T18`'s `--deep` form on the seven entries and `lift-cf2-name-only` alone, judged with the new pins and with the old ones |
| `records/lift-cf2-name-only.txt` | What the eight kept dumps hold for the 100 new files, and `lift-cf2-name-only`'s whole dump by kind and form |
| `records/m5-t1-f2-pins.txt` | Line 22 of both pins, read mutant by mutant (19 and 559 cut CF1 entries left the count, none joined), and the set's runs with the new pins and its thirteenth plant |
| `records/controls-m2goldens.txt` | `review/M2-T6a`'s judge with the JVM on the 13 controls that hold raw classes |
| `records/plants-unchanged.txt` | The plants of `review/M3-T6` and `review/M5-T1d-d3` against their tools before this step, and the sweep's counts with and without the new files |
| `records/reads.txt` | `scripts/gate.sh --prove-reads` on the changed sets, and `review/M2-T6a`'s declaration before and after |
