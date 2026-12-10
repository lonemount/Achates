# Reviewer fixtures for M6-flake8 (round 1, 2026-10-22)

The change under review: `tests/fixtures/review/M3-T1c/tools/Judge.java`, `jvmFirst` (request `docs/reviews/M6-flake8.md`). Before the kit's
harness runs the product's document against the JVM, the judge adds a charge after the first count's check of each `multianewarray` of two
or more counts: when a later count is negative, the model's run allocates what the pinned JVM allocates before it throws (the outer
array, then row 0 of each dimension while the counts before it are positive). The kit's bound on allocation (2^22 elements) then makes a
run whose JVM allocates more than that first a model skip, before the JVM runs it.

**The property.** No row of review/M3-T1c depends on the host's speed: a JVM run whose first allocations are over the kit's bound is a
skip, counted, decided by that bound (A9: a differential run keeps array sizes small; `OutOfMemoryError` is a case to skip). Every other
case is compared as before: the charged run's outcome is the plain one's. A wrong model of an array dimension still turns the set red.
The charge must be the pinned JVM's order (docs/ir-spec.md section 5, rule 8, "Why every count is checked first").

Nothing here carries the fixture marker: the checks are the tools', run by `run.sh [<repo root>]` (21 s wall, 29 CPU s alone on lane S2 at round 1; 26 to 29 s wall, 32 to 34 CPU s alone on lane S1 since M6-flake8-f1).

| File | What it checks |
|---|---|
| `tools/Charge8.java` | A class of `multianewarray` shapes (2 to 6 counts of leaves `J`, `I`, `B`, `Z`; a count that is an expression of the others; two sites, one in an arm; a site in a loop; a site in a callee) compiled by javac and lifted by the product as Judge lifts a file. `model`: on every count vector of a pool (0, 1, 2, 3, 7, 1000, -1; 0, 1, 3, 1000, -1 from five counts on) the charged document's outcome is the plain one's (C1); when a later count is negative it allocates the element count of HotSpot's `ObjArrayKlass::multi_allocate` read as code (C2); under 2^22 it is a model skip exactly when that count is over it, also at the red's sizes (C3); the product's documents give the charge no problem and every shape is lifted (C5); the charge costs one statement per execution of a site when no later count is negative (C6). `c1`, `c2`, `interp`: the bytes the JVM's thread allocates before the `NegativeArraySizeException` (`getCurrentThreadAllocatedBytes`, less a call that throws at the first count) are those arrays' bytes, on C1, on C2 (`-XX:-TieredCompilation -XX:CompileThreshold=100 -Xbatch -XX:-UseCounterDecay`: the shapes are C2-compiled in the warm-up, in the foreground) and on the interpreter (C4); and every call of six counts is measured in one code, read from its calibration: on C2 the five-count calibration plus C2's `int[6]` of the counts (40 bytes), on C1 the five-count one (C4, since M6-flake8-f1). |
| `tools/Power8.java` | Wrong models of a count, in copies of review/M3-T1c's expected `Depth` (javac) and `Refusals` documents: one count of one site replaced, in its check and in the allocation alike (rule 8's shape kept, so the charge applies), or two counts swapped. Each planted document is run by the kit's harness on the gate's draw (seed 7, 25 inputs, the judge's scope: M4 records left out). `-Dold=false` (run.sh): through `jvmFirst` only, each named plant must be caught and the control not. Without it, each plant also runs as main's judge ran it, and a plant caught there and missed through `jvmFirst` fails. |
| `tools/plantj8.py` | Five wrong charges, each a one-text change of a copy of `Judge.java`: `rows-at-zero`, `outer-only`, `last-count-only`, `after-checks`, `negative-row`. run.sh compiles each over the kit and requires Charge8's model checks to fail (5 to 160 failed checks each). |
| `run.sh` | Steps 1 to 4: Charge8 `model`; Charge8 on C1, C2 and the interpreter (up to four counts there); Power8 on 14 plants of `Depth#cubeMiddle` and 2 of `Refusals#multiThree` with their controls; the five charge plants. |

**What the round also ran, outside the set** (scratch under `build/rv-flake8/`, not kept):
- main's `Judge.java` and the branch's, with `HARNESS_DEBUG=1`, in the gate's form and in `--deep`'s (Kt included): the moved inputs are the
  request's, no other line, skip or document moved; the 3 + 87 JVM skips of main's judge are all `OutOfMemoryError` and all became model
  skips at the same inputs; the one more compared run of `--deep` is `multiThree (32767, 196632643, -1683662482)`.
- Power8 with main's way on every plant of its family: `Depth` (javac) 115 plants, `Refusals` 40: 135 caught by both, 20 missed by both
  (`abs`, `shl22` and `low8` make the counts large, so both skip them by the kit's bound; `gridBoth`'s swap is of two equal counts), none
  caught by main's judge alone. The plants of `gridSecond`'s first count take 11 to 14 s each (under that wrong model the JVM makes its
  real first allocations, 100 MB), so run.sh does not run them.
- the harness's JVM calls timed in a copy of the kit: the longest on the branch is 26 ms in the gate's form and 233 ms in `--deep`'s (a
  3.6M-element result shown), against the 10 s limit.
