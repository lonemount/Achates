# M6-T6-act: the differential's seed set at `m6` (builder, 2026-10-23, lane L1)

Branch `M6-T6-act` from `main` `c67119fbb` (`Merge M6-T2f`). Precondition checked first: `git log --first-parent main` holds `Merge M6-T6` (`5294adc29`), `Merge M6-G16` (`12b7d81b7`), `Merge M6-T1c` (`9463f3b80`), `Merge M6-T2c` (`dae958042`), `Merge M6-T2f` (`c67119fbb`), `Merge M6-T3b` (`de463bcd1`) and `Merge M6-T4c` (`bb2d3a90b`). The texts: `plan/M6-tasks.md` "Order" item 6 and "M6-T6"; `docs/generator.md` section 14.

## What changed

Commits `c095b020f` (generator) and `b8175d21d` (CLI), then this record.

1. **The seed set is `m6`** (`DiffUnits.SEED_SET_FEATURES`, pinned by `SeedSetTest`). Seed 1, 50 programs, chunk 10 and the three compilers are as they were.
2. **Each compiler's entries come from `gen-manifest.json`** (`GeneratedEntries`, new). `javac` and `ecj` read the entries that have no `lang` and those marked `java`; `kotlinc` those that have none and those marked `kotlin`. So `nullableReturn` is an entry for `kotlinc` alone, and a compiler's own helpers (`defaultValue$default`, `copy$default`) are no entries. `DiffUnits` and `GeneratedDump` (the dump of the extraction goldens) use one function, `DiffUnits.generatedIds(classPath, names, compiler, entries)`. A manifest that lists an id twice, one outside the programs' classes, a language other than `java` or `kotlin`, and a program it does not list stop the run (reason: the sources and the manifest of a run come from one generator call). A replay with no manifest (`generatedChunks` over a class path, used by `GeneratedMemoryTest`'s tool) still reads the class files, for programs of `m5` and before.
3. **The seed set lifts with the closure of its entries** (`GoldenIr.generated(..., closure)`, memo kind `generated-closure`). Not in the texts; forced (below).
4. **`GeneratedClassPaths` takes m6's class names** (`Data`, `Constants`, `Shape`, `Point`, `Pair`, `Empty`), from one list shared with the id pattern (`GeneratedEntries.CLASS_SUFFIXES`). Not in the texts; forced (below).
5. **`generatedRanges` resolves every part of the generator's header** (milestone limit 5 → none). Not in the texts; forced (below).
6. **The data class has the `gen(int)` input hook** in both twins (`M6Programs`). Not in the texts and not in the CLI; found by the first differential probe (below). A commit of its own, so that it can be reverted alone.
7. Docs: `docs/generator.md` sections 1, 5, 12 and 14 (the paragraph on the seed brought to the change), `docs/testing.md` section 4's sentence on the generated seed set.
8. Tests: `SeedSetTest`; `GeneratedEntriesTest` (fast, 8); `GeneratedEntriesCompiledTest` (gate, 4 programs under the three compilers: every entry in the class files, lifted and ACCEPTED, a refused method of the run is a marker method, `jdkCopy`'s bound read, the family check); `GeneratedSelectionTest` (reads the program's own classes); `M6GeneratorTest` (the hook). The milestone regression test was mutation-checked: with the old limit 5 it fails.

## What the activation met, and why each change was forced

Found by dumps of the extraction (`achates fixtures dump --generated 50`, no Lean build, no JVM) and by a smoke probe of the differential (`achates diff --method all --generated N --no-fixtures --profile smoke`, N = 1 and 5), all on this lane:

| # | What | Evidence | Change |
|---|---|---|---|
| 1 | `GoldenIr.GeneratedClassPaths` stopped the whole run: `generated-class-name: unexpected generated name gen/G0000Constants`. | the first dump | the class suffixes (4) |
| 2 | With the manifest's entries and no closure, `makeData`, `dataCopy`, `defaultValue(I)I` and `useDefault` are REJECTED `UNKNOWN_EXTERNAL`: their callees are no entries. 100 of 2,857 entries under `javac` and `ecj`, 200 of 2,907 under `kotlinc` (seed 1). | the dump's manifests | the closure (3). With it every entry is ACCEPTED (0 of 2,857, 0 of 2,857, 0 of 2,907 not), the closure adds 150, 150 and 200 methods, and 150 of `kotlinc`'s are marker methods that the checker refuses as entries and the document reaches through the mark (KD3). |
| 3 | `jdkCopy([JJI)[J` failed under all three compilers: 19 mismatches, 4 timeouts, `out-of-memory` at length `2147483647`. At `m5` the same probe passes (72 of 72). The generator's header says `// milestone: M6` and `generatedRanges` passed the limit 5 to `Resolver.resolve`, which then resolves no part, so the bound `#2 in -3..40` was gone. | probe 1 vs the same probe at `m5` | the limit (5) |
| 4 | The five entries of the data class (`dataCopy`, `dataComponents`, `Data#component1`, `component2`, `copy`) ended in `error` under every compiler: `JvmRunException: object input gen.G0000Data: NoSuchMethodException: gen.G0000Data.<init>()`. docs/fixture-format.md 9.1: an object input is built by `static C gen(int)` or a constructor without parameters; `GData` has neither. 75 errors in 5 programs. | probes 1 and 4 | the hook (6). The hook is a candidate repair that the probe tested: with it 845 of 845 methods of 5 programs pass (42,140 rows, 0 mismatches). |

