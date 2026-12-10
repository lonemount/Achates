# M4-T2a: round-3 repairs of F11 and F12

2026-10-07, builder-trusted, based on rejected round 2 at `ceef5ea3`.
Repair range: `ceef5ea3..M4-T2a`; full review range `main...M4-T2a`.
Implements PLAN sections 3, 4, 6, 7 and 8, `docs/ir-spec.md` 2.6 / rule 4,
`docs/scan.md` section 2, and `docs/ownership.md` sections 1 and 3.

## Module descriptors and class names

Read [JVMS 4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1)
and [4.2.1–4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1).
`ACC_MODULE` identifies a module descriptor, whose `this_class` must name
`module-info`; the descriptor declares no class or interface. Class-name
segments may contain a hyphen. Thus `module-info` and `p.module-info` can
name ordinary classes when their files have no `ACC_MODULE` flag.

Read the [ASM ClassReader API](https://asm.ow2.io/javadoc/org/objectweb/asm/ClassReader.html#getAccess()).
The current online documentation is for ASM 9.11; the installed pin is
9.10.1. `javap -c` of the pinned jar confirms that `getAccess()` reads an
unsigned short at the reader's `header`, the class-file access-flags field.
It requires no class loading or initialization.

`ClassPath.classes()` enumerates module-info filenames, then reads the
first-hit bytes of those candidates and excludes only `ACC_MODULE` files.
It uses the same lookup and platform-origin rules as `find()`; a later
descriptor cannot hide an earlier ordinary class, and a later class cannot
change an earlier descriptor into a class. Unsupported or truncated
candidate headers fail with the candidate's name. Other class files still
receive the full existing `World` parsing and name checks. The main
multi-release attribute and root-only jar view are unchanged.

`World.jdkClass("module-info")` answers false: the runtime image's resource
of that name is a module descriptor under JVMS 4.1, rather than a JDK class.
`known`, `platform` and `analysed` therefore inspect a real application
class of that name from its actual class-path origin. Real descriptors
continue to be excluded from analysed classes.

Four module regressions cover ordinary module-info classes at the root
and in a package in both directories and jars; a class compiled by the
pinned Kotlin compiler; both orders of a descriptor/class first-hit
collision; and malformed candidates in directories and jars. The existing
root, versioned and package descriptor tests continue to pass.

## Stale mutation-patch context

Round 2 also reports two stale `own-off-alias-store-*` patches at the
`MethodAnalysis` constructor's added `classFlowsOnly` argument. These
patches are outside builder-trusted's allowlist. The exact context-only
refresh is prepared in `m4-t2a-round3-mutant-context.patch`; no added or
removed mutant line changes. A scratch copy with that refresh passes the
unchanged M3-T18 judge: four entries, four patches, zero failures, including
the reviewer's changed-line hashes, counts, strict application and bug checks.
Applying it to the real mutation paths requires a separately authorized
builder commit; the scope question is pending.

## Validation

`ClassIndexTest` plus CLI installation: exit 0, Gradle 13 seconds.
Full lift/ownership/structure acceptance plus CLI installation: exit 0,
Gradle 70 seconds. XML totals: **459 lift + 400 own + 305 structure =
1,164 tests**, zero failures, errors or skips. Suite times: lift 56.842 s,
own 4.994 s (unchanged/up-to-date), structure 61.710 s.

Unedited `tests/fixtures/review/M4-T2a/run.sh`: **62 ok, zero FAIL,
zero FAIL FINDING**. S29, S30 and S31 retain the real subclasses, have no
false leaf and give the text's rejected checker statuses. I3 and I5 still
exclude genuine descriptors. The list-walk manifest completes in 0.0 CPU s.

Full golden comparison: **992 IR documents, 992 manifests and 4,960 Lean
modules equal**, zero missing/failing. `evidence --all`: **992 evidence
files equal, 7,665 methods judged, 7,651 pass / 14 known pending / zero
fail**, 6,898 differential results read. Fixture lint: **965 valid files,
zero errors**, 1,425 waiting parts. No expected-output file changed.

`evidence --with-waiting tests/fixtures/review/M4-T2a/LeafRule4.java`:
**six methods pass, zero pending/failing**, across javac and ECJ, with two
differential results. Its two evidence files are listed as missing rather
than failing because the fixture still waits for activation. No result is
written. Additional root-jar, first-hit collision and unreadable-name
coverage remains a missing independent fixture entry in `STATUS.md`.

The actual unchanged M3-T18 set confirms exactly its two pre-existing
stale-context errors at `MethodAnalysis.java:120`. Its scratch check with
the prepared refresh has zero failures, as above.

The first T0 attempt fails only over budget, **66.5/60 s**, with Lake ok
and Gradle interrupted. Its exact Gradle step is completed separately
before retrying at lower host load; the review/golden/evidence checks have
no assertion failures.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                 18.6        -        -
gradle test (excluding deep, gate)           OVER BUDGET        32.3     32.2      0.0
lake build AchatesExec                       ok                  0.4     41.0      0.0
total                                        FAILED, over budget     66.5     60.0
```

Logs are ignored files under `build/m4-t2a-r3-*.log`. Run tables go in this
allowed notes path for triage to transfer to `docs/runs/M4.md`, as in the
previous repair. No fixture, golden, evidence, waiting-line or activation
change is part of this repair. The step-5 activation/deep work remains
after approval.


## Foreground gate

One foreground `make gate`: **exit 2, FAILED only over budget, 604.2/600 s**. Every completed step is ok; no assertion failure or OVER CAP. Gradle build completes in 365.2 s. No review set or generated-code build completes in this gate. The probe factors are 3.36–4.01. Not rerun; this counts under the gate budget rule, and the merge gate must be green.

Interrupted at their remaining slices: `review/M1-S1`, `review/M3-T4a`, `review/M3-T12` and the generated-code build. `review/M4-T4b` receives zero time. The 49 other review sets are unstarted:

`M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T2b`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-D2spike`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b`, `M3-T3c`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T16d`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2a`, `M4-T2b`, `M4-T3a`, `M4-T4a`, `M4-T8e`.

Other unstarted checks: full golden comparison, `make check-roles`, quick conformance, determinism, quick differential and `evidence --all`. Full goldens, evidence and the M4-T2a set pass separately above; M3-T18 is independently red on its unchanged stale contexts and was not reached by the gate.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  0.9    597.7      1.0
achates fixtures build                       ok                 11.3    596.7      9.3
achates fixtures list                        ok                  5.6    585.4      3.9
no forbidden keyword in AchatesExec          ok                  0.1    579.4      0.0
mutation runner self-test                    ok                 19.4    579.1     15.2
make check-promise                           ok                  0.3    559.5      0.1
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M1-S1                       OVER BUDGET       227.5    226.7    121.6
review fixtures: M3-T4a                      OVER BUDGET       226.3    226.1     44.9
build of generated code                      OVER BUDGET       226.9    226.7     80.9
gradle build                                 ok                365.2    597.7      1.4
review fixtures: M3-T12                      OVER BUDGET       227.2    225.1     31.8
review fixtures: M4-T4b                      OVER BUDGET         0.0      0.0      0.0
coverage rule (achates coverage)             ok                 15.3    579.6      6.1
licenses of the public fixtures (achates licenses check) ok                  2.9    579.5      1.1
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    373.3  took  18.3  cpu   6.6  factor 3.36
  at    411.6  took  22.8  cpu   7.9  factor 4.01
  at    454.4  took  21.2  cpu   7.5  factor 3.81
  at    495.6  took  21.2  cpu   7.7  factor 3.90
  at    536.8  took  24.0  cpu   7.6  factor 3.86
  at    580.8  took  21.3  cpu   7.2  factor 3.67
total                                        FAILED, over budget    604.2    600.0
```

## T0 and commit readiness

After completing the interrupted Gradle step in the foreground, the one-minute host load was 2.48 before the retry. **T0 passes, exit 0, 17.3/60 s**. Affected smoke: **1,305 methods / 76,992 rows, zero failures, mismatches, not-modeled results or errors; all 1,305 memoized**. The normal pre-commit hook also runs T0.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok                  0.7     58.3      0.6
install the achates command                  ok                  0.2     57.2      0.3
achates fixtures lint                        ok                  0.6     56.9      0.8
achates fixtures build (--affected)          ok                  1.4     56.3      2.3
achates fixtures list                        ok                  0.7     54.8      1.0
golden IR and Lean of the fixtures (--affected) ok                  1.8     54.1      2.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  9.4     52.2     15.1
total                                        ok                 17.3     60.0
```

Final documentation/staged-tree T0 before committing: **exit 0, 12.3/60 s**, with the same 1,305-method / 76,992-row smoke passing (all memoized). Separate `make check-roles` passes. The committed refresh artifact uses one outer context line to avoid whitespace-only context lines; its mutation edits are identical to the scratch-validated refresh.
