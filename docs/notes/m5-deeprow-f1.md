# M5-deeprow-f1: element bounds from fixture headers

Builder, 2026-10-10; base `a6e45360`, claim `220e2d7d`. Implements E1–E4 of `plan/M5-tasks.md`, “M5-deeprow-f1”, and decision “M5-deeprow”.

## The existing input API

`DiffInputs.lines` already interprets a `Range` at an array parameter's position as an element bound. `ArrayInputs` applies it to the primitive elements below every array dimension, keeps the type's edges inside the range and its endpoints/neighbours, folds the ramp patterns and random values into it, and leaves lengths and nullability to `ArrayOptions`. No generator, comparison or profile count changed.

`DiffUnits.addRanges` now unwraps `elem(name)` or `elem(#i)` before resolving the declared parameter's position. It preserves the receiver offset for instance methods, the lack of that offset for constructors, and the existing hull-or-unbounded merge across parts. `len` is still excluded from the scalar/element list; passing length bounds is the separate M5-deeprow-f3 task.

`HeaderParser` preserves the target string in `Part.Bound` and accepts the same parameter-name/ordinal syntax inside `elem` as inside `len`. `Resolver.checkBounds` reads the compiled descriptor, strips all array dimensions, and admits only `B`, `S`, `C`, `I` or `J` as an element type. Invalid targets retain `bound-target`; out-of-type and singleton ranges retain `bound-range`. REJECT parts still forbid every bound.

`Diff.inputBounds` already records each range by position, including missing entries. The new target needs no memo schema change: an unbounded method has the same recipe as before; a bounded method's element range changes its recipe. Pinned lines enter before generated candidates and are not folded or filtered by a bound.

## Tests and documentation

The parser tests cover names, ordinals, `elem` beside `len`, malformed targets/limits and REJECT. The build test compiles sixteen scratch cases, covering all five admitted element types, nested arrays, unsigned char limits, the full long range, and each planned invalid target/range. These scratch inputs are module tests; no repository fixture is edited.

The CLI tests pass parsed header bounds through the production range mapper and then the existing input generator at smoke, quick and deep. They check every nested element, an out-of-range pinned input, unchanged values for another scalar parameter, an unbounded second array, the profile's existing draw count, hull/no-bound merging and receiver/constructor positions.

E4's three texts accompany the code. The memory numbers in `docs/testing.md` come from triage's `f263478d`, runs 2 and 3, as cited in the plan. They were not remeasured: this task runs no large-allocation probes and changes no memory limit. The overlapping region where the JVM answers and the model crashes is a mismatch, as is the region where both fail.

## Preparation

The initial claim's T0 reached its fixed wall limit: `total FAILED, wall-clock limit wall=184.4 limit=180 C=unavailable f=unavailable Q=unavailable S=unavailable tier=t0`. The busy host's load was 30–38; the already-recorded interruption-trap error prevented a useful table. Isolated file hashing and memo setup completed normally. The unchanged fixture/CLI/diff baseline and CLI install passed in 2m 1s. After waiting for the host's load to fall, T0 passed: W 43.3 s, C/f 28.6/120 CPU s, f 1.00, Q 2. The claim's hook also passed: W 34.1 s, judged C 11.2/120 CPU s, f 1.03. No budget, share, wall limit or hook was changed.

Acceptance and gate output are recorded in `docs/runs/M5.md`. The reviewer step owns `tests/fixtures/review/M5-deeprow-f1`, the `elem(a)` bound on `review/M3-T4b`'s `sizeFromElem`, and the isolated evidence/deep checks in the task's acceptance block.

## Round 2: overflowing long range widths

Review round 1 (`f611309e`) found F1 in the shared `InputGenerator.fold` API. A range containing exactly 2^63 values, such as `0..Long.MAX_VALUE` or `Long.MIN_VALUE..-1`, already overflows `hi - lo + 1` to a negative signed width. Wider proper ranges overflow too. The former comment incorrectly limited this case to the full long domain.

The repair keeps the early return for every in-range value and the existing `Math.floorMod` calculation for positive widths. A negative width represents the range's unsigned cardinality, so `Long.remainderUnsigned` returns an unsigned offset smaller than that cardinality. Adding the lower endpoint gives a value in the range. The full domain returns before computing its zero width. Both scalar bounds and nested array element bounds use this shared API; no caller or memo recipe changes.

The regression test checks both half-domain ranges, wider ranges crossing zero, and the nearly full domains excluding one endpoint, with fixed boundary values and exact half-domain mappings. Existing tests still cover smaller widths and the full domain. The unchanged reviewer set checks the resulting scalar and array inputs through the fixture pipeline at smoke, quick and deep, including pins and unaffected parameters; its `--deep` mode also checks all eleven plants.

The round-2 gate again lost its final table at the busy-host wall limit. Its retained background slots record each step's start/end, waited-for child CPU, cap and exit status. The recovered table uses `scripts/gate-budget.sh`'s `probe_factor_milli` over each completed set's interval and the retained `probe.log`, with the same integer division and display truncation as `bg_end`. A wrapper exit of 124 denotes the wall limit. These rows cannot recover the full container CPU or Gradle daemon CPU, so the run record leaves the missing C/f/Q/S unavailable rather than inferring them from row totals.

Inspecting `Diff.runMethod` explains why a warm differential run still does work: object-valued parameters regenerate their actual input lines before looking up a result, because object-input hooks can read worker state or environment. Their input fingerprint remains part of the key. Compiled tool bytes, emitted unit/model hashes, runtime, compiler identities, profile and bounds also enter the key; documentation edits do not. The two-compiler primitive-array cache probe reused both results. No cache dependency or object-input generation was removed to shorten T0.
