# M5-T1d round-1 F1 repair

Starting head: `8ecb07fd`. Scope: the grammar-reader repair requested after round 1, module tests, unchanged `review/M5-T1d` alone and `--deep` once, foreground T0 and one gate. The review file and every fixture stay unchanged. The triage dry run and activation follow round-1 approval as `plan/M5-tasks.md` requires.

## Specification inspected

- [JVMS 21 4.7.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.3) separates the code bytes, exception table and optional Code attributes. Its requirement of one Code attribute is a class-format constraint; L38.4 assigns definition failures, including ClassFormatError, to CLINIT_SIDE_EFFECT.
- [JVMS 21 4.7.12](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.12) requires a line's start_pc to be a valid code-array index, without requiring an instruction start. Ordinary Code.read's metadata checks therefore cannot decide an extraction initializer's grammar.
- [JVMS 21 4.7.13 and 4.7.14](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.13) constrain local-variable ranges to instruction boundaries. For extraction, these are still the JVM's class-format decision, rather than L38.3's grammar or a tool-failure rule.
- [ASM ClassReader API](https://javadoc.io/static/org.ow2.asm/asm/9.7/org/objectweb/asm/ClassReader.html) distinguishes debug metadata and frames from instructions. The existing offset reader already excludes labels, line nodes and frame nodes from its raw/tree instruction comparison. F1's review records that ASM selects the last Code attribute; the raw locator also retains that last attribute.
- `docs/ir-spec.md` L38.3 checks code, handlers, forward targets, instruction encodings, field/type operands and allocation counts. L38.4 delegates definition/linking/initialization/read failures to the isolated JVM, while measurement failures, VM errors and interrupted waits remain tool failures. The reader's CF1/CF2/CF4 checks still run before this grammar.

## Repair

Code.readInitializer shares the raw instruction walk and ASM correspondence check with Code.read. It returns before all exception-label, local-variable and line-table metadata checks, supplies no source lines, and selects the last Code attribute without judging its multiplicity. It exposes raw handler presence for D3's handler refusal. Only ConstantGrammar uses this view; ordinary lifted methods keep all existing checks.

An instruction stream whose correspondence cannot be established fails D3, producing CLINIT_SIDE_EFFECT at the otherwise eligible reads. This conversion is confined to the grammar read. Extraction's measurement, VM-failure and interrupt paths are untouched, and VirtualMachineError is not caught as a grammar refusal. No promise, instruction allowlist, allocation bound, comparison, fixture or golden changes.

## Module tests

ConstantMetadataTest builds Code payloads directly, without letting ASM's writer repair their offsets. It compares extraction with an independent platform-parent JVM loader at versions 49, 52 and 65, for line/local-variable/type-variable entries at each code-byte offset and code_length, plus a range end inside an instruction. Separate probes cover frames, unknown attributes and duplicate Code attributes. The grammar passes these metadata variants; a JVM load failure produces CLINIT_SIDE_EFFECT and no constant, while a successful JVM read produces the expected scalar constant and a valid document. Ordinary Code.read still stops on its invalid metadata and multiplicity cases. An unestablished raw/tree instruction correspondence refuses the grammar and preserves ordinary lifting's tool failure.

## Validation

Run tables belong here because docs/runs is outside builder-trusted's path allowlist; triage should copy them to docs/runs/M5.md.

- Focused ConstantMetadataTest, ConstantGrammarTest, LinesTest and OffsetsTest, plus CLI install: PASS, 16 focused tests, zero failures/errors/skips; Gradle 18 s. The new test initially called IrValidator with a Document instead of its serialized bytes; corrected before validation. After strengthening the duplicate-Code probe to use two different instruction streams, ConstantMetadataTest passed again (5 tests; 15.043 s wall).
- Acceptance `./gradlew :frontend:lift:test --console=plain`: PASS, 69.318 s wall; 494 fast tests and 8 gate tests, zero failures/errors/skips (the gate tests were retained from the passing focused preparation). No existing test expectation changed.
- Required standalone `tests/fixtures/review/M5-T1d/run.sh`: PASS, 407/407 cases, pinned fixed/random outcomes unchanged, all eight environment probes and both CLI checks pass. Wall 19.214 s; user 11.260 s + system 1.307 s = 12.567 CPU s, below the set's 60 CPU-s cap without a load adjustment.
- Required single `tests/fixtures/review/M5-T1d/run.sh --deep`: PASS, 3,107/3,107 cases, fixed/random outcome pins unchanged, all environment/CLI checks pass, 19/19 plants detected with zero missed. Wall 508.589 s; user 142.733 s + system 23.572 s = 166.305 CPU s. It ran alone, with the script's original counts and JVM options, in the existing container (4 CPU quota, 10 GiB memory; each reviewer JVM has one active processor and at most 1 GiB heap).
- One foreground `make gate`: FAILED (make exit 2) at `evidence --all`, the already recorded D1/D2 dry-run findings. The headers still name the pre-L38 getstatic refusal; 78 stored evidence results differ or are stale, and 81 methods fail evidence checks. This is a semantic failure, not a budget-only result. It was not rerun. Runner wall 1,377.5 s / limit 1,800 s; judged CPU 1,938.3 s / share 2,400 s (Q = 4, f = 1.00). No completed review exceeded its CPU cap, and no step ended at the wall limit. Observed 1-minute host load: 29.88 at start, up to 63.71, 51.38 after completion.
- Passed in the gate: full Gradle build, full Lean build (66 jobs), generated code (1,235 packages; 65 built, 1,170 recorded passes), determinism (1,690 IR documents, 1,690 manifests, 8,645 package files identical), all 11,509 quick differential methods / 2,368,665 rows, zero mismatches/errors, and every other completed row below. The evidence failure cancelled M1-S1, M3-T12, M3-T13a and M3-T3c. Checks without a final row are unreported; the standalone M5-T1d results above remain their own evidence.
- Final foreground `make t0`: PASS, wall 142.0 s / limit 180 s; judged CPU 44.5 s / share 240 s (Q = 4, f = 1.00). It ran immediately without waiting for lower load. All 1,690 IR documents, 1,690 manifests and 8,450 Lean golden modules equal; all 2,571 affected smoke methods / 131,700 rows pass, zero mismatches/errors. No limits, counts or CPU allocation changed.

### Gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.7   1792.7      0.5
achates fixtures lint                        ok                  1.5   1789.1      0.9
achates fixtures build                       ok                  7.7   1787.5      3.9
achates fixtures list                        ok                  3.9   1779.8      1.3
no forbidden keyword in AchatesExec          ok                  0.0   1775.8      0.0
mutation runner self-test                    ok                 10.1   1775.7      5.0
make check-promise                           ok                  0.0   1765.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.6   1794.6      0.0
evidence --all                               FAILED (1)        127.2    566.4    109.1
gradle build                                 ok                493.7   1789.1      1.1
review fixtures: M1-S1                       cancelled             -        -        -
review fixtures: M1-T6                       ok                161.1    810.7     41.5     1.00     41.5         0/0ms
review fixtures: M2-T1a                      ok                 86.9    688.8     32.3     1.00     32.1         0/0ms
review fixtures: M2-T2b                      ok                123.8   1052.6     31.3     1.00     31.3         0/0ms
review fixtures: M2-T3b                      ok                140.8    951.8     45.8     1.00     45.8         0/0ms
review fixtures: M3-D2spike                  ok                129.7   1182.4     41.5     1.00     41.5         0/0ms
review fixtures: M3-R2                       ok                181.5    870.6     48.6     1.00     48.6         0/0ms
review fixtures: M3-T12                      cancelled             -        -        -
review fixtures: M3-T13a                     cancelled             -        -        -
review fixtures: M3-T3c                      cancelled             -        -        -
review fixtures: M3-T4a                      ok                230.3   1182.8     51.5     1.00     51.5         0/0ms
review fixtures: M4-T2b                      ok                106.3    649.3     35.7     1.01     35.2         0/0ms
review fixtures: M4-T4a                      ok                155.8    795.8     41.1     1.00     41.1         0/0ms
review fixtures: M4-T4b                      ok                138.3    601.5     43.5     1.03     42.2         0/0ms
review fixtures: M4-T8e                      ok                131.6    928.3     30.1     1.00     30.1         0/0ms
build of generated code                      ok                324.0   1183.7    151.3
determinism check (extract, lean twice, cmp) ok                312.1   1183.4    141.0
diff --profile quick, fixtures + generated   ok                292.6    859.2    171.0
coverage rule (achates coverage)             ok                  6.6   1775.8      1.7
licenses of the public fixtures (achates licenses check) ok                 20.0   1775.8      4.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.5  cpu   2.0  factor 1.05
  at    617.1  took   5.9  cpu   1.7  factor 1.00
  at    643.2  took   5.7  cpu   1.8  factor 1.00
  at    669.0  took   5.4  cpu   1.8  factor 1.00
  at    694.5  took   6.3  cpu   1.8  factor 1.00
  at    721.1  took   6.7  cpu   1.8  factor 1.00
  at    748.0  took   8.3  cpu   1.8  factor 1.00
  at    776.4  took   6.0  cpu   1.8  factor 1.00
  at    802.5  took  10.8  cpu   1.8  factor 1.00
  at    833.5  took   9.5  cpu   1.9  factor 1.03
  at    863.0  took  10.6  cpu   1.9  factor 1.00
  at    893.7  took   7.9  cpu   1.9  factor 1.03
  at    921.6  took   9.3  cpu   1.9  factor 1.03
  at    951.0  took   4.6  cpu   1.8  factor 1.00
  at    975.7  took   8.0  cpu   1.7  factor 1.00
  at   1003.7  took   6.8  cpu   1.8  factor 1.00
  at   1030.6  took  13.9  cpu   1.5  factor 1.00
  at   1064.7  took   8.8  cpu   1.9  factor 1.02
  at   1093.8  took   6.8  cpu   1.9  factor 1.04
  at   1120.8  took   8.9  cpu   1.9  factor 1.00
  at   1149.7  took   5.4  cpu   1.9  factor 1.01
  at   1175.3  took   6.4  cpu   2.0  factor 1.05
  at   1201.8  took   4.5  cpu   1.9  factor 1.03
  at   1226.3  took   5.0  cpu   1.9  factor 1.03
  at   1251.6  took   5.7  cpu   1.9  factor 1.03
  at   1277.3  took   5.7  cpu   1.9  factor 1.04
  at   1303.1  took   9.6  cpu   2.1  factor 1.10
  at   1332.7  took   8.7  cpu   2.0  factor 1.07
  at   1361.7  took   4.2  cpu   1.8  factor 1.00
total FAILED wall=1377.5 budget=600 limit=1800.0 C=1938.3 f=1.00 judged=1938.3 Q=4/1 S=2400.0 (wall over the budget)
```

Review sets without a final row: M0-T3b, M0-T4, M0-T5, M0-T6, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T3a, M2-T6a, M3-S1, M3-T11, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T3b, M3-T6, M4, M4-F2, M4-F4, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T3a, M4-T3b, M4-T6, M5-F3a, M5-F4, M5-T1-f2, M5-T1a, M5-T1b, M5-T1c, M5-T1d, M5-T2a, M5-T2b, M5-T2d, M5-T7b, M5-cpubudget, M5-diffmemo, M5-t0warm.

### Gate finding excerpts

```text
== evidence --all (ran in the background)
java/ownership/OwnMutableStaticCounter.java [javac] ownership.OwnMutableStaticCounter#inc()V: the header lists UNSUPPORTED_INSN, the manifest does not (it has MUTABLE_STATIC)
java/ownership/OwnMutableStaticCounter.java [ecj] ownership.OwnMutableStaticCounter#inc()V: the header lists UNSUPPORTED_INSN, the manifest does not (it has MUTABLE_STATIC)
java/ownership/OwnStaticArrayWrite.java [javac] ownership.OwnStaticArrayWrite#write(II)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWrite.java [javac] ownership.OwnStaticArrayWrite#bump(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWrite.java [ecj] ownership.OwnStaticArrayWrite#write(II)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWrite.java [ecj] ownership.OwnStaticArrayWrite#bump(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWriteLocal.java [javac] ownership.OwnStaticArrayWriteLocal#viaLocal(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWriteLocal.java [ecj] ownership.OwnStaticArrayWriteLocal#viaLocal(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWriteNested.java [javac] ownership.OwnStaticArrayWriteNested#write(III)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/ownership/OwnStaticArrayWriteNested.java [ecj] ownership.OwnStaticArrayWriteNested#write(III)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has STATIC_ARRAY_WRITE)
java/spec/UnsupAssert.java [javac] spec.UnsupAssert#check(I)I: the manifest has CLINIT_SIDE_EFFECT (CLINIT_SIDE_EFFECT), the header does not list it; the header lists UNSUPPORTED_INSN:getstatic, the manifest has no such reason (its UNSUPPORTED_INSN reasons: UNSUPPORTED_INSN:new)
java/spec/UnsupAssert.java [ecj] spec.UnsupAssert#check(I)I: the manifest has CLINIT_SIDE_EFFECT (CLINIT_SIDE_EFFECT), the header does not list it; the header lists UNSUPPORTED_INSN:getstatic, the manifest has no such reason (its UNSUPPORTED_INSN reasons: UNSUPPORTED_INSN:new)
kotlin/ownership/OwnMutableStaticCounter.kt [kotlinc] ownership.OwnMutableStaticCounter#inc()V: the header lists UNSUPPORTED_INSN, the manifest does not (it has MUTABLE_STATIC)
kotlin/ownership/OwnStaticArrayWrite.kt [kotlinc] ownership.OwnStaticArrayWrite#write(II)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has CLINIT_SIDE_EFFECT, STATIC_ARRAY_WRITE); the manifest has CLINIT_SIDE_EFFECT (CLINIT_SIDE_EFFECT), the header does not list it
kotlin/ownership/OwnStaticArrayWrite.kt [kotlinc] ownership.OwnStaticArrayWrite#bump(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has CLINIT_SIDE_EFFECT, STATIC_ARRAY_WRITE); the manifest has CLINIT_SIDE_EFFECT (CLINIT_SIDE_EFFECT), the header does not list it
kotlin/ownership/OwnStaticArrayWriteLocal.kt [kotlinc] ownership.OwnStaticArrayWriteLocal#viaLocal(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has CLINIT_SIDE_EFFECT, STATIC_ARRAY_WRITE); the manifest has CLINIT_SIDE_EFFECT (CLINIT_SIDE_EFFECT), the header does not list it
kotlin/ownership/OwnStaticArrayWriteNested.kt [kotlinc] ownership.OwnStaticArrayWriteNested#write(III)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has CLINIT_SIDE_EFFECT, STATIC_ARRAY_WRITE); the manifest has CLINIT_SIDE_EFFECT (CLINIT_SIDE_EFFECT), the header does not list it
public/jpf-regression/ExSymExe10False/ExSymExe10False.java [javac] jpf_regression.ExSymExe10False#entry(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has MUTABLE_STATIC, UNKNOWN_EXTERNAL:jpf_regression.ExSymExe10False#test(II)V)
public/jpf-regression/ExSymExe10False/ExSymExe10False.java [ecj] jpf_regression.ExSymExe10False#entry(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has MUTABLE_STATIC, UNKNOWN_EXTERNAL:jpf_regression.ExSymExe10False#test(II)V)
public/jpf-regression/ExSymExe10True/ExSymExe10True.java [javac] jpf_regression.ExSymExe10True#entry(I)V: the header lists UNSUPPORTED_INSN, the manifest does not (it has MUTABLE_STATIC, UNKNOWN_EXTERNAL:jpf_regression.ExSymExe10True#test(II)V)
... 61 more
STALE evidence result: ecj/java/ownership/OwnMutableStaticCounter.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/java/ownership/OwnStaticArrayWrite.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/java/ownership/OwnStaticArrayWriteLocal.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/java/ownership/OwnStaticArrayWriteNested.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/java/spec/UnsupAssert.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe10False/ExSymExe10False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe10True/ExSymExe10True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe11False/ExSymExe11False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe11True/ExSymExe11True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe12False/ExSymExe12False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe12True/ExSymExe12True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe13False/ExSymExe13False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe13True/ExSymExe13True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe14False/ExSymExe14False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe14True/ExSymExe14True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe15False/ExSymExe15False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe15True/ExSymExe15True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe16False/ExSymExe16False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe16True/ExSymExe16True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe17False/ExSymExe17False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe17True/ExSymExe17True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe18False/ExSymExe18False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe18True/ExSymExe18True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe19False/ExSymExe19False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe19True/ExSymExe19True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe20False/ExSymExe20False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe20True/ExSymExe20True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe21False/ExSymExe21False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe21True/ExSymExe21True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe9False/ExSymExe9False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExe9True/ExSymExe9True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExeArraysFalse/ExSymExeArraysFalse.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExeArraysTrue/ExSymExeArraysTrue.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/public/jpf-regression/ExSymExeTestClassFieldsTrue/ExSymExeTestClassFieldsTrue.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/review/M4-T1c/FieldRules.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: ecj/review/M4-T1c/Statics.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/java/ownership/OwnMutableStaticCounter.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/java/ownership/OwnStaticArrayWrite.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/java/ownership/OwnStaticArrayWriteLocal.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/java/ownership/OwnStaticArrayWriteNested.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/java/spec/UnsupAssert.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe10False/ExSymExe10False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe10True/ExSymExe10True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe11False/ExSymExe11False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe11True/ExSymExe11True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe12False/ExSymExe12False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe12True/ExSymExe12True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe13False/ExSymExe13False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe13True/ExSymExe13True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe14False/ExSymExe14False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe14True/ExSymExe14True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe15False/ExSymExe15False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe15True/ExSymExe15True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe16False/ExSymExe16False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe16True/ExSymExe16True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe17False/ExSymExe17False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe17True/ExSymExe17True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe18False/ExSymExe18False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe18True/ExSymExe18True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe19False/ExSymExe19False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe19True/ExSymExe19True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe20False/ExSymExe20False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe20True/ExSymExe20True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe21False/ExSymExe21False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe21True/ExSymExe21True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe9False/ExSymExe9False.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExe9True/ExSymExe9True.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExeArraysFalse/ExSymExeArraysFalse.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExeArraysTrue/ExSymExeArraysTrue.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/public/jpf-regression/ExSymExeTestClassFieldsTrue/ExSymExeTestClassFieldsTrue.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/review/M4-T1c/FieldRules.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/review/M4-T1c/Statics.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: kotlinc/kotlin/ownership/OwnMutableStaticCounter.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: kotlinc/kotlin/ownership/OwnStaticArrayWrite.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: kotlinc/kotlin/ownership/OwnStaticArrayWriteLocal.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: kotlinc/kotlin/ownership/OwnStaticArrayWriteNested.evidence.json (no active fixture and wired compiler produces it)
evidence results: 1612 equal to tests/fixtures/expected/evidence, 78 differ or are stale or missing, 0 missing (a fixture of M5, listed)
evidence: 10927 method(s) judged, 10846 pass, 0 pending, 81 fail, milestone M5, 8938 differential result(s) read
```

### Continuation

The round-1 F1 repair is implemented and the required standalone review checks pass. M5-T1d remains in progress for the planned triage dry run and activation; do not remove any constants waiting line or mark the whole activation done. D1 belongs to the test writer, D2 to triage, and D3 to the architect, as already routed in docs/reviews/M5-T1d.md and STATUS. Round 2 follows the dry run and activation through ops/finish, as the user instructed. No review file or fixture was edited.


### Final foreground T0 table

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.3        -        -
gradle test (excluding deep, gate)           ok                 14.3    162.3      0.8
install the achates command                  ok                  3.7    146.4      0.4
achates fixtures lint                        ok                  1.7    142.6      0.9
achates fixtures build (--affected)          ok                 27.3    140.9      4.9
achates fixtures list                        ok                  4.0    113.5      1.2
golden IR and Lean of the fixtures (--affected) ok                 11.3    109.5      4.4
lake build AchatesExec                       ok                  0.1    172.9      0.0
achates diff --affected --profile smoke      ok                 52.7     96.1     24.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.1  took   3.4  cpu   1.8  factor 1.00
total ok wall=142.0 budget=60 limit=180.0 C=44.5 f=1.00 judged=44.5 Q=4/1 S=240.0 (wall over the budget)
```
