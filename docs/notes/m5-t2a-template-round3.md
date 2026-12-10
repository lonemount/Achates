# M5-T2a: external-template text, round 3

2026-10-09, builder-trusted. Repair base: `fc4665d4`; requested range:
`main...M5-T2a`, repair `fc4665d4..M5-T2a`. The rejected text round is 2;
the next request is round 3. No fixture, golden, source implementation,
governance or promise file changes.

## Specification inspection

Read the review's F2/F3 and N6–N9, the unchanged review fixtures and
drivers, IR 2.2/7/7.2, naming's template form, ownership 8's callee rule,
and the task-2 plan. Inspected the Java SE 21 JVMS:

- [§4.3.3, method descriptors](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.3.3):
  a descriptor's parameter/return types are shared by static and instance
  methods; the latter's implicit receiver is absent. Thus the identical
  inputs of `Receiver.asm` cannot determine a model signature.
- [§2.9.1, instance initialization methods](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.9.1):
  `<init>` describes a void instance initializer invoked on an
  uninitialized instance. Its `V` descriptor does not supply a Lean
  receiver representation or write-back summary.
- [§4.2.2, unqualified names](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.2):
  method-name restrictions do not exclude C1 characters or U+FFFD.
  Achates IR 2.2 also permits them. IR 7's V-RSN-1 sanitizes C1 controls
  in reason details, so an original method id and its reason spelling
  need not be equal; the loss cannot be reversed from these inputs.

## Repair

F2: remove the inferred Lean signature. An entry retains the descriptor
in its callee-detail key and a constant comment asking the user for
receiver, representations, reads and writes. Constructors retain
`<init>` and `V` in the same form. This adds no IR member or class-path
input and makes both `Receiver.asm` worlds produce the same metadata.

F3: define `R` as V-RSN-1's control-character replacement; form `D` from
`R(record.id)` and `U` from `R(reason.detail)`. One entry per key in
`U - D`, with combined, deduplicated sites. This covers the checker's
existing raw C1 details too without altering the checker. An entry's
spelling is a detail key, not a recovered JVM id. A match to any recorded
key suppresses an entry even when an absent callee shares that key.

The specified outcomes on `Recorded.asm` are:

| Calls | Template result after replacement |
|---|---|
| `Nel.f` → recorded refused `g<U+0085>` | No entry: its replaced key is in `D`. |
| `Nel.k` → absent `Gone.m<U+0085>` and `Gone.m<U+0086>` | One `Gone.m<U+FFFD>` entry, sites at 1 and 5. |
| `Nel2.f` → recorded lifted `g<U+0085>`, rejected by the checker | No entry, including when the checker detail keeps raw U+0085. |
| `Nel3.f` → recorded `h<U+FFFD>` and absent `h<U+0085>` | No entry for their shared key; recorded keys take precedence. |

The review's `Template2a.py` and its pinned lines deliberately retain
round 2's raw comparison. They are unchanged evidence of the input
spelling and collision, not a renderer of the repaired rule. The
reviewer will judge the new words against those inputs in round 3.

N6: a decision entry records that the input-derived template rule
replaces the plan's platform-only wording. N7: any existing output file
is preserved, including a previous generated template. N9: the form now
fixes site fields, missing positions and escapes; backslashes double,
and non-ASCII/nonprinting scalars use uppercase `\u{HEX}` with no leading
zeros. Sorting and site deduplication use original caller ids before
escaping. N8 remains an existing checker-output finding, recorded in
`STATUS.md`; the template handles it without changing the reason
contract or the reviewer's pins.

The template stays comments outside imports and lake roots. No `assumes`
word, comparison, E1–E3 verdict, model behaviour or ownership rule changes.
Runtime and pipeline implementation remain M5-T2b/M5-T2c. No trusted source
changed, so the affected deep tier is not required. The review set's
`--deep` mode is its own probe mode, not the milestone's T2 tier.

## Verification

Run output, timing and gate table are recorded below. `docs/runs/` is
outside builder-trusted's allowlist; triage should copy the T1 record to
`docs/runs/M5.md`.

