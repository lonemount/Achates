# M7 — the corpus report (`docs/m7_corpus.md`)

Written at M7-T4 (architect, 2026-10-24; decision "M7-T4") from M7-T1's record (`docs/notes/m7-t1-libraries.md`), M7-T2's command (`achates eval-corpus`, `docs/scan.md` section 8) and M7-T3's classification (`docs/runs/M7.md`, "M7-T3: the quick run and the deep pass, classified"). Every number below is in `docs/runs/M7-quick.{md,json}` and `docs/runs/M7-deep.{md,json}` (the per-library reports under `docs/runs/M7-scan/`), and is a function of the class files, the code at `ecf3ace93` (`Merge M7-T2`) and the memo; only the times depend on the host. The counts of this file were read from `M7-deep.json` by the sums stated at each table; where the quick run differs it is marked.

The report answers task 4 of `plan/M7.md`, the "Carried from" items that read the corpus (M2-S3, M3-T9a, M3-T9c, M3-T9d, M4-T8e, M6-T2a-r2, M6), PLAN §16's questions 3, 7 and 8, and "Deferred" items 3, 4 and 9 of `plan/M7-tasks.md`. The decisions it leads to (the five blockers, task 5, the harness's two gaps, the M12 rule) are decisions "M7-T4" and "M7-T6".

## 1. The two runs

**The operator's record.** Both runs on lane T with nothing timed beside them, in `wt/M7-T3` by `ops/sh -t M7-T3`, with `ACHATES_DOCKER_ARGS` `--memory=10g --cpus=4 --cpuset-cpus=0,2,4,6`; the jars by `scripts/fetch-corpus-jars.sh` (every hash as pinned in `realworld/libs.toml`). Started 2026-10-24 04:48 -0700; both ended by 04:52 -0700 (the reports are written 11:50 and 11:52 UTC). `achates eval-corpus` exit 1 for the quick run and 1 for the deep pass (an exit 1 is the command's "a mismatch, violation or failure is in the report"; section 8 says which rows). The tree was `ecf3ace93` (`Merge M7-T2`).

**Commands** (RUNBOOK §4, M7): `achates eval-corpus --libs realworld/libs.toml --profile quick --report docs/runs/M7-quick.md`, then the same with `--profile deep --report docs/runs/M7-deep.md`. Deep: seed 20260930, per-call timeout 2000 ms. The quick run's 507 passes came from the memo of M7-T2's runs (507 of 507 memoized); the deep pass ran everything fresh (a new profile key: 0 memoized). The "overnight" pass of `plan/M7.md` took four minutes of wall on four cores: the accepted set is small (section 3).

**What a run does** (`docs/scan.md` section 8): per library, `achates scan` over the jar on its pinned class path (every entry of every class file; `module-info` excluded), the three counts (section 9), one differential unit per accepted method with its callee closure, a Lean build per unit, and the differential with the heap-shape monitor on. A method is *accepted* when the checker writes a manifest; an accepted method is *compared* when the harness could build its inputs and run both sides.

## 2. The libraries

**The pinned seven** (`realworld/libs.toml`; chosen at M7-T1 from 150 jars; cleared at M7-T1b, when their 15 rule-3 texts got reviewed readings and `achates licenses jar` was added). The counts are the scan's (section 3); M7-T1's census counted every method of every class file (16,449) and the scan's entries are 15,744; the scan's count is the denominator throughout.

