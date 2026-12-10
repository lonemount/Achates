# M6-flake8 — review/M3-T1c red at `Depth#cubeMiddle` under the ECJ run (triage, 2026-10-21)

Triage only: nothing changed, no gate. Lane L1 (cores 8,10; nproc 2). Branch `M6-flake8` on `main` at `56ca80397`.
Source of the red: M6-T6's lane-T gate at `90136b5f9`, `docs/runs/M6.md` on `M6-T6`, "M6-T6 — lane-T gate before round 3":
`review.Depth#cubeMiddle(III)[[[J (I:49899440, I:5, I:308648513): jvm does not end (10000 ms), model throws java.lang.NegativeArraySizeException`.

## 1. Are the inputs fixed?

Yes. `tools/Judge.java` passes `-Dseed` (default 7) to `Harness.compare`; one `new Random(seed)` is shared by the methods of the class in
`TreeSet` order, and `-Dinputs=25` bounds the count. The header's `bound:` lines are not read. The source, the compiler and the load do not
enter. Main's gate sees the same stream: every run of the set here (3 free, 5 under load) printed the same line for both compilers,
`runs 600 skipped 5 (model 4, jvm 1) mismatches 0 | returned 318 threw 277` (the red run read `threw 276`: the one input that did not end).
`HARNESS_DEBUG=1` lists the five skips: three model `allocation of 2147483647 elements`, one JVM `OutOfMemoryError`
(`cubeMiddle (2147483647, -2147483648, 0)`); the red input is not a skip, it is an ordinary run.

## 2. The case alone

`cubeMiddle` of `Depth` under ECJ and javac, reflection call, `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC`, the JVM given all the time it wants:

| condition | heap | runs | result | time |
|---|---|---|---|---|
| free (load 2 to 12) | default, 1750m, 1g, 600m, 300m; also `-Xint` | 6 + 4 + 2 | `NegativeArraySizeException` every time | 50 to 55 ms (4 ms if the first count is small) |
| 8 spinning shells on the 2 cores (load 15.8 to 16.7) | 1750m | 18 | `NegativeArraySizeException` every time | 209 to 319 ms |

An `OutOfMemoryError` and a result never happened. The whole set (`run.sh`, W 25 to 28 s) was run 3 times free (load 12) and 5 times under the
spinners (load 12 to 18): the row was ok every time, no input did not end. **The red did not reproduce; its cause is not shown.**
Best fit: a stall of the judge JVM at that input in a gate that ran beside the 600 s `gradle build` and three judge JVMs on 4 cores
(load 3.98 to 9.5). What the input costs: HotSpot allocates the first dimension (`long[49899440][][]`, 200 MB of references) *before* it reaches the
negative second count, so a run costs a 200 MB zeroing plus a possible heap growth/full GC; the other 2^31-1 inputs end in 4 ms with an OOM (a skip).
Nothing in the judge distinguishes a slow stall from a hang, and `jvmTimeoutMs` is a constant (10 s) in `Harness.java`.

## 3. What the model and the texts give

`new long[49899440][5][308648513]` in the source is `new long[x][-(-…(y))][z]` with **63** negations (`grep -o -- '-(' Depth.java`; the lifted IR has 63
`ineg`, javac and ECJ alike). 63 is odd, so the second count is `-5`, not 5: the printed `I:5` is `y`, not the count. The text gives
`NegativeArraySizeException`: JVMS 6.5 `multianewarray` ("if any count value is less than zero, … `NegativeArraySizeException`"), `docs/ir-spec.md`
section 4.3 (line 651: `check.newsize(n₁) … check.newsize(n_k)` in the order of the counts, then the allocation; `check.newsize` throws when its length is
negative). The kit's interpreter (`Interp.java`, `check.newsize`) gives exactly that, and the JVM gives it too (above). `lean/AchatesExec` has no
`multianewarray` model (grep), so the "model" of this row is the kit's reading of the text run over the product's IR, and M6-T2b's recomputed
Jdk results do not enter.

**The model's `NegativeArraySizeException` is the text's answer. There is no finding against main and nothing for builder-trusted.**
(Side note, not a finding: HotSpot allocates dimension 1 before it checks the later counts, so for `(2147483647, -2147483648, 0)` the JVM says
`OutOfMemoryError` where the text says `NegativeArraySizeException`; the harness skips an OOM as a resource end, which is the intended reading.)

## Cause and owner

Classification (PLAN §9.6 has no row): **review-set limit flake, load-dependent, not reproduced** — the 10 s wall-clock limit on one JVM run that
costs a 200 MB allocation decides the row when the host stalls. Owner: **the set's reviewer** (`tests/fixtures/review/M3-T1c`, the
judge's `jvmTimeoutMs` and the input pool in `docs/notes/ir-spec-check-m3/src/achates/lift/Harness.java`; a path not mine). The fix is theirs to
choose (for example keep the pool's `Integer.MAX_VALUE`-like first counts from being combined with a negative later count, which costs a large
allocation for nothing; or retry a timed-out input once alone before it is a mismatch); no limit is raised here.
