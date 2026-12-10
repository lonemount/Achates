# Review set M5-deeprow-f1: `elem(p)`, a header bound on an array parameter's elements

The reviewer's fixtures for M5-deeprow-f1 (`plan/M5-tasks.md`, "M5-deeprow-f1", E1 to E3; decision "M5-deeprow";
`docs/fixture-format.md` 9.2 and section 12's `build` row; `docs/testing.md` 2.2, "Bounds"). The record is
`docs/reviews/M5-deeprow-f1.md`. The same step wrote the bound on `review/M3-T4b`'s `Checks#sizeFromElem` (check 3).

**The property.** `elem(p) in lo..hi` names an array parameter `p` (by its name, or `#<i>`) whose innermost element type is `byte`,
`short`, `char`, `int` or `long`; `lo..hi` lies inside that type and holds at least two values. Any other target is `bound-target`,
any other range `bound-range` (build); a bad spelling is `bad-bound` and any bound of a REJECT part `bound-on-reject` (lint). In every
generated row of the differential, at smoke, quick and deep, every element of every innermost array of `p` lies in `lo..hi`, and
`lo`, `hi` and the values next to them are drawn. Two parts that select one method take the hull, or
no range when one of them leaves `p` unbounded (a `len(p)` bound puts none on the elements). Pins stay first and unbounded, and
nothing else of the inputs changes (E3).

**Run:** `tests/fixtures/review/M5-deeprow-f1/run.sh [--deep] [<repo root>]`. About 17 CPU s alone (17 to 26 s wall at a 1-minute load
of 6 to 12), 90 with `--deep`. It needs java, javac and the CLI's install (`bin/achates --version` builds it). `reads` declares what it
reads.

**No marker.** No file here starts with `// achates-fixture`: the probes become fixtures only in the scratch roots that `run.sh`
makes (milestone M5, no waiting line), where it puts the marker on each probe's first line. Some are meant to fail on the branch
(finding F1), and none needs goldens in the tree.

## The checks

0. **Spellings** (`tools/headers.txt`): 34 bound lines, each a header-only listing of a scratch root through `achates fixtures
   lint`, with its outcome: `ok` (11: names, `#<i>`, a `$` name, a parameter called `elem` or `len`, the whole long range, beside
   `len` and a scalar, a single value, which is build's to refuse) or the first lint code (`bad-bound` for 21 spellings,
   `bound-on-reject` for 2).
1. **Targets and ranges** (`tools/targets.txt`): 48 one-method fixtures (javac, kotlinc, the assembler) through `achates fixtures
   build`: 15 build; 23 are `bound-target` (an `int`, a `long` and an `Object`; `boolean[]` and `boolean[][]`, object, boxed,
   `float`, `double` and generic arrays; Kotlin's `Array<Int>`, `Array<Array<Long>>` and `BooleanArray`; a missing name, `#<i>`
   past the end, `#<i>` of an instance method counted with `this`, a scalar bound on an array; in an `.asm` file a debug name,
   `boolean` elements, `#0` of a long before the array and `#2` past it); 10 are `bound-range` (one past each type's edge, a single
   value).
2. **Rows** (`probes/Elems.java`, `KElems.kt`, `AsmElems.asm`, `Wide.java` (round 2), and `probes/pins/` as `corpora/regression`):
   the probes lint and build, then `tools/Rows5.java` asks the product for the units of the differential (`DiffUnits.fixtures`, as `achates diff` and
   `achates evidence` do) and for each method's input lines at smoke, quick and deep (`DiffInputs.lines`, as `Diff.inputs` does,
   with one stand-in for an object parameter). It judges every row against `tools/ranges.txt`, the reviewer's reading of each part,
   written by hand: R1 the unit's ranges are the table's, position by position; R2 every element (and bounded scalar) lies in its
   range; R3 `lo`, `lo + 1`, `hi - 1` and `hi` are drawn at quick and deep (deep only for a table line with `r3=deep`: `Wide.java`'s
   ranges hold most of long's 375 edge values, which come first, and quick's curated rows reach only the first of them); R4 the pins come first, unchanged; R5 an unbounded
   array keeps the smallest and largest element of the run with no range at all. A line ends with a note when the random part
   holds fewer rows than the profile wants (docs/testing.md 2.2: a draw that repeats a row does not count, up to three times as
   many draws).
3. **`review/M3-T4b`** (a copy of `Checks.java` in a scratch root): `sizeFromElem`'s part holds `bound: elem(a) in -2..40`; the
   file builds under javac and ECJ; `Rows5` with `tools/checks.txt` judges the rows of its 14 ACCEPT methods, and reads which of
   `sizeFromElem`'s behaviours each row takes. Quick and deep reach all four that the fixture's comment names (an index out of range
   before the count is read, a negative count, zero, a positive count), smoke the three it reaches with no range at all, and no
   count passes 1,000,000 (the largest is 40).
4. **`--deep`, plants**: twelve copies of the product's `DiffUnits`, `Resolver`, `HeaderParser` and `InputGenerator`, each with one slip, compiled
   ahead of the install (never the tree); a check above reports each (the `elem(` prefix not stripped, the receiver forgotten or
   given to a constructor, the last part instead of the hull, `len` read as an element range, `boolean` or object elements
   admitted, the first dimension's type read, every range against `int`, `elem` missing from the grammar or allowing a space,
   and `round1-fold`: `InputGenerator.fold` as it was before the repair of F1, a signed remainder by a width that overflows).

## Findings filed here

- **F1** (round 1): `InputGenerator.fold` overflows for a long range of more than 2^63 values that is not the whole type: `elem(a) in
  0..9223372036854775807` on a `long[]` builds, and its rows hold negative elements at every profile (`Elems#longNonNeg`; `#longNeg`
  for `-9223372036854775808..-1`). `Elems#longScalar` is the same fold on a scalar bound, older than the branch. Repaired in round 2
  (`c9311c1a`); `probes/Wide.java` adds the other ranges of more than 2^63 values (crossing zero, 2^63 values off zero, all but one
  value, three quarters of the type; scalars, a scalar beside an array, two and three dimensions; pins outside the range) and the
  widest that does not overflow. The `round1-fold` plant reports 8 of them; the ranges of 2^64 - 1 values were inside even before
  the repair (a width of -1 sends every value to `lo`).

## Files

| File | What |
|---|---|
| `run.sh` | the checks above |
| `reads` | what the set reads (scripts/review-reads.sh) |
| `probes/Elems.java`, `KElems.kt`, `AsmElems.asm`, `Wide.java` | the probes (line 1 becomes the marker in the scratch root) |
| `probes/pins/*.ndjson` | pins with elements outside the range, for R4 |
| `tools/Rows5.java` | the judge of the rows (package `achates.cli`, compiled against the CLI's install) |
| `tools/ranges.txt`, `tools/checks.txt` | the reviewer's reading of the probes' and `Checks.java`'s bounds |
| `tools/headers.txt`, `tools/targets.txt` | the lint and build cases |