| Library | Jar | Language, compiler | Classes | License (the jar's file → match) |
|---|---|---|---:|---|
| commons-codec 1.23.0 | `commons-codec-1.23.0.jar` | Java; javac, major 52 | 162 | `META-INF/LICENSE.txt` → Apache-2.0 |
| commons-lang3 3.21.0 | `commons-lang3-3.21.0.jar` | Java; javac, major 52 | 439 | `META-INF/LICENSE.txt` → Apache-2.0 |
| joda-time 2.15.0 | `joda-time-2.15.0.jar` | Java; javac, major 49 | 248 | `META-INF/LICENSE.txt` → Apache-2.0 |
| commons-numbers-core 1.3 | `commons-numbers-core-1.3.jar` | Java; javac, major 52 | 18 | `META-INF/LICENSE` → Apache-2.0 |
| commons-numbers-fraction 1.3 (depends on core) | `commons-numbers-fraction-1.3.jar` | Java; javac, major 52 | 8 | `META-INF/LICENSE` → Apache-2.0 |
| lets-plot commons 4.11.0 | `commons-jvm-4.11.0.jar` | Kotlin; kotlinc 2.3.0, major 52 | 484 | `META-INF/LICENSE` → MIT |
| lets-plot datamodel 4.11.0 (depends on commons) | `datamodel-jvm-4.11.0.jar` | Kotlin; kotlinc 2.3.0, major 52 | 227 | `META-INF/LICENSE` → MIT |

**Licenses** (`docs/promise/licenses.md`, as "Carried from M3-T9a", "M3-T9c", "M3-T9d" and "M4-T8e" apply it). Every pinned jar's license file matches an allowlisted entry by the matcher; every rule-3 text of the seven (6 manifests, 4 `NOTICE` files, 5 `pom.xml`: 15 distinct texts by SHA-256) has a reviewed reading in `frontend/license` since `Merge M7-T1b` (`docs/reviews/M7-T1b.md`, round 2 approved); nothing committed from a library carries library text (the three pinned input lines of `tests/fixtures/regression/M7-T3/` are the tool's own inputs, `SOURCE.md` there). The platform (the JDK, the pinned Kotlin standard library) is not a dependency. lets-plot commons names `kotlinx.datetime`, `kotlinx.coroutines` and `kotlin-logging` in 12 of 484 class files without declaring them; the evaluation does not load them: a method that calls into them is refused (`UNKNOWN_EXTERNAL`) and never runs (M7-T1's note, section 3; `realworld/README.md`).

**The skipped libraries, with the deciding file.** Of the 150 jars M7-T1 measured, 143 were not chosen: 79 by rule 1 (no license file in the jar; the deciding file is the jar's central directory, in `docs/notes/m7-t1/census/<jar>.txt`, `LICENSE files=0`), 42 by rule 2 (a license file that matches nothing: the file named in the row), 3 by rule 6 (a dependency's jar, named in the row), 7 with no class file, 12 passing rules 1 and 2 but not chosen (the criterion in the row). Every row is in Appendix A, from `docs/notes/m7-t1/candidates.md`. Two readings decided classes of rows (decision "M7-T1", items 1 and 2): a jar whose only license statement is its pom's `<licenses>` has no license file (rule 1), and a bundle of several licenses in one `META-INF/LICENSE` matches nothing (rule 2). The Kotlin finding: of 90 Kotlin jars only lets-plot's pack a license file the matcher decides (`STATUS.md`, "Findings", M7-T1; for `plan/M8.md` at M7-S1).

**Optimizer-rewritten class files** ("Carried from M3-T9c"): none. Every class of the seven was built by javac or kotlinc 2.3 (the manifests name Maven's bundle and jar plugins; the class files carry `SourceFile`; M7-T1's census counted 0 optimizer entries and 0 classes without `SourceFile`).

**The class-path rules** ("Carried from M6-T2a-r2"; "Deferred", item 6): CP1 stopped 6 of 150 jars (`bcprov-jdk18on` 111 versioned classes, `fory-core` 15, `spring-core` 10, `xz` 6, `hash4j` 4, `RoaringBitmap` 1), each already skipped by rule 1 or 2; CP2, CP3 and CP4 stopped none; the seven hold no such form (their `META-INF/versions/9/module-info.class` is the one versioned entry the rules allow). P2k (a re-packed standard library) stopped none. Launch attributes (`Add-Exports`, `Add-Opens`, `Launcher-Agent-Class`): none in 150 manifests. Non-ASCII or out-of-grammar member names ("Carried from M6"): 0 of 397,499 members in 150 jars.

## 3. Acceptance rate per library and package

**Per library** (`M7-deep.json`, `libraries[].scan` and `differential.results`; identical in the quick run except where marked; accepted = a manifest written; compared = accepted and not a harness failure):

| Library | Methods | Accepted | Rate | Rejected | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| commons-codec | 1409 | 121 | 8.6% | 1288 | 394 | 105 | 2 | 0 | 0 | 14 |
| commons-lang3 | 5046 | 215 | 4.3% | 4831 | 933 | 196 | 0 (quick 1) | 0 | 0 | 19 (quick 18) |
| joda-time | 4128 | 32 | 0.8% | 4096 | 1476 | 26 | 0 | 0 | 0 | 6 |
| commons-numbers-core | 186 | 9 | 4.8% | 177 | 5 | 9 | 0 | 0 | 0 | 0 |
| commons-numbers-fraction | 140 | 1 | 0.7% | 139 | 19 | 1 | 0 | 0 | 0 | 0 |
| lets-plot-commons | 3438 | 186 | 5.4% | 3252 | 1094 | 121 | 0 | 0 | 0 | 65 |
| lets-plot-datamodel | 1397 | 53 | 3.8% | 1344 | 481 | 49 | 0 | 0 | 0 | 4 |
| **total** | **15744** | **617** | **3.9%** | **15127** | **4402** | **507** | **2 (quick 3)** | **0** | **0** | **107** |

Scan failures: 0 in all seven (no lift failure stopped a scan, "Carried from M2-plan"). Java: 10,909 methods, 378 accepted (3.5%); Kotlin: 4,835 methods, 239 accepted (4.9%). Of the 617 accepted, 510 were compared (507 pass, 3 in the two runs' union of mismatches, section 8) and 107 were not (harness failures, section 8).

**Per package** (`libraries[].packages`; `failure` and `mismatch` are the differential's, `pass` the compared passes):

| Library | Package | Methods | Accepted | Rate | Near-misses | pass | failure | mismatch |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| commons-codec | `org.apache.commons.codec` | 25 | 3 | 12.0% | 2 | 3 | 0 | 0 |
| commons-codec | `org.apache.commons.codec.binary` | 448 | 9 | 2.0% | 239 | 9 | 0 | 0 |
| commons-codec | `org.apache.commons.codec.cli` | 10 | 0 | 0.0% | 0 | 0 | 0 | 0 |
| commons-codec | `org.apache.commons.codec.digest` | 461 | 83 | 18.0% | 66 | 67 | 14 | 2 |
| commons-codec | `org.apache.commons.codec.language` | 181 | 21 | 11.6% | 25 | 21 | 0 | 0 |
| commons-codec | `org.apache.commons.codec.language.bm` | 185 | 2 | 1.1% | 42 | 2 | 0 | 0 |
| commons-codec | `org.apache.commons.codec.net` | 99 | 3 | 3.0% | 20 | 3 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3` | 1851 | 113 | 6.1% | 202 | 104 | 9 | 0 |
| commons-lang3 | `org.apache.commons.lang3.arch` | 23 | 0 | 0.0% | 9 | 0 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.builder` | 626 | 5 | 0.8% | 151 | 4 | 1 | 0 |
| commons-lang3 | `org.apache.commons.lang3.compare` | 30 | 2 | 6.7% | 2 | 2 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.concurrent` | 278 | 6 | 2.2% | 87 | 4 | 2 | 0 |
| commons-lang3 | `org.apache.commons.lang3.concurrent.locks` | 62 | 1 | 1.6% | 23 | 1 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.event` | 26 | 1 | 3.8% | 2 | 1 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.exception` | 98 | 1 | 1.0% | 1 | 1 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.function` | 295 | 21 | 7.1% | 102 | 21 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.math` | 120 | 15 | 12.5% | 25 | 15 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.mutable` | 231 | 9 | 3.9% | 73 | 9 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.reflect` | 220 | 8 | 3.6% | 13 | 8 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.stream` | 66 | 3 | 4.5% | 10 | 3 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.text` | 392 | 3 | 0.8% | 111 | 2 | 1 | 0 |
| commons-lang3 | `org.apache.commons.lang3.text.translate` | 61 | 1 | 1.6% | 19 | 1 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.time` | 538 | 26 | 4.8% | 70 | 20 | 6 | 0 |
| commons-lang3 | `org.apache.commons.lang3.tuple` | 73 | 0 | 0.0% | 30 | 0 | 0 | 0 |
| commons-lang3 | `org.apache.commons.lang3.util` | 56 | 0 | 0.0% | 3 | 0 | 0 | 0 |
| joda-time | `org.joda.time` | 1661 | 7 | 0.4% | 565 | 6 | 1 | 0 |
| joda-time | `org.joda.time.base` | 240 | 0 | 0.0% | 93 | 0 | 0 | 0 |
| joda-time | `org.joda.time.chrono` | 747 | 3 | 0.4% | 279 | 2 | 1 | 0 |
| joda-time | `org.joda.time.convert` | 106 | 1 | 0.9% | 19 | 1 | 0 | 0 |
| joda-time | `org.joda.time.field` | 496 | 4 | 0.8% | 255 | 4 | 0 | 0 |
| joda-time | `org.joda.time.format` | 676 | 13 | 1.9% | 217 | 9 | 4 | 0 |
| joda-time | `org.joda.time.tz` | 202 | 4 | 2.0% | 48 | 4 | 0 | 0 |
| commons-numbers-core | `org.apache.commons.numbers.core` | 186 | 9 | 4.8% | 5 | 9 | 0 | 0 |
| commons-numbers-fraction | `org.apache.commons.numbers.fraction` | 140 | 1 | 0.7% | 19 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons` | 9 | 1 | 11.1% | 0 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.colorspace` | 81 | 0 | 0.0% | 0 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.encoding` | 58 | 19 | 32.8% | 14 | 8 | 11 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.event` | 219 | 11 | 5.0% | 101 | 11 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.formatting.datetime` | 60 | 4 | 6.7% | 18 | 4 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.formatting.number` | 164 | 7 | 4.3% | 69 | 7 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.formatting.string` | 55 | 2 | 3.6% | 16 | 2 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.geometry` | 256 | 55 | 21.5% | 41 | 10 | 45 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.image` | 1 | 1 | 100.0% | 0 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern` | 12 | 1 | 8.3% | 0 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.async` | 111 | 2 | 1.8% | 16 | 2 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.concurrent` | 7 | 0 | 0.0% | 0 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.datetime` | 163 | 13 | 8.0% | 58 | 9 | 4 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.function` | 29 | 1 | 3.4% | 17 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.gcommon.base` | 3 | 1 | 33.3% | 1 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.gcommon.collect` | 35 | 2 | 5.7% | 6 | 2 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.json` | 196 | 4 | 2.0% | 22 | 3 | 1 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.math` | 32 | 0 | 0.0% | 0 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.observable.children` | 46 | 0 | 0.0% | 14 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.observable.collections` | 20 | 0 | 0.0% | 5 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.observable.collections.list` | 45 | 0 | 0.0% | 21 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.observable.collections.set` | 40 | 0 | 0.0% | 17 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.observable.event` | 66 | 1 | 1.5% | 27 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.observable.property` | 312 | 2 | 0.6% | 62 | 2 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.random` | 11 | 2 | 18.2% | 5 | 2 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.spatial` | 215 | 9 | 4.2% | 52 | 9 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.spatial.projections` | 66 | 9 | 13.6% | 25 | 9 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.typedGeometry` | 261 | 9 | 3.4% | 47 | 9 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.typedGeometry.algorithms` | 42 | 2 | 4.8% | 2 | 1 | 1 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.intern.util` | 102 | 6 | 5.9% | 6 | 6 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.interval` | 39 | 1 | 2.6% | 4 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.logging` | 12 | 1 | 8.3% | 4 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.markdown` | 110 | 3 | 2.7% | 33 | 3 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.registration` | 28 | 1 | 3.6% | 13 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.testing` | 18 | 0 | 0.0% | 4 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.unsupported` | 2 | 0 | 0.0% | 1 | 0 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.values` | 405 | 13 | 3.2% | 333 | 10 | 3 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.values.awt` | 4 | 1 | 25.0% | 1 | 1 | 0 | 0 |
| lets-plot-commons | `org.jetbrains.letsPlot.commons.xml` | 103 | 2 | 1.9% | 39 | 2 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.mapping.framework` | 270 | 7 | 2.6% | 87 | 7 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.mapping.framework.composite` | 88 | 2 | 2.3% | 17 | 2 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.mapping.framework.transform` | 68 | 1 | 1.5% | 17 | 1 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.mapping.svg.shared` | 7 | 0 | 0.0% | 1 | 0 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.svg.dom` | 809 | 35 | 4.3% | 308 | 31 | 4 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.svg.dom.slim` | 57 | 3 | 5.3% | 18 | 3 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.svg.event` | 10 | 0 | 0.0% | 4 | 0 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.svg.style` | 30 | 3 | 10.0% | 9 | 3 | 0 | 0 |
| lets-plot-datamodel | `org.jetbrains.letsPlot.datamodel.svg.util` | 58 | 2 | 3.4% | 20 | 2 | 0 | 0 |

## 4. Reason-code histogram

Methods carrying the code, over the 15,127 rejected methods of the seven (a method carries every code of its reasons, so the column sums to more than 15,127), and the number of reasons (occurrences). Summed from `libraries[].reasons`; the per-library tables are in each run report.

| Code | Methods | Occurrences | Kind (`docs/fixture-format.md` 6.1) |
|---|---:|---:|---|
| `UNKNOWN_EXTERNAL` | 10722 | 36965 | unsupported feature: a callee without a model (7,713 distinct callees) |
| `UNSUPPORTED_TYPE` | 9917 | 17897 | unsupported feature: an open class as a type (1,121 distinct descriptors) |
| `UNSUPPORTED_INSN` | 3126 | 11025 | unsupported feature: an instruction outside the subset (15 mnemonics) |
| `UNRESOLVED_DISPATCH` | 1919 | 3387 | cautious rule: a virtual call the hierarchy does not resolve |
| `FLOAT` | 1112 | 8357 | unsupported feature |
| `NULL_ELEMENTS` | 437 | 1008 | unsupported feature: arrays of references |
| `INVOKEDYNAMIC` | 427 | 587 | unsupported feature (lambdas; no `typeSwitch`, section 9) |
| `EXCEPTION_HANDLER` | 257 | 257 | unsupported feature |
| `CLINIT_SIDE_EFFECT` | 137 | 292 | cautious rule |
| `IDENTITY` | 116 | 151 | sharing: identity matters |
| `MUTABLE_STATIC` | 72 | 126 | a witnessed static change or a static read fact |
| `MONITOR` | 35 | 55 | unsupported feature |
| `OBJECT_METHOD` | 25 | 25 | cautious rule (KD4) |
| `ALIAS_RETURN` | 22 | 31 | sharing |
| `ALIAS_STORE` | 6 | 7 | sharing |
| `NULLABLE_FIELD` | 2 | 2 | cautious rule |
| `AMBIGUOUS_PATH` | 1 | 1 | cautious rule |

**The details that carry the first three codes** (methods, all seven libraries; the 100 most frequent per library are in the run reports, all of them in the JSON):

| `UNSUPPORTED_TYPE` | Methods | | `UNKNOWN_EXTERNAL` | Methods | | `UNSUPPORTED_INSN` | Methods |
|---|---:|---|---|---:|---|---|---:|
| `Ljava/lang/String;` | 2886 | | `StringBuilder#toString()` | 599 | | `ldc` | 1703 |
| `Ljava/lang/Object;` | 1600 | | `StringBuilder#append(String)` | 568 | | `new` | 1059 |
| `Ljava/util/List;` | 341 | | `StringBuilder#<init>()` | 552 | | `putstatic` | 434 |
| `Ljava/util/Locale;` | 307 | | `String#length()` | 225 | | `instanceof` | 326 |
| `Lkotlin/jvm/functions/Function1;` | 241 | | `Objects#requireNonNull(Object,String)` | 210 | | `getstatic` | 248 |
| `Ljava/util/Map;` | 236 | | `StringBuilder#append(char)` | 201 | | `checkcast` | 109 |
| `Ljava/lang/Class;` | 226 | | `lang3 SystemProperties#getProperty(String)` | 197 | | `invokevirtual` | 86 |
| `Ljava/lang/CharSequence;` | 225 | | `Iterator#hasNext()` | 170 | | `aload` | 43 |
| `Ljava/lang/StringBuffer;` | 193 | | `Iterator#next()` | 168 | | `athrow` | 36 |
| `[Ljava/lang/Object;` | 190 | | `StringBuilder#append(Object)` | 156 | | `putfield` | 21 |
| `[Ljava/lang/String;` | 171 | | `StringBuilder#append(int)` | 144 | | `getfield` | 19 |
| `lets-plot commons.values.Color` | 157 | | `Object#getClass()` | 117 | | `pop` | 3 |
| `lets-plot datamodel SvgAttributeSpec` | 124 | | `Integer#valueOf(int)` | 109 | | `areturn`, `dup`, `astore` | 1 each |
| `Ljava/lang/Number;` | 122 | | `joda BaseSingleFieldPeriod#getValue()` | 102 | | | |
| `joda DateTimeFormatter` | 121 | | `CharSequence#length()` | 98 | | | |

(`UNSUPPORTED_INSN:ldc` is a constant the subset has no value for: a string or class literal, or a floating-point one; `new`, `instanceof` and `checkcast` name classes outside section 3 of `docs/ownership.md`; `putstatic` and `getstatic` are statics that are not extracted constants.)

**PLAN §16, question 3** (which rejection reasons dominate on real code, and are any fundamental). Three codes dominate everywhere: a callee without a model, an open class as a type, and an instruction outside the subset; together they stand behind 14,273 of the 15,127 refusals (the rejected methods carrying at least one of the three, counted over the scan reports' `methods` arrays). Their details are one thing from three sides: `java.lang.String` (the type in 2,886 methods, `StringBuilder` in about 600, `ldc` of a string in up to 1,703), `java.lang.Object` and the JDK's collections, and the libraries' own classes outside the plain-class forms. Those are fundamental to the v0.1 subset (bit manipulation, integer arithmetic, primitive arrays, plain classes): the promise has no value row for a string, a boxed number or a collection, and widening the class forms (interfaces, classes with another superclass) is M11's own promise decision. The two codes that are the checker's cautious rules, `UNRESOLVED_DISPATCH` (1,919; joda-time 1,270) and `CLINIT_SIDE_EFFECT` (137), are not fundamental but need a closed hierarchy and a static-table design respectively, not a relaxation (section 10).

## 5. Near-misses

A near-miss is a rejected method whose reasons are one code and one detail (`docs/scan.md` section 3): the histogram from which checker patterns are proposed (PLAN §11.6). 4,402 near-misses over 1,554 distinct reasons (`libraries[].near_misses`, summed):

| Near-miss code | Methods | | The largest groups (code and detail) | Methods | Where |
|---|---:|---|---|---:|---|
| `UNSUPPORTED_TYPE` | 2082 | | `UNRESOLVED_DISPATCH` | 527 | joda-time 415, datamodel 42, commons 36, lang3 28, codec 6 |
| `UNKNOWN_EXTERNAL` | 1560 | | `UNSUPPORTED_TYPE:Ljava/lang/String;` | 180 | all but the numbers libraries |
| `UNRESOLVED_DISPATCH` | 527 | | `UNSUPPORTED_TYPE:Ljava/lang/Object;` | 168 | lang3 74, lets-plot 78, joda 16 |
| `UNSUPPORTED_INSN` | 117 | | `UNSUPPORTED_TYPE:…letsPlot/commons/values/Color;` | 154 | lets-plot commons 152 |
| `CLINIT_SIDE_EFFECT` | 35 | | `UNSUPPORTED_TYPE:…datamodel/svg/dom/SvgAttributeSpec;` | 109 | datamodel |
| `ALIAS_RETURN` | 22 | | `UNSUPPORTED_INSN:putstatic` | 95 | 54 lets-plot commons; the rest spread |
| `IDENTITY` | 20 | | `UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;` | 76 | lets-plot 50 + 26 |
| `INVOKEDYNAMIC` | 9 | | `UNSUPPORTED_TYPE:…joda/time/format/DateTimeFormatter;` | 51 | joda-time |
| `ALIAS_STORE`, `MONITOR`, `FLOAT` | 6 each | | `UNSUPPORTED_TYPE:…joda/time/DateTimeFieldType;` | 46 | joda-time |
| `OBJECT_METHOD` | 4 | | `UNSUPPORTED_TYPE:…letsPlot/commons/event/KeyStrokeSpec;` | 39 | lets-plot commons |
| `NULL_ELEMENTS` | 3 | | `CLINIT_SIDE_EFFECT` | 35 | codec 31, joda 3, datamodel 1 |
| `NULLABLE_FIELD`, `MUTABLE_STATIC` | 2 each | | `UNSUPPORTED_TYPE:Lkotlin/jvm/functions/Function1;` | 35 | lets-plot |
| `AMBIGUOUS_PATH` | 1 | | `UNSUPPORTED_TYPE:Lkotlin/enums/EnumEntries;` | 27 | lets-plot |

The `UNKNOWN_EXTERNAL` near-misses are spread over 1,082 distinct callees: the largest single callee is joda-time's own `BaseSingleFieldPeriod#getValue()I` (21 methods, itself refused), the largest JDK one `java.lang.Number#<init>()V` (11: classes extending `Number`). No JDK method's model would unblock more than 11 near-misses alone.

**What the largest type groups are** (read at M7-T4 from the scan reports and the class files; decision "M7-T4", item 3). `Color` (lets-plot): a final class with four `int` fields and two `kotlin.Lazy` fields (a library interface: open by section 3), with 147 named constants of its own type in its companion; 147 of its 152 near-misses are kotlinc's synthetic accessors `access$get<NAME>$cp()`, one-line getters of those statics. `SvgAttributeSpec`: two `String` fields. `KeyStrokeSpec`: a field that is an array of objects. `DateTimeFormatter`: `String` and `Locale` fields; `DateTimeFieldType`: an abstract class. `DefaultConstructorMarker`: kotlinc's marker parameter of a default-argument constructor, which the promise lists as a reference parameter today; the person's open question of M6-T3a, items (1), is where the count goes (`STATUS.md`, "Needs a human"). `putstatic`: static initialisers (`<clinit>`) as entries. `UNRESOLVED_DISPATCH` in joda-time: calls on `DateTimeField`, `DurationField`, `Chronology` and `ReadableInstant` receivers (`DelegatedDateTimeField` 33 methods, `LocalDateTime` 32, `LocalDate` 22, `ZeroIsMaxDateTimeField` 19, `DateTime` 18 …): abstract Java hierarchies with many subclasses, which no closed-world rule of the promise resolves. So no near-miss group above 35 methods is a construct that PLAN §11.6's relaxation could admit with the promise's words as they stand (section 10).

## 6. Hazard flags and callee-closure sizes

**Hazard flags on the 617 accepted methods** (`libraries[].hazards`, summed): `narrow-array` 46, `shift` 44, `narrow-field` 32, `narrowing` 28, `division` 8. Per library: codec 23/22/6/6/1, lang3 18/13/10/15/1, joda 0/1/3/2/2, numbers-core 0/2/0/0/2, fraction none, lets-plot commons 5/5/13/5/2, datamodel 0/1/0/0/0 (in the order `narrow-array`, `shift`, `narrow-field`, `narrowing`, `division`).

**Callee-closure sizes** (the methods a differential unit holds for an accepted method, itself not counted; `libraries[].closure`):

| Size | 0 | 1 | 2–4 | 5–9 | 10–19 | 20–49 | 50+ | Largest | Sum |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Methods (all seven) | 483 | 55 | 51 | 22 | 6 | 0 | 0 | 14 (codec) | 410 |

Per library: codec 68/20/18/11/4 (largest 14, mean 1.5), lang3 182/16/17/0/0 (4, 0.3), joda 31/1 (1, 0.0), numbers-core 7/2 (1, 0.2), fraction 1 (0), lets-plot commons 142/15/16/11/2 (12, 0.8), datamodel 52/1 (1, 0.0). Most accepted methods are leaves: 78% hold no callee.

## 7. Build times

Wall milliseconds of each run (`libraries[].times_ms`; the only host-dependent numbers; lane T, four cores, the two runs back to back):

| Library | Scan | Counts | Units (lift, check, emit) | Lean builds | Differential (deep) | Lean builds (quick) | Differential (quick) |
|---|---:|---:|---:|---:|---:|---:|---:|
| commons-codec | 237 | 47 | 112 | 10584 | 41474 | | |
| commons-lang3 | 131 | 45 | 42 | 16682 | 30421 | | |
| joda-time | 56 | 27 | 11 | 2566 | 3018 | | |
| commons-numbers-core | 10 | 2 | 1 | 1037 | 1804 | | |
| commons-numbers-fraction | 12 | 1 | 1 | 1031 | 1076 | | |
| lets-plot-commons | 110 | 96 | 50 | 13986 | 6025 | | |
| lets-plot-datamodel | 97 | 32 | 28 | 4520 | 2284 | | |
| **sum (deep)** | **653** | **250** | **245** | **50406** | **86102** | **11212** | **47673** |

(The quick run's scan, counts and units sums: 627, 226, 651 ms; its differential time is the memo's reads plus the stored times.) Deep: 930,045 rows over the 507 passing methods; JVM 41.5 s and model 20.5 s for codec alone (the stored times). No unit's Lean build hit a time or memory bound in either run; the largest per-library total is lang3's 16.7 s (section 11).

## 8. Differential results

**Deep pass:** 617 accepted methods, 0 accepted static initialisers; 507 pass, 2 mismatch, 0 monitor violation, 0 timeout, 107 failure; 930,045 rows. **Quick run:** 507 pass, 3 mismatch, 0 violation, 0 timeout, 106 failure; 45,308 rows. The union of the two runs' mismatches is 3 methods.

**The three mismatches, one cause** (M7-T3's classification, PLAN §9.6; pinned in `tests/fixtures/regression/M7-T3/`): a parameter reaches `new T[n]` (`Blake3#unpackInts([BI)[I` and its synthetic accessor `access$000`, `new int[n]`; `StrBuilder#lambda$ensureCapacity$0(I)[C`, `new char[2*n]`) and the generated count is near 2^30 or 2^31: the JVM answers `fail: out-of-memory`, the model a `crash` or a timeout. The promise's `A` excludes an `OutOfMemoryError` (the assumption `no_oom`), so the rows are outside the claim; the value format makes every `fail` a mismatch and the comparison is not loosened. Decision "M5-deeprow" closed the same shape in a fixture with a header bound; a library method has no header. In the deep pass the `StrBuilder` method's JVM worker was killed (exit 137; the 10 GiB container cap is the likely source, not measured) and counts as a failure there. No lifter, structurer, checker or emitter fault: no `M7-T3-r<k>` line. **Decided at M7-T4:** per-method bounds for library methods in `realworld/libs.toml`, in the header's own grammar, applied by `eval-corpus` as a header's bound is (decision "M7-T4", item 5; M7-T7 implements).

**The 107 failures (not verdicts; the method is not compared).** 106 are `JvmRunException: object input <class>: NoSuchMethodException: <class>.<init>()` from `achates.jvmrun.ObjectInputs.object` (codec 14, lang3 18, joda-time 6, lets-plot commons 64, datamodel 4): the harness builds an object input by the class's `gen(int)` hook or its no-argument constructor and then sets every field from the generator (`docs/fixture-format.md` 9.1); a library class has no hook and often no such constructor. One is the worker kill above; one is `GeometryKt$splitRings$1` (`ExceptionInInitializerError`: a kotlinc lambda class whose static initialiser fails in the harness JVM). All are harness limits (`STATUS.md`, "Findings", M7-T2). **Decided at M7-T4:** the corpus harness allocates such a class without running a constructor and sets its fields as it does today (decision "M7-T4", item 5; M7-T7 implements, then runs both profiles again). So "zero mismatches and zero violations on accepted methods" (`plan/M7.md`, "Done when") holds today for 510 of 617 accepted methods and for no row inside `A`; M7-T7's runs are to make it hold for every accepted method whose inputs the harness can build.

**Monitor:** 0 violations in both runs. **Timeouts:** 0. **`_pack-` collisions and census guards** ("Deferred", items 2 and 3): none; `eval-corpus` builds under `build/eval-corpus/<library>/`, apart from the fixtures' directory.

## 9. The three counts

**(a) `typeSwitch` sites (KS5).** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in the 1,586 classes of the seven. All bootstraps: `LambdaMetafactory.metafactory` 515 (codec 31, lang3 347, numbers-core 11, lets-plot commons 102, datamodel 24), `LambdaMetafactory.altMetafactory` 72 (lang3); none in joda-time and numbers-fraction. What the count can say: the five Java libraries are compiled for Java 5 or 8 (class-file majors 49 and 52), where a pattern switch cannot appear, and kotlinc 2.3 emits `typeSwitch` only for JVM target 21, while lets-plot targets 52. So the count is zero on code that could not hold one; it is no evidence about Java 21 code. (C) is offered to the person again with this count (`STATUS.md`, "Needs a human").

**(b) `kotlin/jvm/internal/Intrinsics` call sites (KI2; question 8, M7's half).** 2,039 direct call sites in the two Kotlin libraries' 711 classes (`docs/runs/M7-scan/intrinsics-lets-plot-commons.txt` 1,423, `-datamodel.txt` 616; bytecode sites, constructors and dead code included; 0 in the five Java libraries). 10 of the 46 methods of the pinned `Intrinsics` class appear:

| Method | commons | datamodel | Both | Share | Standing (`docs/notes/kotlin-intrinsics.md`) |
|---|---:|---:|---:|---:|---|
| `checkNotNullParameter(Object,String)V` | 1150 | 472 | 1622 | 79.5% | modeled |
| `checkNotNull(Object)V` | 87 | 102 | 189 | 9.3% | modeled |
| `areEqual(Object,Object)Z` | 96 | 16 | 112 | 5.5% | rejected (`UNKNOWN_EXTERNAL`) |
| `checkNotNullExpressionValue(Object,String)V` | 52 | 17 | 69 | 3.4% | modeled |
| `checkNotNull(Object,String)V` | 29 | 9 | 38 | 1.9% | adopted by M6-T1a's text |
| `compare(II)I` | 3 | 0 | 3 | 0.1% | KU1's K row |
| `reifiedOperationMarker(ILjava/lang/String;)V` | 2 | 0 | 2 | 0.1% | rejected |
| `needClassReification()V` | 2 | 0 | 2 | 0.1% | rejected |
| `compare(JJ)I` | 1 | 0 | 1 | 0.0% | rejected |
| `throwUninitializedPropertyAccessException(String)V` | 1 | 0 | 1 | 0.0% | rejected |

The three modeled checks are 1,880 of 2,039 sites (92.2%), as in the fixtures (99.7%); `areEqual` is the one rejected intrinsic with a material count (5.5%), and it is a structural equality on `Object` (KD4's territory), not a no-op under the assumptions. 36 of the 46 methods have no site in real code either. The catalog's "seen in M7's libraries" column is M7-T8's (builder-trusted) from these two files.

**(c) Refusals of reducible code** ("Carried from M2-S3"; "Deferred", item 9). Dead code (a rejected method whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches): 0 in all seven. kotlinc's `Unit`: 37 `UNSUPPORTED_INSN:getstatic` reasons at `kotlin/Unit.INSTANCE` in 34 methods of lets-plot commons (1.0% of its 3,252 refusals) and 14 in 14 methods of datamodel (1.0% of 1,344); none in the Java libraries; neither is among the near-miss groups of ten or more. Neither share is material: no lifter task; the share goes to `plan/M8.md`, "Carried from M7", at M7-S1 (decision "M7-T4", item 7).

## 10. The top five blockers, and task 5

Ranked by the rejected methods that carry the blocker (section 4; a method may carry several). Each is fix-now or out of scope for M7, with the reason in decision "M7-T4", item 2:

| # | Blocker | Methods carrying it | Decision |
|---|---|---:|---|
| 1 | `java.lang.String`, `StringBuilder`, `CharSequence` and string literals (`UNSUPPORTED_TYPE` 2886 + 225 + 193, `ldc` up to 1703, the `StringBuilder` callees about 600) | about 4,000 | out of scope: a string is a JDK heap object with no value row in the promise; a model of it is a new value kind with its own promise round (not v0.1's subset) |
| 2 | Callees without a model: the JDK's collections and iterators, boxing, `Objects.requireNonNull`, `Object.getClass`, and the libraries' own refused methods through the closure (`UNKNOWN_EXTERNAL`, 7,713 distinct callees) | 10,722 | out of scope: no single callee's model unblocks more than 21 near-misses (11 for a JDK one); a JDK model is a soundness-§5 change per method, which M8+ may take by the counts here |
| 3 | Reference types outside section 3's plain classes: `Object`, `List`, `Map`, `Locale`, `Class`, `Function1`, classes with another superclass or an open-typed field, interfaces; with their `new`, `instanceof` and `checkcast` | 9,917 carry `UNSUPPORTED_TYPE`; `new` 1,059 | out of scope: the class forms are the promise's (v4); interfaces and closures are M11's design |
| 4 | Open dispatch (`UNRESOLVED_DISPATCH`; joda-time 1,270, with 415 near-misses on its field and chronology hierarchies) | 1,919 | out of scope: resolution needs a closed hierarchy; M6's trees are sealed Kotlin classes, and abstract Java hierarchies wait for M11; no relaxation of the cautious rule |
| 5 | Floating point (`FLOAT`; numbers-core 145 of 177 refusals, fraction 29, lets-plot commons 516, lang3 311) | 1,112 | out of scope by PLAN (no `float`/`double` in v0.1); the numbers libraries were pinned knowing it and stay as the record of the cost |

Next in line: arrays of references (`NULL_ELEMENTS` 437, by design), lambdas (`INVOKEDYNAMIC` 427), exception handlers (257), and static state (`putstatic` 434, `getstatic` 248, `CLINIT_SIDE_EFFECT` 137, `MUTABLE_STATIC` 72), of which the one checker-pattern candidate (a static table written once in `<clinit>` and read by table-driven code: codec's `CLINIT_SIDE_EFFECT` near-misses, 31) is the hidden-state design of `tests/fixtures/CATALOG.md` 3.7, 35 methods in all.

**Task 5 is closed unused** (decision "M7-T4", item 3). The top blocker is not a safe pattern blocking many methods: it is a type the promise has no row for. No near-miss group above 35 methods is a construct a checker pattern could admit under the promise's words (section 5); the 35-method candidate is 0.2% of the refusals, and the lifter's two reducible refusals are 0 and 1.0%. M7-T5a, M7-F2 and M7-T5b are closed; no `[M7]` table is written in `plan/coverage.toml`.

## 11. Deferred items read on this record

- **Item 3, the `_pack-` collision:** no occurrence (section 8).
- **Item 4, `achates lean --split-files`:** no unit's Lean build hit a time or memory bound; the largest per-library total is 16.7 s (lang3, deep). Not needed on this record; it stays deferred ("comes when a library's output needs it", decision "M2-plan", item 3) and is carried to `plan/M8.md` at M7-S1 with this reading, with its two M2 messages ("Carried from M4-S3").
- **Item 9, dead code and `Unit`:** section 9 (c); not material; carried with the share.

## 12. PLAN §16, questions 7 and 8

**Question 7** (how many Kotlin ownership rejections disappear on their own thanks to `val`, data classes and non-null types; M6's baseline is M6-T7's record, section 2, item 3: twelve pairs, 0 disappear, 2 appear). On the libraries, methods carrying each ownership and sharing code, Java (10,531 rejected methods of five libraries) against Kotlin (4,596 of two):

| Code | Java | Kotlin | | Code | Java | Kotlin |
|---|---:|---:|---|---|---:|---:|
| `NULL_ELEMENTS` | 339 (3.2%) | 98 (2.1%) | | `ALIAS_RETURN` | 21 | 1 |
| `IDENTITY` | 94 | 22 | | `ALIAS_STORE` | 3 | 3 |
| `MUTABLE_STATIC` | 72 | 0 | | `NULLABLE_FIELD` | 2 | 0 |
| `OBJECT_METHOD` | 15 | 10 | | `AMBIGUOUS_PATH` | 1 | 0 |
| `MONITOR` | 35 | 0 | | `CLINIT_SIDE_EFFECT` | 126 | 11 |

The one code that non-null types address, `NULLABLE_FIELD`, is 2 methods in 10,531 on the Java side and 0 on the Kotlin side: on library code it hardly occurs in Java either, so at most 2 of these rejections are of the kind the language removes. Both histograms are dominated by the same non-ownership codes (section 4); the ownership and sharing codes together are 5.2% of the Java refusals and 2.9% of the Kotlin ones, with `MUTABLE_STATIC` (joda-time's static caches, 69 of the 72) the largest part of the difference. The Kotlin-only refusals are the marker parameter (`DefaultConstructorMarker`, 81 methods) and `Unit` (48), neither an ownership rule.

**Question 8** (which Kotlin intrinsics appear in real code, and which can be no-ops): section 9 (b). Ten of 46 appear; the three modeled checks are 92.2% of the sites; `areEqual` (5.5%) is the only rejected one with a material count, and it is not a no-op under the assumptions (an equality on `Object`). The checker drops a check only for a value already established non-null, never by metadata alone (M6-T7's reading stands).

## 13. For the hand-off (M7-S1)

The acceptance rate per library (section 3): codec 8.6%, lang3 4.3%, joda-time 0.8%, numbers-core 4.8%, numbers-fraction 0.7%, lets-plot commons 5.4%, datamodel 3.8%; 617 of 15,744 (3.9%). What M7-T4 opened and closed: task 5 closed unused; M7-T7 (builder: the object inputs without a constructor, the per-method bounds, both profiles run again) opened; the three "Carried from M7" items for `plan/M8.md` (the Kotlin license reading, `--split-files` with its reading, the `Unit` share), plus the counts for M8's JDK-model candidates (section 4) and the marker count for the person's open question.

## Appendix A. The 143 jars not chosen, with the deciding file

From `docs/notes/m7-t1/candidates.md` (M7-T1; every column there). The deciding file: for rule 1 the jar's central directory (`docs/notes/m7-t1/census/<jar>.txt`, `LICENSE files=0`); for rule 2 the named license file (`docs/notes/m7-t1/match.txt` has the matcher's line); for rule 6 the dependency's file named in the row.

| Jar | Language | `licenses match` | Outcome |
|---|---|---|---|
| `RoaringBitmap-1.6.25.jar` | Java | — | rule 1: no license file in the jar; CP1 (1) |
| `agrona-2.7.0.jar` | Java | — | rule 1: no license file in the jar |
| `bcel-6.13.0.jar` | Java | `META-INF/LICENSE.txt`: Apache-2.0 | passes 1–2; not chosen: dependencies lang3, io add 8 texts; class-file parsing is mostly streams |
| `bcprov-jdk15to18-1.86.jar` | Java | `org/bouncycastle/LICENSE.class`: unclear: not valid UTF-8 | rule 2: `org/bouncycastle/LICENSE.class` matches nothing |
| `bcprov-jdk18on-1.86.jar` | Java | `META-INF/LICENSE.md`: no match; `org/bouncycastle/LICENSE.class`: unclear: not valid UTF-8 | rule 2: `META-INF/LICENSE.md`, `org/bouncycastle/LICENSE.class` matches nothing; CP1 (111) |
| `bytes-1.6.1.jar` | Java | — | rule 1: no license file in the jar |
| `commons-codec-1.19.0.jar` | Java | `META-INF/LICENSE.txt`: Apache-2.0 | passes 1–2; fetched as commons-compress's dependency only |
| `commons-compress-1.28.0.jar` | Java | `META-INF/LICENSE.txt`: Apache-2.0 | passes 1–2; not chosen: its three dependencies (codec 1.19.0, io 2.20.0, lang3 3.18.0) add 12 rule-3 texts |
| `commons-imaging-1.0.0-alpha6.jar` | Java | `META-INF/LICENSE.txt`: no match | rule 2: `META-INF/LICENSE.txt` matches nothing |
| `commons-io-2.20.0.jar` | Java | `META-INF/LICENSE.txt`: Apache-2.0 | passes 1–2; fetched as commons-compress's dependency only |
| `commons-io-2.22.0.jar` | Java | `META-INF/LICENSE.txt`: Apache-2.0 | passes 1–2; not chosen: streams and files, little of the subset |
| `commons-lang3-3.18.0.jar` | Java | `META-INF/LICENSE.txt`: Apache-2.0 | passes 1–2; fetched as commons-compress's dependency only |
| `commons-math3-3.6.1.jar` | Java | `META-INF/LICENSE.txt`: no match | rule 2: `META-INF/LICENSE.txt` matches nothing |
| `commons-numbers-arrays-1.3.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `commons-numbers-combinatorics-1.3.jar` | Java | `META-INF/LICENSE`: Apache-2.0 | rule 6: dependency commons-numbers-gamma's META-INF/LICENSE matches nothing |
| `commons-numbers-gamma-1.3.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `commons-numbers-primes-1.3.jar` | Java | — | rule 1: no license file in the jar |
| `commons-rng-client-api-1.7.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `commons-rng-core-1.7.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `commons-rng-simple-1.7.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `core-3.5.4.jar` | Java | — | rule 1: no license file in the jar |
| `eddsa-0.3.0.jar` | Java | — | rule 1: no license file in the jar |
| `error_prone_annotations-2.51.0.jar` | Java | — | rule 1: no license file in the jar |
| `failureaccess-1.0.3.jar` | Java | `META-INF/LICENSE`: Apache-2.0 | passes 1–2; guava's dependency only |
| `fory-core-1.7.7.jar` | Java | `META-INF/LICENSE`: no match; `META-INF/licenses/LICENSE-janino.txt`: BSD-3-Clause; `META-INF/licenses/LICENSE-kryo.txt`: BSD-3-Clause | rule 2: META-INF/LICENSE matches nothing (the two BSD-3 files apply with it, rule 4); CP1 (15) |
| `guava-33.7.2-jre.jar` | Java | `META-INF/LICENSE`: Apache-2.0 | rule 6: jspecify, error_prone_annotations, j2objc-annotations carry no license file (rule 1) |
| `hash4j-0.31.0.jar` | Java | — | rule 1: no license file in the jar; CP1 (4) |
| `hppc-0.12.0.jar` | Java | — | rule 1: no license file in the jar |
| `j2objc-annotations-3.1.jar` | Java | — | rule 1: no license file in the jar |
| `jspecify-1.0.1.jar` | Java | — | rule 1: no license file in the jar |
| `jzlib-1.1.3.jar` | Java | — | rule 1: no license file in the jar |
| `lz4-java-1.8.0.jar` | Java | — | rule 1: no license file in the jar |
| `sqids-0.1.0.jar` | Java | — | rule 1: no license file in the jar |
| `tuweni-bytes-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-concurrent-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-config-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-crypto-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-io-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-net-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-plumtree-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-rlp-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-rlpx-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-scuttlebutt-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-ssz-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-toml-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-units-2.3.1.jar` | Java | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `xz-1.12.jar` | Java | — | rule 1: no license file in the jar; CP1 (6) |
| `zero-allocation-hashing-2026.0.jar` | Java | — | rule 1: no license file in the jar |
| `DiscreteMathToolkit-1.0.3.jar` | Kotlin | — | rule 1: no license file in the jar |
| `aws-core-jvm-1.9.24.jar` | Kotlin | — | rule 1: no license file in the jar |
| `base64-jvm-2.6.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `bcrypt-jvm-2.3.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `big-0.9.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `bignum-jvm-0.3.10.jar` | Kotlin | — | rule 1: no license file in the jar |
| `bits-jvm-0.3.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `canvas-jvm-4.11.0.jar` | Kotlin | `META-INF/LICENSE`: MIT | passes 1–2; not chosen: drawing API over doubles |
| `colormath-jvm-3.7.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `core-jvm-0.8.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `core-jvm-2.6.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `cryptography-core-jvm-0.6.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `cryptohash-jvm-1.0.2.jar` | Kotlin | — | rule 1: no license file in the jar |
| `dataframe-core-1.0.0-dev-11847.jar` | Kotlin | — | rule 1: no license file in the jar |
| `detekt-api-1.23.8.jar` | Kotlin | — | rule 1: no license file in the jar |
| `digest-jvm-0.8.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `dokka-core-2.3.0-Beta.jar` | Kotlin | — | rule 1: no license file in the jar |
| `endian-jvm-0.3.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `error-jvm-0.4.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `fory-kotlin-1.7.7.jar` | Kotlin | `META-INF/LICENSE`: Apache-2.0 | rule 6: fory-core's META-INF/LICENSE matches nothing; fory-core also CP1 (15) |
| `jackson-module-kotlin-2.22.4.jar` | Kotlin | `META-INF/LICENSE`: Apache-2.0 | passes 1–2; not chosen: dependency jackson-core is a CP1 stop (M6-T2a-r2's census); not in the subset |
| `jooq-kotlin-3.21.9.jar` | Kotlin | `META-INF/LICENSE.txt`: no match | rule 2: META-INF/LICENSE.txt matches nothing |
| `json-kotlin-4.10.jar` | Kotlin | — | rule 1: no license file in the jar |
| `keccak-jvm-0.5.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kim-jvm-3b20dcb.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kord-common-jvm-0.18.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `korlibs-bignumber-jvm-6.0.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `korlibs-checksum-jvm-6.0.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `korlibs-crypto-jvm-6.0.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `korlibs-encoding-jvm-6.0.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlin-jupyter-api-0.19.0-958.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlin-multiplatform-diff-jvm-1.4.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlin-onetimepassword-3.0.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-collections-immutable-jvm-0.5.2.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-coroutines-core-jvm-1.11.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-datetime-jvm-0.8.0-0.6.x-compat.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-io-bytestring-jvm-0.9.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-io-core-jvm-0.9.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-serialization-cbor-jvm-1.12.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-serialization-core-jvm-1.12.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-serialization-protobuf-jvm-1.12.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlinx-uuid-core-jvm-0.1.7.jar` | Kotlin | — | rule 1: no license file in the jar |
| `krypto-jvm-4.0.10.jar` | Kotlin | — | rule 1: no license file in the jar |
| `ktor-io-jvm-3.6.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `ktor-utils-jvm-3.6.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `ktorm-core-4.2.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `lets-plot-kotlin-jvm-4.15.0.jar` | Kotlin | `META-INF/LICENSE`: MIT | passes 1–2; not chosen: a DSL of builders, little of the subset |
| `markdown-jvm-0.7.18.jar` | Kotlin | — | rule 1: no license file in the jar |
| `micronaut-kotlin-runtime-5.1.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `multik-core-jvm-0.3.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `multiplatform-expressions-evaluator-jvm-2.0.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `npy-0.3.5.jar` | Kotlin | — | rule 1: no license file in the jar |
| `okio-jvm-3.18.2.jar` | Kotlin | — | rule 1: no license file in the jar |
| `plot-base-jvm-4.11.0.jar` | Kotlin | `META-INF/LICENSE`: MIT | passes 1–2; not chosen: doubles (refused `FLOAT`) and rendering; 7,330 methods |
| `plot-stem-jvm-4.11.0.jar` | Kotlin | `META-INF/LICENSE`: MIT | passes 1–2; not chosen: as plot-base |
| `qrcode-kotlin-jvm-4.5.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `rd-core-2026.3.2.jar` | Kotlin | — | rule 1: no license file in the jar |
| `runtime-core-jvm-1.7.13.jar` | Kotlin | — | rule 1: no license file in the jar |
| `semver-jvm-2.1.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `semver-jvm-3.1.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `serde-jvm-1.7.13.jar` | Kotlin | — | rule 1: no license file in the jar |
| `sha2-jvm-0.8.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `sha3-jvm-0.8.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `spring-core-7.1.0-RC1.jar` | Kotlin | `META-INF/license.txt`: no match | rule 2: META-INF/license.txt matches nothing; CP1 (10) |
| `ton-kotlin-crypto-jvm-0.4.3.jar` | Kotlin | — | rule 1: no license file in the jar |
| `tuweni-app-commons-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-concurrent-coroutines-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-devp2p-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-dns-discovery-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-eth-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-eth-precompiles-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-eth-repository-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-ethstats-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-evm-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-genesis-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-hobbits-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-jsonrpc-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-kademlia-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-kv-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-les-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-merkle-trie-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `tuweni-peer-repository-2.3.1.jar` | Kotlin | `META-INF/LICENSE`: no match | rule 2: `META-INF/LICENSE` matches nothing |
| `ulid-kotlin-jvm-1.6.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `uuid-jvm-0.8.4.jar` | Kotlin | — | rule 1: no license file in the jar |
| `vertx-lang-kotlin-5.2.2.jar` | Kotlin | — | rule 1: no license file in the jar |
| `xodus-openAPI-2.0.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `xodus-utils-2.0.1.jar` | Kotlin | — | rule 1: no license file in the jar |
| `xof-jvm-0.8.0.jar` | Kotlin | — | rule 1: no license file in the jar |
| `kotlin-math-1.8.0.jar` | — | — | no class file: nothing to evaluate |
| `kotlin-stdlib-common-2.0.0.jar` | — | — | no class file: nothing to evaluate |
| `kotlin-stdlib-jdk7-2.0.0.jar` | — | — | no class file: nothing to evaluate |
| `kotlin-stdlib-jdk8-2.0.0.jar` | — | — | no class file: nothing to evaluate |
| `listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar` | — | — | no class file: nothing to evaluate |
| `nanoid-2.0.1.jar` | — | — | no class file: nothing to evaluate |
| `quarkus-kotlin-4.0.0.Beta1.jar` | — | `META-INF/LICENSE`: Apache-2.0 | no class file |