The unchanged review set passes **all 65 checks** with `--deep`, exit 0,
36.961 s wall and 43.248 s child CPU.
The original three pinned output files compare byte for byte. Full output:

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
ok   the output equals expected/probes.txt (285 lines)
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
ok   F1 (answered in round 2): the text no longer conditions the template's entries on a platform callee (R4-P1 judges its rule)
ok   F1: with --closure the user's class of the stdlib's name is lifted, an analysed class
ok   R4-P1: the rule gives Template.asm's one entry (coerceAtLeast, from f at 2) on all three class paths without --closure, and with it on the pinned stdlib and on no class
ok   R4-P1: with --closure and the user's class the callee is recorded and accepted, and the rule gives no entry (as 7.2 says)
ok   F2: on the JVM review/Ext.g(I)I is static in one world
ok   F2: the text no longer prints a signature from the descriptor without a word on the receiver (the next round judges it)
ok   F3: two absent callees whose names differ in a control character get one entry, under neither's id
ok   F3: an absent callee whose replaced id is a recorded U+FFFD name gets no entry
ok   F3: the text now says how a detail with a replaced character meets D, or no longer replaces it (the next round judges it)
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
M5-T2a review: ok (65 checks)
```

One foreground `make gate` **passed**, exit 0, **579.4/600 s** by
its table (579.485 s measured wall,
1189.787 s child user + system CPU). No cancelled
steps or cap failures. The normal M5-T2a set passes all **57 checks**
in the gate, 36.6 s wall and 27.3 judged CPU s / 60. The differential
reports 11,414 passing methods, 2,346,688 rows and zero mismatches;
evidence reports 10,773 passes, zero pending and zero failed. Valid
memoized results are included on their unchanged inputs.

Load before: `4.93 3.22 5.70 13/1291 1620`; after: `19.97 21.37 14.58 11/1383 248956`.
Complete gate table (no whole-tier rerun):

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  0.4    596.9      0.4
achates fixtures lint                        ok                  0.7    595.0      0.8
achates fixtures build                       ok                  2.9    594.2      3.5
achates fixtures list                        ok                  1.3    591.2      1.2
no forbidden keyword in AchatesExec          ok                  0.0    589.9      0.0
mutation runner self-test                    ok                  4.3    589.8      4.7
make check-promise                           ok                  0.1    585.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    597.6      0.0
gradle build                                 ok                120.8    595.0      1.0
golden IR and Lean of the fixtures           ok                  4.1     43.1      3.8
make check-roles                             ok                  1.0     44.0      0.5
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 38.3    126.9     22.4     1.00     22.4         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 70.2    302.6     30.6     1.02     29.8         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 30.5     74.6     23.3     1.00     23.2         0/0ms
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 12.9     55.6     17.9     none     17.9         0/0ms
review fixtures: M2-T1a                      ok                 52.8    208.8     31.5     1.02     30.7         0/0ms
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 30.8    105.7     31.2     1.06     29.4         0/0ms
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 39.1    118.9     25.4     1.00     25.4         0/0ms
review fixtures: M3-D2spike                  ok                 58.2    370.4     38.6     1.06     36.3         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 28.0     88.2     20.2     1.00     20.2         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                103.0    311.9     18.9     1.02     18.4         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2     41.0      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 24.7     80.5     26.5     1.00     26.4         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 53.5    232.1     38.4     1.02     37.3         0/0ms
review fixtures: M3-T3c                      ok                 68.0    370.8     34.0     1.06     32.0         0/0ms
review fixtures: M3-T4a                      ok                110.0    295.8     49.7     1.02     48.4         0/0ms
review fixtures: M3-T6                       ok                 36.5    155.7     25.0     1.03     24.1         0/0ms
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok                 22.6     79.6     11.9     1.00     11.9         0/0ms
review fixtures: M4                          ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok                  7.6     42.9      5.9     1.00      5.9         0/0ms
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 51.1    178.3     25.7     1.03     24.8         0/0ms
review fixtures: M4-T3b                      ok                 13.4     56.8      7.2     none      7.2         0/0ms
review fixtures: M4-T4a                      ok                 55.7    136.4     35.3     1.00     35.3         0/0ms
review fixtures: M4-T4b                      ok                 70.6    185.5     39.5     1.03     38.0         0/0ms
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok                 36.6     60.0     27.3     1.00     27.3         0/0ms
build of generated code                      ok                 71.0    371.1     67.7
conformance --profile quick                  ok                  8.8    114.8      6.5
determinism check (extract, lean twice, cmp) ok                 74.6    370.7     36.5
near-miss quick (11 programs, all compilers) ok                  1.3     42.6      1.1
diff --profile quick, fixtures + generated   ok                 90.6    299.8    137.5
evidence --all                               ok                 72.4    209.1    106.4
coverage rule (achates coverage)             ok                  3.3    589.9      1.6
licenses of the public fixtures (achates licenses check) ok                  8.3    589.9      4.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    229.2  took   3.8  cpu   2.1  factor 1.06
  at    253.0  took   3.4  cpu   2.1  factor 1.06
  at    276.4  took   4.3  cpu   2.2  factor 1.10
  at    300.7  took   2.6  cpu   2.0  factor 1.02
  at    323.4  took   3.0  cpu   2.0  factor 1.03
  at    346.4  took   3.8  cpu   2.1  factor 1.08
  at    370.2  took   4.6  cpu   2.4  factor 1.21
  at    394.8  took   2.7  cpu   2.0  factor 1.02
  at    417.5  took   4.1  cpu   2.1  factor 1.05
  at    441.6  took   3.8  cpu   2.2  factor 1.11
  at    465.5  took   2.6  cpu   2.0  factor 1.03
  at    488.1  took   3.5  cpu   1.9  factor 1.00
  at    511.6  took   5.3  cpu   2.1  factor 1.06
  at    536.8  took   3.2  cpu   2.0  factor 1.00
  at    560.1  took   2.2  cpu   2.0  factor 1.00
total                                        ok                579.4    600.0
```

