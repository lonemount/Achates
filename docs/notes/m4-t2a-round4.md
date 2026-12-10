# M4-T2a round 4: F13 only

2026-10-07, builder-trusted, resumed at the reviewer's main merge
`6f788112`. Repair range: `6f788112..M4-T2a`; review range:
`main...M4-T2a`. The person authorized only F13 and the separate
builder refresh of the two stale M3-T18 ownership patches. Activation
and Done lines remain step 5 after round-1 approval.

## Spec and API inspection

Read [JVMS 4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1):
the module form requires class-file version at least 53.0. The major
version is the unsigned two-byte item after the four-byte magic and
two-byte minor version, hence byte offset 6. Round 3's independent JVM
witnesses load the flagged version-52 classes and refuse the version-53
boundary. The existing class-set contract (`docs/ir-spec.md` 2.6, rule 4)
and L34 therefore require retaining the older classes and their overrides.

Read the ASM [ClassReader API](https://asm.ow2.io/javadoc/org/objectweb/asm/ClassReader.html#readUnsignedShort(int))
and [ClassNode version API](https://asm.ow2.io/javadoc/org/objectweb/asm/tree/ClassNode.html#version).
The online documentation is ASM 9.11; `javap -c` of the installed pinned
9.10.1 jar confirms `getAccess()` reads the unsigned short at `header`,
`readUnsignedShort` combines two unsigned bytes, and `accept` passes the
minor/major four-byte value to `ClassVisitor.visit`. ASM's node version
stores the major in its low 16 bits, so comparisons mask with `0xffff`.
Minor bits, including preview markers, cannot alter the major comparison.

## Repair

`ClassPath.moduleDescriptor` tests the first-hit reader's unsigned major
version along with `ACC_MODULE`. `World.index`, `analysedClasses` and
`analysed` use the same boundary on node versions. `Dispatch` separately
tests interface/abstract flags and the version-qualified module flag,
so a concrete older class contributes its override to L34 selections.
These are all four locations/groups named in round 3. No other refusal,
assumption vocabulary or same-behavior rule changes.

## Validation

Full lift/ownership/structure acceptance plus CLI installation passes,
Gradle **1m 13s**: **459 lift + 400 own + 305 structure = 1,164 tests**,
zero failures/errors/skips (suite times 54.840, 4.994 and 60.469 seconds).

Unedited `tests/fixtures/review/M4-T2a/run.sh`: **67 ok, zero FAIL,
zero FAIL FINDING**, exit 0, 64.827 wall seconds / 37.465 CPU seconds
including compilation. S32 to S34 retain their class records and reject
the false leaf. D20 refuses with `UNRESOLVED_DISPATCH@1`, with the JVM's
two returns still 1 and 2. S35's version-53 boundary stays pinned and
excluded. All other checks hold. Unedited M3-T18 passes after the
authorized context-only refresh (four patches, zero failures).

Full golden comparison passes: **992 IR documents, 992 manifests and
4,960 Lean modules equal**, zero failures/missing, 64.123 wall seconds.
Fixture lint separately passes: **965 valid files, zero errors, 1,425
waiting parts**. No fixture, pin, golden, evidence, waiting-line or
activation edit is part of this repair.

### Evidence comparison after the main merge

`bin/achates evidence --all` exits 1: **all 7,665 judged methods pass,
zero pending/fail**, 6,898 differential results read, but **983 saved
files equal and nine differ**, 57.194 wall seconds. Those nine files
are exactly every saved file containing pending evidence (14 methods).
Main's merged M4-T6 evidence implementation no longer returns pending;
these branch results retain the old pending statuses/details. This is
separate from F13's version predicate, and the F13-only authorization
does not expand into an update of these results. A named result refresh
and the reviewer's confirmation remain before activation/merge.

Paths under `tests/fixtures/expected/evidence/`:

- `assembler/review/M3-T1c/Refusals.evidence.json`
- `ecj/java/spec/UnsupClassLiteral.evidence.json`
- `ecj/review/M3-T1a/Refusals.evidence.json`
- `javac/java/spec/UnsupClassLiteral.evidence.json`
- `javac/review/M1-S1/Mixed.evidence.json`
- `javac/review/M1-T1a/Refuse.evidence.json`
- `javac/review/M3-T1a/Refusals.evidence.json`
- `kotlinc/kotlin/spec/UnsupClassLiteral.evidence.json`
- `kotlinc/kotlin/spec/UnsupTryCatch.evidence.json`

### T0

The first T0 attempt is budget-only, **60.6/60 s**, with Lake ok and
Gradle cut. The exact filtered Gradle command then completes in the
foreground. At one-minute host load 1.15, explicit T0 passes **16.4/60 s**;
its affected smoke passes **1,305 methods / 76,992 rows**, zero failures,
mismatches, not-modeled results or errors, all memoized. The patch
commit's normal hook passes **12.7/60 s**. Patch refresh commit:
`3c79bcd1` (`Role: builder`); its separate scope is documented in
`m4-t2a-round4-mutant-context.md`. The hook stays enabled.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           OVER BUDGET        58.3     58.3      0.0
lake build AchatesExec                       ok                  0.1     58.8      0.0
total                                        FAILED, over budget     60.6     60.0
```

## Single foreground gate

One foreground `make gate`, on `3c79bcd1` plus the F13 repair: **exit 2,
FAILED only over budget, 604.5/600 s**. Every completed step is ok; no
assertion failure or OVER CAP. Gradle build passes (353.1 s) and generated
code builds pass (213.7 s). Probe factors are 2.50 to 3.78. Not rerun;
this counts under the gate budget rule. The eventual merge gate must be green.

Cut at their remaining slices: quick differential, `review/M3-T4a`,
`review/M3-T12` and `review/M1-S1`. `review/M4-T4b` receives zero time.
No review set completes in this gate. The 50 other review sets are
unstarted:

`M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T2b`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-D2spike`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b`, `M3-T3c`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T16d`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2a`, `M4-T2b`, `M4-T3a`, `M4-T4a`, `M4-T6`, `M4-T8e`.

Other unstarted checks: full golden comparison, `make check-roles`,
quick conformance, determinism and `evidence --all`. Full goldens,
M4-T2a and M3-T18 pass separately above; evidence has the nine saved
pending-file differences separately reported above. Cancelled steps
were not rerun in this repair round.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  0.9    597.6      1.0
achates fixtures build                       ok                  6.6    596.6      6.7
achates fixtures list                        ok                  4.5    589.9      3.0
no forbidden keyword in AchatesExec          ok                  0.1    585.0      0.0
mutation runner self-test                    ok                 18.5    584.6     12.9
make check-promise                           ok                  0.3    565.9      0.1
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
diff --profile quick, fixtures + generated   OVER BUDGET        26.1     25.6     11.3
review fixtures: M3-T4a                      OVER BUDGET       237.9    237.7     58.6
review fixtures: M3-T12                      OVER BUDGET       239.6    239.4     35.2
gradle build                                 ok                353.1    597.6      1.4
review fixtures: M1-S1                       OVER BUDGET       239.4    238.6    130.0
review fixtures: M4-T4b                      OVER BUDGET         0.0      0.0      0.0
build of generated code                      ok                213.7    239.5     89.1
coverage rule (achates coverage)             ok                 14.8    585.2      6.0
licenses of the public fixtures (achates licenses check) ok                  5.0    585.1      1.6
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    360.6  took  19.5  cpu   7.1  factor 3.63
  at    400.1  took  17.7  cpu   6.6  factor 3.33
  at    437.9  took  20.2  cpu   7.4  factor 3.78
  at    478.2  took  17.1  cpu   7.0  factor 3.55
  at    515.3  took  20.6  cpu   6.8  factor 3.44
  at    555.9  took  18.6  cpu   6.1  factor 3.08
  at    594.6  took   8.7  cpu   4.9  factor 2.50
total                                        FAILED, over budget    604.5    600.0
```

Run logs are ignored files under `build/m4-t2a-r4-*.log`. Tables are
recorded here, in the role's allowed notes path, for triage to transfer
to `docs/runs/M4.md`.

## Final commit verification

Final explicit T0 passes **19.1/60 s**, exit 0; the same 1,305-method /
76,992-row affected smoke passes, all memoized. `make check-roles` passes.
The staged paths are only STATUS, this note, the round-4 review request
and the three lifter source files. The context-only mutation refresh is
already committed separately. Normal pre-commit T0 remains enabled.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.7     55.8      0.7
achates fixtures lint                        ok                  2.4     55.0      2.5
achates fixtures build (--affected)          ok                  3.4     52.5      4.2
achates fixtures list                        ok                  0.7     49.1      1.0
golden IR and Lean of the fixtures (--affected) ok                  1.9     48.3      2.9
lake build AchatesExec                       ok                  0.2     57.8      0.0
achates diff --affected --profile smoke      ok                  5.3     46.3      7.2
total                                        ok                 19.1     60.0
```
