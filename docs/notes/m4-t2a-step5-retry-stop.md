# M4-T2a step-5 retry: newly active reviewer fixtures disagree

2026-10-07–08 UTC, builder-trusted. Started at `b2844288`, after reviewer A1
`6dab07ad` and the separate nine-file evidence refresh `b15dce5c`.
Round 4 approved the calls/index repair at `c327de5b`.

## Main prerequisite and activation attempt

`git merge-tree --write-tree HEAD main` exits 0. Main had advanced to
`49ac4fc9` (M4-S2 continuation); its automatic merge is clean, and is
committed at `8edce99d`. Explicit foreground T0 and the normal commit
hook each pass in 5.5/60 s. No product source changes in this session.

Exact acceptance `./gradlew :frontend:lift:test
:frontend:structure:test --console=plain` passes (Gradle 3 s, both test
tasks from cache). Before activation, saved STATUS and SHA-256 hashes
of all 7,936 existing expected files under ignored `build/` paths.

The working-tree activation adds provisional M4-T1c/M4-T2a Done lines
and removes exactly 258 waiting lines whose tasks equal the ten pipeline
tasks, plus their obsolete planning comment. The heading and first
syntax comment stay, as do M4-R2 and all 22 M4-T16e lines.
There are 1,274 newly active parts, 417 new fixture/compiler pairs and
2,201 newly selected method entries; no new pair had an old active entry.
The pairs comprise 144 javac, 144 ECJ, 122 kotlinc and seven assembler.

| Foreground command | Result | Wall seconds |
|---|---|---:|
| fixtures build --out build/fixtures | 1,409 built; 151 waiting parts; zero errors; 1,354 compile memos, two compiled | 7.00 |
| fixtures golden --update | 1,409 IR / 1,409 manifests / 7,045 Lean modules; 2,919 additions | 7.13 |
| evidence --all --update | 9,866 judged / 9,818 pass / zero pending / 48 fail; 393 new results | 741.93 |

All 7,936 existing expected files remain byte-for-byte unchanged after
golden generation. Additions are exactly 417 IR documents, 417 manifests
and 2,085 Lean modules, seven files per new pair. No fixture is edited.

## Header/manifest findings

An audit of all newly active entries finds 15 verdict disagreements
(14 ACCEPT headers / REJECTED manifests, one REJECT header / ACCEPTED
manifest) and two reason-detail disagreements. Each is in a reviewer's
file, hence owned by a reviewer step on this branch under task step 5,
"A stop". No comparison, reason rule or fixture is changed here.

| Finding | Fixture / compilers / methods | Header | Manifest |
|---|---|---|---|
| A3 | review/M4-T1c/Casts.java; javac and ECJ; up(I)I, iface(I)I | ACCEPT, diff+monitor | REJECTED, UNSUPPORTED_TYPE:Lreview/Sub; |
| A4 | review/M4-T1e/FieldOps.asm; assembler; byteRt(I)I, shortRt(I)I, charRt(I)I, boolRt(I)I, intRt(I)I, longRt(I)I, frame(I)I, twice(II)I, fresh()I, arrField(I)I | ACCEPT, diff+monitor | REJECTED, UNKNOWN_EXTERNAL:review.FieldOps#<init>()V |
| A5 | review/M4-T3a/CtorFields.java; ECJ; review.Box#<init>(I)V | REJECT, NULLABLE_FIELD, none | ACCEPTED |
| A6 | review/M4-T1c/ExnShapes.java; javac and ECJ; stored()V | REJECT, UNSUPPORTED_INSN:astore, none | REJECTED, UNSUPPORTED_INSN with details astore, aload, athrow |

**A3:** `Sub` extends `Base`, while `Base` has an analysed subclass.
Ownership section 3 makes both open; in particular, the leaf condition
requires superclass Object. The L36 lifter pin of a harmless cast can
stand independently of ownership acceptance, as for A1. A reviewer
derives the expectation again from the type rule while preserving the
independent lifter check.

**A4:** FieldOps has an array field `fA`, and its constructor only calls
Object's constructor and returns. Its manifest rejects the constructor
with NULLABLE_FIELD: ownership section 4, definite assignment rule 3
requires every reference field to be assigned on return. Section 5.1
then refuses the ten callers with UNKNOWN_EXTERNAL. The fixture's
low-level field-operation checks and their independent lifter pins are
not a claim that this constructor passes ownership. Reviewer owns the
fixture expectation; if it stands after independent derivation, the
trusted builder owns the component repair.

