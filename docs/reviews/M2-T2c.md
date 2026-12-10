status: approved

# Reviewer step: M2-T2c — the structurer in the CLI (`plan/M2-tasks.md` M2-T2c, last bullet)

**Reviewer:** 2026-10-02, on branch `M2-T2c` after `git merge main` (main at `2fd0213`: M2-F3b made `callPick` of
`CallStatic` a `REJECT`, which clears finding (7) of the builder's list). Not a review of a trusted diff: the task is
untrusted and the branch changes no trusted path. The step the plan names is the reviewer's own sets, brought in line with a
lifter that now translates branches and calls, plus the six reviewer fixtures the builder's "Findings" entry lists (loops that
wrap or never end within their header bounds, now that `achates diff` applies `bound`).

## The property

A judged `ACCEPT` part is compared with the JVM on inputs where the method ends (`docs/fixture-format.md` 9.2: a bound is for
inputs whose cost, not whose meaning, is the problem; a timeout is a mismatch, D13), and every reviewer judge vouches only for
what it reads: the M1 sets' tools are M1 lifters and readers, and a golden now holds M2 constructs and the closure's callees
(`docs/testing.md` section 3).

## Decisions, from the bytecode and the JVM

Each bound keeps every input where the method ends and leaves out only inputs on which neither side ends (a wrap through 2³²
steps, or no end at all). None hides a mismatch: no left-out input has an outcome.

| Fixture, method | What the loop does | Decision |
|---|---|---|
| `M2-T1d/Edges.asm` `selfBranch(I)I` | `dup; ifeq L` on p0: returns p0 unless p0 = 0, which loops for ever on both sides | `bound: #0 in 1..100` |
| `M2-T1d/Edges.asm` `spin()I` | `goto 0`, no parameter, no return: ends on no input | no longer a judged part (the listing keeps it; `tools/Blocks.java` reads every method of the class and still checks its block form) |
| `M2-T1d/FlushReaders.asm` `cmpBothRead(I)I` | the test `s0 < s0 + p0` is taken at once for 0 < p0 ≤ 2³⁰ and never for p0 ≤ 0 (one round); above 2³⁰ the sum wraps and the loop counts p0 down | `bound: #0 in -100000..100000` |
| `M2-T1e/CallOrder.asm` `spin(I)I`, `divThenSpin(II)I` | `spin` counts p0 down to 0: a negative p0 wraps through 2³² steps (the JVM finishes in under 2 s, the model does not) | `bound: #0 in 0..1000` for both (`divThenSpin`'s `#1` stays free: the division by zero before the call is the point) |
| `M2-T1e/Shape.asm` `emptyBlockThreads(I)I` | A counts p0 down to 0 (p0 rounds; p0 ≤ 0 ends in one) | `bound: #0 in -100..1000` |
| `M2-T2a/LoopShapes.asm` `guardThenLoop(II)I` | after the guard (p0 ≤ 0 returns) the loop counts p1 down until p1 = p0 − 1: p1 < p0 wraps | `bound: #0 in -5..5, #1 in 5..60` (p1 ≥ p0 on every row; 1 to 60 rounds) |
| `M2-T3b/Overloads.java` `f(I)I`, `f(J)J`, `f(II)I` | `f(int a, int b)` did `r = r + f(r)` with `f(r) = 0` for `r ≤ 0`, so `f(-2, 1)` never ended, and through `f(long)` neither did `f(int n)` for n ≥ 2 nor `f(long n)` for n ≥ 1 (`Emit.java` skipped those rows as `diverges`) | the program: `r = r + 1 + f(r)`, so every round raises `r` and the three `f`s end on every input; the bounds `-7..7` stay. The fixture has no golden yet (M2-T6a writes it), and the review set's own judge passes on it in both D2 modes |

A bound alone for `Overloads` would have had to be `n ≤ 1`, `n ≤ 0` and `a ≥ b` (or `(1, 2)`): the loops would never run, and
the edge `f(long) → f(int, int)` never be exercised. The one-token change keeps the fixture's purpose (overloads whose loop
functions carry the suffix, calling each other) and makes the recursion well founded.

**The M1 sets.**