The first foreground `make t0` stopped **only over budget**, exit 2,
60.7/60 s by its table (60.788 s wall). The runtime build passed;
the Gradle step was cancelled at its remaining budget, with no functional
failure reported. Load before: `10.71 18.47 14.01 10/1343 248970`;
after: `13.39 18.05 14.15 10/1361 282086`. Full output:

```text
== gradle test (excluding deep, gate)
== lake build AchatesExec (ran in the background)
Build completed successfully (14 jobs).

tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           OVER BUDGET        56.4     56.3      0.0
lake build AchatesExec                       ok                  0.1     57.9      0.0
total                                        FAILED, over budget     60.7     60.0
make: *** [Makefile:19: t0] Error 1
```

Completed the cancelled test/install work in the foreground with
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
97.095 s wall, 1.515 s child CPU
(the reused Gradle daemon's CPU is outside this child reading). It passed
with no output. These are normal Gradle build outputs; no verification
memo was edited by hand, and no hook, cap, budget or test selection changed.
Per CLAUDE.md's host-busy T0 rule, wait for lower 1-minute load and retry
`make t0`; it must pass before committing. The gate is not rerun.

Foreground `make t0` retry **passed**, exit 0, **10.7/60 s** by its
table (10.730 s measured wall,
11.046 s child CPU). No cancelled steps.
One-minute load had fallen below the first T0 run's final reading of
13.39: before retry `11.97 15.36 13.75 6/1394 352504`;
after `10.95 14.97 13.64 6/1410 353301`.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           ok                  1.1     56.4      0.7
install the achates command                  ok                  0.4     54.6      0.4
achates fixtures lint                        ok                  0.8     54.2      0.8
achates fixtures build (--affected)          ok                  1.0     53.4      1.0
achates fixtures list                        ok                  1.2     52.3      1.2
golden IR and Lean of the fixtures (--affected) ok                  0.9     51.1      1.0
lake build AchatesExec                       ok                  0.1     57.9      0.0
achates diff --affected --profile smoke      ok                  0.6     50.1      0.6
total                                        ok                 10.7     60.0
```

`git diff --check` passes. No fixture, pin, golden or promise file differs
from `fc4665d4`. All changed files are in builder-trusted's allowlist.
The enabled pre-commit hook checks staged role paths and runs `make t0`
on the final records; the commit is created only if it passes. The
commit-message hook enforces `Role: builder-trusted`. No hook is bypassed.