- Charge8's C4 also under `-XX:-TieredCompilation -Xcomp`: 0 failed.

**M6-T1c owner update (2026-10-22).** After main's merge into M6-T1c, review/M3-T1c's `Judge.java` carries M6-T1c's `withFacts` (kotlinc
metadata facts through `achates.kotlin.MetadataFacts`, docs/ir-spec.md 6a, KN1) beside `jvmFirst`. So run.sh's class path gains review/M3-T1c's
three lines: the install's `kotlin` jar, required, and `kotlin-metadata-jvm` in the jar loop. Without them the kit and the tools do not
compile (5 errors, `package achates.kotlin does not exist`). Nothing else changes: the same checks, counts and plants. A wrong charge in
Judge.java (`rows-at-zero`), `x` and `z` swapped in `Depth#cubeMiddle`'s allocation (the control is caught), and no `kotlin` jar each still
turn the set red (`docs/reviews/M6-T1c.md`, "Step (3) after the activation").

## M6-flake8-f1 (2026-10-22, lane S1): check 2's C2 count brought to a forced reading

**The failure.** Once, in M6-G4-r's merge gate on lane T (2026-10-21 20:23, load 0.6 at its start, 7.8 at its end): `FAIL C4
review.Mk8#m6Z(IIIIII)[[[[[[Z [0, 0, 0, -1, 1, 0]: the JVM allocates 56 bytes before it throws, [0] is 16`; green in the gates of
M6-flake7, M6-F3 and M6-flake8.

**Reproduced on `main`, nothing changed** (check 2's C2 command as run.sh had it, one JVM at a time, scratch under `build/f1/`): 1 failed
of 150 alone (host load 5.9 to 11.3: `[1, 0, 1, -1, 3, 0]`, 80 bytes, 40 wanted) and 1 of 120 beside review/M3-T1c run in a loop (load
4.4 to 6.8: `[3, 1, 1000, 1000, -1, 0]`, 8128, 8088 wanted). All three reds are the six-count shape, 40 bytes over.

**Why.** C2's code for a `multianewarray` of more than five counts first stores them in an `int[]` of their number and calls
`OptoRuntime::multianewarrayN_C` (`opto/parse3.cpp`, `Parse::do_multianewarray`); for two to five counts it passes them as arguments, and
the interpreter and C1 keep them in native memory. The `int[6]` is 40 bytes (16 + 24). The calibration call (counts `-1, 0, 0, 0, 0, 0`)
makes it too, so it cancels when both calls run one code. A copy of Charge8 that logs each vector's ten calls shows the reading: every
call 776 bytes (the exception, its message, its trace) on the interpreter and C1 and for two to five counts on C2, 816 for six counts on
C2. m6Z's C2 compile runs on the compiler thread while the main thread goes on. Each of the three reds is that compile landing between a
vector's first calibration call and its first measured call (`[776, 832, 816, 832, …]`: the least calibration 776 is the interpreter's,
the least measured 832 is C2's). The compile's place depends on the JIT's timing twice. JDK 21 runs `-XX:-TieredCompilation` through the
tiered policy (Tier4 thresholds 100, the interpreter telling the policy every 32 calls), which scales the threshold by the C2 queue's
length (`Tier4LoadFeedback` 3). And the compile waits behind what the queue holds, here the OSR compile of `Charge8.main` (2,490 bytes,
about 125 ms). With the old flags, 5 of 60 runs began the six-count vectors before m6Z's code was in. About one such run in ten lands on
the one bad slot of ten. Provoked in the copy, by a warm-up of 150 calls or by an in-process javac just before the six-count warm-up
(the queue busy), the compile landed among the vectors in 20 of 20 runs, and 4 of them read the red, 40 bytes over. Not the cause:
escape analysis (the `int[6]` escapes into a runtime call; `-XX:-DoEscapeAnalysis` gives the same readings), TLAB refills (the thread's
count is the bytes used, not the TLAB; `-XX:-UseTLAB` and fixed 2 KB TLABs give the same readings), the order of the dimensions'
allocation (`multi_allocate`'s, fixed: every red is the six-count shape and 40 bytes; C1 and the interpreter stay steady under the same
provoked compiles).

**The repair (Ξ1: the C2 run taken where its compilation is forced).** run.sh's C2 run adds `-Xbatch` (the `java` manual: background
compilation off, each compile finishes in the foreground before the method goes on) and `-XX:-UseCounterDecay` (no time-based decay
of the counters). Every compile request then blocks, the C2 queue is empty when the policy reads it, and the code changes at a call
count. m6Z's code is C2's from its 194th call on: measured with a warm-up of 150, it changed at that same call in 10 of 10 runs. That is well
inside the 3,000-call warm-up. The per-method `BackgroundCompilation` directive is not enough: in 20 of 20 provoked runs the compile
still landed among the vectors, most likely because the other methods' compiles, still in the background, fill the queue that scales
the threshold. Charge8 now also reads the code from the calibration (C4): each six-count
calibration must be the five-count one plus the `int[6]` on C2 and equal to it on C1. So a reading outside C2's code fails, and cannot
pass as a reading of the interpreter. C1 and C2 runs: 14,875 → 26,404 checks. Nothing loosened, no limit raised: the comparison is the
same exact one, least of five each side.