**A5:** `Box(int n)` reads `this.w` into unused local `t`, then sets `w`.
Inspected `javap -c -p` for both built variants. Javac retains getfield
at offset 5 and astore_2 at 8, and is correctly rejected by ownership
section 4, definite assignment rule 1. ECJ removes both: after the
Object constructor, offsets 4 through 11 only allocate and store the
array and return. The ECJ lifted body therefore has no unset-field read.
This is a compiler-dependent fixture expectation, not evidence of a
missing checker report. Fixture-format 5 requires the same checks under
each compiler. Reviewer derives a fixture that retains its intended
policy check independently; no verdict is changed to match the tool.

**A6:** Fixture-format 3.2 requires equality of details when the header
names one. The stored exception's astore is refused by L35; the type
rows of IR section 7 also refuse the later aload and athrow. The header
names only astore. Reviewer owns independent derivation of the complete
expectation from L35 and section 7; the existing lifter pin is untouched.

Attempted IR/manifests of the six failing fixture/compiler pairs are
preserved in `build/m4-t2a-s5-retry-diagnostics/`. Complete entry audits
are `build/m4-t2a-s5-retry-{header,reason}-audit.json`, and the bytecode
listings are `build/m4-t2a-s5-retry-CtorFields-{ecj,javac}.javap`.
The full evidence command completed with exit 1 after **741.93 s wall,
1,071.51 s user and 391.72 s system CPU**. It judged 9,866 methods:
9,818 pass, zero pending, **48 fail**, with 8,561 differential results
read. It wrote 393 new evidence files and no old file changed.
A1/A2 no longer abort evidence preparation or judgment.

## A7: witnesses produce no call-local shared-cell change

**Owners:** test writer on this branch for 21 failed methods in ten
Java/Kotlin files; reviewer on this branch for eight in Calls.java.
Every failing witness activates its method once, but the monitor finds
no violation of check (5). Header verdicts and ALIAS_ARGS reasons agree
with the manifests. The failed methods, under javac and ECJ for Java
and kotlinc for Kotlin, are:

| Files (under tests/fixtures/) | Methods | Failed compiler/method entries |
|---|---|---:|
| java/ownership/OwnArgsSameArray.java; kotlin/ownership/OwnArgsSameArray.kt | copySame, selfCopy | 6 |
| java/ownership/OwnArgsSameRow.java; kotlin/ownership/OwnArgsSameRow.kt | sameRow, sameRowVar | 6 |
| java/ownership/OwnSummaryMutualWrite.java; kotlin/ownership/OwnSummaryMutualWrite.kt | callEvenSame | 3 |
| java/ownership/OwnSummaryTransitive.java; kotlin/ownership/OwnSummaryTransitive.kt | callWrapSame | 3 |
| java/tricky/RecursionArray.java; kotlin/tricky/RecursionArray.kt | selfCopyRec | 3 |
| review/M4-T3a/Calls.java | callEvenSame, callTri1Same, callTri2Same, callTri3Same | 8 |

Fixture-format section 6.2 defines ALIAS_ARGS evidence as an object
shared by call arguments whose own cells differ at return from entry.
Inspected the Java bodies and `HeapMonitor.CallOverlap`: its snapshot
comparison implements exactly that condition. Copying a cell to itself,
swapping a row with itself, and the self-copy through these transitive
and recursive calls leave the cells unchanged. These witnesses therefore
do not establish the evidence the header requires; increasing counts
cannot establish a change for a self-copy. The checker remains right
to reject under ownership 5.1's summary rule. Each fixture owner derives
an observable case independently or applies the task's PLAN 11.8 route
for a fixture whose evidence cannot be had. No monitor or comparison is
weakened, no verdict changed here, and no extra input count used.

## A8: ValueInitOrder has no builder for its object input

**Owner: reviewer on this branch.** In review/M4-T3a/ValueInitOrder.kt,
the kotlinc parts `review.Pt#<init>(Lreview/Wrap;)V` and
`review.Late#<init>(Lreview/Wrap;)V` have ACCEPTED manifests, but their
differentials fail before invoking the judged constructor:

    achates.jvmrun.JvmRunException: object input review.Wrap:
    java.lang.NoSuchMethodException: review.Pt.<init>()

Fixture-format 9.1 requires each input class, including classes reached
through fields, to provide `static C gen(int seed)` or a no-argument
constructor. Wrap has fields of Pt and Late; neither has that builder.
The reviewer supplies a fixture input satisfying the existing rule,
derived independently of the product. This is not a model mismatch or
a reason to relax ownership. If a supplied valid input still fails,
the subsequent harness repair is builder-owned on this branch.

