# M4-T1c round 5: class loading before a field's null check

Builder-trusted, 2026-10-06. The person's answer of about 07:20 scopes this
round to finding 12 of `docs/reviews/M4-T1c.md`, round 4. The review set is
unchanged. Main at `e9155353` was merged first, without conflicts, in
`df618534`; no production change was made before that merge commit.

## Spec reading

- [JVMS 6.5 `getfield`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getfield)
  and [`putfield`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.putfield)
  resolve the field before checking for a null receiver. Resolution errors
  can therefore precede `NullPointerException`, even when no instance exists.
- [JVMS 5.4.3.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.2)
  first resolves the field reference's class. [Section 5.4.3.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.1)
  uses the caller's defining loader, so failures to load that class are field
  resolution failures too. ASM's successful parse is insufficient.
- Field resolution needs loading, rather than verification of the owner.
  Round 4's scratch-loader check additionally links the owner. Reusing it is
  conservative: an owner that loads but fails verification is refused too.
  The JVM-backed control in `NullFieldLoadingTest` distinguishes these cases.

## Implementation

`Refusal.instructionClasses` extends round 4's allocation-class pass with
the owners of accepted `getfield` and `putfield` instructions. It repeats
L32's descriptor/access rows to retain their refusal precedence, then uses
the same `JvmVerifier.loadable` and scratch loader as `new`. The pass runs
for every method of the run, before analysis or translation, in M4 only.
A failure adds the instruction's existing `UNSUPPORTED_INSN` reason, offset
and line. With no translated body, the refused method contributes no owner
record: a duplicate field cannot reach V-CLS-1 through this path.

`docs/ir-spec.md` L32 and section 7 state the loading/linking condition and
its conservative treatment of an owner that loads but does not link.
No assumption vocabulary or same-behavior rule changes.

`NullFieldLoadingTest` has ten cases: both instructions with duplicate
fields, a future class-file version, an invalid superinterface, an unused
method that fails verification, and a valid owner with an observable
initializer. The first six compare the JVM's loading error with a valid
refusal document and no class records. The next two demonstrate the
conservative refusal where the JVM throws NPE. The valid controls compare
the lifted NPE with the JVM and confirm initialization never happens during
lifting or field access; explicit initialization then sets the property.
The property is outside the `achates.*` test-input namespace.

## Merge verification

The initial `make t0` exhausted its unchanged budget in the merged Gradle
fast suite. Its table was:

| step | result | seconds | budget |
|---|---|---:|---:|
| content hash of the checkout | ok | 1.4 | - |
| gradle test (tag fast) | OVER BUDGET | 57.9 | 57.8 |
| lake build AchatesExec | ok | 0.1 | 58.5 |
| total | FAILED, over budget | 64.5 | 60.0 |

The first commit attempt's hook waited for that build and exhausted its
own slice (61.7 seconds total; Gradle 56.8 of 56.7 seconds, Lean ok). No
commit was made. The normal `./gradlew test :frontend:cli:installDist
--console=plain` completed successfully in 2m 58s. The merge's next normal
hook passed `t0` in 26.2 seconds, including all 992 IR documents, 992
manifests and 4,960 Lean modules equal, and 1,305 smoke methods passed.
No file was hidden or moved, no hook was bypassed, and no budget changed.

## Round 5 verification

- Focused `NullFieldLoadingTest`: all ten cases passed (Gradle 6 seconds).
- Task acceptance, exactly
  `./gradlew :frontend:lift:test :frontend:structure:test :frontend:lift:deepTest --console=plain`:
  passed in **322.142 seconds**. Lift 411 fast tests, structure 304, no
  failures or errors; four deep tests passed (`RandomBranchTest`: two,
  40.847 seconds; `RandomProgramTest`: two, 230.197 seconds). Suite times are
  elapsed times, not CPU readings; the shell's child CPU excludes Gradle's
  daemon. No count or budget changed.
- Full fast integration suite and CLI installation,
  `./gradlew test :frontend:cli:installDist --console=plain`: passed in
  **114.442 seconds**.
