status: approved

Diff range: `main...M6-flake8` (base `56ca80397`), path `tests/fixtures/review/M3-T1c/`: `tools/Judge.java` (`jvmFirst`), the
plant tools `tools/plant8.sh` and `tools/DocPlant8.java` (neither carries a marker; `run.sh` runs neither), and `README.md`, section
"M6-flake8 reviewer step".

Implements: the person's brief for M6-flake8's reviewer step (2026-10-21), after triage's record `docs/runs/m6-flake8.md`. The
texts it follows:
- PLAN §9.2 and D13, and §11.6 (no rule relaxed);
- `plan/M5-tasks.md`, M5-mutdeep-f2's eighteenth note (Ξ1 to Ξ3);
- `docs/ir-spec.md` section 5, rule 8 ("Why every count is checked first"), and A9;
- `docs/promise/same-behavior.md` section 5.

## The step (reviewer, 2026-10-21, lane L1, cores 8,10)

**Triage's answer.** The model's answer is the text's: the 63 negations make the second count -5, which gives
`NegativeArraySizeException` by JVMS §6.5 and ir-spec line 651. There is no finding against `main`. So the set does not stay as it
is. The row `Depth#cubeMiddle (49899440, 5, 308648513)` was decided by the harness's 10 s limit on a JVM run that allocates
49,899,440 references (about 200 MB) before it tests the second count. The red was M6-T6's lane-T gate at `90136b5f9`.

**Property.** No row of `review/M3-T1c` depends on the host's speed.
- A JVM run whose first allocations exceed the bound that the kit's interpreter puts on its own run (2^22 elements) is not a value
  comparison under the 10 s limit. It is skipped before the JVM runs, by that same bound, and counted. The texts give that case's
  end as the heap's (A9: `OutOfMemoryError` on a small heap) and keep differential sizes small.
- Every other case is compared as before.
- A planted wrong model of an array dimension turns the set red.

**The change.** Before the harness runs the product's document, the judge adds a charge after the first count's check of each
`multianewarray` of two or more counts.
- The charge is an `if` on the OR of the later counts. When one of them is negative, it allocates what the pinned JVM allocates
  before it throws: the outer array, and row 0 of each dimension while the counts before it are positive (HotSpot's
  `multi_allocate`). The arrays go into a fresh `int[]` local.
- The interpreter's bound then makes the run a model skip. Otherwise the run throws at the next check, as before.
- When no later count is negative, the copy runs one extra statement.
- A site that is not rule 8's shape is a problem of the file.

Not changed:
- any limit: `jvmTimeoutMs` 10 s, `Interp.maxAlloc` 2^22, `Harness.maxSteps` 3,000,000;
- any input: the same `Random` stream, seed 7, so no case is redrawn;
- any comparison of a run that is made;
- any expected document;
- the kit (`docs/notes/ir-spec-check-m3`), `run.sh`, `docs/promise/**`, and any trusted path.