## Complete diagnostics and restoration

The all-fixture command prints only its first 20 failures. To capture
the other 28, ran only the 16 failing files with `evidence --verbose`,
without --update: **3.665 s wall**, 158 judged / 110 pass / the same
48 fail. This scoped diagnostic reads 98 existing differential results;
it does not repeat the catalog or a verification tier. Exact entries,
compiler ids, owners and reason/details for all **48 distinct methods**
are in [m4-t2a-step5-retry-failures.json](m4-t2a-step5-retry-failures.json):
15 verdict, two reason-detail, 29 monitor and two object-input failures.
Twenty-seven belong to reviewers and 21 to the test writer.

The failed fixtures have 24 compiler pairs with no evidence result.
Preserved their attempted IR/manifests under
`build/m4-t2a-s5-retry-diagnostics/`, the candidate STATUS under
`build/m4-t2a-s5-retry-candidate-status.md`, and the named-failure log
under `build/m4-t2a-s5-retry-failed-evidence.log`.

Following step 5's stop rule, restored STATUS to the committed merge
baseline and removed exactly **3,312 new files** (2,919 goldens plus
393 results), using the saved inventory. Verified all 7,936 existing
expected files against their original hashes and an empty expected-tree
porcelain diff. No activation, waiting-line, Done, fixture, product or
expected-file change will be committed. Main's separate prerequisite
merge and the earlier A1/A2/refresh remain. Activation checks 4-8,
the activation gate and affected deep are unstarted; the generator step
is the person's and was not run.

The restored-tree acceptance chain exits 0: 992 IR documents, 992
manifests and 4,960 Lean modules equal; all 992 evidence files equal,
all 7,665 methods pass, zero pending/fail; lint 965 valid files, zero
errors, 1,425 waiting parts. Golden comparison takes 3.63 s wall.
The single foreground handoff gate and final T0 follow below. T1/T2
output and timings are recorded in this role's allowed notes path for
triage to transfer to docs/runs/M4.md.

## Single restored-tree handoff gate

2026-10-07, ending 23:58 UTC. One foreground `make gate`, exit 2,
**FAILED only over budget, 603.2/600 s**. Every completed step passes;
no completed assertion failure or OVER CAP. The gate was not rerun.
Runtime and generated-code builds pass. Quick differential passes all
8,203 methods / 1,784,377 rows, zero mismatches/errors, all memoized.
M3-T6 passes, including the earlier nine-file result refresh. The gate
covers the restored inactive tree.

Cancelled at remaining slices: M3-T3b, M3-T3a, M2-T1d, M2-T1e.
There are 21 review-set rows (17 ok, four cut) out of 54 current sets.
The other 33 have no reported gate outcome:

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1c, M2-T2a, M2-T2b, M2-T3a, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T6.

Other steps without reported gate outcomes: full golden comparison,
check-roles, quick conformance, determinism, evidence --all and the full
Gradle build (no Gradle row or output in this gate). The exact module
acceptance and full restored golden/evidence/lint chain already pass
separately above; no unreported step is claimed green.

## Cancelled sets once, alone

Applied step 5's budget-only follow-up rule on the restored tree too:
ran each cancelled set once, alone, in the foreground. All four exit 0
with zero failed assertions. No second gate and no input/budget change.

| Set | Wall seconds | User seconds | System seconds | Raw CPU seconds |
|---|---:|---:|---:|---:|
| M3-T3b | 23.42 | 40.74 | 1.63 | 42.37 |
| M3-T3a | 12.79 | 18.78 | 1.28 | 20.06 |
| M2-T1d | 34.10 | 57.84 | 4.55 | 62.39 |
| M2-T1e | 31.30 | 51.91 | 5.75 | 57.66 |