- Foreground, unedited `bash tests/fixtures/review/M4-T1c/run.sh .`:
  **104 ok, 0 FAIL, 0 OPEN**, wall **4.845 seconds**, user 6.280, system
  0.501. `NullField` has zero lifted methods, four refusals and zero class
  records; `NullFieldDup` has zero lifted, one refusal and zero class
  records. Both documents are valid. All existing pins remain equal.
  `getVerifyF` is conservatively refused by the shared linking check.
  The set still marks these sets `OPEN` and has no expected documents for
  them; updating that classification and pinning them is the reviewer's
  step. No `--write` was run. The set's diff from `86a7606c` is empty.
- Pre-gate `make t0`: **passed, 25.9 seconds**, including the 992 IR
  documents, 992 manifests and 4,960 Lean modules equal and 1,305 smoke
  methods passed (76,992 rows, zero mismatches).

Logs are under `build/m4t1c-r5/` (ignored). As the earlier trusted-builder
notes explain, `docs/runs/**` is triage's path; this note carries the timing
record. `AFFECTED=1 make deep` is not run here: M4-T2a runs it once over both
lifter tasks, as M4-T1c's plan requires.

## The single foreground gate

`make gate` once on the final production tree over `df618534`:
**FAILED only over budget, 604.3 seconds of 600**, exit 2. Every completed
step passed. Host load was 5.3 at the start and about 10 later; the probe's
factor ranged from 1.00 to 2.66. No gate rerun or budget change.

The remaining slices cut determinism (137.2 of 137.1 seconds), review sets
`M3-T6` (30.2 of 30.1), `M3-T3b` (69.7 of 69.6) and `M1-S1` (91.8 of 91.6).
`M1-T2` received a zero-second slice and did not execute. These are budget
cuts, with no reported assertion failure. The golden step, `make
check-roles` and `evidence --all` had no row and were not reached. Review
sets with no row: `M0-T3b`, `M0-T4`, `M0-T6`, `M1-S2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T3a`, `M2-T6a`, `M3-T11`, `M3-T16b`, `M3-T18`, `M3-T1c`, `M3-T2`, `M4-T16b`, `M4-T1a`, `M4-T1c`.
`M4-T1c` passed separately above; the gate did not run it. The budget-only
exception in CLAUDE.md and `plan/M4-tasks.md`, "Every task", counts this
run; the later merge gate must complete every step.

