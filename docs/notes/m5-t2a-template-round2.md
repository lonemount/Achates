# M5-T2a: the external template, text review round 2

Builder-trusted, 2026-10-09; continuation from reviewer commit `37b77b1d`.

## Specification and API inspected

Read PLAN sections 3, 4, 6, 7 and 8; `plan/M5-tasks.md`'s task-2 design
and M5-T2a brief; IR 2.2, 7/7.1/7.2 and ownership sections 7/8;
`docs/reviews/M5-T2a.md`, text round 1 F1 and N1–N5; the review set's
README, runner, assembler probes and Java drivers.

`LeanEmitter.emit(Ir.Document, Options)` validates and re-reads the
IR bytes and invokes `OwnChecker.check` for those bytes. `emitChecked`
receives the same document and `Checked`; it reads no class path.
`Ir.Refused` carries the lifter's reasons. `Manifest.Rejected` carries
the checker's reasons (including copies of lifter refusals), and
`Emitted.NotEmitted` preserves the method id, reasons and source.
These APIs provide every input needed by the revised template rule.
`Emitted.writeTo` currently overwrites its output files; M5-T2c must
implement the already specified preservation of a user's template copy
when handing the template to the CLI. This text task changes no writer.

PLAN section 7 says an `UNKNOWN_EXTERNAL:<method>` also emits a template
entry. The reviewer proposes defining the template from unknown reason
ids absent from the document's method records. This selects missing or
out-of-run-set callees without needing their unavailable provenance.

## Changes and why the rule is computable

IR 7.2 defines `D` as every method id of the document, lifted or refused,
and `U` as the distinct `detail` ids of `UNKNOWN_EXTERNAL` reasons in
refused records or rejected entries of the checker's answer. Entries
are `U` minus `D`. An entry contains only the callers and reason sites
for that selected id, deduplicated; naming.md specifies their ordering.
There is no new IR or manifest member and no class-path lookup.

`Template.asm` without `--closure` gives identical document bytes on
three class paths: pinned stdlib, missing class, and user's class. The
unknown id is absent from `D` in all three, so each gets the same entry.
With the user's class and `--closure`, the callee is recorded and
accepted and has no entry. Any recorded callee, lifted or refused, is
excluded even if a call is unlinked or the checker rejects that callee.
An unrecorded JDK row with one failed E2 call still has an entry when
another call to it links. L29 produces no unknown reason.

N1: a VM-limit allocation's `OutOfMemoryError` makes `no_oom` fail,
including at any heap size; naming.md now agrees with IR 7.2. N2: the
emitter's scope now includes the optional template from M5-T2c. N3:
generated imports name the modules of the `AchatesExec` library and
of the generated package; the `Funs` table includes needed JDK modules.
The earlier fixpoint-import sentence is reconciled with that rule too.
N4 and N5 remain later text notes, as the reviewer permits. No promise
text, word, same-behavior rule, runtime model, golden or fixture changes.

## Review-set verification

One foreground run, without `--update`:
`bash tests/fixtures/review/M5-T2a/run.sh --deep .`.
Exit 0; **58 checks passed**; 34.776 s wall, 36.142 s child user + system CPU.

The standard 50 checks and all eight deep checks ran. The pins for
probes (241 lines), rows (518) and text (41) are byte-identical; the
29-model/34-operation/six-dropped-row audit passes. The second reading
matches all 276,848 cases interpreted, with C1, and with C2 intrinsics,
and detects all nine plants. F1 passes with the revised wording and
unchanged identical documents. The reviewer must still judge the new
rule in round 2; passing its old-wording check alone is not an approval.
The deeper probes also confirm the named-module-loader note and the
image-wide grammar comparison, including the `wide` forms.

Full output (trailing spaces trimmed in this transcript):

