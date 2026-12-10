# M5-T4: generated allocation inputs

2026-10-10, builder, starting at `553c8e31`.

The operator's 10:25 merge gate found a real generator defect: 150 `jdkCopy` methods (50 programs under three compilers), each with 119 mismatches in 160 rows. Its total was 14,122 methods, 13,972 pass, 150 fail, 2,788,065 rows and 17,850 mismatches. The unbounded third parameter reached `Arrays.copyOf` as the requested new length, including `Integer.MAX_VALUE`. JVM out-of-memory/crashes and model timeouts are outside `no_oom`; D13 correctly failed them. This also explains the earlier gate's excessive differential CPU and invalidates the prior completion record's inference from progress alone.

The existing rule is plan/M5-tasks.md M5-T4, "Bounded like m4", with docs/generator.md section 12 and docs/fixture-format.md section 9.2. The source header now selects `jdkCopy`'s exact descriptor and declares `bound: #2 in -3..40`, the range already used by the test writer's copyOf fixtures. Position 2 counts a long fill value as one declared parameter. The range preserves negative-length exceptions, zero, and shorter/equal/longer copies. Java and Kotlin headers use their own compiler lists. Earlier feature sets retain their source bytes.

The generator's ordinary compilation API (`SourceSet.compile`) does not read headers. The generated differential previously passed empty ranges into each `Unit`. It now parses the emitted source with `HeaderParser`, resolves selectors and bound targets with `Resolver` against each compiler's classes, and uses the existing `DiffUnits.addRanges` route. Header or target errors stop the run. The header limits only input generation, never the bytecode or comparison. The differential still selects every declared entry independently of these header selectors.

## Audit of every admitted E3 row and m5 allocation

| Rows | Generated size exposure |
|---|---|
| Math abs/min/max, int and long (6) | Scalar results; no array allocations or copy lengths. |
| Integer/Long leading zeros, trailing zeros, bit count, rotate left/right (10) | Scalar results; rotation distance remains an arbitrary int. |
| Arrays whole-array fill, six primitive leaves (6) | Reuses its input array; empty-fill recipe allocates a fixed zero-length array. |
| Arrays copyOf, six primitive leaves (6) | `jdkCopy` uses parameter #2, now header-bounded. `jdkCopyNegative` fixes -1. |
| System.arraycopy (1) | Overlap recipes fix length 3, bad-range recipe fixes length 1; no allocation. |
| Constant tables | Initializer allocates nine elements, with fixed row lengths. |
| Inherited m3/m4 array and object recipes | Sizes are masked (`n & 7`, `n & 3`, with small arithmetic for negative/fresh sizes), or the length of an input array already bounded by the differential's existing profile. No raw scalar allocation-size parameter. |

The six range fills are outside E3 and remain absent. No method, row count, profile, timeout, assumption, comparison, budget or compiler was dropped or changed.

The compiled-recipe test audits all methods of the ten existing owner/object pairs under javac, ECJ and kotlinc using independent ASM data flow. Every primitive/reference/multi-array allocation and admitted copy/arraycopy length must derive from constants, small masks, existing bounded input lengths or a resolved header-bound parameter. Removing the copy bound fails this audit. A planted `(I)[I` allocation explicitly checks that an unbounded parameter fails and a bound makes it pass. JVM outcome checks cover -3 and 40 in `jdkCopy`; the CLI acceptance test pins the resolved range and the unbounded array/fill parameters under all compilers.

Generation's existing code hash includes M5Programs, so its cache cannot replay an old header. Compilation hashes full source bytes. Differential memo keys already include each parameter range (`Diff.inputBounds`); extraction and Lean package keys retain their existing dependencies. No memo-key exception was introduced. Validation and the single final gate are recorded in docs/runs/M5.md.