**What moved.** Old judge (HEAD's `Judge.java`) against the new one, with `HARNESS_DEBUG=1`.
- Gate's form: in `Depth` (javac and ECJ alike), `cubeMiddle (49899440, 5, 308648513)` and `gridSecond (63, 25032825)` were
  compared before, after 200 MB and 100 MB first; `cubeMiddle (2147483647, -2147483648, 0)` was a JVM OOM skip. In `Refusals`,
  `multiThree (247159880, 2, -2147483648)` was compared before, after about 990 MB first; `(5, 2147483647, -2)` was a JVM OOM skip.
  All five are now model skips. `threw` goes 277 to 275 and 33 to 32; `returned` and `mismatches` are unchanged.
- In both forms, every other skip line, summary and document of section 1, and all of section 2, is identical.
- `--deep`'s form: the 38 + 11 JVM OOM skips of the old judge all belong to this case. One more compared run became a model skip:
  `multiThree (32767, 196632643, -1683662482)`, 786 MB first.
- `Kt`, and the 400 + 2 × 120 random programs, are identical.

**Plants.**
- `tools/plant8.sh`, run in the gate's form:
  - P0 (control): all ok.
  - P1 (the later checks dropped): red, through V-NEW-1 and the kit's lifters.
  - P2 (the 2nd and 3rd counts swapped in the checks and the allocation, rule 8's shape kept, so the charge applies): red, with 4
    mismatches in `Depth` (`cubeMiddle (1, -1, 65)`) and 4 in `Refusals`.
  - P3 (the middle check dropped): red.
- `tools/DocPlant8.java` (the document plants, through `jvmFirst` and the harness):
  - none: 0 mismatches.
  - middle check dropped: 22 mismatches.
  - later checks dropped: 24 mismatches.
  - later checks after the allocation: 24 mismatches.
  - Each planted document also gives the judge's rule-8 problem at both sites.

**Runs.** All ok, on lane L1 (2 cores, quota 2; host load 5.2 to 8.5):

| run | wall | CPU | old judge |
|---|---|---|---|
| alone, free | 7.0 and 8.8 s | 13.1 and 14.9 s | 7.4 s, 13.6 s |
| beside `review/M3-T1a`, started together | 14.7 and 14.8 s | 13.3 s | 14.1 s, 13.8 s |
| `--deep` | 29.7 s | 58.4 s | — |

`review/M3-T1a` itself was all ok each time, at 16.6 to 16.8 s and 18.6 CPU s.

**Next:** the gate on lane T. Then a reviewer's round on this request: does the charge match the pinned JVM's order? Did any
compared run other than the listed ones move? Is a wrong model that the old judge caught now missed?

Gate: `make gate` on `bcb28b2c5` (main `de463bcd1` merged), exit 0, wall 276.1 s of budget 600, judged 763.7 CPU s (C=767.5, f=1.00); every step ok, no red in the M3-T1c set.

## Round 1 (reviewer, 2026-10-22, lane S2, cores 16-19): approved, no finding

**Checked first.** The request is committed (`74e09a73b`, first line `status: requested`). Its lane-T gate is recorded green after it: `make gate`
on `bcb28b2c5`, recorded at `ec9943dc1`. No earlier round, so there is no earlier finding to read again. The diff on the paths the request
names is `tools/Judge.java` (`jvmFirst`, one call site, which `judge` serves for the files and for both random modes), `tools/plant8.sh`,
`tools/DocPlant8.java` and the README section. `run.sh`, `expected/`, the kit, `docs/promise/**`, `lean/` and `frontend/` are unchanged.
No golden changed and no `assumes` word is new.

**The property** (from the request and the texts). No row of review/M3-T1c depends on the host's speed. A JVM run whose first allocations
before a later count's `NegativeArraySizeException` are over the kit's bound (2^22 elements) is a counted skip, decided before the JVM
runs (A9; PLAN §9.2, "keeps array sizes small"; the 10 s per call is a limit, Ξ3). Every other case is compared as before, and nothing
of a made run's comparison changes (§11.6). The charge is the pinned JVM's order (ir-spec section 5, rule 8, "Why every count is checked
first"). A wrong model of a dimension is still red.

**Filed:** `tests/fixtures/review/M6-flake8/` (`run.sh`, `README.md`, `tools/Charge8.java`, `tools/Power8.java`, `tools/plantj8.py`).
- `run.sh` passes on the branch: all ok, 21 s wall, 29.3 CPU s alone (load 1.75 at start). No file carries the marker.
- The set does not judge wall-clock time (the harness's 10 s is a limit there, as in review/M3-T1c), so it is not a timed set.
- Its own power: five wrong charges (`tools/plantj8.py`) each fail Charge8, with 5 to 160 failed checks. Each also fails the checks below.

**What I tried, and none of it broke the change:**
- *The JVM's order* (the request's first question). The pinned JDK 21.0.12 was read with `getCurrentThreadAllocatedBytes` around a
  `multianewarray` that throws, on 2 to 6 counts, every position of the negative count, zero rows and zero first counts. It ran on the
  interpreter, on C1, on C2 after warming (the shapes C2-compiled, `PrintCompilation`) and under `-Xcomp`. Every time it allocated the
  bytes of exactly the arrays of `multi_allocate` as code reads (the outer array, then row 0 while the counts before are positive, nothing
  past a zero), and never twice (no re-execution after C2's deoptimization). The charged run's elements equal those arrays' (C2 and C4,
  `Charge8`).
- *The outcome and the bound.* On 57,145 checks the charged document's outcome is the plain one's. It also agrees with the JVM on a count
  that is an expression of the others (the OR reads it where the check does), on two sites, one in an arm, on a site in a loop and on a site
  in a callee (the bound is the top-level run's). Under 2^22 the run is a skip exactly when the JVM's first allocations are over it
  (`(2^22, -1)` and `(2^21, 2^21, 0, -1)` throw; `(2^22 + 1, -1)` and `(1, 2^22, -1)` skip). The product's documents give the rule-8 problem
  nowhere.
- *What moved* (the second question). Main's `Judge.java` and the branch's were run with `HARNESS_DEBUG=1`, in the gate's form and in
  `--deep`'s with Kt.
  - Exactly the request's inputs moved, and nothing else: no other line, skip or document of section 1, and no line of section 2.
  - Main's 3 and 87 JVM skips are all `OutOfMemoryError`, and each became a model skip at the same input.
  - `--deep` has one more: the compared `multiThree (32767, 196632643, -1683662482)`.
- *Power* (the third question). Each count of each site was planted in copies of the expected `Depth` (javac) and `Refusals` documents:
  negated, plus or minus 1, 0, 1, -1, sign bit set, sign bit cleared, complemented, doubled, shifted left by 22, low 8 bits, or swapped,
  in the check and the allocation alike. Each was run through main's way and through `jvmFirst` on the gate's draw (`tools/Power8.java`).
  - Of 155 plants, 135 were caught by both and 20 by neither. Those 20 make the counts large, so the kit's bound skips them both ways;
    `gridBoth`'s swap is of two equal counts.
  - None was caught by main's judge alone. The request's plants reproduce: `DocPlant8` gives 0, 22, 24 and 24 mismatches; `plant8.sh`
    P0 is all ok and P2 is red with 4 + 4 mismatches.
- *What still waits on the 10 s limit.* The harness's JVM calls, timed in a copy of the kit, take at most 26 ms in the gate's form and
  233 ms in `--deep`'s on the branch. Such a call holds the result's formatting, and the model's bounds keep it under 2^22 elements.
  That is a limit by Ξ3.

**Not findings** (no text makes them defects):
- The charge's statement (C6 pins it, one per execution) can turn a run within that many statements of `Harness.maxSteps` (3,000,000)
  from compared into a model skip. The request states that cost; no text pins the kit's count of statements; no run of either draw is
  near it (the old/new diff).
- Under a wrong model the charge uses the model's counts, so the JVM can still make its real large first allocation (`gridSecond`'s
  first-count plants take 11 to 14 s in Power8). Such a model is red anyway.

**Next.** The paths are untrusted (the reviewer's set), so no affected deep follows. Next is `ops/finish M6-flake8`.

