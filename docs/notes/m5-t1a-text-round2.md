# M5-T1a: text review round 2

Builder-trusted, 2026-10-09, starting at `0af49c2a`, without merging main. This is a correction of the constants text, not its implementation or activation. The diff for this round is `0af49c2a..M5-T1a`; the whole task remains `main...M5-T1a`. M5-T1-f2 still merges first.

## Sources inspected

- [JVMS 21, aaload and aastore](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.aaload): these are reference-component operations, so the array-of-arrays cases need both explicitly. The nested primitive-array types of 2.7 supply those components. This resolves T4 without admitting objects or floating-point arrays.
- [JVMS 21, goto_w](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.goto_w): the instruction has the same branch behavior as goto with a wider offset. L38.3 includes that encoding and still requires a forward target (T-N3).
- [MethodHandles.Lookup.findStaticGetter, JDK 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#findStaticGetter(java.lang.Class,java.lang.String,java.lang.Class)): the lookup takes the class, name and exact type; invoking the handle initializes its declaring class. Enumerating parsed field declarations and resolving each supported type avoids reflective enumeration's loading of unrelated field types.
- The pinned local `lean/AchatesExec/Java/Conv.lean` defines `ofByte` and `ofShort` by sign extension and `ofChar` by zero extension. `Java/Field.lean` uses them for its narrow field reads. `Bool.lean` provides `ofBool`. `naming.md` now names those existing operations (T3).
- `docs/fixture-format.md` 6.1 already registers `CLINIT_SIDE_EFFECT` as a cautious rule with evidence `none`. T2 is resolved by the reviewer's explicit alternative of existing codes: the version, name and extracted-sharing guards all use it. No fixture-format, parser, promise, governance or fixture file changes are needed.

## Corrections

T1: the extraction batch is every declared static final field of D with a supported type, independent of entries, closure, access and field-name eligibility. A field used only by an otherwise refused method still participates. The identity graph is completed before assigning sharing/null reasons; pruning the final constants record does not recompute any verdict. Failed definition, initialization or any getter refuses the batch; VM errors remain tool failures. T-N1 and T-N2 are explicit too.

T2: remove the three proposed codes throughout the normative texts. V-RSN-1 names the fixture-format registry; the M5 validation extension explicitly admits `CLINIT_SIDE_EFFECT` without detail and requires the read's offset. Existing pre-M5 patch rows stay intact until activation. This changes code selection, not a guard or the promise.

T3: use `Java.ofBool`, `Java.ofByte`, `Java.ofShort`, `Java.ofChar`.

T4: list the primitive-component operations, `aaload` and `aastore` for nested arrays, and `arraylength`. T-N4's float descriptor reasons agree with L32, and T-N5's reserved-construct introduction names M5's defined constructs.

## Verification and the unchanged review set

The unmodified `tests/fixtures/review/M5-T1a/run.sh` was run once in the foreground, with no `--update`: **exit 1, 143 ok / 4 FAIL of 147**, wall 106.804 s, user 15.450 s, system 1.770 s. Its step-0 pin still matches (1,001 lines); the new-code registration and header-parser checks now pass, and both generated Lean files elaborate. The remaining failures are fixed assumptions in the reviewer-owned second reading and pin:

| Remaining check | What the unchanged harness executes |
|---|---|
| T1 | `Text1.lift` constructs candidate fields from the selected methods, regardless of 2.7's revised batch; the old `CONSTANT_ALIAS` spelling is literal in its walk. |
| T4 | `Text1.allowed` refuses `aaload`/`aastore` under `Arrays3.ELEMENT` unconditionally. It never reads the revised opcode list. |
| Four-code count | `Text1.main` requires `codes.size() == 4`, although T2 explicitly permits replacing the proposed codes with existing ones. |
| Output pin | `expected/text1.txt` records the rejected text's FAIL lines and nonexistent Lean names. A successful Lean elaboration itself changes this pin. |

These cannot all pass through changes to the authorized specification paths. Updating the second reading and its pin belongs to the reviewer. No fixture, comparison, pin, installed parser or runtime has been edited to hide the failures. The request for round 2 must expose this limitation; it is not a green-set claim.

An independent API probe is filed as `docs/notes/m5-t1a-round2/Batch.java`. It reads the original fixture bytes, enumerates supported static finals from ASM, reads exact getters on a fresh 8 MiB thread in a D-only loader, and walks the identity graph once before attributing sharing. It contains no entry selection. It does not implement L38's grammar, validator, checker or emitter, and is not a substitute for the reviewer's oracle. Run from the repository root:

```sh
mkdir -p build/m5-t1a-round2-probe
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp 'frontend/cli/build/install/achates/lib/*' -d build/m5-t1a-round2-probe docs/notes/m5-t1a-round2/Batch.java tests/fixtures/review/M5-T1a/AliasPair.java tests/fixtures/review/M5-T1a/Baseline.java tests/fixtures/review/M5-T1a/SharedRows.java
java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp 'build/m5-t1a-round2-probe:frontend/cli/build/install/achates/lib/*' Batch build/m5-t1a-round2-probe
```

Result: exit 0. AliasPair's two fields share one array and both are refused; NoAliasPair's two equal-valued arrays are distinct and pass; Baseline's six fields reach 11 distinct arrays and pass; SharedRows' 41 fields reach 41 arrays and all are refused without expanding the graph.

## Task acceptance and gate

The required `./gradlew :frontend:ir:test :frontend:own:test :frontend:emit:test --console=plain` passed: 93 tasks (3 executed, 90 up to date), Gradle 4m 5s, wrapper **246.171 s**. No trusted runtime or frontend source changed, so the task does not require `AFFECTED=1 make deep`; the generator at scale was not run.

The one foreground `make gate` was **FAILED only over budget, 611.7/600 s** (wrapper 611.861 s). Every completed step was ok; no completed review set exceeded its CPU cap. Start load 23.42, end 28.86. Canceled at the budget: review/M3-T4a, M3-D2spike, M1-S1, M3-T3c, and quick differential. Goldens, check-roles, quick conformance, evidence, near-miss and the remaining review sets have no completed row; M5-T1a's direct run above supplies its separate result. Not rerun under AGENTS.md and decision "M2-over-budget"; the operator's merge gate must be green. The log wrapper printed load after make, so its shell exit was 0 despite make's failure; the gate table below is the result.

The run record lives in `docs/notes/**`, within the builder-trusted allowlist; `docs/runs/**` belongs to triage.


```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  4.8        -        -
install the achates command                  ok                  1.0    593.2      0.4
achates fixtures lint                        ok                  2.3    588.4      0.9
achates fixtures build                       ok                  8.2    585.7      4.0
achates fixtures list                        ok                  3.3    577.4      1.2
no forbidden keyword in AchatesExec          ok                  0.0    574.0      0.0
mutation runner self-test                    ok                 10.6    573.9      5.2
make check-promise                           ok                  0.1    563.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    595.0      0.0
review fixtures: M3-T4a                      OVER BUDGET       158.7    158.7     17.9
review fixtures: M3-D2spike                  OVER BUDGET       139.1    139.0     19.1
gradle build                                 ok                225.5    588.4      0.9
review fixtures: M1-S1                       OVER BUDGET       162.5    161.7     25.7
review fixtures: M2-T3b                      ok                 92.4    254.6     45.1     1.00     45.1         0/0ms
review fixtures: M3-T12                      ok                 95.9    254.8     18.6     1.00     18.6         0/0ms
review fixtures: M3-T3c                      OVER BUDGET         0.3      0.0      0.0
build of generated code                      ok                115.4    255.0     69.9
determinism check (extract, lean twice, cmp) ok                115.7    254.9     37.5
diff --profile quick, fixtures + generated   OVER BUDGET       140.4    139.6     70.3
coverage rule (achates coverage)             ok                  5.3    574.1      1.6
licenses of the public fixtures (achates licenses check) ok                 17.2    574.0      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    345.2  took   4.3  cpu   1.9  factor 1.00
  at    369.6  took   4.9  cpu   2.1  factor 1.05
  at    394.4  took   3.8  cpu   2.2  factor 1.09
  at    418.2  took   5.6  cpu   2.3  factor 1.14
  at    443.8  took   6.2  cpu   2.2  factor 1.09
  at    470.0  took   4.3  cpu   2.1  factor 1.07
  at    494.3  took   7.7  cpu   2.2  factor 1.11
  at    522.0  took  23.1  cpu   2.2  factor 1.09
  at    565.6  took  23.2  cpu   2.3  factor 1.19
total                                        FAILED, over budget    611.7    600.0
```

`make check-roles`, the staged builder-trusted path check, and `git diff --check` passed. The first foreground `make t0` failed only over its busy-host time budget: 64.8/60 s (wrapper 65.042 s), Gradle cut, Lean ok. This is retryable under AGENTS.md; no test assertion failed. The same foreground Gradle command is completing its cold work without changing files, comparisons, input counts or budgets. A retry will wait for low 1-minute host load and must pass before committing.


```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
gradle test (excluding deep, gate)           OVER BUDGET        56.6     56.1      0.0
lake build AchatesExec                       ok                  0.1     57.7      0.0
total                                        FAILED, over budget     64.8     60.0
```

The foreground cold-work command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` completed successfully in **396.415 s**, exit 0 (user 1.583 s, system 0.196 s; daemon work is not included in those CPU figures). Host load was 11.92 at completion, down from the observed 41.29 peak. Waiting for the 1-minute load to be below 8, the same quiet-load threshold used by the preceding builder session, before the t0 retry.

The retry began at load 7.33 and **passed, 22.0/60 s, exit 0** (wrapper 22.421 s, end load 9.70). No budget or verification input count changed. The commit hook runs t0 again; no review-set, fixture or file is removed or hidden for it.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok                  1.7     55.7      0.8
install the achates command                  ok                  0.4     53.2      0.4
achates fixtures lint                        ok                  1.1     52.7      0.8
achates fixtures build (--affected)          ok                  1.3     51.6      1.1
achates fixtures list                        ok                  5.4     50.2      1.3
golden IR and Lean of the fixtures (--affected) ok                  3.3     44.7      1.0
lake build AchatesExec                       ok                  0.5     57.6      0.0
achates diff --affected --profile smoke      ok                  2.0     41.3      0.7
total                                        ok                 22.0     60.0
```