After the change, the t0 differential (`achates diff --method all --affected --profile smoke`, which the commit hook runs) covers the whole seed: **8,621 methods in 15 units, 8,621 pass, 0 fail, 0 not modeled, 0 error, 431,369 rows, 0 mismatches** (2,857 + 2,857 + 2,907 entries; 4,433 read from the store, the rest run). The hook's first two attempts ended at their wall limit while making progress (the cold m6 packages: 175 s in `gradle test`, then 164.6 s in the differential); neither was bypassed: the foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (3 m 7 s) and the same differential by hand (80 s) completed the work, and the hook then passed in 20 s each time.

## The decision on the hook (4)

The brief is "the change as the texts give it, and nothing else". Item 6 is a generator change after M6-T6's four rounds. It stays on this branch, as its own commit, for the reason M6-T4c's recipe repair did (STATUS "Needs a human", M6-T4c round 1, answered by `docs/notes/person-standing-answers.md`, `8f20f80f`): the activation cannot be green without it (75 errors in 5 programs, 750 in the 50), and the reviewer step on this branch reads the range `main...M6-T6-act`. `git revert c095b020f` takes it back alone (and `docs/generator.md` section 14's two sentences on it, in `b8175d21d`). R11 holds: `M6GeneratorTest`'s ten pins (m1 to m5, seeds 1 and -7) pass unchanged; the m6 histogram is equal before and after (31 Kotlin bins, none 0); `review/M6-T6` is 41 ok at the default and 117 ok with `--deep`.

## Acceptance (lane L1, cores 8 and 10, nproc 2; 1-minute load 3 to 7 throughout)

- `./gradlew -q -Pachates.t0=true :generator:test --rerun`: 78 tests, 0 failures (includes `existingFeatureSetsStayByteForByteOnNamedSeeds`). `:generator:gateTest --rerun`: 2 tests, 0 failures.
- `./gradlew -q -Pachates.t0=true :frontend:cli:test`: 569 tests, 0 failures (W3 m 34 s). `:frontend:cli:gateTest`: 44 tests, 0 failures (W4 m 36 s with the generator's).
- `bin/achates gen --features m6 --lang both --strict` over the gate's seed and three more, with the histograms (`histogram-kotlin.json`; no zero bin; each of the 24 m6 bins counts the uses in the written Kotlin):

| seed | programs | methods | files | zero bins | smallest m6 bin | wall |
|---:|---:|---:|---:|---|---:|---:|
| 1 (the differential's) | 50 | 2,907 | 105 | none | 50 | 0.9 s |
| 7 | 50 | 2,910 | 105 | none | 50 | 0.7 s |
| 20261009 | 50 | 2,903 | 105 | none | 50 | 0.7 s |
| 20261023 (the scale step's size) | 9,999 | 582,051 | 20,003 | none | 9,999 | 11.3 s |

  Seed 1's bins (programs 50): `nullable-parameter` 200, `nullable-return` 50, `elvis` 100, `bang-bang` 50, `safe-call` 100, `let` 50, `unsigned-arithmetic:I` 150, `unsigned-division:I` 50, `unsigned-remainder:I` 50, `unsigned-comparison:I` 100, `unsigned-conversion:I` 100, `unsigned-arithmetic:J` 150, `unsigned-division:J` 50, `unsigned-remainder:J` 50, `unsigned-comparison:J` 100, `unsigned-conversion:J` 150, `data-class` 50, `data-copy` 50, `data-component` 100, `default-argument` 100, `companion-const` 50, `companion-val` 50, `sealed-if-is` 100, `sealed-when-no-subject` 50.
- `bin/achates fixtures dump --generated 50 --gen-seed 1` (extraction, no Lean): 15 generated units (5 chunks × 3 compilers), no `.error`; every manifest entry present and ACCEPTED.
- `bash tests/fixtures/review/M6-T6/run.sh`: 41 ok, 0 failed; `--deep`: 117 ok, 0 failed (65 s).
- No gate: the differential of the generated set at the gate's quick profile runs on lane T.

## What this record cannot show (for the gate on lane T)

- **The gate's CPU share.** The seed set's entries double (m5: 1,407 under each compiler; m6: 2,857 under `javac` and `ecj`, 2,907 under `kotlinc`), so the quick differential has 4,400 more methods than the last record's 14,227 (+31%). The last lane-T gates judged 1,963 to 2,155 CPU s of the share 2,400 (`docs/runs/M6.md`). Whether the gate stays within its share is for the gate's own table; a gate that fails only over its budget counts and is not rerun (CLAUDE.md), and the answer to being over is less work, never a larger share. The cold Lean builds of the 15 m6 packages are a one-time cost on a store that does not hold them.
- **The mutation harness.** `diff:<profile>` of `mutate` runs the seed set in its scratch roots, so the catalog's planted bugs now meet m6 programs. Not re-measured here (C2's step 2 and M6-T7).
- **The Lean build of the 15 packages and the quick profile's rows** (smoke ran here: 8,621 pass).
- **A fresh seed at scale** (`scripts/gen-step.sh`; decision "M6-runs", item 2: C2's step 1). `gen` at 9,999 programs ran here (above); the differential did not.
