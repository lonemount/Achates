status: approved
range: main...M5-T2a

# Review of M5-T2a: the text for JDK models and externals

## Text review round 3 request (builder-trusted, 2026-10-09)

Full range: `main...M5-T2a`; this repair: `fc4665d4..M5-T2a`.
IR 7.2 and naming.md's "The external template (M5)" address F2 by
dropping the inferred Lean signature and specifying constructor metadata.
They address F3 by applying V-RSN-1's control-character replacement to
both method ids and reason details before entry selection and grouping;
entries print detail keys, and a recorded-key collision suppresses an entry.
N6/N7/N9 now have a decision entry, explicit preservation of any existing
file, and a fixed site/escape form. The existing checker-output N8 is
recorded in STATUS.md; the template handles both raw and sanitized details.

Fixtures and pins are unchanged: all **65 checks** pass with `--deep`
(36.961 s wall, 43.248 s child CPU), and all **57 checks** pass in the
normal gate set. One foreground `make gate` passes, exit 0,
**579.4/600 s**, no cancelled steps or cap failures. Inspection, output
and the complete gate table: `docs/notes/m5-t2a-template-round3.md`.
Foreground `make t0` passes, exit 0, **10.7/60 s**, after its permitted
budget-only retry; the pre-commit hook remains enabled.
No promise, acceptance rule, model behaviour, source or golden changes.
The previous requests and reviewer records are preserved below.

## Text review round 2 request (builder-trusted, 2026-10-09)

Full range: `main...M5-T2a`; this repair: `37b77b1d..M5-T2a`.
Round 1's finding F1 is addressed in IR 7.2 and naming.md's "The external
template (M5)": entries are the distinct callee ids of `UNKNOWN_EXTERNAL`
reasons in refused IR records or rejected entries of the checker's answer,
excluding every id with a lifted or refused method record in the same
document. Caller/site metadata is deduplicated and sorted. All inputs
are already available to the emitter; class provenance is unnecessary.
`Template.asm` now requires the same entry on its three identical
no-closure documents; a recorded callee has no entry. The template remains
comments only, outside package imports/roots, with user copies preserved.

N1–N3 are also corrected: `no_oom` excludes a VM-limit allocation's
`OutOfMemoryError`; the emitter's scope includes the template from
M5-T2c; generated imports include the required `AchatesExec` library
modules. N4/N5 remain later text notes as round 1 permits. The E1–E3
verdicts, model behaviours, ownership summaries, promise and goldens
are unchanged; runtime/pipeline implementation remains M5-T2b/T2c.

The unchanged review set passes all **58 checks** with `--deep`, exit 0,
34.776 s wall and 36.142 s child CPU. One foreground `make gate` passes,
exit 0, **564.0/600 s**, with no cancelled steps or cap failures; the
normal M5-T2a set runs there too and passes all 50 checks. Foreground
`make t0` passes, exit 0, 13.2/60 s, after the permitted lower-load retry
of its initial budget-only failure. The inspection
rationale, full review output, gate table and commit checks are in
`docs/notes/m5-t2a-template-round2.md`. Triage should copy the T1 record
to `docs/runs/M5.md` (outside this role's allowlist).

The original round-1 request and reviewer records are preserved below.

## Text review round 1 request (builder-trusted, 2026-10-09)

Diff range: `main...M5-T2a`. The authoritative text is committed at
`ab652ce2`; this continuation records completion and requests its review.
The step-0 rounds below are preserved: round 1's F1/F2 led to the redesign,
and round 2 (`890d80ff`) had no finding against it. The text incorporates
R2-N1–R2-N7. This request is for the builder-trusted text; M5-T2d's
redesigned renderer review/merge remains a separate prerequisite.

### What the change specifies

A lifted platform call can use only an exact E1 row admitted by E3 and
linked by E2. The pinned listing admits 29 rows and blocks the six range
fills at `Arrays.rangeCheck(III)V`, instruction 4 (`new
IllegalArgumentException`); those callers remain `UNKNOWN_EXTERNAL`.
The text defines the existing IR call form and validation, null-before-
range/size checks, precise outcomes, totality arguments for every admitted
row, 29 sealed runtime model names and 34 conformance operations.
Ownership summaries permit the exact equal-path primitive arraycopy using
saved source contents, preserve the other independence checks, give
copyOf a fresh footprint at every length, and propagate model writes into
the statics rule. The emitter owns a comment-only external template that
is excluded from package roots/imports and preserved when a user copy
exists. No promise word or same-behavior rule changes. Runtime/pipeline
implementation and fixture activation belong to M5-T2b/T2c.

### Sections implemented and review scope

- `plan/M5-tasks.md`, "Task 2: the design" (E1–E3), M5-T2a's
  "The builder-trusted text", and decision "M5-T2a redesign".
- PLAN §3 (calls and supported primitive types), §5/§6.3 (JDK modules and
  external template), §6.1/§6.2 (IR and manifests), §7 (summaries, sharing
  and static writes), §8 (pinned runtime semantics), and D2/D7 (sealed
  definitions and compiler substitution).
- `docs/ir-spec.md` 2.6, 3.2/3.3, L19/L34, 7/7.1, new 7.2 (table,
  linking, G, native reasons, remaining Errors, termination, rejected
  rows, template), and new 10d (JDK-call validator rules).
- `docs/ownership.md` 5.1/new 5.2, section 6's statics rule, section 8's
  externals/callees and acceptance closure, and section 10.
- `docs/naming.md`, "JDK models (M5; M5-T2a)", "The external template
  (M5)", "Not defined yet" and generated-package rules: signatures,
  holders/csimp, conformance names, outcomes and template exclusion.

The unchanged promise supplies the context: `assumptions.md` sections 2–5,
`soundness.md` section 5 and `same-behavior.md`. The new text keeps their
vocabulary and outcome comparisons. M5-T1a's constants text is still
pending; whichever text merges second reconciles the shared static-write
obligation, as the plan requires.

### Evidence and acceptance

The redesigned listing was read through git at `a03cb7f2`, program/tests
at `df527746`: format `achates-jdk-closure/2`, 229 lines, SHA-256
`87fdaf1fa598e553944e72d947c8a8782d055d47d84f8859e033755f15c72d42`.
The text audit passed: 29/29 admitted ids, 29 distinct model names,
34 conformance names, six blocked rows and six clone facts. The existing
step-0 set passed all 41 checks, exit 0, 15.050 s wall, 8.015 s child CPU.
Listing facts, specification sources and the R2 mapping are recorded in
`docs/notes/m5-t2a-text.md`.

Acceptance is `make gate`, run once in the foreground: exit 2,
**FAILED, over budget, 604.3/600 s**, with the M3-T4a row also **OVER CAP**
at 61.9 judged CPU s / 60, factor 1.00, throttle `1740/228082ms`.
Every functional check in that set passed; every other completed step was
ok. Cancelled at the budget: quick differential, determinism, M3-T3c and
M2-T1d. M3-D2spike has a zero-time budget row. Goldens, check-roles,
evidence and near-miss quick have no row. This remains a failed gate,
not a passing or budget-only accepted gate.

At the person's instruction, decision "M3-S4" item 5 was applied with
**one isolated foreground** `bash tests/fixtures/review/M3-T4a/run.sh .`:
all checks passed, exit 0, **48.574 CPU s / 60**, 293.400224 s wall;
`nr_throttled` 0 → 0, `throttled_usec` 0 → 0 (`0/0ms`), host load
19.38 → 20.91. CPU was measured with the unchanged gate `cpu_record`
helper (child user + system); no normalization was needed. Since the
set is under cap alone and throttling rose in the gate, the earlier cap
reading is classified as **host contention**, with no finding against
the set and no set/cap/budget change. Full measurements and the method
are in `docs/notes/m5-t2a-cap-reading.md`.

No second gate. The red run stays red; **the operator's merge gate must
run every step and be green**. The person authorizes this text review
request after that classification. No main merge or trusted-code change
was made in this continuation. Foreground T0 and commit verification
are recorded in the cap-reading note; no affected deep run is required
for this text task.

Foreground `make t0` passed, exit 0, 7.3/60 s; the unchanged commit hook
runs T0 again on the final records. `git diff --check` passed.

The original gate's complete reported table follows (unchanged/memoized
sets without rows are not asserted to have rerun):

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.5        -        -
install the achates command                  ok                  3.6    586.6      0.4
achates fixtures lint                        ok                  8.8    572.2      0.8
achates fixtures build                       ok                 39.0    562.9      5.4
achates fixtures list                        ok                  2.7    523.8      1.3
no forbidden keyword in AchatesExec          ok                  0.0    521.0      0.0
mutation runner self-test                    ok                  6.3    520.8      4.0
make check-promise                           ok                  0.0    514.4      0.0
lake build AchatesExec AchatesProof conformance ok                 77.7    593.2     52.6
diff --profile quick, fixtures + generated   OVER BUDGET       106.0    105.4     65.0
determinism check (extract, lean twice, cmp) OVER BUDGET        93.5     93.4     29.8
review fixtures: M3-T3c                      OVER BUDGET        73.0     72.7     25.6
review fixtures: M2-T1d                      OVER BUDGET        36.8     36.5     14.8
gradle build                                 ok                232.3    572.2      1.2
review fixtures: M2-T1a                      ok                 72.7    279.7     32.5     1.00     32.5   620/73629ms
review fixtures: M2-T3b                      ok                 89.5    279.3     45.6     1.00     45.6   790/96497ms
review fixtures: M3-D2spike                  OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T12                      ok                133.7    206.6     24.0     1.00     24.0 1307/170164ms
review fixtures: M3-T4a                      OVER CAP          186.5    280.2     61.9     1.00     61.9 1740/228082ms
review fixtures: M4-T4b                      ok                135.2    172.1     49.7     1.00     49.7 1325/158864ms
build of generated code                      ok                174.6    280.3    100.0
conformance --profile quick                  ok                 17.1    189.4      7.2
coverage rule (achates coverage)             ok                  5.6    521.0      1.6
licenses of the public fixtures (achates licenses check) ok                 10.4    521.0      4.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    319.7  took   7.3  cpu   2.0  factor 1.00
  at    347.1  took   4.6  cpu   2.1  factor 1.07
  at    371.7  took   5.0  cpu   1.9  factor 1.00
  at    396.7  took   4.6  cpu   2.0  factor 1.02
  at    421.3  took   6.8  cpu   2.4  factor 1.22
  at    448.1  took  15.0  cpu   5.0  factor 2.55
  at    483.1  took  10.0  cpu   3.4  factor 1.72
  at    513.1  took   4.6  cpu   1.9  factor 1.00
  at    537.7  took   4.6  cpu   2.0  factor 1.03
  at    562.3  took   7.2  cpu   2.8  factor 1.41
  at    589.5  took  11.7  cpu   5.5  factor 2.81