Completed checks include Gradle build, twenty-one review sets (including
`M3-T12` and `M4-T1d`), generated-code build, conformance, quick differential,
coverage and licenses. Full table:

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.3    598.1      0.3
achates fixtures lint                        ok                  1.1    597.2      0.9
achates fixtures build                       ok                  2.7    596.1      2.4
achates fixtures list                        ok                  1.5    593.3      1.0
no forbidden keyword in AchatesExec          ok                  0.0    591.8      0.0
mutation runner self-test                    ok                  3.1    591.7      3.6
make check-promise                           ok                  0.0    588.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.6      0.0
determinism check (extract, lean twice, cmp) OVER BUDGET       137.2    137.1     45.3
review fixtures: M3-T6                       OVER BUDGET        30.2     30.1      2.1
review fixtures: M3-T3b                      OVER BUDGET        69.7     69.6     20.5
gradle build                                 ok                  5.0    597.2      0.7
review fixtures: M0-T5                       ok                 68.2    198.0     22.4     1.00     22.4   491/44219ms
review fixtures: M1-S1                       OVER BUDGET        91.8     91.6      4.0
review fixtures: M1-T1a                      ok                 84.7    389.0     36.9     1.00     36.9  842/123486ms
review fixtures: M1-T1d                      ok                 88.5    360.9     38.4     1.76     21.8  837/122103ms
review fixtures: M1-T2                       OVER BUDGET         0.0      0.0      0.0
review fixtures: M1-T6                       ok                 88.4    449.6     39.4     1.00     39.4   689/84445ms
review fixtures: M2-T1a                      ok                110.9    404.6     45.2     1.00     45.2 1059/151383ms
review fixtures: M2-T1d                      ok                 52.7    198.1     30.2     1.00     30.2   368/33959ms
review fixtures: M2-T1e                      ok                 69.6    271.8     25.8     1.00     25.8   444/41563ms
review fixtures: M2-T2a                      ok                 46.2    202.0     21.0     1.00     21.0   308/28394ms
review fixtures: M2-T2b                      ok                 71.2    521.4     29.7     1.00     29.7   266/19915ms
review fixtures: M2-T3b                      ok                 81.9    279.4     47.0     1.00     47.0   547/54922ms
review fixtures: M3-D2spike                  ok                126.4    406.4     52.0     1.00     52.0 1209/172080ms
review fixtures: M3-R2                       ok                114.7    521.7     38.5     1.00     38.5   508/42481ms
review fixtures: M3-S1                       ok                 54.0     84.4     19.7     1.01     19.4   412/56189ms
review fixtures: M3-T12                      ok                 63.9    155.6     16.6     1.00     16.6   453/33530ms
review fixtures: M3-T13a                     ok                104.7    303.1     23.5     1.00     23.5   731/76617ms
review fixtures: M3-T1a                      ok                 75.7    293.2     37.5     1.00     37.5   515/53636ms
review fixtures: M3-T3a                      ok                 59.7    197.1     23.0     1.00     23.0   427/39439ms
review fixtures: M3-T3c                      ok                 60.5    145.1     28.2     1.00     28.2   431/32477ms
review fixtures: M3-T4a                      ok                117.1    522.1     38.0     1.00     38.0   527/44964ms
review fixtures: M4-T1d                      ok                 53.7    443.0     21.9     1.00     21.9   397/46967ms
review fixtures: M4-T3a                      ok                 58.7    129.6     25.2     1.00     25.2   418/30431ms
build of generated code                      ok                 53.8    522.4     21.7
conformance --profile quick                  ok                 18.7    217.0      8.3
diff --profile quick, fixtures + generated   ok                 23.8    468.0     10.4
coverage rule (achates coverage)             ok                  2.0    591.8      1.4
licenses of the public fixtures (achates licenses check) ok                  0.6    591.8      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     78.0  took   5.0  cpu   1.9  factor 1.00
  at    103.0  took   4.3  cpu   1.9  factor 1.00
  at    127.3  took   4.4  cpu   1.9  factor 1.00
  at    151.6  took   5.5  cpu   1.8  factor 1.00
  at    177.2  took   5.5  cpu   2.3  factor 1.19
  at    202.7  took   6.1  cpu   2.5  factor 1.28
  at    228.8  took   5.2  cpu   1.9  factor 1.00
  at    254.0  took  12.8  cpu   5.2  factor 2.63
  at    286.8  took  11.6  cpu   5.2  factor 2.66
  at    318.4  took   9.6  cpu   3.5  factor 1.76
  at    348.0  took  12.5  cpu   2.1  factor 1.05
  at    380.5  took   5.9  cpu   1.9  factor 1.00
  at    406.5  took   5.5  cpu   1.9  factor 1.00
  at    432.1  took   8.7  cpu   1.9  factor 1.00
  at    460.8  took   4.1  cpu   1.9  factor 1.00
  at    484.9  took   4.2  cpu   1.9  factor 1.00
  at    509.1  took   4.6  cpu   2.0  factor 1.00
  at    533.8  took  10.0  cpu   2.0  factor 1.01
  at    563.8  took   8.3  cpu   2.0  factor 1.02
  at    592.1  took   7.3  cpu   1.9  factor 1.00
total                                        FAILED, over budget    604.3    600.0
```

## Final inner loop

After the round-5 review request and STATUS update, `make t0` passed in
**15.7 seconds**, with all goldens equal and 1,305 smoke methods passed.
The normal commit hook verifies the staged final tree again.
