status: approved
diff range: a6e45360..M5-deeprow-f1 (the builder's 1fc32d9a and 12210cd2, and c9311c1a in round 2; 220e2d7d is the claim)
implements: plan/M5-tasks.md, M5-deeprow-f1 (E1 to E4, step 2); decision "M5-deeprow"; docs/fixture-format.md 9.2 and section 12's `build` row; docs/testing.md 2.2

# Review of M5-deeprow-f1: `elem(p)`, a header bound on an array parameter's elements

## Refresh of two `--deep` plants for M5-deeprow-f3 (reviewer, 2026-10-11, on branch M5-deeprow-f3)

`plan/C1.md`, "Carried from M5-S3", item 1 (b). This is not a review of M5-deeprow-f3's diff, and none was asked for: f3 is
untrusted, and its set is not one of this set's checks. The approval above stands.

**Why.** f3 (`4b0fa60e`) moves the reading of a part's bounds in `DiffUnits` into one helper, `addBoundRanges(..., boolean lengths)`.
The helper runs twice: once for the element and scalar ranges, and once for the innermost lengths that `len(p)` now gives
`DiffInputs.ArrayOptions`. The `no-unwrap` and `len-as-elem` substitutions matched nothing in it, so `run.sh --deep` failed with
"the substitution changed nothing". The other ten plants still match. `no-receiver`, `last-part-wins` and `ctor-receiver` now match
in the shared helper, so their slip reaches both maps, and check 2 still reports it through the element ranges.

**The two new matchers.** Each one plants the same fault in the element-range map as before, and the comparison is unchanged
(`rows`: check 2's `PROBLEM R1` to `R5` lines on top of the branch's).
- `no-unwrap`: `String name = len ? target.substring(4, …) : target;`. Before, the line was `String name = target;`. An `elem(p)`
  target looks up the name `elem(p)`, finds no parameter and puts no range. A scalar target is read as on the branch. In the
  element map, a `len(` target was skipped before (k = -1) and is skipped now (`continue`). Only the lengths pass, which did not
  exist then, still strips `len(`.
- `len-as-elem`: `if (lengths && !len) continue;`. Before, it was
  `int k = Resolver.paramIndex(e.method(), target.startsWith("len(") ? target.substring(4, …) : name);`. The element pass no
  longer skips `len(p)`: it strips `len(` and puts the length range at p's position, as before, and the last entry for p in a part
  still wins. The lengths pass stays the branch's.

**Run.** `tests/fixtures/review/M5-deeprow-f1/run.sh --deep .` on this branch after main `64613cda` was merged (`9356c0ae`) and
the two lines were edited: **all pass**. Checks 0 and 1 are unchanged (34 spellings, 48 targets). Check 2 covers 55 methods and
257,289 rows, the same as round 2. Check 3 is the same as round 2 (deep: index 4,993, negative 10, positive 44, zero 13; the
largest count is 40). The plants report this many lines more than the branch: no-unwrap 258, no-receiver 10, last-part-wins 10,
len-as-elem 8 (`Elems#halfLen`: its part with `len(a) in 0..3` now gives an element range, so the hull with the other part's `0..5`
replaces "no range"; in `#lenAndElem` the later `elem(a)` still wins), ctor-receiver 22, boolean-elements 8,
first-dimension 16, array-type-range 28, object-elements 16, no-elem-syntax 24, elem-space 2 and round1-fold 31. The run took
93.6 CPU s (88.4 user, 5.2 sys) in 145 s wall, at a 1-minute load of 13.2 falling to 9.6. The edit is in the `--deep` part only:
the gate portion and its cost do not change, and the set is still not in `TIMED_REVIEW_SETS`.

**Not checked here.** The set does not judge the lengths that f3 gives (R5 compares element extremes only). Those are covered by
the builder's `DiffUnitsBoundsTest` and observations (`docs/notes/m5-deeprow-f3.md`). No gate was run: the operator runs one on a
quiet host (C1's window).

## Builder repair for round 2 (2026-10-10)

F1: `InputGenerator.fold` uses an unsigned remainder when the range width overflows, retaining the existing calculation for positive widths and the in-range early return. Regression tests cover both half domains and wider proper ranges. No fixture changed. The unchanged `run.sh --deep` passes whole, including all eleven plants; deep `sizeFromElem` passes 5,060 rows per compiler with zero mismatches/timeouts, and all 14 stored evidence results remain equal. T0 passes (107.1/120 judged CPU seconds, 167.1/180 wall seconds). One foreground `make gate` reached its fixed wall limit (1,805.8/1,800 s) on a busy host, with every fully completed step passing and no completed review over cap; retained under the busy-host rule without rerun. Recovered table and interrupted/unstarted steps: `docs/runs/M5.md`, “M5-deeprow-f1 — round 2 repair”. Round 2 is requested.

## Reviewer step (step 2, round 2, reviewer, 2026-10-10): approved

**What was read.** The repair `c9311c1a` (`InputGenerator.fold`, `InputGeneratorTest`, the note, the run record) against the
property below and round 1's F1. Again: `Diff.runMethod`'s memo key, the callers of `fold` (`DiffInputs` scalars, `ArrayInputs`
elements and ramps, conformance `Rows` for `uniform.<k>`), `DiffInputs.inside` and `Profile`. Since round 1, `main` has moved
(`M5-cpubudget-f1` and others) but touches none of `frontend/{verify,diff,cli,fixture}`; a trial merge (`git merge-tree`) is clean.
No golden, stored result, promise file or `assumes` word moves.

**The property** (round 1's, unchanged): every element of every innermost array of a parameter bounded by `elem(p) in lo..hi`, and
every value of a bounded scalar, lies in `lo..hi` in every generated row at every profile, for every range that build admits;
nothing else of the inputs moves.

**The repair.** `fold` keeps `floorMod` for a positive width and takes `Long.remainderUnsigned` for an overflowing one (the whole
range returns early). A width that overflows is the range's count of values read as unsigned, and the unsigned remainder is below
it, so `lo` plus it lies in `lo..hi`. A positive width runs the code it ran before, so no row of a range under 2^63 values moves.

**The set** (`tests/fixtures/review/M5-deeprow-f1/`, unchanged in round 1's parts) passes whole on the branch, with and without
`--deep`. Round 2 adds:
- `probes/Wide.java` (javac), judged by check 2: the other ranges of more than 2^63 values: crossing zero (`-1..MAX`,
  `MIN..0`: 2^63 + 1 values, a width that does not divide 2^64), 2^63 values off zero (`-1..MAX-1`), all but one value
  (`MIN..MAX-1`; `MIN+1..MAX` in two dimensions), three quarters of the type (`-2^62..MAX`, three dimensions), the widest range
  that does not overflow (`0..MAX-1`), two scalars, and a scalar beside an array. Pins outside the range for `crossZero` and
  `scalars` (`probes/pins/`). All of R1, R2, R4 and R5 hold at every profile; R3 at deep (N5 below).
- `--deep`: the plant `round1-fold` (the fold as it was before the repair) replaces round 1's "repair" step. Check 2 reports it
  (31 problems more than the branch: R2 on `Elems#longNonNeg`, `#longNeg`, `#longScalar` and on `Wide`'s `crossZero`, `negZero`,
  `shifted`, `threeQuarters`, `scalars` and `mixed`). The ranges of 2^64 - 1 values were inside even before the repair, since a
  width of -1 sends every value to `lo`. The eleven plants of round 1 are still reported.

Run: check 2 judges 55 method units and 257,289 rows (round 1: 46 and 210,576). Check 3 is unchanged: `sizeFromElem` gives index
4,993, negative 10, zero 13 and positive 44 at deep, and its largest count is 40. Cost alone: 17.3 CPU s (16.5 user, 1.4 sys,
measured at a 1-minute load of 6) in 17 to 26 s wall. `--deep`: 90.7 CPU s in 95 s wall at a load of 12.
`scripts/gate.sh --prove-reads M5-deeprow-f1`: the set passes with only what it declares.

**What I tried that did not break it.**
- `fold` alone, outside the set, over 2,000,000 random `(lo, hi, v)` with `lo < hi` (a quarter of them with `v` at `MIN`, `MAX`,
  `lo - 1`, `hi + 1`, 0 or -1): no result outside the range, and every value inside is returned unchanged.
- A stale memo: `Diff`'s key hashes the whole verify jar (`toolHash`), so the repair misses every stored differential result, and
  no row produced by the old fold can be served. The deep `sizeFromElem` diff gives the following, memoized under the repaired
  generator's key: pass, 5,060 rows each under javac and ECJ, 0 mismatches, 0 timeouts. `bin/achates evidence
  tests/fixtures/review/M3-T4b` gives 14 stored results equal, 164 methods pass.
- Other rows that might move: no fixture header, conformance case (`uniform.<k>`, at most `-40..70`) or pin outside this set has a
  range endpoint of 19 digits, so every other caller stays on the positive-width path.

**Gate.** Not run by the reviewer. The builder's gate (`docs/runs/M5.md`, "M5-deeprow-f1 — round 2 repair") ended at its wall
limit on a busy host before this set started. The set alone, its `--deep` plants and `--prove-reads` are recorded above. The
operator's merge gate must be green. `make t0` before the commit: **ok**, `total ok wall=12.3 budget=60 limit=180.0 C=11.4 f=1.00
judged=11.4` (nothing affected for the smoke diff).

### Notes (not findings)

- **N5.** When a long range holds most of the type's 375 edge values, the range's own values come late: `lo`, `lo + 1`, `hi - 1`
  and `hi` are appended after the type's edges inside the range (`DiffInputs.inside`, M2; `ArrayInputs`, M3-T16a), so those that
  are not type edges come last. Quick's curated rows (60), the curated arrays (fills of at most 17 elements) and 100 random rows
  then never draw some of them. `Wide#scalars` never draws `y`'s `MAX - 2`, `#mixed` never draws `MIN + 2`, `2^62 - 2` or
  `2^62 - 1`, `#nearFullHi` never draws `MIN + 2`, and `#threeQuarters` never draws `-2^62`. Deep draws all of them. 9.2 and
  docs/testing.md 2.2 list these values among the edge values without promising each one at a profile, and the order is older
  than the branch. Putting `lo`, `hi` and their neighbours first would draw them at every profile. That is the architect's call.
  The set judges R3 at deep for these probes (`r3=deep` in `tools/ranges.txt`).
- **N6.** `fold`'s Javadoc ("the value of the range that `v` is congruent to modulo its width") holds for widths up to 2^63. It
  does not hold for wider ranges when `v < lo`: `fold(MIN, -1, MAX)` is `-1`, while the congruent value is `1` (the unsigned
  remainder reads `v - lo` as `v - lo + 2^64`). Every result still lies in the range, which is all the texts ask ("folded into
  the range"). This is a fix to the comment only.
- N1 to N4 of round 1 stand as written.

## Reviewer step (step 2, round 1, reviewer, 2026-10-10): rejected (F1)

**What was read.**
- The diff `a6e45360..12210cd2`: `HeaderParser` (the grammar), `Resolver.checkBounds` (the target's type and range),
  `DiffUnits.addRanges` (the range passed on), `DiffUnitsBoundsTest`, `FixtureBuildTest`, `HeaderParserTest`, the three texts
  (`docs/fixture-format.md` 9.2 and 12, `docs/testing.md` 2.2 "Bounds" and "Memory", `docs/value-format.md` 7) and
  `docs/notes/m5-deeprow-f1.md`. No golden, stored result, promise file or `assumes` word moves.
- Again: plan "M5-deeprow-f1" (E1 to E4, the steps, the acceptance), decision "M5-deeprow" (STATUS.md, "Answered"), and the code
  the change relies on without touching: `DiffInputs` (scalar and array lines), `ArrayInputs`, `InputGenerator.fold`, `Diff`
  (`inputs`, `inputBounds`), `Pins`.

**The property.** `elem(p) in lo..hi` names an array parameter `p` (by name or `#<i>`) whose innermost element type is `byte`,
`short`, `char`, `int` or `long`; `lo..hi` lies inside that type and holds at least two values; any other target is `bound-target`
and any other range `bound-range`. In every generated row of the differential, at every profile, every element of every innermost
array of `p` lies in `lo..hi` (9.2's rule: the type's edges inside the range, `lo`, `hi` and their neighbours, random values folded
in). Two parts that select one method take the hull, or none. Pins, the comparison, the profiles' draws and every other input stay
as they were (E3).

**The set.** `tests/fixtures/review/M5-deeprow-f1/` (README; `run.sh [--deep]`; `reads` declared). No file there carries the
marker: `run.sh` makes scratch roots (milestone M5, no waiting line) and marks the probes there.
- Check 0: 34 bound spellings through `achates fixtures lint`: 11 valid (names, `#<i>`, `$this$f`, parameters called `elem` and
  `len`, the whole long range, beside `len` and a scalar), 21 `bad-bound`, 2 `bound-on-reject`. All as the text says.
- Check 1: 48 one-method fixtures (javac, kotlinc, the assembler) through `achates fixtures build`: 15 build, 23 `bound-target`,
  10 `bound-range`. All as the text says. This covers the builder's cases and adds `boolean[][]`, generic, boxed and `float`/`double`
  arrays, Kotlin's `Array<Int>`, `Array<Array<Long>>`, `BooleanArray`, `Array<LongArray>`, `CharArray` and an extension receiver,
  `int...`, `#<i>` of an instance method (counted without `this`), and `.asm` methods (`#<i>` only; a debug name is refused).
- Check 2: the rows. `tools/Rows5.java` asks the product for the units of the differential (`DiffUnits.fixtures`, as `achates diff`
  and `achates evidence` do) and for every method's lines at smoke, quick and deep (`DiffInputs.lines`, as `Diff.inputs` does). It
  judges them against `tools/ranges.txt`, my reading of each part, written by hand. There are 46 method units (Elems.java under
  javac and ECJ, KElems.kt, AsmElems.asm) and 210,576 rows. The probes cover: every admitted element type in one to three
  dimensions; ranges at a type's edge; `#<i>` after a `long`; one bounded array beside an unbounded one; `elem` beside `len` and
  beside a scalar bound; two parts with the hull, with one part unbounded, and with one part that has `len` alone; an instance method
  and a constructor; Kotlin (an extension receiver, a vararg, `Array<CharArray>`); `.asm`; and pins with elements outside the range.
  R1 (the ranges), R3 (`lo`, `hi` and their neighbours drawn), R4 (the pins first, unchanged) and R5 (an unbounded array untouched)
  hold everywhere. R2 fails on F1 alone.
- Check 3: `review/M3-T4b` (below).
- `--deep`: eleven plants of `DiffUnits`, `Resolver` and `HeaderParser`, compiled ahead of the install. Each one is reported (2 to 210
  lines more than the branch). Then the repair of F1 under "What would hold": with it, check 2 passes whole, and no other row moves.
- Cost alone: 16.4 CPU s (14.6 user, 1.8 sys) in 19.8 s wall at a 1-minute load of 11, with no throttling. `--deep`: 85 CPU s and
  137 s wall. `scripts/gate.sh --prove-reads M5-deeprow-f1` gives the same outcome in the copy as in the checkout (F1 alone).

**The bound on `sizeFromElem`** (`tests/fixtures/review/M3-T4b/Checks.java`). Its part now holds `// bound: elem(a) in -2..40`, as
`newsize`'s count has. The blank line after `package review;` is gone, so `public class Checks` stays on line 41 and no IR golden
moves. The index `i` stays unbounded, so an index out of range before the count is read stays one of the method's behaviours.
Check 3 reads which behaviour each row takes. Smoke gives index 57, positive 2, zero 1 (with no bound, smoke reaches no negative
count either). Quick gives index 155, negative 1, zero 1, positive 3. Deep gives index 4,993, negative 10, zero 13, positive 44. The
largest count is 40, far below 2^26 (the model) and the JVM's limit. The acceptance block's commands, run once after the edit:
- `bin/achates fixtures lint` and `--with-waiting`: 1,209 of 1,209 valid, both.
- `bin/achates fixtures build --out build/fixtures`: 1,690 built, 0 errors. `bin/achates evidence tests/fixtures/review/M3-T4b`:
  14 stored results equal, 0 differ, 0 missing; 164 methods pass, 0 fail; 151 differential results read.
- `bin/achates diff --method 'review.Checks#sizeFromElem([II)I' --profile deep --generated 0 tests/fixtures/review/M3-T4b/Checks.java`:
  pass, 5,060 rows each under javac and ECJ, 0 mismatches, 0 timeouts (2 units, 10,120 rows).
- `bash tests/fixtures/review/M3-T4b/run.sh` names a file that does not exist: `review/M3-T4b` has never had a `run.sh`, and the
  fixture pipeline judges it (the three commands above). The new set's check 3 now judges the file's bounds and rows in every gate.
- Set change recorded in `docs/reviews/M3-T4b.md`.

### Findings

**F1 (filed: `probes/Elems.java`, methods `longNonNeg`, `longNeg` and `longScalar`; check 2, R2). A long range of more than 2^63
values that is not the whole type is not honoured.** `elem(a) in 0..9223372036854775807` on a `long[]` passes lint and build (the
range lies inside `long`). Yet its rows hold negative elements at every profile: 16 at smoke (the ramp patterns of `ArrayInputs.flat`,
`fold(-8, 0, MAX)` is -8), 179 at quick and 8,048 at deep (e.g. -1). `elem(a) in -9223372036854775808..-1` holds positive elements:
50, 231 and 8,129. The cause is `InputGenerator.fold`: `width = hi - lo + 1` overflows to a negative value for such a range. Its
comment says the overflow happens "only for the whole range of a long", but that is not so. Then `Math.floorMod(v - lo, width)` lies
in `(width, 0]`, and `lo + floorMod(...)` lies outside `lo..hi` for every `v` outside it. E2 ("every generated element of the target
lies in `lo..hi`", and 9.2's "random values are folded into the range", which this branch writes) fails for headers that the
branch's own build admits. The builder's test admits the whole long range only, which every `v` lies in. `longScalar(J)J` with
`x in 0..9223372036854775807` is the same fold on a scalar bound (2,452 values outside at deep). It is older than the branch, and
the same repair closes it.

### What would hold

In `InputGenerator.fold`, keep `floorMod` where the width is positive, so that no row of an existing bounded method moves. Take the
unsigned remainder where the width overflows (the whole range never gets there: it holds every `v`):
`return width > 0 ? lo + Math.floorMod(v - lo, width) : lo + Long.remainderUnsigned(v - lo, width);`. Fix the comment too, and add a
unit test with a range of 2^63 values. Then `run.sh` must pass whole: `run.sh --deep` already checks exactly this repair.

### Notes (not findings)

- **N1.** Two entries for one target in one part (`elem(a) in 0..5, elem(#0) in 10..20`) build, and the last one wins silently: the
  rows hold 10..20 only. 9.2 does not say what two entries mean. The same holds for scalar targets since M2. A build error (a target
  named twice), or the intersection, would close it. That is the architect's call.
- **N2.** A narrow element range leaves fewer random rows than the profile wants at deep. `Elems#ints` (`-2..40`) has 4,949,
  `withScalar` (`0..1` beside `5..6`) has 1,579, and `KElemsKt#ext` (`1..3`) has 2,283. The cause is docs/testing.md 2.2's rule: a
  repeated draw does not count, and there are at most three times as many draws. The profile draws as many as before. `sizeFromElem`
  keeps 5,060 rows because its index is unbounded.
- **N3.** `len(p)` beside `elem(p)` parses and builds, but it reaches no input until M5-deeprow-f3 (`lenAndElem`: the lengths are
  those of the run without it). Even so, docs/testing.md's "Memory" already lists `len(p)` among the bounds that keep an
  allocation in check, as E4's text does.
- **N4.** 4,993 of `sizeFromElem`'s 5,060 deep rows stop at the index check, and 67 reach the count. The bound does not change this.
  A bound on `i` (such as `-1..17`) would send most rows through the count, but the plan asks for the element range alone.

**Gate.** Not run. The set fails on the branch by design (F1), and the gate's pool would stop at it. Check 2 and the
`--prove-reads` proof show how the set behaves, alone and in a copy with only what it declares. `make t0` before the commit: **ok**, `total ok wall=45.8 budget=60 limit=180.0 C=14.4 f=1.04 judged=13.8` (the affected smoke diff of `review/M3-T4b`: 28 of 28 pass, `sizeFromElem` run again with its range, 26 memoized).

**Next.** The builder repairs F1 (round 2). The reviewer then runs the set (`run.sh --deep`), and the deep `sizeFromElem` row again
if `fold` changed.