total                                        FAILED, over budget    604.3    600.0
make: *** [Makefile:21: gate] Error 1
```

The builder-trusted allowlist excludes `docs/runs/`; triage should copy
this T1 table and the isolated reading to `docs/runs/M5.md`.

## Step 0 (reviewer, 2026-10-09): the table of JDK models, E1 to E3, with M5-T2d's listing

*Round 1 (`1fa3c64c`). Round 2 is the section "Step 0, round 2" below.*

**What was read.**
- `plan/M5-tasks.md`: "Task 2: the design", M5-T2d, M5-T2a, M5-T2b, M5-T2c, and the F tasks' file lists.
- `plan/M5.md`: task 2, "Reviewer scope", and "Carried from" M1-plan, M3-D2, M3-T9c and M3-T9d.
- `docs/promise/assumptions.md`: section 1 (activation, entry), section 2 (`clinit_ok`, `no_stack_overflow`, `no_oom`),
  section 3 (the standing conditions) and section 5.
- `docs/ir-spec.md`: section 1, 2.6, L1, L19 (*Linking*), section 7 and 7.1; `docs/naming.md`: the lakefile and the template.
- M5-T2d's branch: the listing `docs/jdk-model-closure.txt` at `07298a28` (200,909 facts, SHA-256 `9563e1e2…`), and at
  `6bc40eb8` the note `docs/notes/m5-jdk-closure.md`, its decision entry and `docs/reviews/M5-T2d.md`, with the blockers it
  reports for `Math` and `Arrays`.
- JVMS 2.9.3, 5.1, 5.3, 5.4.3.2 to 5.4.3.4, 5.4.6, 5.5, and 6.5 (`invokestatic`, `bastore`, `castore`, `sastore`); `javap -c -p`
  of `java.lang.{Math,Integer,Long,System}` and `java.util.Arrays` in the pinned JDK (Temurin 21.0.12.1+1).

There is no text and no code of E2. The attacks are on the design, with the listing as its first measurement. The review of
M5-T2d's program itself is M5-T2d's reviewer step, not this one.

**The property.** A call that E2 links reaches only JDK code that its row's E3 listing shows, and every outcome of that code is
one its model can give: the pinned JDK's value, its exception class, its writes into the arguments (standing condition 2,
"Behaviour"), and never an `Error` other than the two that `no_stack_overflow` and `no_oom` exclude (`assumptions.md` section 5).
E3 admits a row only when that holds, and it is meant to admit the rows that the design measured: the callees of 13 report lines.

**The set:** `tests/fixtures/review/M5-T2a/`. Its README has the table. It holds:
- `tools/Probe2a.java`: a second reading of E3's closure, written from the design text and the JVMS, over the pinned JDK's own
  class files (`jrt:/`), for all 35 rows under three readings (E3 as written, R1, R2; below), each with the shortest chain to
  each kind of blocker; a probe of which classes the pinned JVM has initialized before `main`; and the E2 driver;
- `NarrowFill.asm`, `FakeMath.asm`, `ZBool.asm`, and the generated `ItfAbs`: the E2 probes;
- `Rows.java`: each row at its edges, 518 calls, in three JVMs (interpreted, C1, C2 with HotSpot's intrinsics);
- the pins `expected/probes.txt` and `expected/rows.txt`.

`run.sh` passes: 27 checks, about 10 CPU s. `--deep` adds the comparison with M5-T2d's listing when the tree has it; run by hand
against the listing at `07298a28`, it passes (28). The directory waits for the JDK tasks (the architect's line in `STATUS.md`).
The probes carry no marker: the reason codes are for M5-T2a's text to name.

**The second reading agrees with the listing.** On the eleven rows whose closure is small (`Integer`, `Long`,
`System.arraycopy`), the methods and natives are the listing's, but for `String.intern`, which M5-T2d adds for an `ldc` of a
String (N6). On the 24 others both readings are large: the listing has 157,082 methods, 1,348 natives, 2,841 `Error` allocations
and 12,749 `invokedynamic` instructions for each; this reading stops at its budget after meeting the first blockers.

### Findings

**F1. E3 as written admits none of the rows the design measured, and the blockers are all reached through initializers**
(`tools/Probe2a.java --closure` and `--init`).
- *What E3 admits.* Read as written, with only `System.arraycopy`'s native named:
  - the 24 `Math` and `Arrays` rows are blocked by an `Error`, natives and dynamic sites. The design says that "the table links
    the callees of 13 report lines": `Arrays.copyOf([II)[I` 6, `Math.abs(I)I` 4, `Math.max(II)I` 3. All 13 are in these 24;
  - the ten `Integer` and `Long` rows are blocked by `Class.getPrimitiveClass` and `Class.registerNatives` (and `String.intern`
    in M5-T2d's reading), and `System.arraycopy` by `System.registerNatives`. These eleven can come in only if M5-T2a's text names
    three or four more natives with a reviewed reason, where the design expected one ("`System.arraycopy`'s copy").
- *Where the blockers are.* Every chain runs through a class initializer that the closure can start:
  - `Math.abs(I)I` → the call initializes `Math` → `Math.<clinit>` → `Math.powerOfTwoD(I)D`: `new AssertionError` (the `assert`
    of a constant argument, 512 and −512), and `Float.floatToRawIntBits`, a native;
  - `Arrays.copyOf([II)[I` → `Math.min` initializes `Math` → the same `AssertionError`;
  - `Arrays.fill([II)V` → the call initializes `Arrays` → `Arrays.<clinit>` → `Class.desiredAssertionStatus` →
    `desiredAssertionStatus0`, a native, and on through `ClassLoader.desiredAssertionStatus(String)` and a `Map.get` to the whole
    image;
  - `Integer`, `Long` and `System`: their initializers' natives.

  The rows' own bodies hold none of it: `abs`, `min`, `max`, the bit operations and the two-argument `fill` are one method each;
  `copyOf` is four (itself, `Math.min`, `System.arraycopy`, and `Object.clone` for the same length).
- *The initializers are real, but they are another word's.* On the pinned JVM `System`, `Integer`, `Math` and `Arrays` are
  initialized before `main` under every flag set measured (default, `-Xshare:off -Xint`, the gate's `-XX:TieredStopAtLevel=1`);
  that is the launcher's doing, not a JVMS guarantee. `Long` is not, and a program whose first use of `Long` is `Long.bitCount`
  runs `Long.<clinit>`, with its native, inside the call. So E3 cannot drop initializers by a measurement of start-up. But the
  promise already owns them: `clinit_ok`, listed for every accepted method, holds only when each initializer that the activation
  starts (callees included, JDK code included: section 1, "Activation") completes normally and writes nothing reachable from an
  argument. An initializer that throws, or that never ends, puts the execution outside A, and no model throws an `Error` that
  equals its `ExceptionInInitializerError` (section 5).
- *What the rows give when the initializers are left to `clinit_ok`* (reading **R1**: no initialization edge; the classes that
  would be initialized are printed):
  - 29 rows have closed closures of 1 to 4 methods with no `Error` class, no dynamic site, no `athrow`, no `monitorenter` and no
    static read. Their natives are `System.arraycopy` and `Object.clone` (the array clone of `copyOf`), both the JVM's copy;
  - the six four-argument `fill` rows stay blocked: `Arrays.rangeCheck` builds its exception's message with a `StringBuilder`
    before the `athrow`, and that path reaches `new AssertionError` (`StringUTF16.getChars`), natives and dynamic sites. Leaving
    out the predefined exception constructors (reading **R2**) does not change it: the message is built before the constructor.
- *Why it matters.* Rule 1's closed form was to refuse what a list would take, and it refuses the whole table instead, so the
  milestone's models, M5-T3's conformance and the F tasks' JDK files (`JdkMathAbs`, `JdkMathMinMax`, `JdkArraysFill`,
  `JdkArraysCopyOf`, `JdkArraycopy*`, `JdkInt*`, `JdkLong*`) would all be of dropped rows.
- *What would hold it, closed:*
  1. E3's closure has no initialization edge. Every initializer that a call of a row can start is `clinit_ok`'s. In its place:
     no `getstatic` or `putstatic` in the closure, so no JDK static state reaches a model's outcome (all 29 have none). The
     named natives are `System.arraycopy` and `Object.clone` on an array receiver. This admits 29 rows, the 13 report lines
     among them.
  2. Optionally, for the six four-argument fills: the closure leaves out each instruction from which every path ends in an
     `athrow` (the throwing path, by post-dominance), since D11 compares an exception's class and nothing of its object. The cost,
     for the architect to weigh: an `Error` raised on that path in place of the exception would not be seen. In `rangeCheck` it
     could be an `OutOfMemoryError` or a `StackOverflowError`, which the words exclude, or an `AssertionError` under `-esa`, only if
     the JDK's own string code broke its invariant.
  3. Or keep E3 as written. It admits at most the eleven small rows, with three or four more natives named, and none of the 13
     lines.

**F2. E2 links a call by its callee alone, and eight rows have a narrow parameter** (`NarrowFill.asm`).
- *The rows:* `fill([ZZ)V`, `fill([ZIIZ)V`, `fill([BB)V`, `fill([BIIB)V`, `fill([CC)V`, `fill([CIIC)V`, `fill([SS)V`,
  `fill([SIIS)V`.
- *The probe.* The verifier takes an `int` for a `boolean`, `byte`, `char` or `short` parameter, and nothing narrows it on the way
  in (`docs/ir-spec.md` A1, L19 (d)). `NarrowFill` passes 2, 300, −1 and 70000, and reads element 0 back. The pinned JDK stores
  with `bastore`, `castore` and `sastore`, so element 0 is 0 (`2 & 1`: `false`), 44, 65535 and 4464, interpreted, under C1 and
  under C2 (in the step's scratch runs, `-Xbatch` and 20,000 calls).
- *What E2 says.* "An `invokestatic` links to a model when the method that resolution finds … is a row … and its class is a
  platform class". Nothing about the arguments. L19's link (d) refuses a call whose narrow argument the IR does not show in range,
  but E2 does not say that L19's (a) to (d) still apply to a model's call, and it calls itself "the link test".
- *Why it matters.* Linked as E2 reads, the call gives a model an argument outside its type. A model that takes the `Z` argument
  as "not zero", or keeps a byte of 300, gives `true` and 300 where the JVM gives `false` and 44.
- *What would hold it:* E2 is in addition to L19's link, not in place of it: (a) the instruction is a `Methodref` (every row's
  class is a class; P3), (b) and (c) hold for every row, (d) every narrow argument in range (3.2.3).

### Passes: the design, read as written, refuses or handles the probe

**P1. The rows** (the E1 lines of `--closure`). All 35 are declared in the pinned image, public and static, and each class is
final (`Arrays` too). Resolution reaches a row only through its own class's name: no class of the program can extend a row's
class and inherit the method.

**P2. A class file named `java/lang/Math` on the class path** (`FakeMath.asm`). Its `abs` returns 42. The JVM never loads it
(parent-first delegation, and only the boot loader may define `java.*`, JVMS 5.3): `f(-5)` returns 5. Today's lifter reads the
class as the JDK's: the call is `UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I` with no record of the callee. So under E2 the call
links to the model of what the JVM runs. *A word for the text:* 2.6 says "where a class was read from decides it, never its
name"; say that a class file of the class path whose name is a class of the JDK is the JDK's class, since the JVM never loads it.

**P3. An `InterfaceMethodref` to a row** (generated `ItfAbs`: `invokestatic` of `java/lang/Math.abs(I)I` with the interface bit,
version 52). The JVM throws `IncompatibleClassChangeError` (JVMS 5.4.3.4: the class named is not an interface). E2 names 5.4.3.3,
the resolution of a `Methodref`, so read strictly it finds no method and links nothing. But today's lifter gives the call the
same callee id as a `Methodref` (`java.lang.Math#abs(I)I`), so the kind of the reference is visible only at the instruction.
*A word for the text:* name L19 (a) (F2's repair does).

**P4. `[Z` is not `[B`** (`ZBool.asm`). A `boolean[]` passed where `[B` is declared does not verify, at version 49 (the inference
verifier) or at 50 (the type checker): `VerifyError` for both. So E2's same-type test for `System.arraycopy`, on the IR types of
L1, cannot be fooled into linking a `boolean[]` and a `byte[]`, which the JVM refuses with `ArrayStoreException`.

**P5. The rows at their edges** (`Rows.java`, `expected/rows.txt`). The interpreter, C1 and C2, warmed so that HotSpot's
intrinsics run (N1), give the same 518 lines. For the text and the models:
- every exceptional outcome comes before any write: no row writes part of an array and then throws;
- a `null` array throws `NullPointerException` before any index, range or size check, in every row, so a `check.nonnull` of
  each array operand before the call reproduces the JVM's order. The IR's `[I` holds `null` (section 1), so E2's linked call
  meets it;
- `System.arraycopy` out of range throws `ArrayIndexOutOfBoundsException`, a negative length and an overflowing
  `srcPos + length` included, and two different primitive element types throw `ArrayStoreException`. It copies an overlap as
  `memmove`, both ways;
- a reference `arraycopy` that fails leaves a partial write (`Integer[1, null, null]`): the case E2's six primitive types keep
  out;
- `Arrays.fill(a, from, to, v)` checks `from > to` (`IllegalArgumentException`) before `from < 0` and `to > length`
  (`ArrayIndexOutOfBoundsException`): `(MAX, MIN)` is the first, `(MIN, MAX)` the second;
- `Arrays.copyOf` throws `NegativeArraySizeException` for a negative length, and returns a fresh array for every length, the same
  length (the pinned JDK clones) and 0 included;
- `Integer` and `Long` rotate by the distance modulo 32 and 64, negative distances included, and `numberOfLeadingZeros(0)` is 32
  and 64; `Math.abs(MIN_VALUE)` is `MIN_VALUE`.

**Also tried, not broken.**
- *A subclass route to a row:* every row's class is final (P1).
- *Access:* every row is public, in an exported package of `java.base`.
- *`invokevirtual` or `invokespecial` of a row:* E2 reads `invokestatic` only; the JVM throws `IncompatibleClassChangeError`.
- *A method handle or `invokedynamic` to a row:* refused as today (`INVOKEDYNAMIC`, or no `invokestatic`).
- *`-esa`:* `Math.powerOfTwoD`'s assertion holds for its constant arguments; E3 blocks the row all the same (F1).
- *An argument the model cannot see:* the 35 rows take only `int`, `long` and primitive arrays, so no object of the program
  reaches the JDK's code through them (N5).

### Notes: the promise carries it, or the text should say it

**N1. HotSpot runs intrinsics, not the bytecode the listing reads.** Under C2 the rows' calls ran as intrinsics:
`Integer.bitCount`, `numberOfLeadingZeros`, `numberOfTrailingZeros`, the same three of `Long`, `Math.abs`, `min`, `max`,
`System.arraycopy` and `Object.clone` (run.sh prints the list; it checks the last two). That is the pinned JDK's behaviour, which
standing condition 2 makes the reference, and P5 finds it equal to the bytecode's at the edges. M5-T3's conformance should run its
JVM side compiled as well (as `Rows.java` does), or its cases test only the interpreter.

**N2. The exceptions that the JVM throws run Java code that no listing shows.** `arraycopy`'s `ArrayIndexOutOfBoundsException`, a
`NullPointerException` or `copyOf`'s `NegativeArraySizeException` are built by the JVM, which calls their constructors
(`Throwable.<init>`, `fillInStackTrace`). Their classes are the outcome, and their construction can throw only the words' two
`Error`s. E3's "the exceptions the JVM raises itself … are not `Error`s" holds for the classes. The text should give that as the
reason their construction is outside the closure.

**N3. Which `Error` belongs to which condition.** E3's "a `LinkageError` or a `VirtualMachineError` is standing condition 2's or
3's" is inexact, and must not be read as exempting a listed allocation:
- an initializer's `ExceptionInInitializerError` or `NoClassDefFoundError` is `clinit_ok`'s;
- a failed resolution of a lifted reference is refused by L19's link (P3);
- a `VerifyError` of an analysed class stays inside A (standing condition 1, last bullet);
- `InternalError` and `UnknownError` are standing condition 3's;
- `StackOverflowError` and `OutOfMemoryError` are the words'.

`assumptions.md` section 5 exempts only those two: "a JDK method that can throw an `Error` … other than the
`StackOverflowError` and `OutOfMemoryError` … gets no JDK model". So a `new InternalError` or a `new NoClassDefFoundError` in a
row's closure blocks it (the listing's 2,841 allocations include 575 `InternalError` and 8 `NoClassDefFoundError`; none of R1's 29
closures has any). Two more for the text:
- whether a `new OutOfMemoryError` by JDK code (35 sites in the listing, `ArraysSupport.hugeLength` among them) is "the
  `OutOfMemoryError` that `no_oom` excludes": `no_oom` says "the JVM throws no `OutOfMemoryError`";
- `no_oom`'s "whether an execution throws one depends on the heap's limit" is not always so: `Arrays.copyOf(a, MAX_VALUE)`
  throws one at any heap ("Requested array size exceeds VM limit", `expected/rows.txt`). The word covers it. A case of M5-F1a or
  M5-T3 with that length gets `fail` on the JVM side. A note for the promise's next revision.

**N4. E3's `Error` test sees `new` only.** An `athrow` of an `Error` that the closure did not allocate (read from a field,
returned by a native, caught and thrown again) passes it. None of R1's 29 closures has an `athrow` at all. A closed addition:
no `athrow` in the closure, or each `athrow` throws the object of a `new`, in the same method, of a class that is not an `Error`.

**N5. "Every override in the image" leaves out the program's classes.** The listing is complete only for rows whose arguments
reach no object of the program. All 35 are such. A later row with an object parameter (`Arrays.equals([Ljava/lang/Object;…)`
calls `equals` on the elements) would run the program's code, which no listing of the image shows. E3 should say so, for the day
a decision adds a row.

**N6. Three readings that the design leaves open, where M5-T2d chose.**
- An `ldc` of a String: M5-T2d lists `String.intern` as invoked (JVMS 5.1 says "as if"; HotSpot interns in the VM). It adds a
  native to the ten `Integer` and `Long` closures.
- An `invokevirtual` on an array receiver (`copyOf`'s `[I.clone()`): the only target is the JVM's array clone. If the closure
  expanded every override of `Object.clone` in the image, `copyOf` would be large under R1 too.
- The named natives: "`System.arraycopy`'s copy" alone. `copyOf`'s own body calls `Object.clone`, a native, when the length is
  unchanged.

**N7. For the text, beside the design.**
- *The template.* `docs/naming.md`'s lakefile builds `roots = ["Types", "Consts", "Funs", "Bridge"]`, so a module that no root
  imports is never built. The text should keep `JdkExternal_Template.lean` out of the roots and say who writes it. If it holds
  stubs, it should also say how the forbidden-word check of the five modules treats it.
- *Writes into a constant.* A model's write summary (`fill`'s array, `arraycopy`'s destination) must reach the checker's static
  rules when the array is an extracted constant of task 1: `Arrays.fill(T, 0)` is a `STATIC_ARRAY_WRITE`, as `T[0] = 0` is.
  `Arrays.copyOf(T, n)` returns a fresh array (P5), not one reachable from a static.
- *A `null` operand:* P5's order.

### For the architect (rule 1d)

The redesign that the findings ask for, each a closed rule:
1. **E3's closure has no initialization edge**: what an initializer that a row's call starts does is `clinit_ok`'s. In its place,
   no `getstatic` or `putstatic` in the closure. The named natives are `System.arraycopy` and `Object.clone` on an array. That
   admits 29 rows and the 13 measured report lines (F1, repair 1). Optionally, the throwing path out of the closure for the six
   four-argument fills (repair 2), with its cost.
2. **E2 adds to L19's link (a) to (d)**: a `Methodref`, and narrow arguments in range (F2, P3).

Optional, for the text or the design: N3 (which condition owns which `Error`; `OutOfMemoryError` by JDK code), N4 (`athrow`), N5,
N6 (the three readings), N7. P2 and P5 are words for the text.

The set reruns on the redesigned text: `tools/Probe2a.java` gains the new reading of E3 (R1 is close to repair 1, without the
static-read rule as a verdict), and the pins change only where the design changes.

No gate (step 0; no code). `make t0` in the hook.

## Step 0, round 2 (reviewer, 2026-10-09): the redesign

**What was read.**
- `plan/M5-tasks.md`: "Task 2: the design" as redesigned, with "The redesign", E1 to E3, G, "What G gives", "The promise's sentence",
  "The listing", the range fills, the measurements and the reviewer's question with round 2's part; rule 1; M5-T2d (its step 2 and
  its test list); M5-T2a; M5-T2b, T2c, T3 and the F tasks where they read the form.
- `docs/decisions.md`, "M5-T2a redesign"; the note `docs/notes/m5-t2a-redesign.md` with `GClosure.java`, `g-closure.txt`,
  `calls.txt` and `ids.txt`.
- `docs/promise/assumptions.md`: section 1 (activation, entry, execution, a write from outside), section 2 (`clinit_ok` with its
  whole text, `no_stack_overflow`, `no_oom`), section 3 (the standing conditions), sections 4 and 5; `soundness.md` sections 2, 3.4,
  5 ("Externals") and 7 ("What supports the divergence bullet"); `same-behavior.md` 3.3 and 5.
- `docs/ir-spec.md`: 3.2.3, L1 and L12 (types at a join), L19 (*Linking*, (a) to (d)), L22, L30.
- JVMS 4.4 (constant pool tags), 5.4.3.1, 5.4.3.3, 5.4.4 (with nestmates), 5.5, 6.5 (`ldc`, `ldc_w`, `ldc2_w`, `wide`, `goto_w`,
  `invokestatic`, `invokevirtual`, `newarray`, `checkcast`, the array instructions); JLS 10.7. `javap -c -p` of `java.lang.Long`'s
  initializer and of `com.sun.tools.javac.tree.TreeInfo.firstFlag`.

**The property.** As in round 1, with the redesign's three questions: a call that E2 links reaches only JDK code that its listing
shows (or the initializers that `clinit_ok` owns), and each outcome of that code on an execution inside A is one its model can give,
never an `Error`; no instruction of G has an outcome that depends on more than its operands and the primitive arrays they reach,
but through a word; no execution inside A on which leaving the initializers to `clinit_ok` lets a model differ from the JVM; and E3's
reading of section 5 changes no word.

**The set,** brought to the redesign (`tests/fixtures/review/M5-T2a/`; its README has the table):
- `tools/Probe2a.java --g` reads E3 as it now is, as a second reading written from the design text and the JVMS: the pinned JDK's
  class files read by the tool's own parser, not by ASM (raw instructions, constants by their constant pool tag), resolution by
  JVMS 5.4.3.3 and 5.4.4, the closure by `invokestatic` alone, each method's verdict and the first instruction outside G by ordinal
  and offset, and the classes that declare the resolved methods as the ones initialized (JVMS 5.5). It compares the 35 rows with the
  note's `g-closure.txt`. The readings of the first form (E3 as written, R1, R2) are gone; round 1's pins are in `1fa3c64c`.
- `--plant`: eight planted closures, one per clause or reading that the round asks about, each read by G and run on the pinned JVM,
  and one method of the image run on the JVM.
- `--g-image` (`run.sh --deep`): G over every static method of the image, compared with the note's `GClosure.java` over
  `java.base`'s.
- `--init`, `--e2`, `Rows.java`: round 1's, unchanged.

The pins moved only where the design moved: the first part of `expected/probes.txt` (G in place of the first form's readings) and the
plants, which are new; the initialization lines, the E2 lines, the extract lines and `expected/rows.txt` are byte for byte round
1's. `run.sh` passes: 41 checks, about 9 CPU s; `--deep` passes: 45 checks, about 19 CPU s.

### Findings

None against the redesign. Nothing that a call which passes E2 runs, inside A, gives an outcome that its model cannot give, and E3
admits no method that throws an `Error` inside A. The notes below are words that M5-T2a's text, or M5-T2d's program and its tests,
must get right; none changes a verdict of E1's 35 rows on the pinned JDK.

### Passes

**R2-P1. G read twice gives the note's 35 verdicts** (`--g`, `--g-image`).
- G admits 29 rows: every row but the six range fills. The closures are 1 to 3 methods; `copyOf` is itself, `Math.min(II)I` and
  `System.arraycopy`, with the clone on its own array type; the two `Long` rows that count zeros call `Integer`'s.
- The six `fill([TIIT)V` are blocked at `Arrays.rangeCheck(III)V`, instruction 4 (offset 5): `new java/lang/IllegalArgumentException`.
- The note's `g-closure.txt` reads all 35 rows alike: the verdict, the methods of the closure, the first instruction outside G and
  the classes initialized.
- Beside E1: G admits `Integer.hashCode(I)I`, `Integer.sum(II)I` and `Boolean.hashCode(Z)I`, as the note's section 4 says.
- Over the image (`--deep`), G admits 2,125 of 31,661 static methods. Over the 12,796 static methods of `java.base`, this raw reading
  and `GClosure.java` give the same verdict for all but one, `sun.nio.cs.SingleByte#initC2B([C[C[C[C)V` (R2-N1), and for all of them
  when the `wide` forms are read as their instructions.
- In the image, no static method has an `ldc` of a dynamic constant of type `I` or `J`, none has an `invokestatic` of a
  `Methodref` to an interface, and no admitted closure goes through a private method of a nestmate: R2-N2 to R2-N4 change no
  verdict today.

**R2-P2. G's instructions: no `Error` inside A, and no outcome beyond the operands but through a word.** Read instruction by
instruction from JVMS 6.5 ("Linking exceptions", "Run-time exceptions"):
- the constants, locals, stack, `int` and `long` arithmetic, branches and returns read nothing but their operands; `idiv`, `irem`,
  `ldiv` and `lrem` throw `ArithmeticException`, and a return can throw `IllegalMonitorStateException` only after a monitor, which G
  does not have;
- the array instructions read the arrays their operands are, and throw `NullPointerException` and `ArrayIndexOutOfBoundsException`;
  `checkcast` to a primitive array type loads no class and throws `ClassCastException`; `newarray` and the clone throw
  `NegativeArraySizeException` and `OutOfMemoryError` (`no_oom`);
- `invokestatic`: its resolution and access are the render's, on the pinned image (standing condition 2, "Behaviour", for another
  JDK); its class initialization is `clinit_ok`'s (R2-P3); a deep recursion is `no_stack_overflow`'s;
- any instruction can meet `InternalError` or `UnknownError` (JVMS 6.3): standing condition 3.

The one reading that would let an instruction depend on more is R2-N2's.

**R2-P3. Leaving the initializers to `clinit_ok` lets no model differ inside A** (plant `Boom`, `--init`).
- `clinit_ok` holds only when each initialization that the activation starts or waits for completes normally, or the class is
  initialized, or the activation's own thread is initializing it; its text names a class that is erroneous before the activation as
  a case where it fails; and no such initializer writes what an argument reaches.
- G reads no static, so a completed initializer changes nothing that a row reads; one that throws, or a class left erroneous, is
  outside A. The plant `Boom` shows the shape: G admits a call of a method whose class's initializer divides by zero (the
  initialization is no edge), and the JVM throws `ExceptionInInitializerError`, then `NoClassDefFoundError`, which no model equals.
- The rows' classes and their superclasses (`Number`, `Object`) have initializers that run no code of the program and write only
  their own statics. `System`, `Integer`, `Math` and `Arrays` are initialized before `main`; `Long` is initialized inside a first call
  (round 1's `--init`, unchanged), and its initializer is three instructions (`ldc_w "long"`, `Class.getPrimitiveClass`, `putstatic`).
- *Tried, not broken:* making `Long` erroneous on the pinned JVM before a call of a `Long` row, so that the row throws
  `NoClassDefFoundError`.
  - By a stack overflow: a thread with a 512 KiB stack measured its recursion limit, then recursed to depths at and above it and
    called `Long.bitCount` there, from frames of 24 sizes 16 bytes apart (scratch `build/rv2a2/pz`). Under `-Xint` (910 calls) and
    C1-only (1,557 calls), each call that reached `Long.bitCount` and overflowed did so before `Long`'s initialization started (no
    "Initializing" line), and the first call with a little more stack ran the initializer to its end. Under the default flags, the
    first call that reached `Long.bitCount` ran the initializer to its end.
  - By a full heap (`-Xmx16m`): the first call threw `OutOfMemoryError` (`no_oom`'s), and the second returned 2, so `Long` was not
    left erroneous.

**R2-P4. E3's reading of section 5 changes no word.**
- The sentence ("a JDK method that can throw an `Error` on the pinned JDK, other than the `StackOverflowError` and
  `OutOfMemoryError` that `no_stack_overflow` and `no_oom` exclude, gets no JDK model") is in section 5, "How the tests meet the
  words". It is not a word's "Holds when". No word's text is touched: `clinit_ok` keeps "the initializer's own `Error`",
  `no_oom` and `no_stack_overflow` their errors, and standing condition 3 `InternalError` and `UnknownError`.
- Read over every execution on the pinned JDK, the sentence admits no Java method at all. Every method can meet `InternalError`
  (standing condition 3, JVMS 6.3). So "can throw" must be read relative to A, or to the method's own code, as decision
  "M5-T2a redesign" (item 4) proposes for the next revision. Read over A, the sentence's own exception for `StackOverflowError` and
  `OutOfMemoryError` is redundant, not contradicted.
- Its purpose holds: a JVM-side `Error` equals no model outcome, since no model throws one.
- On E1 the two readings differ only where an initializer fails: a `Long` row could throw `NoClassDefFoundError` if `Long` were
  erroneous. R2-P3's tries could not make it so on the pinned JVM, and `clinit_ok` owns it either way.

  Nothing goes under "Needs a human".

**R2-P5. E2 with L19's (a) to (d) answers F2 and P3.**
- `NarrowFill`'s arguments are constants out of their types' ranges (2 for `Z`, 300 for `B`, −1 for `C`, 70000 for `S`). No case
  of 3.2.3 makes them in range, so (d) links none of the calls.
- `ItfAbs`'s `InterfaceMethodref` fails (a).
- A caller that merges a `boolean[]` and a `byte[]` and passes the merge to `System.arraycopy` cannot pass E2's one-type rule:
  L12 types the merge of two array types as `java/lang/Object` ("another reference", L22, L30), and its use is refused.
- P1, P2, P4 and P5 of round 1 are unchanged.

### Notes: the text should say it, or M5-T2d's program and tests should hold it

**R2-N1. The `wide` forms, `goto_w`, and an instruction's "index"** (plant `Wide`; `SingleByte.initC2B`; `--deep`).
- G's list names "`iload`, … their short forms, and `iinc`", `goto`, and `ldc`, `ldc_w` and `ldc2_w`. It does not name `wide`
  (JVMS 6.5 lists it as an instruction of its own, which modifies the next) or `goto_w`.
- Read as written, `wide istore`, `wide iload` and `wide iinc` are outside G. A reader by ASM never sees them: ASM gives `istore`,
  `iload` and `iinc` with a larger index, and writes `goto` for `goto_w`.
- The two readings differ on one static method of `java.base` on the pinned image, `sun.nio.cs.SingleByte#initC2B([C[C[C[C)V`: a raw
  reading stops at instruction 55 (offset 96), `wide iinc`, and `GClosure.java` admits it. No row's closure has either form.
- A listing that the gate renders again byte for byte needs one reading. The text should say that the `wide` form of each of G's
  local instructions is that instruction, and whether `goto_w` is `goto`.
- It should also say what a listing's "index" of an instruction is. The note counts instructions from 1 (`rangeCheck`'s
  `new` is instruction 4); its bytecode offset is 5.

**R2-N2. "`ldc` … of an `int` or a `long`" by the constant pool tag** (plant `Condy`).
- An `ldc` of a `CONSTANT_Dynamic` whose descriptor is `I` pushes an `int`. It runs a bootstrap method, which is no `invokestatic`
  edge, so the closure does not hold it.
- The plant's value is a static's: one call gives 11 and 21 in two loaders with the static set apart. Its failure is an `Error`:
  `BootstrapMethodError`.
- "What G gives" (2) says "no … dynamic constant", so the intent is plain. But the clause should name the tags: `CONSTANT_Integer`
  for `ldc` and `ldc_w`, `CONSTANT_Long` for `ldc2_w`.
- M5-T2d's step-2 tests plant "an `ldc` of a String", not this. None is in the image today.

**R2-N3. "Resolves … to a static method that the calling class can access" includes JVMS 5.4.3.3 step 1 and the class's
accessibility** (plants `ItfRef`, `Hidden`).
- An `invokestatic` of a `Methodref` whose class is an interface throws `IncompatibleClassChangeError`. So does one that resolves to
  an instance method.
- One of a public static method of a class that the caller cannot access throws `IllegalAccessError`.
- The note's `GClosure.java` checks neither: its `resolve` walks the class and its superclasses whatever their kind, and it reads the
  member's flags alone. So it would admit both plants, where the JVM throws.
- M5-T2d's test list has an `InterfaceMethodref` and an edge that does not resolve. It should have these two too. Neither is in the
  image today.

**R2-N4. Nestmates** (plant `Nest`).
- JVMS 5.4.4 (Java 11) lets a class call a private static method of a nestmate, as javac 11 writes for an inner class.
- L19 leaves nestmates out for lifted calls, and `GClosure.java` refuses any private method of another class. The design's
  "that the calling class can access" admits them.
- On the image no admitted closure goes through one. A listing compared byte for byte needs one answer. Taking L19's, leaving them
  out, is sound: it only refuses more.

**R2-N5. G gives no bound on loops, and the claim's divergence bullet needs one per row** (plant `Loop`; `TreeInfo.firstFlag`).
- `soundness.md` section 2: `m` diverges if and only if its function returns `div`. A model of a row must give `div` exactly where the
  JDK's code never returns.
- G admits backward jumps ("JDK code may loop: Achates never runs it"). On the pinned image, 255 admitted static methods have a loop.
  One of them never returns on one input: `com.sun.tools.javac.tree.TreeInfo#firstFlag(J)J` with `0L`, which shifts its flag to 0
  after 64 steps and tests it forever. `firstFlag(12L)` returns 4.
- E1's 29 have no loop but the six whole-array fills' `for (i = 0, len = a.length; i < len; i++)`, which ends.
- So no verdict changes. But the text should say, for each admitted row, why it ends on every input (no backward jump, or a loop
  counted up to an array's length), and that its model is total. No test can show it: a timeout is never a pass (`same-behavior.md`
  section 5).

**R2-N6. The clone of a nested array is shallow** (plant `Nested`).
- G's "an array type with one of the six leaves" admits `[[I.clone()` and a `checkcast` to `[[I`. The clone shares its rows with the
  argument (JLS 10.7): writing through it changes the argument, 9.
- "What G gives" (2) and (4) still hold.
- E1 has no nested-array parameter. A later row with one needs its own summary, beside step 0's N5.

**R2-N7. Two readings of the listing's facts.**
- *The closure of a blocked method.* The design's closure is "every method that an `invokestatic` of the closure resolves to",
  including the calls of a method that has an instruction outside G. `GClosure.java` does not follow a method past such an
  instruction. On E1 the two are equal: `rangeCheck` has no `invokestatic`.
- *"The classes it can initialize."* JVMS 5.5 initializes the class that declares the resolved method, after its superclasses
  (`Number` and `Object` for `Integer` and `Long`). `GClosure.java` prints the class that the instruction names. On E1 the two are
  equal.
- A listing compared byte for byte needs one answer for each.

### Also tried, not broken
- *`--patch-module java.base=…` with a `java/lang/Math` of its own.* The JVM then runs another `Math.abs`. Standing condition 2
  ("Behaviour": each external behaves as on the pinned JDK) puts that run outside A, as it does for another JDK. E2's word beside 2.6
  (P2) is about the class path, which the JVM never reads for `java.*`.
- *An `invokestatic` of a row that names another class:* each row's class is final and declares the row, so only the row's own class
  resolves to it (P1).
- *A row reached through `invokevirtual`, `invokespecial`, a method handle or `invokedynamic`:* E2 reads `invokestatic` only.
- *Program code inside a row's closure:* G has no dispatch, no field and no `invokedynamic`, and the image's closures of the 29
  hold no call outside `java.base`.

### For the architect (rule 1d)

No finding. The redesign stands. Next: M5-T2d's step 2 (its listing of G), then the builder-trusted text, which should take
R2-N1 to R2-N3, R2-N5 and R2-N7 as words of E3. R2-N4 and R2-N6 are a sentence each. M5-T2d's step-2 tests should add R2-N2's and
R2-N3's plants, and M5-T2d's reviewer step can reuse `tools/Probe2a.java --g`, `--plant` and `--g-image` as second readings.

No gate (step 0; no code). `make t0` in the hook.

## The text, round 1 (reviewer, 2026-10-09)

*The builder-trusted text at `ab652ce2`, its request `e99d534f`, range `main...M5-T2a`. Round 1 of the text's review; step 0's two
rounds above were rounds of the design.*

**What was read.**
- The request above; `plan/M5-tasks.md`, "Task 2: the design" (E1 to E3, G, "What G gives", "The listing", the range fills), M5-T2a's
  "The builder-trusted text" and rule 3(c), and M5-T2b/T2c where they read the text; decision "M5-T2a redesign".
- The diff `git diff main...M5-T2a -- docs/ir-spec.md docs/ownership.md docs/naming.md`: ir-spec 2.1, 2.6's new word, 3.3's call,
  L19 (the platform case, *What is refused*), 7.1 (`M*`, the platform), the new 7.2 and 10d, and the call rows of 10, 10a and 10c;
  ownership 5.1 (read again), the new 5.2, section 6's `statics`, section 8's `externals`, `callees` and "Callees", section 10's row;
  naming.md's runtime header, "JDK models (M5; M5-T2a)", "The external template (M5)", "Not defined yet", "The package" and, unchanged,
  "What the emitter does not do", "Names that cannot clash" and the lakefile.
- The listing at `a03cb7f2` (`docs/jdk-model-closure.txt`, 229 lines, SHA-256 `87fdaf1f…`, as the text cites it), and main's listing
  (format 1, `894d2e83…`), which the text does not read.
- `docs/promise/assumptions.md` sections 1 (activation, analysed classes), 2 (`clinit_ok`, `no_oom`), 3 (standing conditions 1 to 3),
  5 and 6; `soundness.md` section 5 ("Callees", "Externals"); PLAN section 7 (the reason codes: "`UNKNOWN_EXTERNAL:<method>` (also
  emits a template entry)") and section 5's module list.
- JVMS 5.3 and `jdk.internal.loader.BuiltinClassLoader`'s order (a package of a named module goes to that module's loader), the pinned
  `java.util.Arrays`, `Math`, `Integer`, `Long` and `System` (as the text's rules read them, not to write the second reading), and the
  CLI: `achates extract`, `check` and `lean --help` (what each takes).

**The property.** A call that E2 links gets a model whose outcome on every execution inside A is the pinned JDK's: its value, its
exception class (null tests before ranges and sizes), and its writes, which the summary of 5.2 covers, with the equal-path copy of
`System.arraycopy` reading a saved source; a fresh `copyOf` result shares nothing. The text's tables are E3's verdicts. Nothing that
the text asks of a trusted component needs more than that component's input, and the template cannot change an accepted model. No
promise word, comparison or golden changes.

**The set** (`tests/fixtures/review/M5-T2a/`; its README has the table), grown by:
- `tools/Text2a.java`: a second reading of the text's rules for the 29 admitted rows, written from the text alone (naming.md's
  "Behaviour on the pinned JDK", 7.2's order of exceptions and writes, 5.2's summaries and its equal-path copy by a saved source value;
  the scalars bit by bit, the arrays on value lists), against direct typed calls of the rows on 276,848 cases: edge and seeded random
  values, `arraycopy` on two arrays and on one array as both source and destination, every position and length at the edges of arrays
  of 0 to 5 elements and of `int`, nulls, the six element types; the arguments after each call and `copyOf`'s freshness are compared
  too. Three JVMs: interpreted, C1, and C2 that compiles only the typed calling methods (`-XX:CompileCommand=compileonly`), whose
  `-XX:+PrintIntrinsics` shows `System.arraycopy`, `Object.clone`, `Math.abs`, `min`, `max` and the six bit counts as intrinsics.
  `--plants`: nine wrong readings of the text (abs saturating; a rotation distance not masked; `numberOfLeadingZeros(0)` 31; an in-place
  copy without the saved source; the range test in 32-bit sums; a zero length that validates no position; `copyOf` returning its
  argument at equal length; `copyOf`'s negative length tested before null; `fill` leaving the last element): each disagrees on its line.
- run.sh's audit: naming.md's JDK table and ir-spec 7.2's dropped rows against G's reading (`Probe2a --g`).
- `Template.asm`, with `tools/Words2a.java` to write its classes: F1 below.
- `JavaPkg.asm` (`--deep`): N4 below.
- `reads` gains `docs/naming.md` and `docs/ir-spec.md`. `scripts/gate.sh --prove-reads M5-T2a` in a copy with only what it declares
  gives the same 49 ok and the one F1 failure as the checkout.

Pins: `expected/probes.txt` gains F1's 19 lines at its end, every earlier line unchanged; `expected/text.txt` is new; `rows.txt` is
unchanged. `run.sh`: **FAILED, 1 FAIL (F1), 49 ok of 50**, about 23 CPU s (24.1 s wall at a 1-minute load of 18.7); `--deep`: 1 FAIL
(F1), 57 ok of 58, about 35 CPU s. Every step-0 check still passes.

### Findings

**F1. The template's entries are for "platform callees", which no input of the emitter decides** (`Template.asm`).
- *The text.* 7.2: "The trusted emitter writes `JdkExternal_Template.lean` with an entry per distinct platform callee that has no
  model for a call, including blocked E1 rows, unlisted methods and calls failing E2 … There is no entry for an analysed callee refused
  by the checker: that is a program callee, not a platform external." naming.md: "Each distinct unknown platform callee has its exact
  JVM id/descriptor …". 2.6: a platform class is a class of the JDK or one that the lifter read from the pinned Kotlin standard library,
  and "where a class was read from decides it, never its name".
- *What the emitter has.* The IR document and the checker's answer for it (naming.md, "What the emitter does not do"); `achates lean`
  takes the document and its manifest (`--help`). No class path.
- *The probe.* `review/UseKt.f(I)I` calls `kotlin.ranges.RangesKt___RangesKt.coerceAtLeast(II)I`, extracted with the entry `f` and no
  `--closure` on three class paths:
  - with the pinned kotlin-stdlib jar (the CLI's own, which the lifter takes as the pinned library): a platform callee, so the text asks
    for an entry;
  - the caller alone: the callee is in no class, so no platform callee and no entry;
  - with a user's class of that name: an analysed class (with `--closure` the lifter lifts it), so no entry.

  The three documents are one document, byte for byte (SHA-256 `d0c08dbb…`): a refused `f` with
  `UNKNOWN_EXTERNAL:kotlin.ranges.RangesKt___RangesKt#coerceAtLeast(II)I` at 2, no other record and no `classes`. Their manifests are
  one too, since a manifest is a function of the document's bytes. So no emitter and no `achates lean` can write the template that the
  text asks for: the same input needs an entry in one case and none in the two others.
- *Why it matters.* The template is outside the promise and changes no model, so no claim is wrong. But it is the trusted emitter's
  output, and M5-T2c must build it from this text. As written it can be built only by a rule that the text does not give: by the
  callee's name, which 2.6 forbids, or from the class path, which the emitter does not get. The same holds outside Kotlin: an analysed
  callee outside the run set (a run without `--closure`, a callee that is no entry) has no record either, and the text's "no entry for
  an analysed callee" names only the checker's refusals. M5-T2c's reviewer would have no rule to judge the template by.
- *What would hold it* (for the builder to choose and word):
  - a rule over the document alone, as PLAN section 7 has it ("`UNKNOWN_EXTERNAL:<method>` (also emits a template entry)"): an entry per
    distinct callee id of an `UNKNOWN_EXTERNAL` reason that has no record in the document, whatever its class, without calling it a
    platform callee. The record test still leaves out the checker's refusals and the lifter's refused or unlinked analysed callees,
    which have records;
  - or give the template to the step that reads the class path, or record in the document which callees are platform callees (a new
    member, under section 0's version rule).
- *The check.* run.sh fails while the three documents are one and either sentence above is in the text. It passes by itself when the
  documents differ or the two sentences are gone; the next round then judges the new rule against `Template.asm`.

### Passes: what was tried and did not break the text

**R3-P1. The models' rules are the pinned JDK's** (`tools/Text2a.java`).
- All 40 lines agree on every case, and the three JVMs give one output.
- Among them: `abs(MIN) = MIN` at both widths; zero counts 32 and 64; rotations by the distance's low bits, negative distances and
  `MIN_VALUE` included; `arraycopy`'s null tests before every range test, both nulls included; its ranges in mathematical integers at
  `MAX_VALUE` and `MAX_VALUE - 1` (no 32-bit sum); a zero length that still validates both positions; `fill` of an empty array;
  `copyOf`'s null before its negative length, and a fresh result at equal length and at zero.
- Every exception comes before any write. 5.2's summaries hold on every case: two-array `arraycopy` leaves its source unchanged,
  `copyOf` its argument, and `fill` writes only its array.
- The equal-path copy by a saved source value equals the JVM on every overlap: both directions and equal positions, for all six types.
- The plants show the comparison sees each rule that it reads.

**R3-P2. The text's tables are E3's verdicts.**
- naming.md's table has exactly the 29 rows that G admits, 29 distinct models and 34 distinct operations, and no range fill. 7.2's six
  dropped descriptors are the six that G blocks (run.sh's audit, over `Probe2a --g`).
- Read once against the listing at `a03cb7f2` (`git show`; it is not in this tree, so it cannot be a declared input of the set), the
  table "The committed verdicts" holds row group by row group: the eight groups, `class-flags=0x0031` with `method-flags=0x0009`
  (`0x0109` for `arraycopy`), `copyOf`'s `Math.min`, `System.arraycopy` and its clone at instruction 6, the `Long` zero counts' `Integer`
  rows, `rangeCheck`'s first outside instruction 4 (`new java/lang/IllegalArgumentException`), and every set of initialization classes.

**R3-P3. The IR's call and its checks.**
- *Order.* The arguments' own statements (a division's `check.divisor`, an element read's `check.index`) come from earlier instructions,
  so they precede the call's `check.nonnull`s, as the JVM evaluates the arguments before `invokestatic`.
- *The checks.* With a `check.nonnull` of each array argument at the call, every row's null outcome comes first (R3-P1, P5). V-JDK-2's
  "no intervening assignment" covers an argument that a later argument's expression reassigns (L3 stores the old entry first).
- *Typing.* E2's one-type rule reads types that come from descriptors and `newarray` codes, exact for primitive arrays: a merge of two
  array types is `java/lang/Object` (L12) and is refused, and a `boolean[]` cannot pass for a `[B` (P4).
- *The narrow `fill` argument.* `Java.toBool`, `toByte`, `toShort` and `toChar` of an in-range `int` store what `bastore`, `castore` and
  `sastore` store; out of range, E2's (d) links nothing (`NarrowFill`, F2 of step 0).

**R3-P4. Ownership 5.2.**
- *Equal paths.* The exception applies only when the two bindings have one path. An index local assigned between the two loads makes
  the binding stale (section 4, event 1): `AMBIGUOUS_PATH`, not an equal path.
- *Other paths.* Two one-dimensional operands of one primitive type cannot be prefixes of each other. So any other pair is
  disjoint or "may overlap without being equal", and the latter is `ALIAS_ARGS` as before.
- *Values.* Under the value semantics of the runtime (D4) a copy through a saved source is the JVM's `memmove` (R3-P1).
- *A wrapper.* A wrapper keeps 5.1's test: `cp(a, a)` of a lifted `cp(s, d)` that copies is `ALIAS_ARGS`, which is conservative.

**R3-P5. `externals` with the closure's E1 helpers.**
- Listing `Math.min(II)I` and `System.arraycopy` for a `copyOf` caller, and the `Integer` count for `Long`'s, reads soundness.md
  section 5's "the externals that the activation calls" over the whole activation, JDK code included.
- That is also how standing condition 2 ("Behaviour") reads the methods the activation calls.
- The clone and the initializers have no model and no entry, as round 2 read them (R2-P3).

**R3-P6. Nothing the review rules reject.**
- No file of `docs/promise/` is in the diff, no `assumes` word is new, and no golden changed.
- V-CALL-2's larger set of targets makes no earlier valid document invalid. The m2-calls example's refused `Math.abs` keeps its meaning.
- 2.6's `java.*` word agrees with today's lifter and the JVM (P2, `FakeMath`).
- A `java.*` class that the image lacks stops today's lifter (its link check: `SecurityException`), so it is a tool failure, not a claim (N4).

### Notes: for the same edit, or for a later text

- **N1. One execution, two readings of `no_oom`.**
  - 7.2: "`OutOfMemoryError`, including a requested length over the VM's array-size limit at any heap size, is `no_oom`'s".
  - naming.md, `copyOf`: "it is outside `no_oom`, not a modeled exception or a passing JVM conformance row".
  - Read as "the word does not cover it", the second contradicts the first, and `no_oom` ("The JVM throws no `OutOfMemoryError` during
    the activation") covers it. Say it once, the first way.
- **N2. "What the emitter does not do" still says the emitter writes no template.** naming.md has "nor `JdkExternal_Template.lean`
  (none in M1)", where 7.2 now has the emitter write it.
- **N3. D7's import sentence.**
  - naming.md has "A generated module imports `AchatesExec` and the modules of its own package, nothing else (D7)", unchanged.
  - Beside it, `Funs` now also imports `AchatesExec.Jdk.<Class>`, which `AchatesExec.lean` does not import.
  - Say "the modules of the `AchatesExec` library".
- **N4. 2.6's word holds for more than `java.*`** (`JavaPkg.asm`, `--deep`).
  - *The reason is wider than the word.* The application loader sends any class of a package of a boot-layer named module to that
    module's loader, and never searches the class path for it. So `java -cp` gives `NoClassDefFoundError` for `jdk.internal.misc.Foo`,
    `sun.misc.Foo` and `javax.crypto.Foo`, none of which the image has, and for `java.lang.Foo` as well.
  - *A fresh loader differs.* A fresh `URLClassLoader` refuses only `java.lang.Foo` (`SecurityException`) and runs the other three.
  - *Today's lifter.* It lifts those three and their callers, and the checker accepts them.
  - *Why it is only a note.* Under the application loader such an execution breaks standing condition 1 ("the JVM runs the bytes that
    Achates read"). So the claim says nothing about it: it is vacuous, not wrong. It is older than the diff, and the E1 rows are all
    `java.*`.
  - *For a later text.* The word could name every package of a module of the boot layer.
- **N5. `hazards` shows no narrow write by a model.**
  - `Arrays.fill([BB)V` and an `arraycopy` of `[B`, `[S`, `[C` or `[Z` write narrow elements with no `elem` in the IR, so
    `narrow-array` is not set.
  - The flags are information (D14) and no part of the claim. A sentence in section 8 would keep `achates scan`'s reading honest.

### For the builder

F1. The template's entry rule must be a function of what its writer reads; PLAN section 7's "also emits a template entry" is one such
rule. N1 to N3 are wording in the same files, and N4 and N5 can wait for a later text. Nothing else in the text needs to change for
this round: E2, the IR form, 7.2's E3 and verdicts, 10d, the models' behaviour, 5.2 and the manifest rules pass.

No gate (a reviewer's round; the set's runs are above). `make t0` in the hook.

## The text, round 2 (reviewer, 2026-10-09)

*The repair `ebc6e1ce` of round 1's F1, with N1 to N3, on the text of `ab652ce2`; range `main...M5-T2a`, repair `37b77b1d..ebc6e1ce`.
Round 2 of the text's review.*

**What was read.**
- The round-2 request above and the builder's note `docs/notes/m5-t2a-template-round2.md`.
- The repair's diff: ir-spec 7.2 (L19's sentence on the template and "The external template"), naming.md ("The external template
  (M5)", the fixpoint-check import sentence, the package table's `Funs` row, D7's import sentence, "What the emitter does not do",
  `copyOf`'s `no_oom` sentence).
- Read again for the rule's inputs: ir-spec 2.1, 2.2 (what an id may hold), 2.4, 7 (the reason record, V-RSN-1's replacement, the
  `UNKNOWN_EXTERNAL` row and the spelling of `detail`) and 7.1; ownership.md section 7's `UNKNOWN_EXTERNAL` row, "What the checker
  does not report" and section 8's "Callees" (the checker's own `UNKNOWN_EXTERNAL`, "the same code and spelling as the lifter's").
- `plan/M5-tasks.md`'s template lines (the task-2 design and M5-T2a's brief) and PLAN section 7's reason list.
- What the emitter gets: `achates lean --help` and `achates check --help`; the documents and manifests that today's `extract` and
  `check` write for the probes below.

**The property.** As in round 1, and for the template: its entries and every line of an entry are a function of what the trusted
emitter reads (the IR document and the checker's answer), and the text's sentences about the entries agree with its rule on every
document, so that M5-T2c's builder can write it and M5-T2c's reviewer can judge it. The template still changes no model.

**The set** (`tests/fixtures/review/M5-T2a/`), grown by:
- `tools/Template2a.py`: a second reading of the new rule, written from 7.2 and naming.md: `D` the ids of `methods`, `U` the
  `detail`s of `UNKNOWN_EXTERNAL` in refused records and in rejected manifest entries, one entry per id of `U` not in `D`, its sites
  deduplicated and sorted by caller (UTF-8), `at`, `line` (absent first). For each document it prints the entries, the ids of `U` that
  are in `D`, an entry that is V-RSN-1's replaced form of a recorded id, and a checker's detail that keeps a control character.
- `Receiver.asm` (F2) and `Recorded.asm` (F3), whose classes `tools/Words2a.java` writes; `Words2a --kinds` asks the JVM whether each
  world's `review/Ext.g(I)I` is static.
- run.sh: the rule on `Template.asm`'s six documents (three class paths, with and without `--closure`), on `Receiver.asm`'s two
  worlds and on `Recorded.asm`, each document checked by `achates check` (once per distinct content); R4-P1, and the F2 and F3 checks.
- Pins: `expected/probes.txt` gains 44 lines at its end; every earlier line, `rows.txt` and `text.txt` are unchanged.
- Runs: `run.sh` **FAILED, 2 FAIL (F2, F3), 55 ok of 57**, 29.4 CPU s, 21.7 s wall at a 1-minute load of 1.5; `--deep` 2 FAIL, 63 ok
  of 65, 40.7 CPU s, 31.3 s wall. `scripts/gate.sh --prove-reads M5-T2a` gives the same 55 ok and the same two failures: `reads` is
  unchanged (the rule's inputs come from `cli`; the texts from `docs/naming.md` and `docs/ir-spec.md`).
- Power, by hand: four planted wrong readings of the rule in a copy of `Template2a.py` (`D` the lifted records only; `U` without the
  manifest; sites not deduplicated; entries without the `D` test) each change the printed lines (13, 4, 8 and 4 lines). The F2 and
  F3 checks' text conditions were run on planted copies of the two files: naming.md with a sentence on the receiver clears F2's alone;
  naming.md without the `model signature` line clears F2's alone; naming.md with "after the replacement of IR 7 (U+FFFD)" clears
  F3's alone; ir-spec 7 without `UNKNOWN_EXTERNAL` in the replacement sentence clears F3's alone.

### Findings

**F2. An entry's model signature needs to know whether the callee has a receiver, which no input of the emitter says**
(`Receiver.asm`).
- *The text.* naming.md fixes the entry's form with the example `-- model signature: JInt -> JInt -> JResult JInt` for
  `java.lang.Integer#sum(II)I`, and "Where a refused descriptor has no model type, print its JVM descriptor and say that the signature
  needs a user representation; never invent a Lean type". 7.2: the rule "uses no class path". An entry's callee has no record (that
  is the rule), and an `UNKNOWN_EXTERNAL` detail is an id of 2.2: class, name, descriptor.
- *The probe.* One caller `review.UseExt#f(Lreview/Ext;I)I`, extracted with no `--closure`, in two worlds: in one `review.Ext#g(I)I`
  is static (`nop; iload_1; invokestatic`), in the other it is an instance method (`aload_0; iload_1; invokevirtual`). The two
  documents are one, byte for byte (`f0f187d0…`: `f` refused, `UNKNOWN_EXTERNAL:review.Ext#g(I)I` at 2, nothing else), and so are
  their manifests. The rule gives both the same entry. On the JVM `g` is static in the first world and needs its receiver in the
  second (`f(null, 7)` and `f(new Ext(), 7)` return 7).
- *So.* The signature from the descriptor, `JInt -> JResult JInt`, is the model's in one world and lacks the receiver in the other,
  and nothing the emitter reads tells them apart. The common case is the platform's: every instance call of a JDK class
  (`java.lang.String#length()I` would print `JResult JInt`). A constructor's id (`<init>`) shows itself by its name, but the text does
  not say what its signature is either.
- *Not new.* The example and the sentence are unchanged since `ab652ce2`; round 1 should have reported them with F1, which is the same
  kind of gap (an entry's content that the emitter's input does not decide).
- *What would hold it* (for the builder to choose and word): say that the signature line is the descriptor's types only and does not
  show a receiver, which the document does not record; or drop the signature line; or record the call's kind in the document (a new
  member, under section 0's version rule). Say what a constructor's entry shows.
- *The check.* run.sh fails while the two worlds give one document and naming.md's form has a `model signature` line with no word on
  a receiver or a static callee in the template sections. It passes by itself when either changes; the next round judges the words.

**F3. A detail spells a control character as U+FFFD and a record's id does not, and the rule compares them as they are**
(`Recorded.asm`).
- *The text.* 7.2: entries are the ids of `U` "absent from `D`"; "An id with a lifted or refused method record gets no entry,
  including a callee refused by the checker or an unlinked call to a recorded callee". naming.md: "a recorded callee gets none, even if
  refused or unlinked", "An unknown callee outside the run set gets an entry too", and "Each selected id has its exact JVM
  id/descriptor". But IR 7 (V-RSN-1) replaces every control character of a `detail` by U+FFFD, `UNKNOWN_EXTERNAL`'s callee id
  included, while 2.2 lets an id hold U+0080 to U+009F.
- *The probes* (one class path, `--closure`; the documents are today's lifter's, the manifests today's checker's):
  - `review.Nel#f(I)I` calls `review.Nel#g<U+0085>(I)I`, which is synchronized: `g<U+0085>` has a refused record (MONITOR) and `f`
    has `UNKNOWN_EXTERNAL:review.Nel#g<U+FFFD>(I)I`. That id is not in `D`, so the rule gives an entry for a recorded, refused callee,
    under an id that names no method. The text says it gets none.
  - `review.Nel#k(I)I` calls `review.Gone#m<U+0085>(I)I` and `review.Gone#m<U+0086>(I)I` (no such class): both details are
    `review.Gone#m<U+FFFD>(I)I`. Two callees get one entry, whose id is neither's ("exact JVM id").
  - `review.Nel3#f(I)I` calls the refused `review.Nel3#h<U+FFFD>(I)I` (U+FFFD itself is a legal name) and `review.Nel3#h<U+0085>(I)I`,
    which the class does not have: both details are `review.Nel3#h<U+FFFD>(I)I`, which is in `D`, so the callee that has no record
    gets no entry. The text says it gets one.
  - `review.Nel2#f([I)V` calls the lifted `review.Nel2#g<U+0085>([I)V`, which the checker rejects (`ALIAS_ARGS`): the checker writes
    `UNKNOWN_EXTERNAL:review.Nel2#g<U+0085>([I)V` as the id is, in `D`, no entry. So of two recorded callees of one name shape, one gets
    an entry and the other none, by which component wrote the reason.
- *So.* For these documents the rule and the text's sentences about it give different templates, and M5-T2c's reviewer could not
  say which one the emitter owes. Narrow (a name with a C1 control character or U+FFFD), but it is the rule's own claim that fails.
- *What would hold it:* say how a detail meets `D` (for example, compare each id of `D` after V-RSN-1's replacement, and say which
  entry, if any, a replaced id that matches a record and an absent callee at once gets), and that an entry prints the detail as
  written, which can differ from the JVM id by U+FFFD; or stop replacing U+0080 to U+009F in an `UNKNOWN_EXTERNAL` detail (IR 7 and
  the lifter), and make the checker's spelling the lifter's (see N8).
- *The check.* run.sh fails while the rule gives an entry for the replaced form of a recorded id, the template sections name neither
  U+FFFD nor the replacement, and IR 7 still applies the replacement to `UNKNOWN_EXTERNAL`. It passes by itself when any of the three
  changes; the next round judges the words against `Recorded.asm`'s pinned lines.

### Passes: what was tried and did not break the text

**R4-P1. F1 is answered: the rule is a function of the document and the manifest.**
- `U`, `D`, the sites and their order are read from the two inputs alone; the probes needed no class path to judge them.
- `Template.asm`: the five documents with no record of the callee (the three class paths without `--closure`; the pinned stdlib and no
  class with it) are one document, and the rule gives each the one entry that 7.2 names (`coerceAtLeast`, from `f` at 2). With
  `--closure` and the user's class, `achates check` accepts both methods and the rule gives no entry, as 7.2 says.
- The checker's own `UNKNOWN_EXTERNAL` names a lifted callee (section 8, "Callees"), so it is always in `D` but for F3's spelling; its
  copies of a refused record's reasons are duplicates of the IR's, which the dedup rule absorbs (the plants show both matter).
- An inherited callee: `invokevirtual review/Q.m()I` resolved to `review.P#m()I` gives the detail `review.P#m()I`, the record's id, so
  no false entry; an `invokestatic` through a subclass (`B.s`, declared in `A`) has no record and its detail names `B`, so it gets an
  entry, consistently (probed by hand, not filed: no disagreement).

**R4-P2. N1 to N3 are fixed.** `copyOf`'s sentence now says `no_oom` excludes the VM-limit execution, as 7.2 does; "What the emitter
does not do" gives the emitter the template from M5-T2c; D7's sentence, the fixpoint check's and the `Funs` row name the modules of
the `AchatesExec` library.

**R4-P3. Nothing the review rules reject.** No file of `docs/promise/` is in the diff, no `assumes` word is new, no golden or fixture
changed in the repair, and every round-1 and step-0 check of the set passes (R3-P1, R3-P2 and the rest, unchanged pins).

### Notes: for the same edit, or for a later text

- **N6. The plan's words and the text's set now differ.** `plan/M5-tasks.md` (the task-2 design and M5-T2a's brief) gives the template
  "every other platform callee", and PLAN section 7 has "`UNKNOWN_EXTERNAL:<method>` (also emits a template entry)". The text's set is
  neither: it takes callees that are no platform's (a missing class, an analysed callee outside the run set) and leaves out recorded
  callees' `UNKNOWN_EXTERNAL`. That is F1's repair, and a sound one; a line in `docs/decisions.md` would say that the text replaces the
  plan's words.
- **N7. "A user copy" is not defined.** `achates lean` writes into `--out` without clearing it, so a template that an earlier run
  wrote is an existing file at the next run; the text does not say how the emitter tells it from a user's copy. Read as "any existing
  file", a re-run after the program changed keeps the old entries. A sentence would settle it.
- **N8. The checker's `UNKNOWN_EXTERNAL` keeps a control character** (`Recorded.asm`, `Nel2`): ownership.md section 8 says "the same
  code and spelling as the lifter's", and ir-spec 2.4 says the checker uses the same reason record, whose `detail` has no control
  character (V-RSN-1); today's checker writes `review.Nel2#g<U+0085>([I)V`. Older than the diff; it matters to F3's repair.
- **N9. The form is not all shown.** "`docs/naming.md` fixes the form", but its example has no line for a site and no escape; the form
  of `at`/`line` and of a visible escape is left to M5-T2c. Deterministic either way; one more example line would fix it.

### For the builder

F2 and F3 are both about the template's text, and each needs a sentence or two in 7.2 and naming.md: F2, what the signature line is
when the document cannot say whether the callee has a receiver (and for a constructor); F3, how a `detail` that V-RSN-1 replaced meets
`D` and what id its entry prints. N6 to N9 can go in the same edit or wait. Nothing else needs to change: F1 is answered, and E2, the
IR form, 7.2's E3 and verdicts, 10d, the models' behaviour, 5.2 and the manifest rules pass as in round 1. This is round 2 of three.

No gate (a reviewer's round; the set's runs are above). `make t0` in the hook.

## The text, round 3 (reviewer, 2026-10-09)

*The repair `088f88be` of round 2's F2 and F3, with N6, N7 and N9, on the text of `ebc6e1ce`; range `main...M5-T2a`, repair
`fc4665d4..088f88be`. Round 3 of the text's review, the last of three.*

**What was read.**
- The round-3 request above and the builder's note `docs/notes/m5-t2a-template-round3.md`.
- The repair's diff: ir-spec 7.2's "The external template" (`R`, `D`, `U`, the lossy-key paragraph, the signature paragraph, the
  user copy), naming.md's "The external template (M5)" (selection, sites, escapes, the example block, the form, constructors,
  preservation), decision "M5-T2a: external-template metadata after text review round 2", and the `STATUS.md` Findings line for N8.
- Read again for the rule's inputs: ir-spec 2.2 (what an id may hold: no space, `\` or `"`; U+0080 to U+009F allowed), section 7 (the
  reason record, V-RSN-1's replacement of control characters and unpaired surrogates, V-RSN-2), section 9 rule 3 (an unpaired
  surrogate cannot be written), V-RSN-4; ownership.md section 7 (the checker never sets `at`), "What the checker does not report"
  (refused records' reasons copied with their `detail`, `at` and `line`) and section 8's "Callees" (a JDK call that does not link
  is the checker's `UNKNOWN_EXTERNAL` too); JVMS 4.3.3.
- Every other mention of the template in ir-spec, naming.md and ownership.md (none keeps the old `model signature` form or an
  "exact JVM id").

**The property.** As in round 2: the template's entries and every line of the file are a function of the IR document and the
checker's answer, and the text's sentences about the entries agree with its rule on every document, so that M5-T2c's builder can
write it and M5-T2c's reviewer can judge it; the template stays comments outside every root and import, and changes no model.

**The set** (`tests/fixtures/review/M5-T2a/`), grown by:
- `tools/Form2a.py`: a second reading of the repaired rule and form, from the two texts alone: `R` on the record ids and on the
  details of refused records and rejected manifest entries; one entry per key of `U` not in `D`; sites deduplicated by the original
  caller id, `at` and `line`; keys and callers sorted by UTF-8 bytes before escaping; `\\` and `\u{HEX}` escapes; the header and
  model line read from naming.md's example block. It renders each document's template and prints, beside it, the keys found in `D`
  with the records they match, the checker's raw details with their keys, and the round trip of every printed key and caller.
  `--plant` gives six wrong readings.
- `Escapes.asm`, whose classes `Words2a --write` now also writes (each text `\uXXXX` replaced by that UTF-16 unit): four refused
  callers `a`, `a~`, `a<U+0085>`, `a<U+FFFD>` of one absent callee; absent `u<U+E000>` and `u<U+1F600>`; a descriptor
  `(Lp-/-A;)I`; the constructors `review/Gone5.<init>(I)V` and `java/lang/Object.<init>()V`; `java/lang/String.length()I`.
- run.sh's round-3 block: Form2a on the ten documents of the set (Template.asm's six, Receiver.asm's two, Recorded.asm,
  Escapes.asm, with their manifests from `achates check`), the six plants' line counts, checks R5-P0 to R5-P4, and under `--deep`
  the pinned Lean (4.34.1, from `lean/`) on Escapes.asm's rendered template followed by a definition.
- Pins: `expected/probes.txt` gains 109 lines at its end; every earlier line, `rows.txt` and `text.txt` are unchanged. `reads` is
  unchanged: `scripts/gate.sh --prove-reads M5-T2a` passes with only what it declares (71 checks).
- Runs: `run.sh` **ok, 71 checks**, 33.5 CPU s (31.4 user, 2.1 system), 33.4 s wall at a 1-minute load of 20.6; `--deep` **ok, 80
  checks**, 46.1 CPU s, 55.7 s wall.
- Power: the same run.sh on a scratch root with round 2's `docs/naming.md` and `docs/ir-spec.md` (`fc4665d4`) fails six checks: F2,
  F3, R5-P0, R5-P1, R5-P2's template, and the pin. The six plants move 10 (sorting after escaping), 10 (UTF-16 order and surrogate
  escapes), 3 (sites deduplicated by the replaced caller), 18 (`D` without `R`, round 2's rule), 10 (lower-case, padded hex) and 17
  (a signature line) lines. For the Lean check, by hand: the same template with one `--` removed from the `(Lp-/-A;)I` line gives
  "unterminated comment" (the `/-` of the key opens one) and does not print 7.

### Findings

None. F1 (round 1), F2 and F3 (round 2) are answered by the text; no filed check fails.

### Passes: what was tried and did not break the text

**R5-P0. The example is the form.** naming.md's five-line example, rendered from its own input (`p.C#f(II)I` calls
`java.lang.Integer#sum(II)I` at 2, no line) by the form's rules, is the example block byte for byte.

**R5-P1. F2 is answered.**
- No line infers a signature. Receiver.asm's static and instance worlds, one document and one manifest, now get one template, and it
  is right for both: the model line asks the user for the receiver, which JVMS 4.3.3's descriptor does not show.
- Every printed line of the nine templates has one of the five shapes (header, callee detail, reason, site, model). The tenth
  document, Template.asm with `--closure` and the user's class, has no selected key and no file.
- A constructor keeps `<init>` and its `V`: `review.Gone5#<init>(I)V` (a class that is not there) and `java.lang.Object#<init>()V`.
  The platform's instance call `java.lang.String#length()I` gets the same form and no type.

**R5-P2. F3 is answered: the text's sentences and its rule give one template on Recorded.asm.**
- `Nel.f` → the recorded, refused `g<U+0085>`: its key `g<U+FFFD>` is `R` of the record's id, so no entry ("A recorded callee's key
  gets no entry").
- `Nel.k` → the absent `Gone.m<U+0085>` and `Gone.m<U+0086>`: one entry, `-- callee detail: review.Gone#m\u{FFFD}(I)I`, with sites
  at 1 and 5 ("two absent callees whose details have the same key get one entry"). naming.md uses this very line as its example of a
  replaced name.
- `Nel3.f` → the recorded `h<U+FFFD>` and the absent `h<U+0085>`: no entry ("even when an absent callee shares the key").
- `Nel2.f`: the checker's raw `g<U+0085>` detail (N8) has the key `g<U+FFFD>`, in `D`, so no entry ("independent of whether the
  checker has already applied V-RSN-1's replacement").
- The lifter's replacement of an unpaired surrogate is not in `R`, and need not be: an id with one cannot be written (section 9
  rule 3), so no record and no checker detail holds one, and the lifter's details already carry U+FFFD.

**R5-P3. The form is determined where readings differ** (`Escapes.asm`).
- *Sites.* Four callers of one absent callee give four sites, by original caller id, in UTF-8 order before escaping: `a(`, `a~`,
  `a\u{85}`, `a\u{FFFD}`. Sorting after escaping puts `a~` last; a reading that deduplicated by the replaced caller would merge the
  last two.
- *Keys.* `\u{E000}` sorts before `\u{1F600}` by UTF-8 bytes; UTF-16 order (Java's `String.compareTo`) reverses them. U+1F600
  prints as one scalar, not two surrogate escapes. M5-T2c's Java emitter must sort and escape by code points.
- *Round trip.* Every printed key and caller of the ten documents is printable ASCII and decodes back to its string. Ids hold no
  `\` (2.2), so the doubling is never used, but it keeps the escape reversible.
- *Comments.* A key with both `/-` and `-/` (`review.Gone4#s(Lp-/-A;)I`) stays inside its line comment: under `--deep` Lean reads the
  whole template as comments, and a definition after it elaborates. A line comment runs to LF, which no printed line holds.

**R5-P4. The plants.** Each of the six wrong readings changes the printed lines, so the pins see each rule they read.

**R5-P5. The rest of the repair.**
- *N6.* The decision entry says that the input-derived rule replaces the plan's "every other platform callee" and PLAN section 7's
  generic sentence.
- *N7.* Any existing file at the template path is preserved, a template of an earlier run included, and regeneration needs its
  removal. Determinism holds: a second `achates lean` into the same directory leaves the first run's bytes.
- *N9.* The site line, absent positions and escapes are fixed.
- *N8.* It stays a checker deviation from IR 7 and ownership 8, older than the diff. It is recorded under `STATUS.md` "Findings" for a
  `frontend/own` follow-up, and the rule no longer depends on it (R5-P2).
- *Inputs.* The checker's own `UNKNOWN_EXTERNAL` has no `at` (ownership 7). It names a lifted callee, or, for a JDK call that links
  to no admitted row, that call's id. The rule takes both the same way: the first is in `D`; the second, which a valid document
  cannot hold (V-CALL-2), would get an entry as an absent id.

**R5-P6. Nothing the review rules reject.** No file of `docs/promise/` is in the range, no `assumes` word is new, no golden,
fixture or product code changed; the repair touches only the template's text, a decision entry, the notes and `STATUS.md`. Every
round-1, round-2 and step-0 check of the set passes with unchanged pins.

### Notes: for M5-T2c, or a later text

- **N10. The bytes between lines are not all fixed.** "The four entry lines shown above are the form" fixes each line, but not
  whether entries are separated by a blank line or whether the file ends with LF. The newly-emitted check ("every nonblank line is a
  `--` comment") allows blank lines. Form2a reads no blank line and one LF per line. M5-T2c's reviewer should compare lines, or
  the text should say "no blank line; each line ends with LF".
- **N11. "A package with no selected keys needs no template file"** allows either no file or a header-only file. Both are comments and
  outside the roots. "writes no template file" would make the output one.
- **N12. Wording.** ir-spec 7.2's E2 paragraph still says "The template below records unknown callee ids absent from the document's
  method records". The rule below it is by keys after `R`, and it governs.
- **N13. For M5-T2c's Java emitter** (R5-P3): sort keys and callers by UTF-8 bytes, which is code point order and not
  `String.compareTo`. Escape by code points (`\u{1F600}`). Deduplicate sites by the original caller id. The pins in `probes.txt` are
  the reading to compare with.

### Verdict

**Approved.** The text's three rounds found F1 (round 1), F2 and F3 (round 2), and the text answers each:
- the template's entry rule is a function of the document and the checker's answer;
- its form is fixed line by line;
- its sentences agree with the rule on every document of the set.

E2, the IR call form, 7.2's E3 and verdicts, 10d, the models' behaviour (R3-P1), ownership 5.2 and the manifest rules passed in round
1 and are unchanged. N10 to N13 are notes for M5-T2c's builder and reviewer; N4, N5 and N8 stay where rounds 1 and 2 put them.
M5-T2d remains a merge prerequisite, as the request says.

No gate (a reviewer's round; the set's runs are above). `make t0` in the hook.
