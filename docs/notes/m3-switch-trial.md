# The trial of the switch to M3 (M2-S3, 2026-10-03, architect)

`plan/M2-tasks.md` M2-S3 asks for a trial at M3 before the milestone line moves. The operator asked for one gate run in a scratch copy, and that is all that ran. Decision "M2-S3", item 2, has the conclusion. M3-S1 in `plan/M3.md` is the step it leads to.

## How it ran

- **The copy.** `git clone` of branch `M2-S3` at `870294b` (main after `Merge M2-T6b`) into `/tmp/achates-m3-trial`, with a local `main` at the same commit, so that `make check-roles` has an empty range. The copy is outside the repository and nothing of it was committed.
- **`STATUS.md` in the copy**, in the form the switch commit will have:
  - `**Milestone:** M3`;
  - no entries under "Waiting fixtures" (every one named M2-T2b, M2-T2c, M2-T3b or M2-T3c, all done);
  - no lines under "Done this milestone".

  The edit was left uncommitted. The content hash covers the working tree.
- **The run.** `make gate` once, in the foreground of a background shell, in the agent container. Two cores of quota (`cpu.max 200000 100000`). Load average 8.97 before the run and 8.63 after, on 4 cores.

## Result: `FAILED` at the golden step (37.7 s in the gate's total, 52.6 s of wall time)

```
tier gate: step                              result          seconds   budget      cpu
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.8    598.9      0.4
achates fixtures lint                        ok                  0.8    598.1      0.6
achates fixtures build                       ok                  3.3    597.2      1.8
achates fixtures list                        ok                  1.6    593.9      0.9
golden IR and Lean of the fixtures           FAILED (1)         18.6    592.2      5.5
lake build AchatesExec AchatesProof conformance cancelled             -        -        -
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED             37.7    600.0
```

The output of the golden step:

```
MISSING golden: javac/review/M2-T6a/EmitShapes.ir.json (fixture of M2; `achates fixtures golden --update`)
MISSING golden: ecj/review/M2-T6a/EmitShapes.ir.json (fixture of M2; `achates fixtures golden --update`)
golden IR: 530 document(s), 528 equal, 0 missing (listed), 2 failure(s), milestone M3
MISSING golden: javac/review/M2-T6a/EmitShapes (fixture of M2; `achates fixtures golden --update`)
MISSING golden: ecj/review/M2-T6a/EmitShapes (fixture of M2; `achates fixtures golden --update`)
golden Lean: 2650 module(s) in 530 package(s), 2640 equal, 0 package(s) missing (listed), 2 failure(s), milestone M3
```

The fixture build at M3 says: `530 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M3` (compile memo: 494 from the store, 0 compiled).

## What it shows

- **The one known blocker.** `tests/fixtures/review/M2-T6a/EmitShapes.java` (javac, ecj) has no goldens. At M2 a fixture of the current milestone without a golden is listed and not failed. The M2-T6a review left these goldens to triage, and M2-T6b did not write them. At M3 the fixture belongs to an earlier milestone, so the gap fails the step: 2 IR documents and 10 Lean modules (five a package) are missing.
- **Passed at M3:** content hash, install, lint, fixture build (no part waits, none deferred), fixture list.
- **Coverage at M3**, run alone in the copy after the gate (`bin/achates coverage`, 1.5 s, not a gate run): `coverage M3: tables M1, M2, M2.kotlin, compilers javac, ecj, kotlinc`, 1,173 active judged parts, 347 of 347 requirements met, `coverage M3: ok`, exit 0. With no `[M3]` table, the three tables of M2 are earlier ones and are checked hard.
- **Not reached:** every step after the golden step. The gate stops at the first failure and cancels the rest: the Lake build, the Gradle build, the review sets, the build of generated code, conformance, determinism and the differential. `evidence --all` is skipped by `scripts/gate.sh` whatever the milestone (`skip "evidence --all" M3`) until M3-T6 adds the command.
- **Review sets that read the milestone** (read in their files, not run): `review/M1-T2` (`Drive asm <milestone>`: its `frameTop` cases run from milestone 2, so 3 behaves as 2), and `review/M1-S1` and `review/M2-T6a`, which list a golden that is missing for the current milestone and do not judge it (`M2Goldens` reads parts of milestone M1 and M2 only). `review/M2-S1` selects files by their own `milestone: M1` header. None of them was run at M3.

## Also checked in the copy (for the hand-off, not the switch)

`bin/achates extract --compiler javac --classpath build/fixtures/javac/java/spec/UnsupFloatCmp --entry 'spec.UnsupFloatCmp#cmpFloat(II)I'` refuses the method with `FLOAT` reasons only (10 of them) and no `UNSUPPORTED_INSN`. M2-F8's finding about `ifge`, `ifle` and `goto` was expected to close with M2-T2c, and it has.