```text
C2 intrinsics among the rows' code: java.lang.Integer::bitCount java.lang.Integer::numberOfLeadingZeros java.lang.Integer::numberOfTrailingZeros java.lang.Long::bitCount java.lang.Long::numberOfLeadingZeros java.lang.Long::numberOfTrailingZeros java.lang.Math::abs java.lang.Math::max java.lang.Math::min java.lang.Object::clone java.lang.Object::getClass java.lang.Object::hashCode java.lang.System::arraycopy java.util.Arrays::copyOf
ok   N1: under C2 the rows ran as intrinsics (System.arraycopy and Object.clone among them)
ok   P5: Rows.java gives the same 518 lines interpreted, under C1 and under C2 (warmed past the compile threshold)
plant abs-saturates: seen on java/lang/Math#abs(I)I (3 of 324 cases); lines that disagree: 2
plant rotate-unmasked: seen on java/lang/Integer#rotateLeft(II)I (5499 of 7128 cases); lines that disagree: 1
plant nlz-zero-31: seen on java/lang/Integer#numberOfLeadingZeros(I)I (3 of 324 cases); lines that disagree: 1
plant copy-in-place: seen on java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V [I, one array as both: 5.2's equal path] (8 of 5324 cases); lines that disagree: 6
plant range-int-add: seen on java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V [I, two arrays] (2424 of 21659 cases); lines that disagree: 12
plant zero-len-unchecked: seen on java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V [B, two arrays] (1767 of 21659 cases); lines that disagree: 12
plant copyOf-shares: seen on java/util/Arrays#copyOf([II)[I (7 of 104 cases); lines that disagree: 6
plant copyOf-negative-first: seen on java/util/Arrays#copyOf([ZI)[Z (3 of 104 cases); lines that disagree: 6
plant fill-skips-last: seen on java/util/Arrays#fill([CC)V (72 of 85 cases); lines that disagree: 6
C2 intrinsics in Text2a's calls of the rows: java.lang.Integer::bitCount java.lang.Integer::numberOfLeadingZeros java.lang.Integer::numberOfTrailingZeros java.lang.Long::bitCount java.lang.Long::numberOfLeadingZeros java.lang.Long::numberOfTrailingZeros java.lang.Math::abs java.lang.Math::max java.lang.Math::min java.lang.Object::clone java.lang.Object::getClass java.lang.System::arraycopy java.util.Arrays::copyOf
ok   the output equals expected/probes.txt (241 lines)
ok   the output equals expected/rows.txt (518 lines)
ok   the output equals expected/text.txt (41 lines)
ok   R2-P1: G admits 29 rows, every row but the six range fills
ok   R2-P1: G blocks the six range fills at rangeCheck's new IllegalArgumentException
ok   R2-P1: copyOf's closure is itself, Math.min and System.arraycopy, with the clone on its own type
ok   R2-P1: Long.numberOfLeadingZeros calls Integer's
ok   P1: every row is public static in a public final class of java.base (35)
ok   R2-P1: the note's GClosure.java reads every row alike
ok   R2-P1: G alone admits Integer.sum, which E1 does not list (the note's section 4)
ok   R2-N1: a raw reading stops at wide iinc in SingleByte.initC2B, which a reading by ASM does not see
ok   R2-N1: the wide forms of G's local instructions are outside the list as written, inside it as a reading by ASM takes them
ok   R2-N2: an ldc of a dynamic constant of type I is outside G by its tag, inside by the type of its value
ok   R2-N2: that ldc runs a bootstrap method: its value is a static's, and its failure is an Error
ok   R2-N3: a Methodref to an interface does not resolve (step 1); a reading without step 1 admits it
ok   R2-N3: the JVM throws IncompatibleClassChangeError there
ok   R2-N3: a class the caller cannot access stops the render; a reading of the member's flags alone admits it
ok   R2-N3: the JVM throws IllegalAccessError there
ok   R2-N4: a private static method of a nestmate is accessible (JVMS 5.4.4); a reading without nestmates blocks it
ok   R2-N5: G admits a loop
ok   R2-N5: a planted loop in G does not return on one input
ok   R2-N5: G admits TreeInfo.firstFlag of the pinned image, and firstFlag(0L) does not return
ok   R2-N6: G admits the clone of an int[][]
ok   R2-N6: that clone shares its rows with the argument (JLS 10.7)
ok   R2-P3: an initializer's Error is outside G's closure: G admits the call, and the JVM's ExceptionInInitializerError is clinit_ok's
ok   R2-P3: the pinned JVM has not initialized Long before main
ok   R2-P3: a program whose first use of Long is Long.bitCount runs Long's initializer inside the call
ok   F2 (answered by E2's (d)): a raw 2 passed to Arrays.fill(boolean[], boolean) stores false
ok   F2 (answered by E2's (d)): a raw 300 passed to Arrays.fill(byte[], byte) stores 44
ok   P2: the JVM runs the JDK's Math, not the class path's
ok   P2: today's lifter reads java/lang/Math as the JDK's
ok   P3: an InterfaceMethodref to Math.abs throws IncompatibleClassChangeError (E2's (a))
ok   P3: today's lifter gives the call the same callee id as a Methodref
ok   P4: a boolean[] passed as byte[] does not verify at version 49
ok   P4: nor at version 50
ok   P5: arraycopy out of range is ArrayIndexOutOfBoundsException, and writes nothing
ok   P5: a null operand throws NullPointerException before the index check
ok   P5: a reference arraycopy that fails leaves a partial write (E2 does not link it)
ok   P5: Arrays.fill checks from > to before from < 0
ok   P5: Arrays.copyOf of the same length is a fresh array
ok   R3-P1: the text's rules for the 29 admitted rows equal the JVM on every case (40 lines: arraycopy per element type, two arrays and one)
ok   R3-P1: Text2a gives the same 41 lines interpreted, under C1 and under C2 (the rows' calls compiled, two rounds)
ok   R3-P1: under C2 the calls of Text2a ran as intrinsics (System.arraycopy and copyOf's Object.clone among them)
ok   R3-P1: each of the 9 planted wrong readings of the text disagrees with the JVM on its line
text audit: ok 29 models, 34 operations, 6 dropped
ok   R3-P2: naming.md's JDK table has exactly G's 29 admitted rows, 29 models and 34 operations, and ir-spec 7.2 drops G's six blocked fills
ok   F1: a platform callee (the pinned stdlib's), a callee in no class and an analysed class's callee give one document byte for byte
ok   F1: the text no longer conditions the template's entries on a platform callee (the next round judges its rule)
ok   F1: with --closure the user's class of the stdlib's name is lifted, an analysed class
application loader: review/UseFoo.fj(5) throws java.lang.NoClassDefFoundError
application loader: review/UseFoo.fk(5) throws java.lang.NoClassDefFoundError
application loader: review/UseFoo.fs(5) throws java.lang.NoClassDefFoundError
application loader: review/UseFoo.fx(5) throws java.lang.NoClassDefFoundError
fresh URLClassLoader: review/UseFoo.fj(5) throws java.lang.SecurityException
fresh URLClassLoader: review/UseFoo.fk(5) returns 7
fresh URLClassLoader: review/UseFoo.fs(5) returns 8
fresh URLClassLoader: review/UseFoo.fx(5) returns 9
extract fj: exit 2: achates extract: java.lang.Foo#bar(I)I: the class java.lang.Foo cannot be linked on this JVM: java.lang.SecurityException: Prohibited package name: java.lang
check: javax.crypto.Foo#bar(I)I ACCEPTED
check: jdk.internal.misc.Foo#bar(I)I ACCEPTED
check: review.UseFoo#fk(I)I ACCEPTED
check: review.UseFoo#fs(I)I ACCEPTED
check: review.UseFoo#fx(I)I ACCEPTED
check: sun.misc.Foo#bar(I)I ACCEPTED
ok   deep: N4: the application loader never loads the four classes from the class path (NoClassDefFoundError)
ok   deep: N4: a fresh loader refuses java.lang.Foo and runs the other three
ok   deep: N4: today's lifter stops on java.lang.Foo (its link check)
ok   deep: N4: today's lifter lifts the three others and the checker accepts them and their callers (vacuous under standing condition 1)
G admits 2125 of 31661 static methods (their whole closures)
  admitted with a backward jump in the closure (a loop; G gives no bound): 255
  admitted through a private method of a nestmate (JVMS 5.4.4; L19 leaves nestmates out): 0
  static methods with an ldc of a CONSTANT_Dynamic of type I or J: 0
  static methods with an invokestatic of a Methodref to an interface: 0
  static methods with wide or goto_w: 9
ok   deep: TreeInfo.firstFlag is among the image's static methods that G admits with a loop (255)
ok   deep: no static method of the image has an int or long dynamic constant, a Methodref to an interface, or an admitted closure through a nestmate (R2-N2 to R2-N4 change no verdict today)
raw 12796 12796 1 sun.nio.cs.SingleByte#initC2B([C[C[C[C)V:outside/admitted
wide-in 12796 12796 0
ok   deep: G read raw and the note's GClosure.java agree on java.base's static methods but SingleByte.initC2B (wide iinc; R2-N1)
ok   deep: with the wide forms in G the two readings agree on every static method of java.base
M5-T2a review: ok (58 checks)
```

