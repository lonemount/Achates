status: approved (round 1)

# C2-T1s — bounded document lists in the IR Lean-term writer

Request the full trusted review of `main...C2-T1s` against decision "C2-T1r", item 1 (a) and (d), and `plan/C2-tasks.md`, C2-T1s items 1–4 and acceptance. The writer cuts document lists and lists of part names into ordered parts of at most `RecordWriter.LIMIT` (256) entries; lists within the bound retain their bytes. The chosen form leaves the root inline. The reviewer supplies the adversarial set required by item 4, including an above-bound package whose changed or missing part is refused with `ir.term`, and documents at the specified boundaries.

Range: `main...C2-T1s`. Implementation: `3883a4cf3`; value checkpoint: `c6c906c1b`; gate product head: `107215b01` (merged main at `ccda7e3a4`, C2-T1p). This records-only resumption started clean at `86b75ed5c`; main at request preparation is `52a6eb3c0` (`Merge C2-T1o`). Main's writer is still byte-equal to the baseline `3ec3f9a43` used by the probes (`git diff --exit-code 3ec3f9a43 main -- frontend/ir/src/main/java/achates/ir/IrLeanWriter.java`, exit 0).

Paths in this request:

- `frontend/ir/src/main/java/achates/ir/IrLeanWriter.java`
- `frontend/ir/src/test/java/achates/ir/BoundedDocumentListsTest.java`
- `docs/naming.md` (decision "C2-T1r", item 1 (d)'s sentence, word for word)
- `docs/notes/c2-t1s.md`
- `STATUS.md`
- `docs/reviews/C2-T1s.md`

The representation and inspected Lean reference are in [the note](../notes/c2-t1s.md), “Representation and inspected reference”. Methods and constants use the existing node-counted `RecordWriter.records` form. Consecutive groups of at most 256 part names become named `_root_.List.flatten` definitions, repeated until the inline root fits. Existing record definitions and names, including array constants' inline chunks, retain their form. Contiguous grouping preserves sequence, duplicates and empty lists. The pinned Lean 4.34.1 `List.flatten` equations were inspected there; the six kernel probes below check the actual values.

The new module test expands the emitted definition graph and checks bounds and ordered leaves at 0, 1, 256, 257 and 65,537 entries for classes/constants and nonzero method counts. Zero methods retains the existing `V-DOC-2` rejection. The 65,537-entry cases require 257 leaf parts and another level of part names. This implements PLAN §6.1's IR contract and §6.3's output conventions, with `docs/ir-spec.md` sections 2.1, 2.4, 2.6 and 2.7 governing the test inputs, and `docs/naming.md`, “The IR semantics”, governing the product names and the added bound sentence.

The promise's rules, `Sem.Ir.Doc`, `Ir.doc`'s name/type, `Ir.sha256`, the validation check and the build configuration are unchanged. There is no CLI, emitter, Lean source, fixture or golden change. C2-T1n reads these parts in its own task and merges after C2-T1s. Leave C2-T1s under Tasks in progress for the reviewer to move.

## Acceptance commands and recorded results

These are the completed acceptance runs from the note, not new runs in this records-only session. Raw logs remain under `build/C2-T1s/`. “Reproducing the build-only comparisons” in the note contains both Java probes, their compilation and the baseline classpaths.

**Bytes and module tests.**

```sh
git diff --stat main...C2-T1s -- tests/fixtures/expected lean/ProofRegression lean/AchatesProof/TvCheck
./gradlew -q :frontend:ir:test :frontend:cli:test :frontend:cli:installDist
./gradlew -q -Pachates.t0=true :frontend:ir:test --tests achates.ir.BoundedDocumentListsTest
java -cp 'build/C2-T1s/classes:frontend/ir/build/classes/java/main:frontend/cli/build/install/achates/lib/*' WriterProbe bytes tests/fixtures/expected/ir
```

All exit 0. Scope diff: empty. Full module run: `modules-final-acceptance.log`, quiet success (no summary line); targeted boundary run: `boundary-final.log`, three tests, zero skipped/failures/errors in its XML result. The module acceptance includes the existing golden read/write tests and CLI tests. The independent byte probe's exact summary (`golden-bytes.log`):

```text
ok bytes documents=2193
```

T0's golden row also reports 2,193 IR documents, 2,193 manifests and 15,642 Lean modules in 2,193 packages equal, zero missing/failures. No golden moved.

**The value above the bound, all six units.**

```sh
bash scripts/gen-step.sh --count 50 --seed 20261116
bash build/C2-T1s/run-rfl.sh
```

Both exit 0. The second command runs the note's `WriterProbe rfl` invocation and `bash scripts/lake.sh env lean "$PWD/$probe"` once on each of the six generated probes. Each appends the baseline writer's same-unit `doc` definition, renamed `mainDoc`, to this writer's actual `Ir.lean`, then proves `example : doc = mainDoc := rfl`. Default heartbeats, unchanged `maxRecDepth 16384`, count/chunk/seed/jobs/timeouts unchanged. `rfl.log`:

```text
ok rfl documents=6
rfl ok build/C2-T1s/rfl/unit0.lean
rfl ok build/C2-T1s/rfl/unit1.lean
rfl ok build/C2-T1s/rfl/unit2.lean
rfl ok build/C2-T1s/rfl/unit3.lean
rfl ok build/C2-T1s/rfl/unit4.lean
rfl ok build/C2-T1s/rfl/unit5.lean
```

| Probe | Unit | Document methods | Classes | Constants | Lean exit |
|---|---|---:|---:|---:|---:|
| unit0 | ecj/c0000 | 1,511 | 150 | 50 | 0 |
| unit1 | ecj/c0001 | 1,502 | 150 | 50 | 0 |
| unit2 | javac/c0000 | 1,511 | 150 | 50 | 0 |
| unit3 | javac/c0001 | 1,502 | 150 | 50 | 0 |
| unit4 | kotlinc/c0000 | 1,561 | 150 | 75 | 0 |
| unit5 | kotlinc/c0001 | 1,552 | 150 | 75 | 0 |

`gen-step.log` ends:

```text
8639 method(s) in 6 unit(s): 8639 pass, 0 fail, 0 not modeled, 0 error(s); 1734978 row(s), 0 mismatch(es); 0 memoized
0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches
```

The note records each input/probe's size and SHA-256; files over 1 MB stay under `build/`.

**The validation check.** `lean/AchatesProof/TvCheck/**` has no diff (scope command above). `bash scripts/tv-check.sh --self-test`: exit 0 (`tv-self-test.log`), with these summary lines (the self-test's generated output path omitted):

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
tv-check: 1 accepted, 1 validated, 0 uncovered
```

The swapped-function and kernel plants were refused. The above-bound changed/missing-part `ir.term` checks remain the reviewer's required adversarial acceptance.

**Packs.** On all fixture members/golden modules, the unchanged `PackagePlan.plan`, with no memo, was run against baseline and new writers:

```sh
java -cp 'build/C2-T1s/main-classes:build/C2-T1s/classes:frontend/cli/build/install/achates/lib/*' achates.cli.PackCounts > build/C2-T1s/packs-before.log
java -cp 'build/C2-T1s/classes:frontend/ir/build/classes/java/main:frontend/cli/build/install/achates/lib/*' achates.cli.PackCounts > build/C2-T1s/packs-after.log
diff -u build/C2-T1s/packs-before.log build/C2-T1s/packs-after.log
```

All exit 0. Both first lines are `members=2084 packs=49 singles=1605`: 49 multi-member packs, 1,605 members built one each, 2,084 members total. The complete ordered pack/membership listings are byte-equal; no pack moved.

**Patches.**

```sh
grep -h '^+++ b/' mutation/patches/*.patch | cut -c7- | sort -u > build/C2-T1s/patch-paths.txt
git diff --name-only main...C2-T1s | sort -u > build/C2-T1s/changed-paths.txt
comm -12 build/C2-T1s/changed-paths.txt build/C2-T1s/patch-paths.txt
grep -lF 'frontend/ir/src/main/java/achates/ir/IrLeanWriter.java' mutation/patches/*.patch
```

The first three commands exit 0; `comm` prints nothing: none of the changed files overlaps the 27 patch target paths. The last grep exits 1 with no matches. No patch adjustment is needed.

**Impact rule's sets.** The exact selection command:

```sh
grep -lE 'IrLeanWriter|«#method|methods := |PackagePlan|_pack-' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

It selects the six sets below. Its diagnostic exit is 2 because the glob also names directories; those diagnostics denote no matching files. The matching-file selection was checked unchanged after the main merge. Every selected normal command is `bash tests/fixtures/review/<set>/run.sh .`; every supported deep command is `bash tests/fixtures/review/<set>/run.sh --deep .`. No case filter or override.

| Set | Normal exit | Deep exit | Summary line (both forms where supported) |
|---|---:|---:|---|
| M5-F3b-f1 | 0 | no deep interface | `M5-F3b-f1 review set: all ok` |
| M12-T4 | 0 | no deep interface | `M12-T4 review: 0 failure(s)` |
| M12-T7f | 0 | no deep interface | `M12-T7f review: ok` |
| M12-T7e | 0 | 0 | `M12-T7e review: ok` |
| M12-S7 | 0 | 0 | `M12-S7: 0 failure(s)` |
| M3-T13a | 0 | 0 | `M3-T13a review: all ok` |

Log names and deep coverage are in the note's “Final selected-set results” table. M12-S7 deep closes 32 controls, refuses 32 planted twins at statements, and passes 53 methods/208,869 semantic rows before closing all 53 generated theorems. M3-T13a deep's unlocked control exposes the cache race. The first M12-T4 attempt had two Gradle-lock acquisition timeouts while module tests overlapped; the identical serial rerun above passes, with the failed log retained.

After merging C2-T1p, the only touched acceptance was rerun serially in lane T:

```sh
setsid -w bash tests/fixtures/review/M12-T7e/run.sh . </dev/null >build/C2-T1s/set-M12-T7e-post-merge.log 2>&1
setsid -w bash tests/fixtures/review/M12-T7e/run.sh --deep . </dev/null >build/C2-T1s/set-M12-T7e-deep-post-merge.log 2>&1
```

Both exit 0, `M12-T7e review: ok` (four normal cases; 37 deep PASS cases). The earlier acceptance stands on the unchanged writer diff. No selected set has an unresolved failure.

## The completed gate and external finding

The one lane-T command, at product head `107215b01`, cores 0,2,4,6, 16 GB:

```sh
setsid -w make gate </dev/null >build/gate-1.log 2>&1
```

`make` exit 2 (tier exit 1), aggregate over budget only by its rows: all 223 step/set rows `ok` (39 memoized), two accounting rows, no set over its cap, no cancellation or wall-limit stop. Wall 1,569.8 s, CPU/judged 5,404.9 s, factor 1.00, share 2,400.0 CPU s. The 1,800 s wall limit ended nothing. Gradle: `44 Test tasks: 42 executed, 2 no-source`; solo: `14 Test tasks: 14 executed, 0 no-source`.

**External finding: C1-S5-f1, owner C2-T1t (reviewer).** The actual output contains six assertion failures beneath its `ok` row: `FAIL parts 1` through `FAIL parts 4`, `Parts5 plain: 4 FAIL`, `FAIL diff without the flag`, `FAIL evidence without the flag`, `Parts5 guard: 2 FAIL`. The wrapper pipes Java through `grep -v` without `pipefail`, masking Java's failing exit. The original session recorded this and stopped; the exact deciding lines remain in the note's “Lane T: gate complete; external review-set finding stops the session”.

The operator has confirmed the **same six failures under the same `ok` row in C2-T1o's make gate of 2026-11-19 at 06:18**, on a branch without this writer change. They are on main, outside C2-T1s's paths, and have been routed to **C2-T1t (reviewer)**. On that finding and the operator's instruction, C2-T1s's gate counts under CLAUDE.md's over-budget-only rule. This supersedes the original stop. No gate rerun, fixture edit or assertion repair is part of this request; the external finding stays open with its owner.

Raw gate log: `build/gate-1.log`, 5,110,831 bytes, SHA-256 `4ddbf661306a19aa071b502f58891257b1ebab4a9188ae12785bb59623f858d1`, retained outside git. The table, probe readings and total below are copied verbatim from the note.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.0      0.2
achates fixtures lint                        ok                  0.3   1796.4      0.5
achates fixtures build                       ok                  1.1   1796.0      2.1
achates fixtures list                        ok                  0.5   1794.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1794.2      0.6
semantics sentence citations                 ok                  0.1   1793.6      0.1
deep verdict judge self-test                 ok                  0.9   1793.4      1.2
make check-promise                           ok                  0.0   1792.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
mutation runner self-test                    ok                 48.7   1793.4     55.5
gradle build                                 ok                650.4   1796.4      3.3
golden IR and Lean of the fixtures           ok                  2.4    448.4      2.7
JDK/Kotlin model closure (49 roots)          ok                  2.4    435.6      2.2
make check-roles                             ok                  0.1    536.7      0.0
proofs                                       ok                858.2   1589.4    729.1
review fixtures: C1-codecache-f1             ok                 25.1    850.1     23.9     1.05     22.7       35/31ms
review fixtures: C1-N1                       ok                 39.4   1208.3     47.7     1.02     46.6       47/48ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.3    463.6      8.1     none      8.1         5/6ms
review fixtures: C1-S4                       ok                  8.6    458.1      7.8     1.07      7.3       12/13ms
review fixtures: C1-S5-f1                    ok                 20.7    661.9     19.5     1.06     18.2       17/14ms
review fixtures: C2-T1k                      ok                 18.0    631.1     16.2     1.07     15.0       30/25ms
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-S3a                     ok                  7.4    460.4      6.2     none      6.2         5/6ms
review fixtures: M12-S4                      ok                  2.3    433.8      2.3     none      2.3         1/0ms
review fixtures: M12-S7                      ok                 19.4    605.6     17.3     1.04     16.5       26/26ms
review fixtures: M12-T10b                    ok                  5.9    449.1      6.0     none      6.0         4/2ms
review fixtures: M12-T2b                     ok                  4.3    440.2      4.9     none      4.9         2/0ms
review fixtures: M12-T2d                     ok                 14.4    540.6     17.2     1.07     16.0       18/16ms
review fixtures: M12-T3                      ok                  7.5    468.1      8.1     none      8.1         3/2ms
review fixtures: M12-T4c                     ok                 24.9    775.2     27.6     1.00     27.4       30/29ms
review fixtures: M12-T4                      ok                 31.3    822.2     30.0     1.07     27.8       52/43ms
review fixtures: M12-T5a                     ok                 21.3    683.7     19.5     1.04     18.6       25/21ms
review fixtures: M12-T5b                     ok                 16.7    587.1     14.7     1.06     13.8       24/19ms
review fixtures: M12-T5c                     ok                 18.7    639.5     17.7     none     17.7       32/30ms
review fixtures: M12-T5d                     ok                 22.6    746.6     19.6     1.02     19.1       31/27ms
review fixtures: M12-T6a                     ok                 32.6   1097.5     30.4     1.04     29.1       15/15ms
review fixtures: M12-T7a                     ok                 13.5    525.9     13.5     1.05     12.9       18/15ms
review fixtures: M12-T7b                     ok                  7.1    452.8      6.1     1.07      5.7       11/10ms
review fixtures: M12-T7c                     ok                 38.6   1152.8     31.7     1.07     29.7       64/58ms
review fixtures: M12-T7d                     ok                 17.7    641.0     16.5     1.06     15.5       28/30ms
review fixtures: M12-T7e                     ok                 16.6    545.8     13.9     1.07     12.9       28/28ms
review fixtures: M12-T7f                     ok                 17.2    610.9     16.8     1.04     16.1       25/27ms
review fixtures: M12-T7g                     ok                 20.6    727.2     18.4     1.02     17.9       26/21ms
review fixtures: M12-T7h                     ok                  9.6    473.3      8.5     1.06      7.9         5/4ms
review fixtures: M12-T7i                     ok                 23.9    857.6     22.4     1.05     21.2       32/29ms
review fixtures: M12-T7j                     ok                 15.9    612.8     14.5     1.04     13.8       19/21ms
review fixtures: M12-T7k                     ok                 37.4    920.8     28.0     1.04     26.7       58/47ms
review fixtures: M12-T7l                     ok                 34.6   1152.9     37.7     1.07     35.2       60/55ms
review fixtures: M12-T7m                     ok                 45.1   1308.8     24.0     1.00     24.0       35/38ms
review fixtures: M12-T9                      ok                101.4   1589.3     47.3     1.09     43.3     197/198ms
review fixtures: M1-S1                       ok                 15.4   1168.5     14.4     none     14.4       23/22ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 14.6   1262.8     14.9     1.06     13.9       16/13ms
review fixtures: M1-T2                       ok                  7.6    966.3     10.2     1.10      9.2         8/7ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 19.6   1117.3     21.7     1.10     19.6       26/26ms
review fixtures: M2-S1                       ok                  6.7    547.5     11.0     none     11.0       19/19ms
review fixtures: M2-T1a                      ok                 20.6   1124.6     20.2
review fixtures: M2-T1c                      ok                  6.1    806.5      7.1     none      7.1         8/6ms
review fixtures: M2-T1d                      ok                 16.3   1325.4     19.9
review fixtures: M2-T1e                      ok                 20.1   1351.3     19.6
review fixtures: M2-T2a                      ok                 10.7   1113.6     11.9     1.10     10.8       18/17ms
review fixtures: M2-T2b                      ok                 20.1   1145.0     23.0     1.07     21.5       37/33ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 56.1   1484.3     23.4     1.02     22.8         6/7ms
review fixtures: M2-T6a                      ok                 16.1    593.6     17.1     1.06     16.0       22/19ms
review fixtures: M3-D2spike                  ok                 23.9    824.9     24.6     1.07     22.8       39/35ms
review fixtures: M3-R2                       ok                 15.8    512.3     10.6     none     10.6       30/28ms
review fixtures: M3-S1                       ok                 11.6    514.8     11.5     1.05     11.0       23/21ms
review fixtures: M3-T11                      ok                 14.8    539.4     12.0     1.07     11.2       18/15ms
review fixtures: M3-T12                      ok                 38.6   1102.7     14.5     1.04     13.8       19/21ms
review fixtures: M3-T13a                     ok                 51.9   1243.1     29.7     1.02     29.0     143/115ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    431.0      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 15.8    514.5     20.3
review fixtures: M3-T1c                      ok                  9.1    485.8     14.3     none     14.3       20/19ms
review fixtures: M3-T3a                      ok                  0.1    537.0      0.1
review fixtures: M3-T3b                      ok                 34.7   1029.8     33.6     1.06     31.7       59/61ms
review fixtures: M3-T3c                      ok                 30.9    984.1     29.0
review fixtures: M3-T4a                      ok                 35.7   1279.4     32.0     1.00     31.9       27/23ms
review fixtures: M3-T6                       ok                 22.9    750.2     23.0     1.05     21.8       27/24ms
review fixtures: M4-F2                       ok                  6.5    491.7      5.9
review fixtures: M4-F4                       ok                  8.4    462.2      8.6     none      8.6         5/6ms
review fixtures: M4                          ok                 12.3    577.0     11.4
review fixtures: M4-T15a                     ok                  3.9    441.5      3.6
review fixtures: M4-T15b                     ok                  5.3    448.3      4.8
review fixtures: M4-T16b                     ok                  4.4    442.7      4.1
review fixtures: M4-T16c                     ok                  8.8    471.3      7.7     none      7.7         4/3ms
review fixtures: M4-T16d                     ok                 14.8    620.6     14.0     1.07     13.0       22/25ms
review fixtures: M4-T1a                      ok                  3.3    437.4      3.2
review fixtures: M4-T1c                      ok                  4.4    443.0      4.2
review fixtures: M4-T1d                      ok                 13.9    529.0     12.6
review fixtures: M4-T1e                      ok                  5.1    453.6      4.3     1.07      4.0         9/9ms
review fixtures: M4-T2a                      ok                 15.5    555.1     10.7     none     10.7       34/33ms
review fixtures: M4-T2b                      ok                 37.4   1190.7     32.4
review fixtures: M4-T3a                      ok                 14.8    646.2     13.4     1.06     12.5       21/24ms
review fixtures: M4-T3b                      ok                  3.5    438.2      3.2     none      3.2         0/0ms
review fixtures: M4-T4a                      ok                 20.6    702.5     21.3     1.04     20.3       29/22ms
review fixtures: M4-T4b                      ok                 26.8    833.4     24.0     1.05     22.8       45/39ms
review fixtures: M4-T6                       ok                 11.5    496.1     10.2
review fixtures: M4-T8e                      ok                  0.1    577.3      0.1
review fixtures: M5-deeprow-f1               ok                 10.5    522.0      9.5     1.05      9.0       13/11ms
review fixtures: M5-diffmemo                 ok                 13.8    596.8     12.3     none     12.3       19/18ms
review fixtures: M5-F3a                      ok                 18.0    555.1     14.1     none     14.1       37/33ms
review fixtures: M5-F3b-f1                   ok                  4.7    445.2      4.4     none      4.4         4/2ms
review fixtures: M5-F3b-f2                   ok                 14.5    560.5     18.8     1.06     17.6       26/23ms
review fixtures: M5-F3b-f3                   ok                 23.5    790.7     28.2     1.00     28.0       40/37ms
review fixtures: M5-F3b                      ok                 27.6    877.8     26.3     1.05     25.0       46/44ms
review fixtures: M5-F4                       ok                  8.3    476.5      8.4     1.06      7.9         6/6ms
review fixtures: M5-t0warm                   ok                  4.0    462.3      1.3     none      1.3         2/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 24.2    766.9     22.5     1.05     21.3       26/24ms
review fixtures: M5-T1a                      ok                 10.9    484.4      8.4     none      8.4       22/22ms
review fixtures: M5-T1b                      ok                  3.3    438.5      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok                 16.6    564.5     13.7     1.06     12.9       24/20ms
review fixtures: M5-T1d-d3                   ok                 10.8    496.7      9.6     1.05      9.1         7/5ms
review fixtures: M5-T1d                      ok                 15.9    662.2     14.7     1.06     13.8        12/9ms
review fixtures: M5-T1-f1                    ok                 24.7    870.8     24.3     1.05     23.0       40/34ms
review fixtures: M5-T1-f2                    ok                  9.1    471.6      7.9     1.06      7.4         4/3ms
review fixtures: M5-T2a                      ok                 22.5    731.0     23.8     1.02     23.2       22/17ms
review fixtures: M5-T2b                      ok                  6.8    582.8      5.7     1.06      5.3       13/12ms
review fixtures: M5-T2c                      ok                 50.6    953.1     32.3     1.11     29.0       67/47ms
review fixtures: M5-T2d                      ok                  0.1    445.5      0.1
review fixtures: M5-T2-f1                    ok                 18.6    647.1     18.3     1.06     17.1       27/29ms
review fixtures: M5-T7b                      ok                  0.0    431.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok                 19.6    667.0     17.8     1.06     16.7       17/14ms
review fixtures: M6-F1                       ok                 13.0    498.4     12.9     1.05     12.2        11/9ms
review fixtures: M6-F2                       ok                 18.4    677.6     18.0     1.06     16.9       19/17ms
review fixtures: M6-F4                       ok                 22.6    706.3     20.1     1.04     19.2       28/21ms
review fixtures: M6-F5                       ok                 26.2    772.9     23.4     1.00     23.3       28/27ms
review fixtures: M6-F6b                      ok                 28.4    995.0     27.0     1.04     25.9       46/46ms
review fixtures: M6-F6                       ok                 21.5    708.4     22.7     1.07     21.0       22/16ms
review fixtures: M6-F7                       ok                 14.9    570.2     14.7     1.06     13.8       19/16ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.9    721.4     19.8     1.07     18.4       22/17ms
review fixtures: M6-flake8                   ok                 22.6    700.4     18.6     1.04     17.7       33/25ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 31.4   1003.1     29.6     1.04     28.4       55/54ms
review fixtures: M6-G4-r                     ok                 25.3    883.1     23.5     1.05     22.3       39/39ms
review fixtures: M6-G4                       ok                 18.4    623.0     16.7     1.07     15.5       27/27ms
review fixtures: M6-G5                       ok                  6.5    455.1      6.8     1.07      6.3         9/9ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4    431.3      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 19.5    681.7     16.2     1.06     15.3       21/18ms
review fixtures: M6-P1-f1                    ok                 20.8    742.4     20.1     1.02     19.7       28/25ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 50.3   1103.6     29.6     1.04     28.3       30/33ms
review fixtures: M6-T1a                      ok                 24.7    800.2     26.1     1.07     24.2       50/44ms
review fixtures: M6-T1b                      ok                 17.2    628.3     17.6     1.07     16.4       26/23ms
review fixtures: M6-T1c                      ok                 27.8    800.9     25.3     1.07     23.5       53/47ms
review fixtures: M6-T1d                      ok                 27.6    898.5     25.4     1.04     24.3       37/37ms
review fixtures: M6-T1e                      ok                 11.0    502.9     11.6     1.05     11.0       14/14ms
review fixtures: M6-T2a                      ok                 33.1   1017.3     31.4     1.06     29.5       58/59ms
review fixtures: M6-T2b                      ok                 14.1    536.4     11.7     1.07     10.9       18/17ms
review fixtures: M6-T2c                      ok                 19.5    686.7     20.3     1.04     19.4       29/24ms
review fixtures: M6-T2d-f1                   ok                 35.8   1039.1     39.7     1.06     37.1       60/61ms
review fixtures: M6-T2d                      ok                 23.4    845.8     24.8     1.05     23.6       40/38ms
review fixtures: M6-T2f                      ok                 24.3    902.4     27.4     1.04     26.2       30/26ms
review fixtures: M6-T2g                      ok                 14.3    586.1     16.4     1.06     15.4       21/18ms
review fixtures: M6-T2h                      ok                  2.6    434.5      2.5     none      2.5         1/0ms
review fixtures: M6-T3a                      ok                 16.2    571.6     15.3     1.06     14.4       20/17ms
review fixtures: M6-T3b                      ok                  9.6    524.4      9.7     none      9.7        11/8ms
review fixtures: M6-T4a                      ok                 15.1    575.8     14.2     none     14.2       18/14ms
review fixtures: M6-T4b-f1                   ok                 19.1    658.9     19.2     1.06     18.0       15/12ms
review fixtures: M6-T4b                      ok                 37.4    958.6     32.0     1.13     28.2       36/23ms
review fixtures: M6-T4c                      ok                 25.3   1064.7     25.6     1.04     24.5       26/24ms
review fixtures: M6-T4e                      ok                 35.4   1052.9     35.5     1.04     33.9       54/48ms
review fixtures: M6-T5                       ok                  4.0    445.8      4.0     none      4.0         2/1ms
review fixtures: M6-T6-act                   ok                 21.0    723.7     19.2     1.07     17.8       25/20ms
review fixtures: M6-T6                       ok                 33.6   1063.7     33.4     1.04     31.9       44/40ms
review fixtures: M7-T1b                      ok                  1.6    432.5      1.5     none      1.5         1/0ms
review fixtures: M7-T8                       ok                 17.2    604.4     15.0     1.04     14.4       25/25ms
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3a                      ok                 13.2    484.9     10.1     1.06      9.5       23/23ms
review fixtures: M8-T3b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3c                      ok                 13.7    485.2     11.3     1.06     10.6       23/23ms
review fixtures: M8-T5e                      ok (memoized)       0.0        -        -
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok                  1.4    433.0      1.6     none      1.6         1/0ms
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok                  2.2    434.8      2.1     none      2.1         0/0ms
review fixtures: M8-T7-r5                    ok                 44.1   1325.3     39.7     1.03     38.6       64/62ms
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok                  0.1    431.3      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.0    431.7      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 74.7   1426.4     41.4     1.07     38.5     170/153ms
build of generated code                      ok                171.6   1589.4     59.7
keys: the proof's reading of the reports     ok                 14.4    511.2     11.6
conformance --profile quick                  ok                  5.6   1331.2      5.1
determinism check (extract, lean twice, cmp) ok                 72.8    971.5    115.6
near-miss quick (11 programs, all compilers) ok                  1.6    430.9      2.1
diff --profile quick, fixtures + generated   ok                 92.2   1417.7    155.5
evidence --all                               ok                 39.4   1247.9     83.0
coverage rule (achates coverage)             ok                  0.9   1794.3      0.9
licenses of the public fixtures (achates licenses check) ok                  3.0   1794.2      2.3
gradle child-JVM tests, alone (solo)         ok                131.0    425.1      0.7
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 59.6    292.1     23.6     none     23.6         0/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1202.2
the gate's own shell                         accounting            -        -    363.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    210.6  took   1.5  cpu   0.9  factor 1.09
  at    232.1  took   1.8  cpu   0.9  factor 1.12
  at    254.0  took   3.0  cpu   0.9  factor 1.12
  at    277.4  took   4.6  cpu   0.9  factor 1.09
  at    302.1  took   1.9  cpu   0.9  factor 1.09
  at    324.0  took   1.8  cpu   0.8  factor 1.02
  at    345.8  took   2.9  cpu   0.8  factor 1.03
  at    368.8  took   2.4  cpu   0.8  factor 1.03
  at    391.2  took   2.0  cpu   0.9  factor 1.13
  at    413.2  took   1.4  cpu   0.9  factor 1.07
  at    434.7  took   1.6  cpu   0.9  factor 1.11
  at    456.4  took   1.4  cpu   0.9  factor 1.07
  at    477.8  took   1.1  cpu   0.8  factor 1.03
  at    499.0  took   1.1  cpu   0.9  factor 1.06
  at    520.1  took   0.7  cpu   0.8  factor 1.00
  at    540.9  took   1.4  cpu   0.9  factor 1.06
  at    562.4  took   1.7  cpu   0.9  factor 1.08
  at    584.2  took   1.8  cpu   0.9  factor 1.09
  at    606.1  took   1.1  cpu   0.8  factor 1.02
  at    627.2  took   1.2  cpu   0.8  factor 1.02
  at    648.4  took   1.2  cpu   0.9  factor 1.13
  at    669.7  took   1.0  cpu   0.9  factor 1.07
  at    690.8  took   1.5  cpu   0.9  factor 1.10
  at    712.3  took   1.0  cpu   0.8  factor 1.05
  at    733.3  took   0.9  cpu   0.8  factor 1.04
  at    754.3  took   1.1  cpu   0.8  factor 1.04
  at    775.5  took   1.3  cpu   0.9  factor 1.06
  at    796.8  took   1.0  cpu   0.9  factor 1.06
  at    817.9  took   1.0  cpu   0.8  factor 1.04
  at    838.9  took   1.3  cpu   0.9  factor 1.10
  at    860.3  took   2.0  cpu   0.9  factor 1.13
  at    882.4  took   2.1  cpu   0.9  factor 1.11
  at    904.5  took   1.1  cpu   0.8  factor 1.04
  at    925.6  took   0.9  cpu   0.8  factor 1.05
  at    946.6  took   1.0  cpu   0.8  factor 1.05
  at    967.7  took   1.0  cpu   0.8  factor 1.05
  at    988.7  took   1.6  cpu   0.9  factor 1.07
  at   1010.3  took   1.2  cpu   0.9  factor 1.07
  at   1031.5  took   0.9  cpu   0.8  factor 1.00
  at   1052.5  took   1.0  cpu   0.8  factor 1.05
  at   1073.5  took   1.1  cpu   0.8  factor 1.02
  at   1094.7  took   1.1  cpu   0.9  factor 1.07
  at   1115.8  took   1.1  cpu   0.8  factor 1.04
  at   1137.0  took   0.9  cpu   0.9  factor 1.06
  at   1157.9  took   1.2  cpu   0.9  factor 1.06
  at   1179.1  took   1.0  cpu   0.9  factor 1.07
  at   1200.2  took   1.2  cpu   0.8  factor 1.04
  at   1221.4  took   1.0  cpu   0.9  factor 1.06
  at   1242.5  took   1.4  cpu   0.9  factor 1.06
  at   1264.0  took   1.1  cpu   0.9  factor 1.07
  at   1285.1  took   0.9  cpu   0.8  factor 1.05
  at   1306.1  took   1.0  cpu   0.8  factor 1.05
  at   1327.2  took   1.2  cpu   0.9  factor 1.06
  at   1348.4  took   1.1  cpu   0.9  factor 1.07
  at   1369.5  took   0.6  cpu   0.8  factor 1.02
  at   1569.8  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1569.8 budget=600 limit=1800.0 C=5404.9 f=1.00 judged=5404.9 Q=4/1 S=2400.0 (wall over the budget)
```

## Review-request validation

The records-only resumption ran `setsid -w make t0 </dev/null >build/C2-T1s/review-request-t0.log 2>&1` in the foreground: **exit 0**, every row ok, no limit or test failure. Exact summary:

```text
total ok wall=7.8 budget=60 limit=180.0 C=10.2 f=1.00 judged=10.2 Q=4/1 S=240.0
```

Commit subject: `C2: ir: request the review`, through the normal hook. No gate rerun. Review status remains requested; C2-T1t owns the external finding.

## Round 1 (reviewer, 2026-11-19): approved

Reviewed: `git diff main...C2-T1s` at head `391f92ff7` (merge base `ccda7e3a4`; `main` at `52a6eb3c0`, whose `IrLeanWriter.java` is the merge base's), against decision "C2-T1r", item 1 (a) and (d), `plan/C2-tasks.md`, "C2-T1s", `docs/naming.md`'s sentence of that decision, `docs/promise/soundness.md` 6.1 (the row of the validation check and of `frontend/ir`) and `docs/promise/proof-templates.md` section 5. Lane L, cores 8 to 11, this container 16 GB; the host's 1-minute load was between 2 and 21 while the commands ran (other lanes). Nothing was timed against a limit.

**The property.** The IR's Lean-term writer writes no list of the document longer than `RecordWriter.LIMIT` (256): its methods, classes and constants, the list of part names that `RecordWriter.records` joins, and each list of part names it adds. Joining the parts in order gives exactly the list written as one literal. A document whose lists are all within the bound is written byte for byte as before. The validation check (`lean/AchatesProof/TvCheck`, unchanged) compares every constant the fresh writer writes, so a package above the bound whose part differs from the fresh writer's, is missing, is in another order or is named twice is refused at `ir.term`.

**Verdict: approved. No finding.** Every construction below was aimed at one of four failures: a list over the bound, a joined list that is not the literal, a changed byte within the bound, a package the check accepts and should refuse. None occurred.

### The diff, read

- `IrLeanWriter.text`: the methods' names and the constants' names now go through `RecordWriter.records` with one node an entry, under writers of their own (keys `methods` and `constants`), after the classes' writer. Within the bound `records` returns the literal `[a, b]` that the two removed loops wrote, and writes no definition, so the text before `def doc` and the three lines of `doc` are the same bytes.
- `RecordWriter.records`: after the leaf parts, while more than 256 names are left, each run of 256 names becomes a definition `(_root_.List.flatten [<names>])` of the same list type, and the loop repeats on the new names. The last list (2 to 256 names) stays inline, as the note says. `List.flatten` over consecutive runs of a list of lists is the flatten of the whole, so the value is the one before.
- No entry of any list has zero nodes (a statement, case, outline and class are `record(1, …)`; a local, a field, a method name and a constant name are 1), so a list of more than 256 entries is always cut; and no entry has more than 256, so a part is never empty.
- Names. A part is `«#<kind><key>part<n>»`. The new keys are the words `methods` and `constants`; a record's key is 64 hex digits, and the kinds `methods` and `constants` are used with no other key. `«#method<i>»` and `«#constant<64 hex>»` cannot be a part's name (after `#method` a part has `s`, after `#constant` an `s`, no hex digit). Each writer counts its own parts, so no name is written twice.
- `docs/naming.md`: the added sentence is the decision's quoted line, character for character (compared by a script).
- `frontend/cli`, `frontend/emit`, `lean/**`, `scripts/**`, `docs/promise/**`, the goldens: no diff (`git diff --stat main...C2-T1s -- tests/fixtures/expected lean/ProofRegression lean/AchatesProof/TvCheck` is empty).
- Other readers of the text: a search of `frontend`, `lean`, `scripts` and `mutation` for `«#method` and `methods := [` finds `PackagePlan.sameDoc` alone. It requires `  methods := [` in the member's and the pack's `doc` block and otherwise leaves the member out of the pack, and it treats a `classes` or `constants` line that is no literal as one element no member has: above the bound a member is built by itself, as decision "C2-T1r", item 1 (d), "Packs", says. The packs of the fixtures did not move (below).

### The set: `tests/fixtures/review/C2-T1s`

`run.sh [--deep] [<repo root>]`, with `tools/Docs.java` (the documents, built from the IR's own records, and `RecordWriter.records` called alone by reflection), `tools/check.py` (a reader of the writer's text written from the decision: a literal, a flatten over names, a name), `tools/packages.py` (the plants of a package and the judge), `expected/within.sha256` and `README.md`. No file carries the fixture marker: the documents are built, and the judged results are `run.sh`'s lines. No assertion is timed, so the set needs no entry in `TIMED_REVIEW_SETS`.

**The gate's part** (`bash tests/fixtures/review/C2-T1s/run.sh .`): exit 0; 43.6 CPU s alone, 46.0 CPU s beside the check's self-test (the cap is 60), peak 3.9 GB. The same through the deep tier's scratch copy (`bash -c '. scripts/gate.sh; review_scratch tests/fixtures/review/C2-T1s/run.sh'`): exit 0, the same lines.

```text
PASS: no method: invalid IR: V-DOC-2 - /methods: methods is empty
PASS: 30 documents: every list within the bound and in order; 24 within the bound, byte for byte as before
PASS: controls: the reader fails each of 5 wrong forms of m600
PASS: achates validate-ir --lean-term writes the same text for m257
PASS: levels: 38 lists, every kind, each cut as decided and joined in order
PASS: kernel m257: flat ok m257 
PASS: kernel k257: flat ok k257 
PASS: kernel n300: flat ok n300 
PASS: kernel e600: flat ok e600 
PASS: kernel names-257: part names ok 257 257
PASS: kernel control: the literal with two entries exchanged is refused
PASS: g257 honest: tv-check: 1 accepted, 1 validated, 0 uncovered (exit 0)
PASS: g257 methods-entry: refused at ir.term: Ir.«#methodsmethodspart0» differs from the fresh IR writer's kernel term (exit 1)
C2-T1s review: ok
```

**`--deep`** (`bash tests/fixtures/review/C2-T1s/run.sh --deep .`): exit 0 in 1,515 s, 45 PASS lines, on the set as committed.

```text
PASS: no method: invalid IR: V-DOC-2 - /methods: methods is empty
PASS: 41 documents: every list within the bound and in order; 26 within the bound, byte for byte as before
PASS: controls: the reader fails each of 5 wrong forms of m600
PASS: achates validate-ir --lean-term writes the same text for m257
PASS: levels: 58 lists, every kind, each cut as decided and joined in order
PASS: kernel m257: flat ok m257 
PASS: kernel m600: flat ok m600 
PASS: kernel k257: flat ok k257 
PASS: kernel k600: flat ok k600 
PASS: kernel n300: flat ok n300 
PASS: kernel c257: flat ok c257 
PASS: kernel r129: flat ok r129 
PASS: kernel r257: flat ok r257 
PASS: kernel s257: flat ok s257 
PASS: kernel e600: flat ok e600 
PASS: kernel l257: flat ok l257 
PASS: kernel o257: flat ok o257 
PASS: kernel names-257: part names ok 257 257
PASS: kernel names-513: part names ok 513 513
PASS: kernel control: the literal with two entries exchanged is refused
PASS: g257 honest: tv-check: 1 accepted, 1 validated, 0 uncovered (exit 0)
PASS: g257: Main --sem print of the honest package is the document's projection (27761 bytes)
PASS: g257 methods-entry: refused at ir.term: Ir.«#methodsmethodspart0» differs from the fresh IR writer's kernel term (exit 1)
PASS: g257 methods-part-missing: refused at ir.term: package declaration Ir.«#methodsmethodspart0» missing (exit 1)
PASS: p600 honest: tv-check: 1 accepted, 1 validated, 0 uncovered (exit 0)
PASS: p600: Main --sem print of the honest package is the document's projection (178307 bytes)
PASS: p600 methods-entry: refused at ir.term: Ir.«#methodsmethodspart0» differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-part-missing: refused at ir.term: package declaration Ir.«#methodsmethodspart0» missing (exit 1)
PASS: p600 methods-order-in-part: refused at ir.term: Ir.«#methodsmethodspart1» differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-root-skips: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-root-swapped: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-root-twice: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-boundary: refused at ir.term: Ir.«#methodsmethodspart0» differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-contents-swapped: refused at ir.term: Ir.«#methodsmethodspart0» differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 methods-flat: refused at ir.term: package declaration Ir.«#methodsmethodspart0» missing (exit 1)
PASS: p600 methods-extra-part: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 constants-order-in-part: refused at ir.term: Ir.«#constantsconstantspart0» differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 constants-root-skips: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 constants-root-swapped: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 constants-flat: refused at ir.term: package declaration Ir.«#constantsconstantspart1» missing (exit 1)
PASS: p600 classes-root-swapped: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: p600 classes-root-twice: refused at ir.term: Ir.doc differs from the fresh IR writer's kernel term (exit 1)
PASS: q300 honest: tv-check: 1 accepted, 1 validated, 0 uncovered (exit 0)
PASS: q300 statements-parent-order: refused at ir.term: Ir.«#statements<64 hex>part257» differs from the fresh (exit 1)
PASS: q300 statements-parent-skips: refused at ir.term: Ir.«#statements<64 hex>part257» differs from the fresh (exit 1)
C2-T1s review: ok
```

What the parts show:

1. **The documents** (41; 30 in the gate's part). Families: `m` refused methods, `k` constants read by one method, `c` classes without fields, `r` classes reached through one class's fields, `s` statements, `e` equal statements, `l` locals, `o` outlines, `n` names that imitate the writer's. Sizes 0, 1, 255, 256, 257, 600, 65,536, 65,537 as each family allows. For each, the reader expands the three lists of `doc` (and the fields, body, locals or outlines the document is about) and compares them, entry by entry, with what `Docs.java` computed from the records: every literal and every list of names holds at most 256 entries; a leaf list of classes at most 256 nodes; every part is named once, defined before its use, and of the list's type; `«#method<i>»` is the i-th method. The 26 documents within the bound have the SHA-256 that **main's writer** gave them (`expected/within.sha256`, made by compiling `git show main:…/IrLeanWriter.java` and putting it first on the class path); among them `r65536` and `s65536` (256 part names, inline). The 15 above it are cut; with main's writer the reader fails each of them (`a literal of 257 entries`, `of 65537 entries`), and it fails five wrong forms of `m600` (its controls).
2. **The cut alone** (58 lists; 38 in the gate's part): `records` for every kind, entries of 1 node (0, 1, 255, 256, 257, 65,536, 65,537 entries) and of 256 nodes, where one entry is one part (1, 2, 255, 256, 257, 511 to 513, 65,535 to 65,537, 131,072 and 131,073 part names: three levels), and of 128, 129 and 255 nodes. Each is joined in order, each part named once, the count of named lists of part names is the decision's (the names cut by 256 until at most 256 are left), and wherever the part names are within the bound the text is, byte for byte, what a model of the earlier `records` writes.
3. **The kernel.** For the documents above the bound, `example : doc.<list> = [<the literal>] := rfl` for the three lists (and the body, locals, outlines and fields under `--deep`); the same for the writer's text of 257 and of 513 part names (a named list of part names under an inline one). A literal with two entries exchanged is refused, so the proofs are not vacuous. `n300` (classes called `classes`, `methodsmethodspart0`, `part0`, `doc`, …, each with 300 fields; 300 refused methods of the class `methods`; 300 constants of the class `constants`) elaborates: no name is declared twice.
4. **The check.** Each honest package is written by `bin/achates check` and `bin/achates lean`, built, and validated (`tv-check: 1 accepted, 1 validated, 0 uncovered`); under `--deep` its own program's `--sem print` is, byte for byte, `achates validate-ir --projection` of the IR file (the semantics' printer over the joined lists). Each plant changes `Ir.lean` only, builds (its theorem still closes), and is refused at `ir.term`:
   - `g257` (257 methods): one entry of a part replaced; a part gone, definition and name.
   - `p600` (600 methods, 286 classes, 300 constants; the accepted method is in the third part): for the methods, an entry replaced, a part gone, two entries of a part exchanged, the root skipping a part, naming two in the other order, naming one twice, the cut moved by one entry (the same joined list), two parts with each other's entries, the list as one literal (the writer before the change), a copy of a part under another name with the writer's own part kept; for the constants, two entries exchanged, the root skipping a part, the parts in the other order, one literal; for the classes, the parts in the other order, a part named twice.
   - `q300` (300 methods; one method of 65,537 statements, so its 257 part names are two named lists): two names exchanged inside a named list of part names, and a name left out of one. Both are refused at that definition (`…part257 differs from the fresh IR writer's kernel term`): the definitions this change adds are compared as a record is.

### The entry's acceptance commands, run again on the branch

Commands as the entry and the request give them; logs under `build/rv/acc/` (not in git; none over 1 MB is committed).

| Acceptance | Command | Result |
|---|---|---|
| Bytes: scope | `git diff --stat main...C2-T1s -- tests/fixtures/expected lean/ProofRegression lean/AchatesProof/TvCheck` | empty (also with `main` at `aa8e01517`, `Merge C2-T1t`, which moved during this session: the merge base is still `ccda7e3a4`, and main's `frontend/ir`, `frontend/cli`, `frontend/emit` and `TvCheck` are the merge base's) |
| Bytes: modules | `./gradlew -q :frontend:ir:test :frontend:cli:test :frontend:cli:installDist` | exit 0 in 3 s: up to date on the builder's run of the same inputs. So I ran `./gradlew -q :frontend:ir:test --rerun`: exit 0, 23 classes, 195 tests, 0 skipped, 0 failures, 0 errors; `BoundedDocumentListsTest` 3 tests (3.0 s, 1.6 s, 0.7 s). `./gradlew -q -Pachates.t0=true :frontend:ir:test --tests achates.ir.BoundedDocumentListsTest`: exit 0 |
| Bytes: goldens | my own probe: every `tests/fixtures/expected/ir/**/*.ir.json` through main's writer and the branch's | 2,193 documents, every text equal (SHA-256 lists compared with `cmp`); the largest list of a golden has 75 entries |
| The value above the bound | `bash scripts/gen-step.sh --count 50 --seed 20261116` | exit 0 in 12 s: `8639 method(s) in 6 unit(s): 8639 pass, 0 fail, 0 not modeled, 0 error(s); 1734978 row(s), 0 mismatch(es); 8639 memoized` (memoized on the builder's run: the tree's key has not moved), `0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches` |
| | six probes of my own: the unit's `Ir.lean` (it holds the text `bin/achates validate-ir --lean-term` writes for the unit's IR file now, checked), then main's `doc` block for the same file (main's writer compiled from `git show main:`, through `achates.cli.Main validate-ir --lean-term`) renamed `mainDoc`, then `example : doc = mainDoc := rfl`; `bash scripts/lake.sh env lean <probe>` | exit 0 on each, default heartbeats, 11 to 13 s: ecj/c0000 1,511 methods (6 parts), ecj/c0001 1,502 (6), javac/c0000 1,511 (6), javac/c0001 1,502 (6), kotlinc/c0000 1,561 (7), kotlinc/c0001 1,552 (7). Control: `doc = { mainDoc with methods := mainDoc.methods.reverse }` is refused (`Type mismatch`) |
| The check | `lean/AchatesProof/TvCheck/**` | no diff |
| | `bash scripts/tv-check.sh --self-test` | exit 0 in 423 s: `tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)`, `tv-check self-test: ok (22 plants and 22 honest forms)`, `tv-check: 1 accepted, 1 validated, 0 uncovered` |
| Packs | the builder's `achates.cli.PackCounts` (`build/C2-T1s/classes`), before with main's writer as I compiled it, after with the installed jars; `diff` | both `members=2084 packs=49 singles=1605`; the two listings (1,655 lines) are equal: no pack moved |
| Patches | the entry's `grep`/`comm` over `mutation/patches/*.patch` | 27 patch paths, 0 shared with the 6 changed files; no patch names `IrLeanWriter.java` |
| Sets | `grep -lE 'IrLeanWriter\|«#method\|methods := \|PackagePlan\|_pack-' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*`: the six sets of the request; each `run.sh .` and, where the set has one, `run.sh --deep .`, one after another | `M5-F3b-f1` 0 (`M5-F3b-f1 review set: all ok`); `M12-T4` 0 (`M12-T4 review: 0 failure(s)`); `M12-T7f` 0 (`M12-T7f review: ok`); `M12-T7e` 0 and deep 0 in 1,457 s (`M12-T7e review: ok`); `M12-S7` 0 and deep 0 in 404 s (`M12-S7: 0 failure(s)`); `M3-T13a` 0 and deep 0 (`M3-T13a review: all ok`) |
| The gate | not run: `ops/merge` runs every step (the brief). The builder's gate of lane T is in the request above | |

### What I tried that did not break it

- A part over the bound: 41 documents and 58 direct lists, each literal and each list of names counted by a reader that knows nothing of the writer's cut; the largest are 65,537 entries of each list, and 131,073 part names by reflection.
- A joined list that is not the literal: the reader's expansion against the records; the kernel's `rfl` at 257, 300 and 600 entries and at 257 and 513 part names; `--sem print` of two built packages against the projection; and, once, the document of 65,537 methods elaborated by Lean with the ids of `doc.methods` compared in order by evaluation (`eval ok m65537 65537 0 0`; 190 CPU seconds and 7.9 GB, so the set does not run it).
- A changed byte within the bound: the 26 pinned documents; my own comparison of main's writer and the branch's on the 2,193 golden IR documents (every text equal; the largest list of a golden has 75 entries); the packs.
- A name that collides: `n300`; and the reading above.
- Entries equal by value in different parts: `e600` and `e65537` (every statement the same): three, and 257, parts, each named once and in order; `rfl` on `e600`.
- A package the check should refuse: the 20 plants above. None was accepted, and none was refused for another reason than `ir.term`.
- The empty list: the writer refuses a document without a method (V-DOC-2, as before); `k0` and `c0` write `[]`.

### Observations (none blocks; none is this task's)

- **O1. The validation check refuses an honest package whose document has a class of 31 fields or more** (`type.head`). Not this change: the check and the `Types` module are outside the diff, and such a document's `Ir.lean` is within the bound, so its bytes are main's. Found while shaping the packages. A document of one method `p.E#root(Lp/R;)I` (accepted by `achates check`) and one final class `p.R` with n `int` fields, through `achates lean`, the build and the check: n = 30 validates (`ok p.E#root(Lp/R;)I`); n = 31 is `refused p.R.«#T».mk.noConfusion type.head package type head exceeds fuel or has invalid universe arguments`; n = 32 the same at `p.R.«#T».mk.inj`. The cause as I read it: `packageTypeHead` (`lean/AchatesProof/TvCheck/Check.lean` 72 to 99) walks a declaration's binders with a fuel of 64, and the structure's `mk.inj` and `mk.noConfusion` have two binders a field. A class of 31 instance fields is a size real code reaches, and the whole package is refused, not the one method. I found no record of it under `type.head` in `STATUS.md`, `docs/decisions.md` or `plan/C2-tasks.md`; it is filed in `STATUS.md` under "Findings" for the operator to route (the check is trusted code with its own process).
- **O2. A class of 299 fields does not build**: `Types.lean` fails with `maximum recursion depth has been reached` and `constructor 'p.Root.«#T».mk' has too many fields` (the Lean compiler). Also outside the diff; beyond what O1 already stops.
- **O3. The capacity C2-T1n restores is unchanged by this branch.** The first package I built (600 methods, of which the accepted ones were a method of 300 constant reads and one over three classes of 100 fields) does not build `Tv` at the default heartbeats (`(deterministic) timeout at whnf` in `achates_tv` for both), and it fails at the same two theorems with main's writer. So the set's packages accept one small method, and they validate at 257, 300 and 600 methods on the branch.
- **O4. Item 3's "the classes' part names".** `BoundedDocumentListsTest` takes it as the count of classes: at 65,537 classes the list of part names has 257 entries and one more level. A list of 65,537 part names (a third level) needs 16.7 million nodes in a document, which no module test can build; the set's part 2 reaches it through `records` alone (65,537 and 131,073 part names). I read the item as the builder did.
- **O5. Lists the decision does not name stay as they were**: a refused method's reasons, a sealed class's `permitted`, a case's keys, and an array constant's chunks are written inline whatever their length, and one record can hold several cut child lists inline (each at most 256 names). The decision's item 1 (a) allows a record its own size.
- **O6. The set's cost.** Gate's part: 43.6 CPU s alone, 46.0 beside the self-test (cap 60), peak 3.9 GB. `--deep`: about 29 minutes, peak 4.5 GB (the check of `q300`). The document of 65,537 methods elaborates in 89 s (the writer's text alone) and its ids evaluate in order, at 7.9 GB, so the set leaves that run out.
- **O7. My first `--deep` run exited 1 on my own probe**: its expected list was a literal of 20,000 strings, which Lean's elaborator refuses (`maximum recursion depth has been reached`), at my definition and after the writer's whole text had elaborated. The probe now reads the list at run time; the set's final `--deep` is the run reported above.
- **O8. `main` moved during the session** from `52a6eb3c0` to `aa8e01517` (`Merge C2-T1t`); nothing of the reviewed paths moved with it (above). `STATUS.md` merges with main's without a conflict (`git merge-file`, tried before the commit).
