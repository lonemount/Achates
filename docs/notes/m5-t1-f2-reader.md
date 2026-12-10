# M5-T1-f2 — class-file reader checks

Builder-trusted, 2026-10-09. Design: `git show M5-T1a:plan/M5-tasks.md`, M5-T1-f2, CF1 to CF4. Step 0: M5-T1a rounds 4 and 5; round 5 at `07df4b67` found nothing in CF4 and explicitly released this builder step. Task 1's separate F9 is not this task. The text takes R5-N1's narrower statement of what CF1 and CF4 establish.

## Specification and API inspected

- [JVMS 21 §4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1): quantities are unsigned and big endian; the class, field and method structures identify their attribute tables. The major and minor versions are separate numbers, so 45.2 is below 45.3 while 46.0 is above it.
- [JVMS 21 §4.4.7](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.4.7): U+0000 uses `c0 80`; the nonzero ASCII range takes one byte, up to U+07FF two, and a UTF-16 code unit above that three. A supplementary character takes two surrogate code units, six bytes. Neither ordinary UTF-8 nor a decoder that replaces unpaired surrogates meets CF1. An unused constant-pool entry must be checked as well as a name used by an instruction.
- [JVMS 21 §4.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.5) and [§4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.6): the uniqueness key is the pair of name and descriptor, separately for fields and methods. Flags do not change it. Equal names with different descriptors are legal; the IR's stronger restriction on instance field names still applies later.
- [JVMS 21 §4.7, Table 4.7-B](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7): 30 predefined attributes, including nine first defined at 45.3. `NestHost` and `NestMembers` start at 55.0. CF4 checks the threshold by name even at an ignored location. The only attribute payloads containing attribute tables are [method `Code`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.3) and [class `Record`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.30). At other locations their payloads are opaque; no recursive interpretation of an arbitrary unknown payload is warranted.
- Pinned [ASM 9.10.1 source archive](https://repo.maven.apache.org/maven2/org/ow2/asm/asm/9.10.1/asm-9.10.1-sources.jar), `org/objectweb/asm/ClassReader.java`: `readUtf(int,int,char[])` handles an ASCII byte, then a two-byte lead with its masked continuation, then every other lead as a three-byte form, again masking continuations. It does not enforce a canonical encoding. The check uses this decoding step for step, bounded by the entry's declared length, encodes the resulting UTF-16 units by §4.4.7, and compares bytes. A cut-off sequence fails before it can consume another structure. `readUtf(int,char[])` is package-private, and public `readUTF8` reads an index at a supplied byte offset; neither is a public arbitrary-entry decoder. `ClassReader` constructs a constant-pool index before `accept`, so the shared factory checks the bytes before construction.

## Implementation

`ClassFiles.reader` is the only production `new ClassReader` in `frontend/lift`. It walks all constant-pool entries, compares standard modified UTF-8 for every `CONSTANT_Utf8`, checks member pairs, and checks the five kinds of attribute table. Every unsigned length stays inside a bounded cursor; a nested `Code` or `Record` walk must end exactly at its enclosing boundary. Other attribute payloads are opaque. `ClassFiles.parse` supplies the expanded ASM tree after these checks.

The entry/method-list reader, `World` (class path, Kotlin library and JDK image), the module-descriptor probe, and `Code`'s raw walk all use the factory. An image class that cannot be read still gives no answer. A bad class-path class fails with its own name, including when read on behalf of a caller. Both block dialects and the historical straight-line API index analysed classes before lifting; the old M3 bypass is closed without making object types available in that dialect.

The module tests assemble the design's OvlTwin/OvlCtl/OvlOnly/OvlRef, Rd/Fp and R19/Q patterns; cover two- and three-byte overlong forms at old versions; unused entries and attribute names; legal U+0000, lone surrogate and supplementary names; duplicate signatures and differing-descriptor controls; all 30 thresholds, all five locations and the specified real attributes at their boundary; old nests and Nest55; directory, jar, platform, method-list and module-descriptor entrances; and truncated structures. Existing module tests that expected a per-method refusal for a duplicate signature now assert the CF2 whole-run failure. The closure test's historical M3 unreadable-class pin likewise asserts CF3 in both closure modes.

R5-N1 is a boundary of the claim, not another parser check. A standard instance `ConstantValue` or a `Record` on a class extending `Object` can still parse. The checks establish names and attribute version eligibility; they do not prove that the JVM can load the class or that every attribute has the same interpretation under every other condition. The consuming rule must hold those conditions.

## Validation

Claim T0: the first fresh-worktree run ended only over budget (61.0/60 s; Gradle cancelled at 55.6 s, Lake passed in 8.4 s). After the one-minute host load fell from 13.06 to 3.64, T0 passed in 10.2/60 s; the claim's hook passed in 6.8/60 s. The unchanged baseline lift command passed from cache.

New reader tests initially passed (12 tests, 6 s Gradle command). The first full lift run found the stale M3 closure pin: 471 tests, one failure, 45 s. That pin was updated to CF3's specified whole-run failure; the subsequent acceptance results will be recorded below.

The planned reviewer step before round 1 owns `review/M4-T1c`'s duplicate-member pins (`LoadDup`, `Load4`, `NullFieldDup`, `NullDup5`, `DupNames5`). Builders do not edit those fixtures or their expected answers. Any gate failure there must be recorded for that step.

Final implementation acceptance before the gate:

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew :frontend:lift:test --console=plain` | passed; 474 tests, zero failures/errors, including 15 reader tests | 234 (busy host) |
| `./gradlew -Pachates.t0=true test :frontend:cli:installDist --console=plain` | passed; repository tests and current CLI | 260 (busy host) |
| `bin/achates fixtures build --out build/fixtures` | 1,664 built; zero errors, 1,610 compiler cache hits | 10.589 |
| `bin/achates fixtures golden` | 1,664 IR documents, 1,664 manifests and 8,320 Lean modules equal; zero failures or missing outputs | 24.556 |
| `ReaderInventory` (below) | all 2,692 built class files and 995 pinned Kotlin-library class files parsed; zero failures | 0.980 |
| `make t0` | passed, every step ok; 2,571 smoke methods, 131,700 rows, zero mismatches/errors, 2,571 memoized comparisons | 48.0 / 60 |

The production-reader inventory is compiled into scratch so that it and the package-private reader use the same application class loader. Commands from this worktree:

```sh
mkdir -p /tmp/m5-t1-f2-reader-inventory
javac -cp 'frontend/lift/build/classes/java/main:frontend/cli/build/install/achates/lib/*' -d /tmp/m5-t1-f2-reader-inventory docs/notes/m5-t1-f2-reader/ReaderInventory.java
java -cp '/tmp/m5-t1-f2-reader-inventory:frontend/lift/build/classes/java/main:frontend/cli/build/install/achates/lib/*' achates.lift.ReaderInventory build/fixtures frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
```

No fixture, golden, promise, comparison, budget or input count changed. Run tables are in this note because `agents/paths.toml` does not allow builder-trusted to change `docs/runs/**`; triage can transcribe them into `docs/runs/M5.md`.


## Gate and deep run: final handoff

Implementation commit: `6e86250b` (claim: `bb3ad3c5`; base: `e48f4c31`). The implementation commit's first hook run ended only over budget at 60.5/60 s, with every finished step passing. Nothing was hidden, moved or changed for that hook. After the one-minute load fell to 3.32, the explicit T0 passed in 32.3/60 s and the successful commit's hook passed in 26.4/60 s.

The one foreground `make gate` ended **only over its wall budget, 604.8/600 s**, exit 2. Every completed step passed, and no completed review set exceeded its CPU cap. Cancelled at the limit: quick differential, determinism, `review/M4-T2b`, `review/M2-T1a`, `review/M3-T12`. There was no final row for fixture goldens, JDK model closure, role paths, near-miss quick, evidence, or the other review sets. The standalone unchanged-golden acceptance above passed. The gate was not rerun.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.4        -        -
install the achates command                  ok                 10.5    579.2      0.4
achates fixtures lint                        ok                 13.0    550.8      0.9
achates fixtures build                       ok                 56.5    537.5      3.9
achates fixtures list                        ok                  8.0    480.9      1.2
no forbidden keyword in AchatesExec          ok                  0.2    471.2      0.0
mutation runner self-test                    ok                 22.2    469.9      4.1
make check-promise                           ok                  0.7    447.4      0.0
lake build AchatesExec AchatesProof conformance ok                141.4    593.4     45.3
diff --profile quick, fixtures + generated   OVER BUDGET        18.3     17.9      9.6
determinism check (extract, lean twice, cmp) OVER BUDGET        41.7     41.5     10.1
review fixtures: M4-T2b                      OVER BUDGET        15.4     15.2      5.8
gradle build                                 ok                236.7    550.9      1.0
review fixtures: M2-T1a                      OVER BUDGET         0.1      0.0      0.0
review fixtures: M2-T2b                      ok                136.0    234.8     35.4     1.00     35.4   632/72442ms
review fixtures: M3-R2                       ok                192.2    234.4     54.8     1.00     54.8 1156/130520ms
review fixtures: M3-T12                      OVER BUDGET       100.7     98.3     13.7
review fixtures: M3-T4a                      ok                217.6    233.9     57.1     1.00     57.1 1408/155089ms
build of generated code                      ok                215.9    234.9     79.2
coverage rule (achates coverage)             ok                 14.2    471.5      1.6
licenses of the public fixtures (achates licenses check) ok                 27.9    471.4      4.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    365.2  took   4.5  cpu   1.9  factor 1.00
  at    389.7  took   3.2  cpu   1.9  factor 1.00
  at    413.8  took  20.5  cpu   1.9  factor 1.00
  at    454.3  took  14.1  cpu   2.1  factor 1.08
  at    488.5  took   7.6  cpu   3.1  factor 1.59
  at    516.1  took   7.4  cpu   3.2  factor 1.63
  at    543.6  took   5.8  cpu   2.0  factor 1.03
  at    569.4  took   5.6  cpu   2.1  factor 1.04
  at    595.0  took   7.9  cpu   4.6  factor 2.34
total                                        FAILED, over budget    604.8    600.0
```

The one foreground `AFFECTED=1 make deep`, on `6e86250b`, ended **FAILED, 1,338.8 s**, exit 2. Its initial gate portion found the expected CF2 review-pin changes and one CPU-cap failure. It completed all the other listed review sets, quick conformance, determinism, quick differential and evidence successfully. Quick differential: 11,414/11,414 methods in 1,164 units, 2,346,688 rows, zero mismatches/errors, all 11,414 comparisons memoized. Evidence: 1,664 files equal, 10,773 methods judged and passing, 8,843 differential results read, zero pending/failures.

`review/M4-T1c` reported six old R1 findings, each at the class-path CF2 check:

| Probe | Class named by the failure | Duplicate |
|---|---|---|
| `LoadDup` | `review.DupField` | field `x:I` |
| `Load4` | `review.DupMethod` | method `m:()V` |
| `NullFieldDup` | `review.DupF` | field `x:I` |
| `NullPutDup` (`NullDup5`) | `review.DupF5` | field `x:I` |
| `NullSuperDup` (`NullDup5`) | `review.BaseDup` | field `x:I` |
| `TypeDup` (`DupNames5`) | `review.DupT` | field `x:I` |

These are exactly step 3's planned reviewer updates on branch M5-T1a. The unchanged set ended with 110 ok, 6 FAIL, 0 OPEN. `TwoX`, the same-name/different-descriptor control, still passed its unchanged document pin. The reviewer must put `Load4`'s other probes in a set without `DupMethod` to preserve their existing expectations. No fixture or expectation was edited by the builder.

`review/M4-T2b` passed all its semantic checks (200 expectations; 183 accepted probe methods and 1,485 accepted random methods agree with the JVM; all four plants seen), but its **67.6 CPU s / factor 1.00 = 67.4 judged s exceeded the unchanged 60.0 s cap**. Wall time: 213.3 s; throttling: 2,079 periods / 310,795 ms. This is a cap failure, not a changed expectation. It is handed to the reviewer/triage; neither the cap nor the input count was changed.

Cancelled in deep's initial gate portion: fixture goldens and JDK model closure (35 roots). No final row: ordinary Gradle build, build of generated code, coverage, licenses, near-miss quick. After that failure, `step` in `scripts/gate.sh` did not start the affected module `deepTest`, deep conformance, deep differential or the 50-program near-miss suite. The generator at scale was not run; it is not this builder task's generator run. The explicitly skipped reviews/mutation/corpora/proof stages are shown in the table. No whole-tier rerun was made to refresh a failed set.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.6     none      1.2
achates fixtures build                       ok                  4.9     none      9.8
achates fixtures list                        ok                  1.2     none      2.3
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      FAILED (1)         27.5     none      6.5
golden IR and Lean of the fixtures           cancelled             -        -        -
JDK model closure (35 roots)                 cancelled             -        -        -
make check-roles                             ok                  1.1     none      0.1
review fixtures: M1-S1                       ok                111.6     none     31.5     1.00     31.5   354/21465ms
review fixtures: M1-T1a                      ok                 50.8     none     23.2     1.00     23.2   260/17349ms
review fixtures: M1-T1d                      ok                 74.1     none     27.5     1.00     27.5    165/7755ms
review fixtures: M1-T2                       ok                 69.7     none     18.1     1.00     18.1     42/1127ms
review fixtures: M1-T6                       ok                110.8     none     38.1     1.00     38.1   237/16294ms
review fixtures: M2-S1                       ok                 30.2     none     18.2     1.02     17.7     95/9677ms
review fixtures: M2-T1a                      ok                157.0     none     32.5     1.00     32.5 1105/114249ms
review fixtures: M2-T1c                      ok                 25.8     none     12.0     1.00     12.0    137/7730ms
review fixtures: M2-T1d                      ok                 67.3     none     32.7     1.00     32.4   435/40277ms
review fixtures: M2-T1e                      ok                 58.2     none     26.6     1.00     26.6   160/12700ms
review fixtures: M2-T2a                      ok                 60.6     none     22.6     1.00     22.4   335/26804ms
review fixtures: M2-T3b                      ok                208.1     none     46.6     1.00     46.6 1405/147114ms
review fixtures: M2-T6a                      ok                109.3     none     25.9     1.00     25.9    114/4455ms
review fixtures: M3-D2spike                  ok                123.7     none     39.3     1.00     39.3   638/50806ms
review fixtures: M3-S1                       ok                 45.7     none     25.8     1.02     25.2   323/34529ms
review fixtures: M3-T12                      ok                225.5     none     56.3     1.00     56.1 2159/317549ms
review fixtures: M3-T13a                     ok                 84.9     none     24.3     1.00     24.3   256/14665ms
review fixtures: M3-T1a                      ok                 88.0     none     34.1     1.00     34.1     75/2690ms
review fixtures: M3-T1c                      ok                 56.4     none     26.8     1.00     26.7   159/11063ms
review fixtures: M3-T3a                      ok                 77.5     none     23.5     1.00     23.5   276/17972ms
review fixtures: M3-T3b                      ok                 78.4     none     38.2     1.00     38.2   332/24296ms
review fixtures: M3-T3c                      ok                148.4     none     33.9     1.00     33.9   447/32192ms
review fixtures: M3-T6                       ok                 70.7     none     25.0     1.00     25.0   233/15724ms
review fixtures: M4-F2                       ok                 24.1     none      6.6     1.04      6.3        7/92ms
review fixtures: M4-F4                       ok                 41.9     none     15.4     1.02     15.0   303/33675ms
review fixtures: M4                          ok                 26.3     none      9.1     1.04      8.7        8/92ms
review fixtures: M4-T15b                     ok                 25.8     none      7.5     1.02      7.3     84/9247ms
review fixtures: M4-T16b                     ok                 26.5     none      6.3     1.04      6.1        8/92ms
review fixtures: M4-T16c                     ok                 48.6     none     16.0     1.00     16.0   196/11574ms
review fixtures: M4-T16d                     ok                 76.1     none     25.7     1.00     25.7   287/20094ms
review fixtures: M4-T1a                      ok                  7.9     none      3.9     1.09      3.5       2/123ms
review fixtures: M4-T1d                      ok                 54.6     none     20.6     1.00     20.6    172/9512ms
review fixtures: M4-T1e                      ok                 34.6     none     13.0     2.41      5.3   283/32763ms
review fixtures: M4-T2a                      ok                 91.5     none     16.2     1.00     16.2     52/1324ms
review fixtures: M4-T2b                      OVER CAP          213.3     none     67.6     1.00     67.4 2079/310795ms
review fixtures: M4-T3a                      ok                 87.0     none     25.7     1.00     25.7   358/25509ms
review fixtures: M4-T3b                      ok                 26.2     none      9.1     1.02      8.8     87/9405ms
review fixtures: M4-T4a                      ok                117.9     none     37.1     1.00     37.1   368/22254ms
review fixtures: M4-T4b                      ok                141.0     none     40.2     1.00     39.9   766/62968ms
review fixtures: M4-T6                       ok                 45.9     none     16.7     1.02     16.2   334/35880ms
review fixtures: M4-T8e                      ok                139.5     none     32.0     1.00     32.0   553/51898ms
review fixtures: M5-diffmemo                 ok                 55.7     none     15.3     1.00     15.3   152/10148ms
review fixtures: M5-t0warm                   ok                 41.4     none      4.2     1.00      4.2     71/4971ms
review fixtures: M5-T2d                      ok                 24.4     none      5.1     1.04      4.9     80/9039ms
conformance --profile quick                  ok                 24.3     none      9.1
determinism check (extract, lean twice, cmp) ok                446.0     none    253.3
diff --profile quick, fixtures + generated   ok                424.6     none    205.3
evidence --all                               ok                217.7     none    114.3
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    156.2  took  12.3  cpu   4.3  factor 2.19
  at    188.5  took   5.0  cpu   2.0  factor 1.00
  at    213.6  took  14.1  cpu   4.9  factor 2.51
  at    247.7  took  17.1  cpu   5.9  factor 3.01
  at    284.8  took  17.0  cpu   5.8  factor 2.92
  at    321.8  took  16.8  cpu   6.6  factor 3.36
  at    358.6  took   5.3  cpu   2.0  factor 1.00
  at    384.0  took   6.4  cpu   2.0  factor 1.00
  at    410.4  took  11.4  cpu   2.0  factor 1.01
  at    441.8  took  13.1  cpu   2.1  factor 1.05
  at    475.0  took  13.5  cpu   2.1  factor 1.07
  at    508.6  took  14.1  cpu   2.2  factor 1.10
  at    542.8  took  12.3  cpu   2.0  factor 1.02
  at    575.1  took   4.9  cpu   2.0  factor 1.00
  at    600.0  took   5.4  cpu   2.0  factor 1.04
  at    625.7  took   5.9  cpu   2.0  factor 1.01
  at    651.6  took   6.4  cpu   1.9  factor 1.00
  at    678.1  took  10.1  cpu   2.0  factor 1.02
  at    708.2  took   8.6  cpu   2.0  factor 1.01
  at    736.8  took   5.9  cpu   2.0  factor 1.00
  at    762.8  took   5.8  cpu   2.1  factor 1.04
  at    788.6  took   6.6  cpu   2.0  factor 1.01
  at    815.2  took   5.9  cpu   2.0  factor 1.02
  at    841.2  took   7.8  cpu   1.9  factor 1.00
  at    869.0  took   5.1  cpu   2.0  factor 1.00
  at    894.1  took   9.5  cpu   2.0  factor 1.01
  at    923.8  took   7.1  cpu   2.0  factor 1.00
  at    950.9  took   4.8  cpu   1.9  factor 1.00
  at    975.8  took   5.0  cpu   1.9  factor 1.00
  at   1000.9  took   6.0  cpu   2.0  factor 1.00
  at   1026.9  took   5.4  cpu   2.0  factor 1.02
  at   1052.3  took  17.4  cpu   1.9  factor 1.00
  at   1089.7  took   9.0  cpu   2.1  factor 1.07
  at   1118.7  took   5.9  cpu   1.9  factor 1.00
  at   1144.7  took   4.8  cpu   1.9  factor 1.00
  at   1169.5  took   6.1  cpu   2.0  factor 1.00
  at   1195.7  took  13.0  cpu   2.0  factor 1.00
  at   1228.6  took   9.9  cpu   4.8  factor 2.41
  at   1258.5  took   5.3  cpu   2.0  factor 1.02
  at   1283.8  took   5.7  cpu   2.0  factor 1.04
  at   1309.5  took   8.4  cpu   2.1  factor 1.09
total                                        FAILED           1338.8     none
```

**Where to continue:** the trusted implementation, module acceptance, unchanged goldens and inventory are complete and committed. `docs/reviews/M5-T1-f2.md` requests the planned reviewer step before round 1: update the six duplicate-member probes, preserve the remaining `Load4` checks, and investigate M4-T2b's cap failure. The task stays under "Tasks in progress", since deep acceptance is incomplete. A later session must address these failures and the unstarted affected checks under the plan's one-run rule before moving it to "Done this milestone". The operator merge gate must be green. Triage should transcribe this note's run tables into `docs/runs/M5.md`; that path is outside builder-trusted's allowlist.

Final handoff verification: `make check-roles` passed; explicit `make t0` passed in **15.5/60 s**, every step ok, with no result-affecting change since the implementation commit. Only status, notes and the review request changed for this commit.

## Acceptance continuation after round 1

2026-10-09 on `8476224f`: the reviewer step and round 1 are approved with no finding. The person authorized one deep continuation at 4 CPUs and priority. Its gate portion passed, but the command-runner cleanup after the first 590-second tail timeout interrupted the affected deep tests. The task remains in progress; no second deep invocation. Full stopping point, owner, completed checks and recovered partial timing table: [m5-t1-f2-acceptance.md](m5-t1-f2-acceptance.md).