## Gate and commit verification

One foreground `make gate`, exit 0: **passed, 564.0/600 s** by the
reported table; 564.249 s measured wall,
1199.847 s child user + system CPU. No cancelled steps
and no cap failures. M3-T4a, which exceeded its cap in the previous
request's gate, passes in this gate at 49.5 judged CPU s / 60, with
0/0ms throttling. The normal M5-T2a set also ran in the gate: all 50
checks passed, 32.0 s wall and 21.0 judged CPU s / 60.

Load before: `8.69 12.84 13.16 9/1238 1193`; after: `31.95 25.75 18.93 12/1429 250041`.
The gate's differential reports 11,414 passing methods, 2,346,688 rows
and zero mismatches; its evidence check reports 10,773 passes and
zero pending or failed. All gate steps are ok, including valid memoized
passes on their unchanged inputs. No full tier is rerun.

Complete gate table:

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
install the achates command                  ok                  0.4    597.3      0.4
achates fixtures lint                        ok                  0.8    595.3      0.8
achates fixtures build                       ok                  2.8    594.4      3.6
achates fixtures list                        ok                  1.3    591.5      1.2
no forbidden keyword in AchatesExec          ok                  0.0    590.0      0.0
mutation runner self-test                    ok                  5.0    590.0      4.8
make check-promise                           ok                  0.1    584.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    597.9      0.0
gradle build                                 ok                122.1    595.3      1.0
golden IR and Lean of the fixtures           ok                  4.4     48.4      3.6
make check-roles                             ok                  0.9     49.5      0.4
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 39.0     81.8     22.5     1.00     22.5         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 63.6    311.3     30.4     1.05     28.9         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 34.1    108.2     23.8     1.04     22.9         0/0ms
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 15.2     70.8     17.5     1.12     15.6         0/0ms
review fixtures: M2-T1a                      ok                 43.4    381.0     31.7     1.00     31.6         0/0ms
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 32.8    142.7     31.3     1.05     29.7         0/0ms
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 48.0    200.7     26.2     1.05     24.9         0/0ms
review fixtures: M3-D2spike                  ok                 65.6    284.8     39.1     1.10     35.5         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 25.0     97.2     20.2     1.04     19.4         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 90.9    188.2     18.5     1.05     17.6         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2     44.6      0.0     none      0.0         0/0ms
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 27.6    109.6     26.5     1.04     25.5         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 62.1    218.9     38.7     1.05     36.7         0/0ms
review fixtures: M3-T3c                      ok                 63.4    156.4     33.6     1.04     32.3         0/0ms
review fixtures: M3-T4a                      ok                 96.3    381.2     49.6     1.00     49.5         0/0ms
review fixtures: M3-T6                       ok                 36.6    152.3     24.9     1.05     23.6         0/0ms
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok                 21.9     92.8     11.9     1.12     10.6         0/0ms
review fixtures: M4                          ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok                  8.7     55.3      5.8     1.00      5.8         0/0ms
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok                 14.1     73.9      8.8     1.12      7.8         0/0ms
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 59.2    247.5     25.8     1.06     24.4         0/0ms
review fixtures: M4-T3b                      ok                  9.8     59.6      6.8     none      6.8         0/0ms
review fixtures: M4-T4a                      ok                 63.7    264.5     36.4     1.06     34.3         0/0ms
review fixtures: M4-T4b                      ok                 72.6    337.4     40.1     1.03     38.6         0/0ms
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok                 32.0     71.9     21.0     1.00     21.0         0/0ms
build of generated code                      ok                 62.8    381.3     67.4
conformance --profile quick                  ok                  7.2    115.5      6.6
determinism check (extract, lean twice, cmp) ok                 69.7    381.2     36.7
near-miss quick (11 programs, all compilers) ok                  1.7     46.4      1.4
diff --profile quick, fixtures + generated   ok                 95.6    318.4    139.1
evidence --all                               ok                 79.7    222.7    108.1
coverage rule (achates coverage)             ok                  2.3    590.1      1.6
licenses of the public fixtures (achates licenses check) ok                  8.4    590.0      4.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    218.7  took   2.9  cpu   2.0  factor 1.00
  at    241.7  took   3.5  cpu   2.1  factor 1.08
  at    265.1  took   3.1  cpu   2.0  factor 1.03
  at    288.2  took   2.9  cpu   2.1  factor 1.05
  at    311.0  took   3.6  cpu   2.3  factor 1.15
  at    334.6  took   4.1  cpu   2.2  factor 1.12
  at    358.8  took   4.8  cpu   2.2  factor 1.10
  at    383.6  took   3.8  cpu   2.1  factor 1.06
  at    407.4  took   5.3  cpu   2.2  factor 1.12
  at    432.7  took   4.0  cpu   2.1  factor 1.05
  at    456.7  took   3.6  cpu   2.3  factor 1.17
  at    480.3  took   4.0  cpu   2.1  factor 1.05
  at    504.3  took   2.6  cpu   2.0  factor 1.04
  at    526.9  took   3.5  cpu   2.2  factor 1.12
  at    550.4  took   2.6  cpu   1.9  factor 1.00