M2-T1d takes 62.39 raw CPU seconds standalone. No probe factor was
measured for these direct runs, so this is an assertion result and a
recorded performance reading; the normalized cap is the merge gate's
judgment. No set is rerun to improve the reading. Logs are
build/m4-t2a-s5-retry-cancelled-<set>.log. The merge gate must be green.
The generator step, activation gate and affected deep remain unstarted
because activation stopped at evidence. The complete gate table and
final T0/role checks follow below.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.4    598.1      0.4
achates fixtures lint                        ok                  0.8    597.1      0.9
achates fixtures build                       ok                  1.6    596.2      2.4
achates fixtures list                        ok                  0.9    594.5      1.1
no forbidden keyword in AchatesExec          ok                  0.0    593.6      0.0
mutation runner self-test                    ok                  2.9    593.5      3.7
make check-promise                           ok                  0.0    590.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
review fixtures: M3-T3b                      OVER BUDGET       179.2    179.2     73.2
review fixtures: M3-T3a                      OVER BUDGET        91.6     91.5     28.8
review fixtures: M2-T1d                      OVER BUDGET        75.4     75.3     27.4
review fixtures: M1-S1                       ok                 78.6    520.6     47.9     1.00     47.9   595/41686ms
review fixtures: M1-T6                       ok                 92.5    272.0     36.2     1.00     36.2   742/67435ms
review fixtures: M2-T1a                      ok                 79.3    296.0     30.7     1.00     30.7   652/62708ms
review fixtures: M2-T1e                      OVER BUDGET        47.9     47.9     12.7
review fixtures: M2-T3b                      ok                 72.5    266.0     49.2     1.00     49.2   570/51797ms
review fixtures: M2-T6a                      ok                100.5    193.2     37.8     1.00     37.8  942/135827ms
review fixtures: M3-D2spike                  ok                 86.7    383.2     41.0     1.00     41.0   636/45738ms
review fixtures: M3-R2                       ok                 93.2    441.0     37.8     1.00     37.8   716/45974ms
review fixtures: M3-T12                      ok                104.3    520.3     17.3     1.00     17.3   800/55627ms
review fixtures: M3-T3c                      ok                140.1    216.3     47.9     1.00     47.9 1275/177405ms
review fixtures: M3-T4a                      ok                136.1    519.7     46.3     1.00     46.3  1053/69938ms
review fixtures: M3-T6                       ok                 66.0    266.3     24.3     1.00     24.3   525/49012ms
review fixtures: M4-T16d                     ok                 66.3    338.5     25.0     1.01     24.6   507/42595ms
review fixtures: M4-T2b                      ok                 77.2    415.9     33.9     1.00     33.9   589/36949ms
review fixtures: M4-T3a                      ok                151.0    200.0     47.8     1.00     47.8 1429/214647ms
review fixtures: M4-T4a                      ok                 81.1    347.6     35.4     1.00     35.4   629/52085ms
review fixtures: M4-T4b                      ok                 97.2    363.7     38.6     1.00     38.6   780/65146ms
review fixtures: M4-T8e                      ok                 71.5    435.7     29.9     1.00     29.9   515/28705ms
build of generated code                      ok                 67.0    520.8     25.8
diff --profile quick, fixtures + generated   ok                 17.6    453.5     11.0
coverage rule (achates coverage)             ok                  2.3    593.6      1.5
licenses of the public fixtures (achates licenses check) ok                  0.6    593.6      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     79.4  took   5.1  cpu   1.9  factor 1.00
  at    104.5  took   6.1  cpu   2.1  factor 1.06
  at    130.6  took   5.3  cpu   2.0  factor 1.00
  at    155.9  took   4.2  cpu   1.9  factor 1.00
  at    180.2  took   4.4  cpu   1.9  factor 1.00
  at    204.6  took   3.8  cpu   1.9  factor 1.00
  at    228.4  took   4.2  cpu   1.9  factor 1.00
  at    252.6  took   4.5  cpu   1.8  factor 1.00
  at    277.1  took   6.0  cpu   2.0  factor 1.01
  at    303.2  took   5.6  cpu   2.0  factor 1.01
  at    328.8  took   5.0  cpu   1.9  factor 1.00
  at    353.8  took   6.0  cpu   2.0  factor 1.01
  at    379.8  took   6.8  cpu   1.9  factor 1.00
  at    406.6  took   5.3  cpu   1.9  factor 1.00
  at    432.0  took   5.2  cpu   1.9  factor 1.00
  at    457.2  took  19.7  cpu   7.2  factor 3.65
  at    497.0  took  19.5  cpu   7.6  factor 3.85
  at    536.5  took  17.9  cpu   7.5  factor 3.82
  at    574.5  took  20.6  cpu   7.3  factor 3.72
total                                        FAILED, over budget    603.2    600.0
```

## Final commit checks

2026-10-08, explicit foreground `make t0` passes **5.5/60 s**,
all steps ok; no executable or fixture change affects a smoke result.
`make check-roles`, `git diff --check` and JSON parsing of the 48-entry
diagnostic pass. Staged scope is STATUS, the review handoff, this note
and the failure-entry JSON. Expected-tree porcelain remains empty.
The normal pre-commit T0 and role/trailer hooks remain enabled.
Logs: build/m4-t2a-s5-retry-final-t0.log and
build/m4-t2a-s5-retry-final-roles.log. Nothing is pushed.