**What it still guards** (run and recorded):
- Check 4's five wrong charges are caught on every run of the set: 5, 27, 30, 74 and 160 failed checks.
- The same five, planted in `hotspot()` (the JVM's side) of a copy of Charge8, on the forced C2 run. `rows-at-zero` 3,142 failed checks,
  `outer-only` 5,580, `after-checks` 10,726, `negative-row` 9,898: the same counts as on main's Charge8 with main's flags.
  `last-count-only` is no C4 plant: it only changes which vectors are measured, and those are read right. Check 4 catches it.
- The provocations against the new Charge8. Old flags: 10 of 10 red with a warm-up of 150 and 10 of 10 with the queue busy; natural
  runs 5 of 60 red, each a late compile. Forced flags: 0 of 10 with the queue busy. With a warm-up of 150, shorter than the forced
  compile point, 10 of 10 red (the first four vectors are interpreted).

**The long runs on the repair.** Lane S1, nproc 4, one JVM at a time:
- check 2's C2 run: 150 of 150 green alone (host load 1.3 to 20.9, 7.4 to 7.7 s each, was 2.2 s); 100 of 100 green beside
  review/M3-T1c or review/M3-T4a run in a loop (load 2.9 to 12.7; the neighbours green throughout).
- the whole set: 30 of 30 green alone (load 3.2 to 13.1, 26.1 to 28.7 s wall, 32.3 to 34.4 CPU s); 24 of 24 green beside the same
  neighbours (load 2.1 to 13.2, 27.7 to 32.1 s, 33.7 to 35.1 CPU s).

The C2 run costs about 3 CPU s more: the in-process javac's compiles now run in the foreground, and all of them run. The set's cap stays
60 CPU s. The set is not timed.

**The gate's draw is inside the headers' bounds (C2-T1zs, 2026-11-30; the person, 2026-11-21: "make sure all the generated
test cases are closer to real life code and don't go too extreme which wastes resources"; decision "C2-T1zb").** Check 3 ran
`Depth.cubeMiddle` and `Refusals.multiThree` on the kit's whole-range draw, under the charge: a JVM run could still allocate
up to the kit's bound, 2^22 elements, where `Depth`'s header says `x in -3..3, y in -3..3, z in -3..3`. `run.sh` now compiles
the kit as `review/M3-T1c` does (`review/M3-T1a`'s `tools/bounded-kit.sh` and `tools/Bounds.java`), and `Power8` reads the
file's bounds before its first comparison: every argument inside its method's range, both ends among them. Each plant named
in `run.sh` is still caught on that draw and the control is not (15 plants on `Depth`, 3 on `Refusals`); what the charge
itself does at large counts stays checks 1, 2 and 4, on `Charge8`'s own count vectors (0, 1, 2, 3, 7, 1000, -1), which no
header bounds: on the JVM only a vector with a negative count runs, and it allocates the outer array and row 0 of each
dimension before it, at most 1,000 elements each. Nothing else changed: the plants, the seed, the count of
inputs and every expected outcome.