total                                        ok                564.0    600.0
```

The first foreground `make t0` was **budget-only failed**, exit 2,
61.1/60 s in its table (61.156 s measured wall,
4.629 s child CPU). Only Gradle was cancelled by the
budget; `lake build AchatesExec` passed, and no functional failure was
reported. Host load had risen from 8.69 at the gate's start to 31.95 at
its end. Per CLAUDE.md/AGENTS.md's explicit T0 host-busy rule, wait for a
lower 1-minute load before retrying; T0 must pass before committing.
The failed run's full output:

```text
== gradle test (excluding deep, gate)
== lake build AchatesExec (ran in the background)
Build completed successfully (14 jobs).

tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           OVER BUDGET        56.2     56.1      0.0
lake build AchatesExec                       ok                  0.1     57.9      0.0
total                                        FAILED, over budget     61.1     60.0
make: *** [Makefile:19: t0] Error 1
```

Completed the exact same Gradle test/install command in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0, 97.925 s wall and
1.601 s child CPU (the reused Gradle daemon's CPU
is not included in that child reading). It passes with no output. This
finishes the work cancelled by T0 and leaves normal build outputs; no
verification memo was edited by hand and no hook, budget, cap or test
selection was changed.

Foreground `make t0` retry **passed**, exit 0, 13.2/60 s by its
table (13.287 s measured wall,
11.002 s child user + system CPU).
One-minute load fell from 31.95 at the gate's end to 18.84 before the
retry. Before: `18.84 20.49 18.75 7/1615 352657`; after: `19.81 20.63 18.82 13/1526 353445`.
No cancelled steps. The exact Gradle test/install step completes in
1.5 s in T0 after its foreground completion above.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok                  1.5     55.7      0.7
install the achates command                  ok                  0.4     53.1      0.4
achates fixtures lint                        ok                  0.9     52.6      0.8
achates fixtures build (--affected)          ok                  1.1     51.7      1.0
achates fixtures list                        ok                  1.2     50.5      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.2     49.2      1.0
lake build AchatesExec                       ok                  0.1     57.6      0.0
achates diff --affected --profile smoke      ok                  0.8     47.8      0.6
total                                        ok                 13.2     60.0
```

`git diff --check` passes, and no fixture or promise file differs from
`37b77b1d`. The enabled pre-commit hook checks the staged role paths and
runs `make t0` again on the final records; this commit can be created
only if that check passes. The commit-message hook supplies
`Role: builder-trusted`. No hook is disabled or bypassed.

The builder-trusted allowlist excludes `docs/runs/`. Triage should copy
this T1 output and timings to `docs/runs/M5.md`. The review-set `--deep`
is its own optional probe mode, not the T2 milestone tier. No trusted
source changed, so `AFFECTED=1 make deep` is not required or run.