- `review/M1-T1a/Refuse.java` `nb(Z)I` and `review/M1-S1/Mixed.java` `viaHelper(I)I`: `ACCEPT`, `evidence: diff+monitor`,
  `milestone: M2` on the part (the method is modeled from M2). Both pass the differential at `quick` (the explanations are
  below each class, so the methods' lines, which the goldens pin, stay). `nb`'s golden is an `if` over `ofBool(p)` with the
  arms `0` and `1`, which is what `iload_0; ifne; iconst_1; goto; iconst_0; ireturn` does; `viaHelper`'s is `t1 = call
  Helper#twice(a); return t1` with the callee's record in the document (L19, 7.1).
- The expected documents of `review/M1-T1a` are unchanged: they are the M1 lifter's documents (`Lifter.lift`), which
  `frontend/lift`'s `GoldenTest` compares with them byte for byte, so they cannot become the M2 documents. What changed is
  the statement of their scope (README, `run.sh`) and a new check, `Canon golden`: the tool's golden under
  `tests/fixtures/expected/ir/javac/review/M1-T1a/` must be the same bytes as the expected document on every record but
  those the header gives to M2 (a method part with `milestone: M2`), which must be refused in the expected document and
  lifted in the golden, with no record this set does not expect. On the branch: `nb` is the one difference, as the header
  says.
- The M1-S1 judge (`tools/Goldens.java`, `Relift`, `Reemit`, the M1-T1a `Canon`) reads each record of a golden by what the
  M1 subset says about it: a method Relift lifts or refuses for M1 reasons alone is judged as before (its record byte for
  byte, Canon's validation and JVM run, its Lean text); a method Relift refuses for M2 instructions alone (a branch, `goto`,
  a switch, `invokestatic`, `lcmp`) is the M2 lifter's and is listed as `skip`, the golden having to hold a body or a
  refusal with M2 codes only; a method refused for both must be refused in the golden with Relift's M1 reasons once the M2
  codes are left out. A golden with any M2 record is judged record by record (canonical bytes of the M1 records in place,
  Canon on the golden with the M2 bodies left out, each M1 definition and each module's head verbatim in the golden Lean,
  overload suffixes counted over the whole document); a golden without one is judged as a whole, as before. `Live.java`
  (M2-S1) uses the same entry and is unchanged. M1-S2's plant for `Mixed` is now a wrong constant in the closure callee's
  record (the old pattern, a refusal offset, is gone); the wanted summaries of M1-S2 and M2-S1 carry the new count.

## Fixtures filed

No new fixture: the files changed are the sets above (`tests/fixtures/review/{M1-S1,M1-S2,M1-T1a,M2-S1,M2-T1d,M2-T1e,
M2-T2a,M2-T3b}`). No golden changed in this step, no verdict was edited to match the tool (the two `ACCEPT`s follow the
spec: L16 and L19 model those methods from M2), and no trusted path changed.

## Tried, and what it showed

- Planted in copies of the goldens (`build/`, not committed): a wrong `at` in `tryDiv`'s record and a wrong constant in
  `Helper#twice`'s record are caught by the rescoped judge (the record, V-RSN-2, and the refusal comment of `Funs.lean`);
  an `iadd` written `isub` in `Mixed`'s `Funs.lean` is caught by the definition check; a wrong `cmp` (`icmpne` → `icmpeq`)
  in `nb`'s record is **not** caught by the M1 reader, as designed: `nb` is judged by the differential (2 rows, both
  booleans), and the M2 readers of the M2-T1a, M2-T1d, M2-T2a and M2-T1e sets read such bodies.
- The six fixtures at `quick` before the gate: 45 methods, 10,393 rows, 0 mismatches, every former timeout gone. The four
  sets whose tools read the bounds (`M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T3b`) pass alone: 44, 35, 23 and 56 CPU s.
- `bin/achates diff --method all --affected --profile smoke` once after the Done line moved (49 methods, 3 s: the memo
  held the rest from the builder's runs). `make t0`: 28.6 s. **`make gate`: green, 588.0 s cold** on two cores, with the
  195 newly active parts (the "build of generated code" step 493 s, 311 CPU s: the Lean packages of every newly judged
  fixture; the second run is memoized); every review set's `cpu` under 60 (largest `M2-T3b` 51.8, then `M1-T6` 39.3);
  `diff --profile quick` 2,969 methods, 726,671 rows, 0 mismatches; `fixtures build` 395 built, 289 parts still waiting
  (those that name M2-T2b); M1-S1 `68 fixtures judged, 105 without goldens, 2 methods of M2 outside this reader, 0
  failures`.

**For later tasks.** M2-T6a writes the goldens of the M2 review sets, `Overloads` included; the M1-S1 judge will then skip
their loop and call methods and judge the straight-line ones. The gate's cold time on two cores is now 588 s of 600 with
the newly active parts; a merge's gate has four cores (decision "M2-cores"), and the architect's reducer (decision
"M2-plan2", item 5) is the place to bring it down.
