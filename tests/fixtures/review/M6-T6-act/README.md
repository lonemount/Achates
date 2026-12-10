# review/M6-T6-act — the differential's seed set at `m6`

Filed at round 1 of M6-T6-act (`docs/reviews/M6-T6-act.md`), on the branch's head `279d67012`. Drivers and helpers only: no file here
carries the fixture marker; `run.sh` judges.

**The property** (plan/M6-tasks.md, M6-T6 and "Order" item 6; docs/generator.md sections 5, 13 and 14; docs/fixture-format.md 9.1): the
differential's generated seed set is `achates gen --seed 1 --count 50 --features m6 --lang both`. Each compiler's units compare exactly the
manifest's entries for its source language (javac and ECJ: no `lang` or `java`; kotlinc: no `lang` or `kotlin`), in the manifest's order,
and nothing a compiler adds; so `nullableReturn` is kotlinc's alone. Every entry is ACCEPTED and has a model. The dump of the extraction
goldens and the replay of one method select alike. Every bound of a source's header reaches the inputs. The data class's objects are built
by its `gen(int)` hook, which is no entry. The gate's seed has no zero bin. The texts name the seed set that the code selects. R11 (m1 to m5
byte for byte) is review/M6-T6's step 6 and is not repeated here.

| File | What |
|---|---|
| `run.sh [--deep] [<root>]` | The set (the steps are in its header). About 22 CPU s plain (10 programs); `--deep` (the gate's 50 programs, and a smoke differential of programs 0 and 1 in the checkout) about 82 CPU s. |
| `tools/Units6a.java` | In the CLI's package, run against the install (or a planted class ahead of it): `GeneratedDump.write` and `DiffUnits.generated` on a scratch root. It prints each unit's entries, input ranges, Lean module hashes and `Main.lean` registry; the class files' selection of m5 and before (`DiffUnits.generatedIds(ClassPath, String)`) and every method of a program's classes; three replays of one method; and the data class's `gen(int)` called on the JVM. |
| `tools/act6a.py` | `units`: judges `Units6a`'s lines against the run's `gen-manifest.json`, read on its own. `hist`: zero bins of a run. `same`: the checker's records of two dumps (the hook's plant). |
| `tools/texts6a.py` | F1: every present-tense sentence of docs/generator.md and docs/testing.md that names the differential's seed set names `DiffUnits.SEED_SET_FEATURES`'s feature set (at least four such sentences). |
| `tools/plant6a.sh <root> <fresh dir> [<plant>...]` | By hand, about 95 s: the control and twelve plants of the product (a copy of one source file with one slip, compiled ahead of the install), each to be reported by `act6a.py units`; `no-hook` (M6Programs before `c095b020f`) also compares every checker record with the control's. Record: `expected/plants.txt`. |

**F1 (round 1), `tools/texts6a.py`:** two live sentences still name `m5` as the differential's seed set. One is docs/generator.md
section 10: "The generated differential uses `m5`, …". The other is docs/testing.md's `make gate` row: "… and the m5 generated seed set …".
Both were moved from `m4` to `m5` at M5's activation (`553c8e318`). With main's texts and main's code, all five sentences agree (m5); on the
branch two of the five disagree with the code (m6).

**Plants** (`expected/plants.txt`), each reported:
- `seed-m5`;
- `lang-ignored`, `lang-null-only` and `ecj-as-kotlin` (`GeneratedEntries`);
- `class-files` (the m5 selection in `DiffUnits`);
- `no-closure-diff` and `no-closure-dump`;
- `dump-kotlin-entries`;
- `limit-5` (`generatedRanges`);
- `family-obj` (`GeneratedClassPaths`);
- `hook-values` and `no-hook` (`M6Programs`).

A dump that selects by the class files, as m5 did, is no plant: with the closure it reaches the same methods, and a document does not mark
its entries, so its files are the control's byte for byte.
