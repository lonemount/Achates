status: approved (confirmation)
diff: main...M5-T1a

## Confirmation after the merge reconciliation (reviewer, 2026-10-09): approved

**Under review.** `978239e3..66a643e2`, five ordinary commits and no merge: `ab9126e1`, `be3ce162` (`STATUS.md`, the builder's
note); `c87b1c97` (`docs/ir-spec.md`, `docs/naming.md`, `docs/ownership.md`, builder-trusted); `ecaaa8c0`, `66a643e2`
(`plan/M5-tasks.md`, architect). No other path changed: no code, golden, fixture verdict, `docs/promise/**` or this file. The
merge base is `07eef605`. The texts took main at `76f18d98`, and main (`5974cc1e` today) has not touched the four files since then.

**The property.** Each reconciled file says what the approved branch text (`978239e3`) says and what main says, with neither
meaning changed. The set still passes, on the branch and on its merge with main.

**Verdict: approved (confirmation).** For each file I took four versions: base B, approved A, main M and HEAD H. I compared H
with the plain three-way merge of A and M over B (`git merge-file --diff3`, conflict markers kept). I also audited H line by line:
- every non-blank line of H that is in neither A nor M;
- every line of A, and every line of M, that H lacks, unless the other side changed that line;
- every base line that one side deleted and H keeps.

Each flagged line was read word for word against what it replaces:

| File | Conflict hunks in a plain merge | H lines in neither A nor M | A lines not in H | M lines not in H | Base lines kept that A deleted |
|---|---|---|---|---|---|
| `docs/ir-spec.md` | 2 | 4 | 4 | 0 | 0 |
| `docs/naming.md` | 2 | 1 | 2 | 0 | 1 |
| `docs/ownership.md` | 1 | 0 | 0 | 0 | 0 |
| `plan/M5-tasks.md` | 4 | 4 | 4 | 0 | 4 |

- **ir-spec.**
  - The constants validator table is renumbered from 10d to 9a: the heading and both references (section 0's M5 paragraph, 2.7's
    last paragraph). Main's JDK table keeps 10d. No other file, and no rule, names the constants table 10d.
  - In 2.1's last bullet, main's wording stands (V-CALL-2's JDK rows; "a JDK target alone adds no class record"). A's narrowing
    of that bullet is restated in 2.7: "For the class-declaration rule above, an object or throwable class that a method names is
    declared in `classes` (2.6); a static constant's holder is named by `constants` instead (2.7)."
  - A's `constants` member bullet moved verbatim from 2.1 to the head of 2.7. It still fixes its own place ("follows `classes`
    when that member exists, otherwise `methods`"), and section 9's member list still names it.
  - Every other line of A and of M is in H, and H equals the plain merge everywhere else.
- **naming.**
  - The module table keeps the base `Consts` row: "empty in M1 (static constants, M5)".
  - Main's module paragraph stands as main wrote it: modules of the `AchatesExec` library, "no theorem, no `decide` or `simp`
    obligation", and the external template.
  - A's two lines are restated together at the head of "Extracted constants": "only `Consts`" carries the `by decide` length
    proof; `Funs`, `Bridge` and `Main` carry no `decide` obligation; no module holds a theorem or `simp` obligation; `Consts` is
    empty before M5 and holds 2.7's scalars and array nodes from M5. The exception, the module list and the contents are A's.
- **ownership.** No line differs from A or M. A's M5 block (`statics` (M5), its five bullets, the `extracted_constants`
  paragraph, "The monitor.") is verbatim and now precedes `monitors`. Main's `statics` paragraph follows it, verbatim ("From M5,
  every external write summary ... Through M4 ..."). Only the order of these paragraphs changed, and no sentence in either refers
  to that order.
- **plan.** Four of A's lines each became the base line plus a line next to it. A word diff shows only the joining words:
  - "task 1's guard, again:";
  - "**M5-T1a**'s step 0, in full: ... its builder-trusted text (the next item) merges after M5-T1-f2";
  - A's `T1-f2` dependency of M5-T1d, now a sentence under the table. Its reason, "D1 reads the names of its reader", is the
    plan's own "Names are bytes";
  - a comment above the base command line for M5-T1a's text. That line's prompt words are the base's; the comment carries round 6
    and "ops/finish M5-T1a after M5-T1-f2's". Both steps are history: the text is approved.

  The items in rule 1's list are in a new order, which means nothing there.

**Where the two texts meet**, read once in the combined files:
- A JDK row whose write summary reaches an argument rooted at S(F) is `STATIC_ARRAY_WRITE` at the call under both texts: main's
  ownership `statics` sentence ("the JDK activation must preserve `STATIC_ARRAY_WRITE`") and A's second bullet.
- A JDK target adds no class record, and a constant holder needs none.
- 9a's V-CST/V-STATIC ids are distinct from 10d's. No heading appears twice in the three files, and the V-RSN-4 rows are unchanged.

**The merge.** `git merge-tree --write-tree HEAD main` exits 0 (tree `5df1116b`). In that tree, the four files, this review and
`tests/fixtures/review/M5-T1a/` have HEAD's blobs.

**The set.**
- On HEAD: `run.sh` is **ok, 165 checks**, 24 s wall at load 4 to 9.
- On a trial merge with main `5974cc1e`: done in place (`git merge --no-commit --no-ff main`, `installDist`, then
  `git merge --abort`; the tree was clean afterwards). `run.sh` is **ok, 165 checks**, and `--deep` is **ok, 168 checks**. On the
  merge, the deep L32 check takes its "the run stops at Rd (M5-T1-f2's CF1)" branch.
- One label changed and no reading did. `tools/Text1.java`'s check now names the validator table "9a (10d until c87b1c97)", since
  10d is now main's JDK section. Pin line 86 of `expected/text1.txt` changed with it, and README line 243 records the renumbering.

**Notes** (no verdict differs, so no fixture):
- **C-N1.** In two places, main's general sentence comes first and the M5 exception sits in the constants section, pointing back to
  it ("the class-declaration rule above", "the generated-module obligation rule above"): ir-spec 2.1's last bullet against 2.7, and
  naming's module paragraph against "Extracted constants". The general sentences do not point forward. A reader of 2.1, or of
  naming's module rules alone, does not see the exception. The specific rule wins, and the readers that act on it (V-CST/V-STATIC,
  the `Consts` emitter) are in the sections that state it. A forward pointer is cheap when M5-T1b or M5-T1c next edits these files.
- **C-N2.** 9a stands before section 10, so its opening words "These extend the earlier rules" now come before the rules they
  extend (sections 10 to 10c). Section 10's "a document is valid when no rule is violated", and the "validator of section 10" that
  naming and ownership cite, cover 9a as they cover 10a to 10d.

No reviewer gate: this is a text confirmation. Foreground `make t0` runs before this commit.

## Builder-trusted text, round 2 (2026-10-09)

Correction range: `0af49c2a..M5-T1a`. T1 now inspects every supported declared static final of D independently of the run's selected methods. T2 takes the reviewer's existing-code alternative: version, name and sharing refusals use the registered cautious `CLINIT_SIDE_EFFECT`, with the M5 validation rule for its read offset stated explicitly. T3 names `Java.ofByte`, `ofShort` and `ofChar`. T4 lists `aaload` and `aastore` for nested arrays. T-N1 to T-N5's definition errors, full null/sharing attribution, `goto_w`, float reasons and reserved-construct wording are explicit. The closed form, promise, fixtures and runtime are unchanged.

Acceptance passed (246.171 s). The required gate ran once and failed only over budget (611.7/600 s), with all completed steps ok; no rerun. The unmodified review set has **143 ok / 4 FAIL**: registration and both Lean elaborations now pass, but its candidate batch and two array readings are hardcoded, it requires four codes despite T2's alternative, and its pin records the rejected output. Bringing that second reading and pin to the corrected text belongs to the reviewer; this request does not claim the set is green. An independent JVM probe checks the fixed batch against the same unchanged AliasPair, NoAliasPair, Baseline and SharedRows programs. The full table, sources, probe and remaining-check evidence are `docs/notes/m5-t1a-text-round2.md`. Spec sections implemented are those of the original request below, plus fixture-format.md 6.1's existing code registry. M5-T1-f2 still merges first. `make t0` passed in 22.0/60 s after a busy-host budget-only cut and foreground completion of the same Gradle work; the commit hook enforces it again.

## Historical builder-trusted text request, round 1 (2026-10-09): after step 0, round 6

Starting at `c21d594f`, after round 6's `64f91b0f` and its correction. This request adds the text of the fifth redesign; all six step-0 rounds below are retained. No merge of main: the branch merges **after M5-T1-f2**, whose CF1 to CF4 it cites. The implementation belongs to M5-T1b/c/d.

Spec implemented: **PLAN 3.1 and 3.3; 4 (D4, D7, D10); 6.1, 6.2 and 6.3; 7; 8; 13**, and `plan/M5-tasks.md`, "Task 1: the design" (fifth redesign, D1 to D5) and "The builder-trusted text". Approved promise sections read, with no change: `assumptions.md` standing conditions 1–3, `clinit_ok`, `extracted_constants`, `unshared(p)`; `same-behavior.md` 3.1 item 4(b); `soundness.md` 6.1 and 7.

- `docs/ir-spec.md` 2.7, 3.1, 4, L38 and 10d: field triples, flat scalar/array records and validation; L19's strict field-read link; initializer grammar; D-only loader and fresh 8 MiB thread; getter by name and descriptor; failures, refusal order and measured JVM option list.
- `docs/ownership.md` 2, 6, 7, 8 and 10: read-only S(F), writes and reference escapes refused, the read-only helper rule and unshared point 2, exact manifest trigger and monitor rule (3).
- `docs/naming.md`, "Extracted constants": rooted injective UTF-8 hex names for every D5 name, one definition per array node, scalar boundary types and kernel decide length proofs; no-constant packages retain their bytes.

R6-N1 is explicit at L38.4: major version 50 at **every minor**, with the choice at 50.0 and the pinned JVM's leniency above it distinguished. R6-N2 is at L38.1: no-nestmate costs 10 of 143 modern JDK table reads, and remains a later widening's coverage information. The assertion-query statement keeps `c21d594f`'s distinction between a spec/API reading and what was measured.

Choices assigned to this text: N = 1024; repeated reflected array identity is refused (`CONSTANT_ALIAS`), null is `NULL_ELEMENTS`, unwriteable names `CONSTANT_NAME`, major 50 `CONSTANT_VERSION`, and grammar/linking/read errors `CLINIT_SIDE_EFFECT` as L38 specifies. The helper guard is conservative about identities the promise does not separately constrain: no reference-static read in its transitive closure, and no write to the static-derived argument. Raw IR statics remain heap slots; only the checked Lean model freezes their values.

Validation: task acceptance **passed, 192.076 s**. The one foreground gate was **FAILED only over budget, 625.1/600 s, exit 2**, all completed steps ok, no CPU-cap failure; generated-code building and `review/M2-T3b` cut, later steps unrun. It counts under AGENTS.md and is not rerun. The full table, N/Lean/memory measurements and actual RuntimeMXBean launcher readings are `docs/notes/m5-t1a-text.md`. `make t0` passed in **10.1/60 s**, after a busy-host budget-only cut, the same Gradle command completed in the foreground, and load settled; role checks passed. The hook enforces t0 again for this commit. No runtime code, goldens, fixture verdicts or promise files changed in this builder step.

Rule 3(c)'s affected fixture/header owners are still those listed in M5-T1a's task: F2a/F2b and the existing static-write, assertion, Kotlin object/companion and reviewer cases, before T1d's dry run. No fixture is activated by marking the **text** done.

Previous step-0 status (for the record): step 0 round 6 done, the last (the operator's, under the person's standing OK): no finding against the fifth redesign (decision "M5-T1a, the operator's sixth round and the fifth redesign": D1 links a getstatic as L19 links a call, D4 refuses a D of major version 50); notes R6-N1 (version 50 is major 50; the JVMS's choice is at 50.0 only) and R6-N2 (the cost of no nestmate on modern javac output) for the text and M5-T1-f1; the builder-trusted text may start, and merges after M5-T1-f2

# Review of M5-T1a: the text for constants

## Step 0 (reviewer, 2026-10-09): the closed form of `CLINIT_SIDE_EFFECT`, D1 to D5

**What was read.**
- `plan/M5-tasks.md`: "Task 1: the design" and M5-T1a.
- `plan/M5.md`: "Reviewer scope", and "Carried from" M3-T9a, M3-T9c and M3-T9d.
- `docs/promise/assumptions.md`: section 1 (the terms, a static field's anchor), `clinit_ok`, `extracted_constants`, `in_range`,
  and section 3 (the standing conditions).
- `docs/ir-spec.md`: L12 (the scratch loader), L32, L38, and section 7's rows for statics.
- `docs/notes/m5-plan.md`, section 2.
- JVMS 2.9.2, 4.5, 4.6, 4.7.2, 5.4.3.2, 5.4.4, 5.5, and 6.5 (`getstatic`, `putstatic`, `multianewarray`).

No text and no code exist yet. The attacks are on the design.

**The property.** When a lifted `getstatic` reads a field F of an analysed class D and D1 to D5 hold, D4's constant is a function of
D's bytes alone, and every execution that satisfies A reads it at F's anchor. The extraction never fails, hangs or differs between
runs or hosts, unless D's bytes say so.

**The set:** `tests/fixtures/review/M5-T1a/`. Its README has the table. It holds:
- 11 probe files: listings and Java;
- 4 generated probes, which the assembler cannot write;
- `tools/Probe5.java`: a second reading of D1 to D3 from the text. It also runs D4 as the text says (a fresh loader whose parent is
  the platform loader, D initialized, F read by reflection, twice), walks D5 by identity, and asks the JVM itself (`f()` in a fresh
  loader);
- the pin `expected/probes.txt`.

`run.sh` passes: 14 checks, 4.6 CPU s alone. `--deep` passes: 15 checks, 10 CPU s. The directory waits for the constants tasks
(the line in `STATUS.md` that the architect wrote). The probes carry no marker: the reason codes are for M5-T1a's text to name.

### Findings: what the form admits wrongly

**F1. N bounds the sum of the counts, and `multianewarray` allocates their product** (`MultiProduct.asm`).
- *What D3 says:* "the sum of those counts over all of D's allocations is at most N … N bounds the extraction's memory, so no
  initializer of the form can run out of memory, whatever the heap".
- *What `multianewarray` allocates:* given counts c1 … ck, it creates c1 + c1·c2 + … + c1·…·ck elements.
- *The three classes.* All are in the form, with constant pushes just before the instruction in its basic block:
  - `MultiWide` (`[[I`, 1000 and 1000; sum 2000) initializes to a constant of 1,001,000 elements;
  - `MultiDeep` (`[[[I`, 2000 three times; sum 6000) throws `OutOfMemoryError` at `-Xmx128m`. In the step's scratch run it threw
    after 43 s at `-Xmx8g`: a host with a larger heap extracts what a smaller one refuses, or spends minutes trying;
  - `MultiTall` (60 dimensions, counts of 2; sum 120) asks for 2^61 − 2 elements, and throws `OutOfMemoryError` at any heap
    (`--deep`).
- *For any N*, MultiTall's shape with N/2 counts of 2 (at most 255 dimensions) exceeds the bound exponentially.
- *Why it matters.* The extraction fails, hangs or differs by host. The value it gives, which N was to keep small, reaches the IR
  record and `Consts.lean` (D5), with the `decide` length bounds that M5-T1a measures at N.
- *What would hold it:*
  - count the elements that each allocation creates (for `multianewarray`, the sum of the products above, computed in exact
    arithmetic), and bound that by N;
  - or refuse `multianewarray`. Counting keeps javac's `new int[3][4]` (`Baseline.java`: sum of counts 7, 15 elements).

**F2. "Its `<clinit>`" is not defined, and below class-file version 51 the JVM runs a `<clinit>()V` whatever its flags**
(`ClinitNotStatic.asm`, and the generated `ClockInit3`).
- *JVMS 2.9.2* requires `ACC_STATIC` of the initializer only from version 51. HotSpot 21 sets the flags of `<clinit>` to static
  below 51. It runs:
  - a public `<clinit>()V` (ClockInit);
  - a private final synchronized one (ClockInit2);
  - one flagged abstract that has code (ClockInit3).

  At 51 and above the same method is a `ClassFormatError` (measured at 51 and 52). A `<clinit>(I)V` is never run below 51, and is
  a `ClassFormatError` from 51. ClockInit2 puts an inert static `<clinit>(I)V`, which is in the form, before the method the JVM runs.
- *The readings.*
  - Read as "the static method `<clinit>()V`" (reading S), or as "the first or the static method named `<clinit>`", each class
    has no initializer in the form's sense, or one that is in the form. So D2 to D5 hold.
  - Each one's real initializer calls `System.nanoTime`: T differs between two fresh loaders, and `extract` twice differs.
  - Read as JVMS 2.9.2 (reading J), the form refuses all three.
- *What would hold it:* say in D3 that the initializer is the method named `<clinit>` with descriptor `()V`, whatever its flags
  below version 51; or apply D3 to every method named `<clinit>`.

**F3. The grammar bounds instructions, not the frame: whether the extraction overflows the stack depends on where the lifter
stands and on the JIT** (generated `BigFrame`).
- *The class.* `<clinit>` is `iconst_1`, `newarray int`, `putstatic`, `return`: in the form. Its Code attribute declares
  `max_locals` 60000 and `max_stack` 50000 (the format allows 65535 each, and the verifier accepts more than the code needs).
- *What the extraction does.* On a thread of a 1 MiB stack:
  - extracted at depth 0;
  - at depth 1000, it throws `StackOverflowError` interpreted (`-Xint`) and extracts compiled (`-Xcomp`).

  In the step's scratch runs, a recursion that the JIT had compiled after a warm-up extracted at depth 1000 by default flags, and
  with 65535 + 65535 slots it overflowed at every depth.
- *Why it matters.* A method's verdict then depends on the lifter's own call depth and on what the JIT has compiled before: one
  class extracted alone, and the same class in a scan of thousands, can differ. That is "differ between runs" with the same bytes.
  The determinism check (extract twice, one input) does not see it.
- *What would hold it:*
  - bound `max_locals` and `max_stack` in D3 (for example to what a straight-line initializer of the grammar can use);
  - or say in D4 that the initialization runs on a fresh thread whose stack holds the largest frame the format allows, at the
    thread's base.

**F4. A field is a name and a descriptor, and D4 says "by reflection"** (`DupNames.asm`).
- *The class.* DupNames declares `T:[I` = {11} and `T:[J` = {22}; its `<clinit>` is in the form. `f()` reads `T:[J`, and the JVM
  returns 22.
- *Reflection by name.* `Class.getDeclaredField("T")` returns the `[I` field, {11}. The text says only "reads each static final
  field of D by reflection", and D5 records "the extracted value of each field". Read by name, the record holds the other field's
  value, of another type: a wrong model, or a document that the validator refuses, depending on M5-T1b's rules.
- *What would hold it:*
  - D4 selects F by name and descriptor: `MethodHandles.Lookup.findStaticGetter(D, name, type)` resolves as `getstatic` does
    (N4), or `getDeclaredFields()` filtered by both;
  - D5's record keys each constant by both, in an order of its own. `getDeclaredFields()` promises no order.
- The same class of mistake is M4-T1c's finding 13 for instance fields.

**F5. D5 walks the elements, not the value: a field that holds `null` passes** (`NullTop.asm`).
- *The text:* "Every element of reference type must be an array of a type D2 allows, never null".
- *Two ways to a null field in the form, with no `aconst_null`:*
  - NullTop has no `<clinit>`, and "D has no `<clinit>`" is in the form, so its `[I` field keeps the default `null`;
  - NullCopy's `<clinit>` copies an unwritten field U into T.
- D1 to D4 hold. D5's walk meets no element, so nothing in the text refuses the constant `null`. The JVM throws
  `NullPointerException` in `f()`, and `same-behavior.md` section 2 gives `null` no model value outside a `T?`.
- `plan/M5.md`'s "Carried from M3-T9d" names a `null` *inside* a constant. This is the constant itself.
- *What would hold it:* D5 walks the value itself as well as its elements, and refuses a `null` value as it refuses a `null` row.

### Passes: the form, read as written, refuses or handles the probe

**P1. Resolution order** (`ResolveOrder.asm`).
- `getstatic RoE.T` resolves to the interface `RoI`'s T, which comes before the superclass `RoD`'s (JVMS 5.4.3.2). So D2 refuses
  it: D is an interface. The JVM reads 2.
- A lifter that looked in the superclass first would extract `RoD`'s {1}. This pins D1's order for M5-T1d.

**P2. Access is part of resolution** (`PrivateRead.asm`).
- A `private` field read from another class of no nest, and a package-private field read from another package: the JVM throws
  `IllegalAccessError`, and reflection with `setAccessible` reads 7 and 8.
- D1's "by JVMS §5.4.3.2" includes the access check of its last paragraph, so there is no F.
- *A word for the text:* name the refusal when resolution fails (no such field, or not accessible, nestmates included), as L32
  does for `getfield` ("is not accessible").

**P3. Dynamic constants** (generated `CondyClock`). An `ldc` of a `CONSTANT_Dynamic` of type `J`, bootstrapped by
`ConstantBootstraps.invoke` on `System.nanoTime`, pushes a `long` that differs per loader. D3's list allows `ldc` of an `int` or
a `long`, and names dynamic constants as outside. The check must be on the constant pool tag, not on the type pushed.

**P4. Superinterfaces' initializers** (`SuperIface.asm`).
- Initializing `SiD` runs `SiI`'s `<clinit>`, which sets a property, because `SiI` has a default method (JVMS 5.5, step 7).
- D2 refuses SiD. D2's clause reads every superinterface, the JDK's too (N3).

**P5. Narrow values** (generated `NarrowConst`). Reflection reads what `getstatic` and `baload` read for out-of-range narrow
values: a `ConstantValue` of 2 and 3 into `Z`, 300 into `B`, −1 into `C`, 70000 into `S`, `putstatic` of 2 into `Z` and of 300
into `B`, and `bastore` of 2 into a `[Z`. The values are 0, 1, 44, 65535, 4464, 0, 44 and 0. So D4's reading by reflection agrees
with the JVM's reads at the narrow types, as standing condition 1 says.

**Also tried, not broken.**
- *Nothing reads JVM state in the form.* It has no call, no `new`, no `ldc` of anything but `int` and `long`, no other class's field
  and no `float` or `double`. So the attacks through system properties, `assert` (`-ea`), class mirrors, identity hash codes,
  strings and boxing caches have no instruction to stand on.
- *Arithmetic.* Every operation of the grammar is defined by the JVMS: `idiv` of `MIN_VALUE` by −1, shifts masked, `lcmp`. An
  exception (division by zero, an index, a negative count, `arraylength` of `null`) fails the initialization, which D4 refuses.
- *JIT effects* (store-to-load forwarding of narrow fields): none in an initializer, which runs once with no backward branch and so
  is interpreted.
- *A cyclic value:* impossible. D2's types nest strictly, and `aastore` checks the element's class.
- *A subclass reference.* `getstatic E.T` where E extends D initializes the declaring class D only (JVMS 6.5), so E's own
  `<clinit>` does not run.
- *Another class's mutable static* (`plan/M5.md`, "Carried from M3-T9c"): D3 refuses any field of another class, which is the safe
  reading.
- *A class of the tool's own class path.* D4 names M4-T2a's loader, whose parent is the platform loader, so no class of the
  tool's own class path (ASM, Jackson) can stand in for D.

### Notes: the promise carries it, or it costs coverage only

**N1. `ACC_FINAL` makes a static field write-once only from class-file version 53** (`ResetV52.asm`).
- At version 52, a static `reset()` of D replaces T after initialization (1, then 99). At 53 it throws `IllegalAccessError`.
- A lifted `reset()` is refused (`MUTABLE_STATIC`). Code outside the activation that calls it before the entry breaks part 1 of
  `extracted_constants`, so the promise holds, as it does for a write of T's elements by outside code at any version.
- But D2 reads `ACC_FINAL` as if it meant "written by `<clinit>` alone". D3 could close the case at no cost: no method of D other
  than `<clinit>` has a `putstatic` of D's fields (a scan of D's own bytes). Otherwise the text should say what `ACC_FINAL` gives
  below 53.

**N2. D5's walk must go by identity** (`SharedRows.java`, javac).
- The value is 41 arrays and 81 elements, and 2^40 leaves as a tree. An array type has up to 255 dimensions, so a few kilobytes of
  straight-line `<clinit>` reach 2^254.
- "Recorded as such or refused" holds only if the walk, the record and `Consts.lean` keep each array once. After F1's repair, that
  bounds them by N.

**N3. D2's superinterfaces include the JDK's.**
- The JDK 21 image has five public `java.*` interfaces with a `<clinit>` and a default method: `java.util.zip.Checksum`,
  `java.lang.foreign.MemorySegment`, `ValueLayout`, `java.net.http.HttpClient$Builder`, and `java.lang.StringTemplate`
  (`java.lang.foreign` and `StringTemplate` are preview APIs in 21).
- A class D that implements one has that interface initialized with it. Its code cannot reach D's fields, so refusing D costs
  coverage only. But D2's check must read the JDK's class files.

**N4. Core reflection loads the type of every declared field** (`MissingType.asm`).
- `getDeclaredField` and `getDeclaredFields` throw `NoClassDefFoundError` when any field's type is on no class path, though the JVM
  reads T. `findStaticGetter` does not (F4).
- A refusal, never a wrong value.

**N5. `wide` is not named** in D3's local loads, stores and `iinc`, so a `<clinit>` with more than 256 local slots is outside.
The text should say so; refusing it is safe.

**N6. The lifter's JVM runs D's bytes.**
- A `-javaagent` in `JAVA_TOOL_OPTIONS` could transform D when the scratch loader defines it, and the value would then not be D's.
- L12 measures the verifier and the absence of initialization at linking. A check that the JVM runs no agent (its input arguments)
  would cover extraction.
- The same holds today for L12's linking answers.

### For the architect (rule 1d)

The redesign that the findings ask for, each a closed rule and no list:
1. **D3, the bound** counts the elements that each allocation creates, products included, against N (F1).
2. **D3, the initializer** is the method named `<clinit>` with descriptor `()V`, flags ignored below version 51, as JVMS 2.9.2
   says (F2).
3. **D3 bounds the frame, or D4 fixes the thread** whose stack holds the largest frame (F3).
4. **D4 selects F by name and descriptor**, and D5 keys its record by both, in an order of its own (F4; N4).
5. **D5 walks the value itself**, and refuses a `null` field (F5); it walks by identity (N2).

Optional: N1 (a scan for `putstatic` outside `<clinit>`, or a sentence), P2 (the code of a failed resolution), N5 and N6.

The set reruns on the redesigned text: `tools/Probe5.java`'s reading follows the new D1 to D5, and the pin changes only where the
text changes.

No gate (step 0; no code). `make t0` in the hook.

## Step 0, round 2 (reviewer, 2026-10-09): the redesigned D1 to D5

**What was read.**
- `plan/M5-tasks.md`: "Task 1: the design" as redesigned, rule 1 (e), and M5-T1a's "Reviewer step 0, round 2".
- `docs/decisions.md`, "M5-T1a, the redesign"; `docs/notes/m5-t1a-redesign.md`, sections 1 to 4 (its program `Form.java` was not
  read or run: it is the architect's own second reading).
- `docs/promise/assumptions.md`, `extracted_constants`; `docs/ir-spec.md`, L12.
- JVMS 4.2.2, 4.4.2, 5.3.5, 5.4.3.2, 5.4.4, 5.5, and 6.5 (`multianewarray`, `putstatic`).

No text and no code exist yet. The attacks are on the redesigned form.

**The property** is round 1's. When a lifted `getstatic` reads a field F of an analysed class D and D1 to D5 hold, D4's constant is
a function of D's bytes alone, and every execution that satisfies A reads it at F's anchor. The extraction never fails, hangs or
differs between runs or hosts, unless D's bytes say so.

**The set:** `tests/fixtures/review/M5-T1a/`, brought to the redesign.
- `tools/Probe5.java` now reads the redesigned D1 to D5:
  - D1 with 5.4.4's nestmate test (a `NestHost` counts only when the host lists the class, in its package);
  - D2's scan for a `putstatic` of F outside every method named `<clinit>`;
  - D3 on every method of the name: `wide` from the code bytes, which ASM hides; negative counts; the elements created, in
    `BigInteger`;
  - D4 on a fresh thread of 8 MiB, by `findStaticGetter` on a private lookup, with a `VirtualMachineError` printed as a failure of
    the tool;
  - D5 from the value itself, and two fields that name one array.

  Each line keeps what the first form would have said beside it (the sum of counts, reading S, the read by name alone, the
  caller's own thread), so the probes still show round 1's findings.
- New probes:
  - four listings, 21 classes: `Counts2.asm`, `Clinits2.asm`, `Writes2.asm`, `Values2.asm`;
  - twelve generated classes: `MaxFrame`, `MhWrite52`, `MhWrite53`, four field names, and two nests;
  - two chain probes (`--chain`), in eight child JVMs.
- `run.sh` passes: 21 checks, 10 CPU s at a host load of 13. `--deep` passes: 22 checks, 12 CPU s.
- The pin:
  - every D1 line (20), every JVM read (20), the narrow values (8) and round 1's four frame lines are unchanged;
  - the D3 to D5 lines speak the redesign's clauses, and a "form:" line gives each class's verdict;
  - of round 1's 18 D4 values, 16 are the same. MultiDeep's D4 is no longer run, since D3 counts 8,004,002,000 elements.
    MissingType's is now `{4}`, read by `findStaticGetter`.

### Round 1's findings under the redesign: each one refused or handled

The second reading agrees with the architect's table ("Task 1: the design", step 0's probes), probe for probe.
- **F1, handled.** D3 counts the elements created: MultiWide 1,001,000, MultiDeep 8,004,002,000, MultiTall 2^61 − 2, Baseline
  29. Each is outside for every N below its count.
- **F2, handled.** ClockInit, ClockInit2 and ClockInit3 are outside (`invokestatic`): every method named `<clinit>` is read.
- **F3, handled for the frame.** BigFrame and MaxFrame (65,535 + 65,535 slots) are extracted on the fresh 8 MiB thread, with the
  caller 0 or 1,000 frames deep, interpreted and compiled. On the caller's own 1 MiB thread, MaxFrame overflows at both depths.
  F6 below is the path to the frame.
- **F4, handled.** DupNames reads `{22}`, the `[J` field; MissingType reads `{4}`.
- **F5, handled.** NullTop and NullCopy are refused at D5: the value itself is `null`.
- **N1, closed.** Reset52 and Reset53 are outside by D2's scan.
- **P1 to P5 hold.**
  - RoE is outside at D2 (an interface).
  - PrC and PkC are refused at D1 (not accessible).
  - CondyClock is outside, by the constant's tag.
  - SiD is outside at D2.
  - The narrow values are unchanged.

### Finding F6. The fresh thread holds D's frame, not the JVM's path to it: D's supertypes come from the class path

(The generated `DeepIface` and `DeepSuper`, `tools/Probe5.java --chain`.)

*What the text says (D4):*
- "Its stack size is set to 8 MiB, which holds the largest frame the class-file format allows ... above the JVM's own path to
  the initializer";
- "So the outcome depends neither on the lifter's own depth nor on what its JIT has compiled";
- a `VirtualMachineError` "comes from the lifter's JVM, never from D's bytes";
- "D3 bounds the work".

*What the path holds:*
- Initializing D in a fresh loader first loads D's superclass and superinterfaces. Each load nests inside the load of its
  subtype (JVMS 5.3.5, steps 3 and 4), one nest of the loader's Java frames and the JVM's native frames per level.
- Then the JVM links D. The verifier loads the classes it must compare, with their supertypes, in the same way.
- D2 bounds neither. It reads D's superinterfaces only for a `<clinit>`, and D's methods other than `<clinit>` may name any class.

*The probes.* Both are in the form: D2 and D3 hold, and the initializer is `iconst_1`, `newarray int`, `putstatic`, `return`.
- **DeepIface** implements I0. Each I(k) extends I(k+1), and there are 1,420 of them, none with a `<clinit>`.
- **DeepSuper** has a second method `static C1559 g(C0 x) { return x; }`. Each C(k) extends C(k+1). To check that C0 is assignable
  to C1559, the verifier loads C0 and its 1,559 superclasses.

*Measured on the pinned JVM, on a fresh thread of 8 MiB, with the caller at depth 0.* The limits:

| Chain | interpreted (`-Xint`) | compiled (`-Xcomp`, C2) | C1 only |
|---|---|---|---|
| interfaces | 1,360 extracted, 1,365 overflows | 1,475, 1,480 | 1,350, 1,360 |
| superclasses (the verifier) | 1,490, 1,495 | 1,630, 1,635 | 1,480, 1,490 |

- At 1,420 interfaces and at 1,560 superclasses, the bytes and the flags are the same each time (`-Xbatch`):
  - the first extraction in a JVM overflows (`StackOverflowError`), which D4 calls a failure of the tool;
  - after ten extractions of 600-deep chains in the same JVM, the same class is extracted.
- Without `-Xbatch`, three runs of the warmed-up program gave two extractions and one overflow.
- **So the outcome depends on what the JIT has compiled.** That is F3's pattern on another road: one class extracted alone, and the
  same class in a scan of thousands, differ.
- **The `StackOverflowError` comes from the class path's bytes, not from the lifter's JVM.** The measurement before first use (a
  class with the largest frame) passes and does not see it.

*The work.* The JVM's cost of a deep supertype chain grows faster than linearly. With the loader below, which does not nest, so
nothing overflows (scratch runs, `-Dprobe5.rss=true`, one JVM at a time):

| Interfaces | CPU | Peak RSS |
|---:|---:|---:|
| 1,000 | 0.6 s | 69 MB |
| 2,000 | 1.4 s | 106 MB |
| 4,000 | 6.9 s | 221 MB |

- A 20,000-interface run was at 2.4 GB and 7 CPU minutes when I stopped it. HotSpot keeps each class's transitive interfaces.
- The superclass road costs less: 4,000 took 1.25 s and 150 MB.
- So "D3 bounds the work", and "the extraction's memory is bounded by D's bytes and N", hold for the initializer, not for the
  extraction. The rest is set by the hierarchy that the class path gives D.

*Not D4's alone.* L12 links the reading class and the classes it names, in its scratch loader, on the lifter's own thread. Its
"failure of the tool" for a class it cannot link has the same exposure to depth and to the JIT. I reasoned that from L12's text and
from the same mechanism; I did not run the product on it. It is outside this round's scope: a follow-up id is the architect's
(rule 1 (d); decision "M4-S3", item 6e), for example M5-T1e or M5-T1-f1.

*What would hold it* (closed rules; the architect's choice):
1. **D4's loader never nests one load in another.** Before it defines a class, it defines the class's supertypes that the class
   path holds, deepest first, from an explicit work list (post-order over the names in the class files). The JVM's resolution of a
   superclass or superinterface then finds it loaded. The path to the initializer becomes the JVM's own plus one level, whatever
   the class path.
   - Tried (`--chain … topdown`): DeepIface at 1,420 and DeepSuper at 1,560 are extracted interpreted, on the fresh thread.
   - The measurement before first use then also extracts a class with a deep chain.
2. **The work.**
   - Either bound D's hierarchy: D declares no superinterface. None of the six classes on record in the form has one (`javap`).
     The verifier's road also needs rule 1.
   - Or the text says that the time and memory of loading D's hierarchy are the JVM's, as for L12's linking, and that D3 bounds
     the initializer's.

### Notes: the promise carries it, or it costs coverage only

**R2-N1. D2's scan sees `putstatic` only** (`Writes2.asm`: UnsafeWrite at version 52, UnsafeWrite65 at 65).
- `reset()` of D writes T through `sun.misc.Unsafe` (`staticFieldBase`, `staticFieldOffset`, `putObject`). The JVM reads 1, then 99,
  at both versions. Any class could do the same.
- So "No other class can write F at any version (JVMS §6.5)", and "PLAN §7's 'never written anywhere in the closed world', read
  from D's bytes", say too much.
- The promise carries it, as for round 1's N1. A lifted `reset()` is refused, since it calls code with no model. So only code
  outside the activation writes T: before the entry, where part 1 of `extracted_constants` fails, or as a write from outside,
  where part 3 applies.
- *A word for the text:* the scan gives "no `putstatic` of F outside the initializer"; writes by other means are parts 1 and 3.
- The method-handle road is closed by the JVM at every version (generated MhWrite52 and MhWrite53: an `ldc` of a `REF_putStatic`
  handle of T throws `IllegalAccessError`, "unexpected set of a final field").

**R2-N2. `findStaticGetter` cannot read a field named `<clinit>`** (generated NameClinit).
- JVMS 4.2.2 forbids only `.`, `;`, `[` and `/` in a field name. `getstatic` and `getDeclaredField` read the field (1), and
  `findStaticGetter` throws `NoSuchFieldException`. So "as `getstatic` resolves it" is not exact there.
- The text does not say what D4 does when the read throws. *A word for the text:* a refusal with a code (coverage only).
- `<init>`, a space, a quote, a newline and guillemets are read (NameInit, NameQuote, NameLine). The record's key and
  `Consts.lean` (`docs/naming.md`) must carry such names.

**R2-N3. D5's sentence asks every value to be an array** (`Values2.asm`: ScalarConst, `T:I` = 5 and `U:J` = −3).
- D2 admits the descriptors `Z` to `J`. "The value, and every element of reference type, must be an array of a type D2 allows",
  read as written, refuses a scalar constant.
- *A word for the text:* "a value of reference type".

### Passes: the redesign refuses or handles the probe

- **The exact count** (`Counts2.asm`).
  - Wrap64 (`[[[I`, counts 239,075,442, 110,376 and 699,052) creates 2^64 + 2 elements. In 64-bit arithmetic that is 2.
  - Wrap32 (65,536 and 65,536) creates 4,295,032,832. In 32-bit arithmetic that is 65,536.
  - LdcMax creates 2^31 − 1 (an `ldc` count).

  All three are outside for every N below, and the JVM throws `OutOfMemoryError`. Further:
  - ZeroFirst (0, then 2^31 − 1) creates 0 and ZeroMid (3, 0, 2^31 − 1) creates 3. Both are in, and extracted as the JVM builds
    them.
  - NegAfterZero (0, then −1) is outside, and the JVM throws `NegativeArraySizeException` though the first count is 0.
  - FewerDims (`multianewarray [[[I 2`) creates 8 elements and leaves six `null` rows: refused at D5.
  - FewerFilled (`multianewarray [[I 1`, with rows by `newarray`) creates 4: in.

  These pin M5-F3b's mutants: the product counted as a sum, and a count in fixed-width arithmetic.
- **Every method named `<clinit>`** (`Clinits2.asm`, all at version 49 but the last).
  - AllClinit is outside (coverage only): its inert `<clinit>(I)V` calls the clock, and the JVM never runs it.
  - NoCodeClinit is outside, and the JVM rejects it (`ClassFormatError`): below 51 HotSpot makes every method of the name
    static, so an abstract `<clinit>(I)V` lacks code.
  - ClinitIWrites is in, with `{7}`. Its inert `<clinit>(I)V` writes T, is exempt from D2's scan, and never runs: no `Methodref`
    may name `<clinit>` (JVMS 4.4.2), and core reflection and method handles do not find it.
  - WideLocal is outside (`wide`).
- **The scan** (`Writes2.asm`). InitWrite (`<init>` writes T) and SubWrite (`putstatic` naming a subclass) are outside. In the
  JVM, `reset()` replaces T in both.
- **Nestmates** (generated). NtC reads the private field of a host that lists it: in. NlC names a host that does not list it:
  refused at D1, where the JVM throws `IllegalAccessError`. This pins D1's 5.4.4 reading for M5-T1d.
- **Sharing** (`Values2.asm`). SharedFields (two fields, one array) and SharedRow (two rows, one array) are walked by identity,
  as 1 and 2 arrays. Whether the record keeps or refuses them is still M5-T1a's text's choice.
- **The largest frame** (generated MaxFrame) is extracted on the fresh thread. The JVM's own `f()` on its 1 MiB main thread
  overflows, as the caller's thread does.

**Also tried, not broken.**
- The agent check was read in the text only (the JVM's input arguments include those of `JAVA_TOOL_OPTIONS`). No probe.
- D1's order, access and the constant pool tag are as in round 1.

### For the architect (rule 1d)

1. **D4: the loading and the linking on the fresh thread must not nest as deep as the class path's hierarchy** (F6). For example,
   the loader defines supertypes first, deepest first (tried). The measurement before first use covers a deep chain too.
2. **The claims that D3 bounds the work and the memory, and that a `VirtualMachineError` never comes from D's bytes** (F6): limit
   them to the initializer, or bound D's hierarchy (D declares no superinterface; nothing on record has one).
3. Optional words: R2-N1 (what the scan covers), R2-N2 (a read that throws, and odd names), R2-N3 (a scalar value).
4. Outside this round: L12's linking has F6's exposure (a follow-up id).

Round 3 is the last (PLAN §11.8; `plan/M5-tasks.md`, rule 1 (e)). If it still shows the form admitting something wrongly, task 1's
guard is rejected and `getstatic` stays refused as today. The set reruns on the next version: `tools/Probe5.java`'s reading
follows it, and the pin changes only where the form changes.

No gate (step 0; no code). `make t0` in the hook.

## Step 0, round 3 (reviewer, 2026-10-09): the second redesign, the last round

**What was read.**
- `plan/M5-tasks.md`: "Task 1: the design" as redesigned a second time, rule 1 (e), M5-T1a's "Reviewer step 0, round 3", and
  M5-T1-f1.
- `docs/decisions.md`, "M5-T1a, the second redesign"; `docs/notes/m5-t1a-redesign2.md`, sections 1 to 8, with `jdk.txt`,
  `deepjdk.txt`, `frame.txt`, `chain.txt` and `chain-cost.txt` (its `Form.java` was not read or run: it is the architect's own
  second reading).
- `docs/promise/assumptions.md`: `extracted_constants`; standing condition 1 (the JVM, the analysed classes, the classes the code
  names, the classes that linking loads) and standing condition 2 ("Resolution"). `docs/promise/soundness.md`: section 6 and its
  table 6.1, and section 8.
- `docs/ir-spec.md`: L12, L32, V-CLS-1, section 9, rule 3 (strings). `docs/fixture-format.md`, section 7 (the assembler).
- JVMS 4.2.2, 4.4.7, 4.5, 4.10.1.2, 5.3, 5.4.3.2, 5.5 and 6.5 (`putstatic`).

No text and no code exist yet. The attacks are on the second redesign.

**The property** is round 1's. When a lifted `getstatic` reads a field F of an analysed class D and D1 to D5 hold, D4's constant is
a function of D's bytes alone, and every execution that satisfies A reads it at F's anchor. The extraction never fails, hangs or
differs between runs or hosts, unless D's bytes say so.

**The set:** `tests/fixtures/review/M5-T1a/`, brought to the second redesign.
- `tools/Probe5.java` now reads it:
  - D2: D declares no superinterface;
  - D4: a loader that holds D alone. Its parent is the platform loader. Asked for another name, it records the name and gives
    what the platform loader gives, or nothing. A line lists the names it was asked for, up to the read. A read that throws is a
    refusal. The first redesign's loader, over the probe's classes, runs once more as a contrast, printed only where it differs;
  - D5: a value of a primitive type is a scalar constant.

  D1's line now also says when D declares two fields that ASM reads as one name and descriptor. Another line prints the bytes of
  any name, in the reader's or D's class file, that is not the modified UTF-8 its decoded string encodes to.
- New probes:
  - two listings: `Loader3.asm` (7 classes and 5 helpers) and `Scalars3.asm` (3);
  - nine generated classes: `OvlTwin`, `OvlCtl`, `OvlOnly`, `OvlRef` with `OvD`, `Ovl48`, `NameNul`, `NameSurr`, `NamePair`,
    `ScalarCV`;
  - `--env`: four classes in two JVMs, with `tools/Agent5.java`, a Java agent (a driver, no marker);
  - `--l32`, under `--deep` only.
- The chain runs extract D alone first, then over the class path (round 2's loader). They no longer run the tried repair.
- `run.sh` passes: 34 checks, 11.5 CPU s at a host load of 18. `--deep` passes: 37 checks, 14 CPU s.
- The pin moves only where the form moved:
  - every D1, D3 and JVM line of rounds 1 and 2 is unchanged, and so is every D4 value of a class in the form;
  - SiD is outside by its declared superinterface, and D4 D alone refuses it (`NoClassDefFoundError`), so SiI's `<clinit>` no
    longer runs;
  - `ScalarConst` is a scalar, 5. `NameClinit` is refused at D4;
  - `NarrowConst` adds D4's own read of each narrow value: all eight equal `getstatic`'s;
  - new lines give the names that each loader was asked for, and the contrasts.

### Rounds 1 and 2 under the second redesign: each one refused or handled

The second reading agrees with the architect's table ("Task 1: the design", step 0's probes), and with section 6 of the note.
- **F1 to F5, N1 and P1 to P5:** as round 2 recorded them. The lines are unchanged.
- **F6, handled.** DeepIface (1,420) and DeepSuper (1,560) are refused at D4 D alone (`NoClassDefFoundError`), interpreted,
  as a first extraction under `-Xbatch`, and after ten extractions over the class path. DeepIface is also outside at D2. The
  contrast over the class path, in the same JVMs, still overflows on the first extraction and extracts after the warm-up: the
  probe has kept its power.
- **R2-N1:** `UnsafeWrite` and `UnsafeWrite65` are in, `{1}`. The text takes the words that D2 now has.
- **R2-N2, handled.** `NameClinit` is refused at D4: the read throws.
- **R2-N3, handled.** `ScalarConst` is a scalar constant, 5.
- **The loader, on every earlier probe.** Each class of rounds 1 and 2 that is in the form asks the loader for
  `java.lang.Object` and nothing else, and gives the same outcome D alone as over its own classes.

### Finding F7. A field's name is the class file's bytes, and below version 48 one string has two encodings

(The generated `OvlTwin` and `OvlRef`, `tools/Probe5.java`: the assembler cannot write the bytes.)

*What the text says:*
- "F is a triple. A field is its declaring class, its name and its descriptor";
- D1: "Resolve it by JVMS §5.4.3.2 over the run's class path (the lifter's index)";
- D4: "F is read by JVM reflection as `getstatic` resolves it in D: by its name and its descriptor (`findStaticGetter`)".

*What the pinned JVM does.*
- JVMS 4.4.7 writes `A` as the byte 41. The bytes c1 81 (or e0 81 81) are an overlong form of the same character.
- HotSpot refuses a class file that holds one from version 48: `ClassFormatError`, "Illegal UTF8 string in constant pool"
  (measured at 48, 49, 50, 52, 53 and 65).
- From version 45 to 47 it loads the class and keeps the bytes. Its symbols, its field lookup and its check for duplicate fields
  compare bytes (measured at 45, 46 and 47, with both forms).
- ASM, core reflection and `findStaticGetter` all see the decoded string `"A"`.

*The probes.* Both are in the form: D2 and D3 hold, and each initializer stores constants by `newarray` and `putstatic`.
- **OvlTwin** (version 47) declares `T:[I` twice:
  - `A` in plain bytes, set to {1};
  - `A` in the overlong form, set to {2};
  - `f()` reads the overlong one.

  HotSpot loads two distinct fields. ASM reads two fields `A:[I`, and no rule of D1 to D5 tells them apart. D4's
  `findStaticGetter(D, "A", int[].class)` reads the plain one, `{1}`, in both fresh loaders. **Form: IN for N >= 2, extracted
  `[I{1}`; the JVM's `f()` returns 2.**
- **OvlRef** (version 47) reads `OvD.A` through the overlong name. OvD is an ordinary class at version 65 that declares the plain
  `A` = {1}.
  - Over the decoded names, D1 resolves the reference to `OvD.A`, and D2 to D5 hold: **IN, extracted `[I{1}`**.
  - **The JVM throws `NoSuchFieldError`** ("Class review.OvD does not have member field 'int[] A'").
- The controls:
  - `OvlCtl` (`f()` reads the plain field) is `{1}`, and the JVM agrees;
  - `OvlOnly` (only the overlong field) is refused at D4: the read throws `NoSuchFieldException`, so R2-N2's rule holds it;
  - `Ovl48` (OvlTwin at version 48) is refused: `ClassFormatError`.

*Why it is a finding, and neither a note nor coverage.*
- **A wrong value, inside A.**
  - Nothing outside the activation writes anything. Every class is the bytes that Achates read on its class path, and the JVM is
    the pinned one.
  - `extracted_constants`, part 1, makes the constant "the value read by reflection after f's class was initialized": the value
    of the field that `getstatic` reads, {2} in OvlTwin. D4 read another field.
  - Round 1's F4 (a read by name alone gave the `[I` field's {11} for the `[J` field) is the same mistake on another road, and was
    a finding.
  - For OvlRef, standing condition 2, "Resolution", keeps a reference to a member of an analysed class inside A: "the lifter
    linked it". So an execution in which the model returns 1 and the JVM throws is a counterexample.
- **The trusted base, not the words.** `soundness.md` 6.1 trusts ASM for "reading a class file as the JVM reads it", and it does
  not do so here: it decodes two names the JVM keeps apart. Section 8 calls a counterexample of the trusted base a bug of it,
  not a gap in the words.
- **Not the JVM bullet of standing condition 1, as the design reads it.** A JVM that follows JVMS 4.4.7 and 4.5 to the letter
  would refuse OvlTwin, and HotSpot accepts it below 48 for compatibility.
  - In the same way, below 53 HotSpot lets a method other than `<clinit>` write a final static (JVMS 6.5, `putstatic`).
  - The design closes that leniency by a rule (D2's scan, from round 1's N1), not by "outside A". So it takes the pinned HotSpot
    as the JVM that the claim is about ("The evidence uses the pinned JDK"; D4: "The pinned JVM computes it").
  - A reading in which HotSpot's legacy leniency puts these runs outside A would make F7 a note. It would excuse every such
    leniency in the same way. I do not read the promise so; the person decides (RUNBOOK §6).
- **R2-N2's rule does not catch it.** The read does not throw: it returns another field's value. And D4's words "as `getstatic`
  resolves it in D" are false on the pinned JVM for these classes.

*What would hold it* (closed rules; the architect's choice):
1. **Canonical names.** Refuse the read when a name that D1 to D5 read is not the modified UTF-8 that its decoded string encodes
   to: the class, name and descriptor of the reader's field reference, and the names and descriptors of D's fields. To check,
   re-encode the decoded string and compare the bytes, as `Probe5` does. Then each string has one encoding, and the triple means
   what HotSpot's lookup means.
2. Or **a version floor**: the reader's class and D are of class-file version 48 or later, where HotSpot refuses overlong forms.
3. Either way, refuse a D that declares two fields with one decoded name and descriptor. The IR's class records already forbid
   it for instance fields (V-CLS-1).

*The cost, on record:* none. The 2,692 class files of `build/fixtures` are of versions 49 (6), 52 (72), 61 (15) and 65 (2,599),
and the six initializers in the form are at 65.

*Outside the round: the lifter's other links read names the same way* (`run.sh --deep`, `--l32`).
- `review/Rd` (version 47) has `static int g(Fp)`, which reads `getfield Fp.x:I` through an overlong `x` (c1 b8). `review/Fp`
  (65) declares the plain `x`.
- `bin/achates extract` on `main`'s lifter (L32) lifts `review.Rd#g(Lreview/Fp;)I` with the field place `review.Fp.x`.
- The JVM's `Rd.h()`, which returns `g(new Fp())`, throws `NoSuchFieldError`.
- By standing condition 2 that execution is inside A, and the model returns 1.
- L19's calls link method names the same way: I read that from the text, and did not run it.
- So the repair of item 1 belongs where the lifter reads names from class files, for every link. A follow-up id is the
  architect's (rule 1 (d); decision "M4-S3", item 6e).

### Notes: the text takes their words, or they cost coverage only

**R3-N1. D4's check before first use names three options; others load an agent, or change what "the pinned JDK" gives**
(`--env`, two JVMs).
- **An agent.** `-Xruninstrument:<jar>` loads a Java agent: it is the `-Xrun` form of `-agentlib:instrument=<jar>`. The check
  (an input argument that starts `-javaagent`, `-agentlib` or `-agentpath`) finds none, and `Agent5` rewrites AgentD's
  initializer: **extracted `{5}`, where D's bytes give `{1}`**. A scratch run with `JAVA_TOOL_OPTIONS=-Xruninstrument:<jar>`
  gives the same.
- **What the platform loader gives.** Three probes are refused at D4 in a plain JVM and extracted under the second JVM's options:
  - `-Xbootclasspath/a:<dir>` gives LinkBcp's classes;
  - `--add-modules jdk.incubator.vector` gives LinkVec's. The default boot layer leaves incubator modules out;
  - `--module-path <asm> --add-modules org.objectweb.asm` gives LinkAsm's, the tool's own ASM. The platform loader hands the
    packages of the application loader's modules to that loader. The CLI runs on `-classpath` today (its launch script), so a
    plain run refuses LinkAsm.
- **Why a note.** The check is about the lifter's own JVM and its options, the same for every class, not a class that the form
  admits. Round 1's N6 was this kind, and L12's verifier asks the same JVM. A refusal there costs coverage. An extraction where
  the program's JVM would not link D puts that run outside A (standing condition 1, "The classes that linking loads"). The agent
  is the one road to a wrong value.
- **A word for the text** (a closed list): no input argument starts with `-javaagent`, `-agentlib`, `-agentpath` or `-Xrun`.
  For "the pinned JDK", none starts with `-Xbootclasspath`, `--patch-module`, `--upgrade-module-path`, `--module-path`,
  `--add-modules` or `--limit-modules`, or else `ModuleLayer.boot()` is checked against the default set. And M5-T1d's module
  tests pin LinkAsm's refusal.
- F7 already decides this round, so the reading of R3-N1 does not change the verdict.

**R3-N2. Names that JVMS 4.2.2 allows and the IR's strings cannot carry** (`NameNul`, `NameSurr`, `NamePair`).
- `findStaticGetter` reads `a\u0000b`, `a\ud800b` (an unpaired surrogate) and `a😀b`, and the JVM's `f()` agrees.
- `docs/ir-spec.md` section 9, rule 3: a field with an unpaired surrogate in its name "cannot be written". So the design's
  sentence "the record and `Consts.lean` carry it" cannot hold for NameSurr.
- 2.2's name rule forbids U+0000 to U+0020, which is a choice for the record's own rule.
- Coverage only: the text refuses such a constant, with a code.

**R3-N3. The verifier's questions decide "links alone", not D's initializer** (`Loader3.asm`).
- `OldMerge` (version 49) and `NewMerge` (52) have the same join of two classes of the listing:
  - the inference verifier loads both to merge them: refused at D4 D alone;
  - the split verifier checks both against the frame's `Object` and loads neither: in, `{6}`.
- `OldMergeJdk` (49) merges two JDK classes: in, `{7}`.
- LinkPath and ThrowPath are refused, LinkJdk is in and IfaceJdk is outside, as the note's section 3 measured.
- Coverage only. The probes pin the loader's questions for M5-T1d's module tests.

### Passes

- **Scalars.** `ScalarNone` (no initializer) is 0, `ScalarChar` (−1 stored) 65535, `ScalarBool` (2 stored) `false`, and
  `ScalarCV` (a `ConstantValue` of 7 for a `J`) 7. The JVM's `f()` agrees each time.
- **What the loader is asked for.** Loading, linking, initializing and reading D ask the loader for `java.lang.Object`. The
  verifier also asks for the classes it compares: the JDK's in LinkJdk and OldMergeJdk, the listing's in LinkPath, ThrowPath and
  OldMerge, which are refused. A superinterface is asked for first (IfaceJdk, SiD, DeepIface). No initializer in the form and no
  read asks for anything.
- **D2's clause.** IfaceJdk (`java/io/Serializable`, with no `<clinit>` and no default method) is outside: coverage, which the
  first redesign took.

**Also tried, not broken.**
- *The JDK's part of the path.* I did not measure it again: the note's 9-class chain and 256 KiB stand.
- *State of the whole JVM that outlives a fresh loader* (symbols, adapters, metaspace). Only a `VirtualMachineError` can come
  of it: a failure of the tool, never a verdict. Not probed.
- *The inference verifier's work below version 50* (subroutines) is bounded by D's bytes, and L12 links the reading class with
  the same verifier. Not measured for its worst case.
- *A class in a package of a JDK module* (the note's section 7): not run again. Standing condition 1 carries it.

### For the architect and the person

**Round 3 is the last** (PLAN §11.8; rule 1 (e); decision "M5-T1a, the second redesign", item 10). F7 shows the form admitting
something wrongly. So **task 1's guard is rejected**:
- `getstatic` stays `UNSUPPORTED_INSN:getstatic`, as today;
- the constants tasks (M5-T1b to M5-T1d, M5-F2a, M5-F2b, and their review sets) stop until the architect replans them at M5-S2;
- `ops/finish M5-T1a` stops on this status line, and the person decides (RUNBOOK §6).

What a replanned design would need:
1. **F7:** canonical names (or the version floor) for the names that D1 to D5 read, and the refusal of two fields with one
   decoded name and descriptor. No class on record is below version 49.
2. **The words of the notes:** R3-N1's closed list of options (or the boot layer checked); R3-N2's refusal of names the IR
   cannot write; R3-N3 needs no word.
3. **Outside the round:** the lifter's links by name (L32 measured, L19 read) have F7's road today, on `main`. That needs a
   follow-up id.

The set reruns on any next version. `tools/Probe5.java`'s reading follows it, and the pin changes only where the form changes.

No gate (step 0; no code). `make t0` in the hook.

## Step 0, round 4 (reviewer, 2026-10-09): the third redesign and M5-T1-f2's CF1 to CF3, the last round, which the person allowed

**What was read.**
- `plan/M5-tasks.md`: "Task 1: the design" as redesigned a third time ("Names are bytes"; D4 and D5 with R3-N1 to R3-N3's words),
  rule 1 (e), M5-T1a's "Reviewer step 0, round 4", and M5-T1-f2 (CF1 to CF3). This round is also M5-T1-f2's step 0.
- `docs/decisions.md`, "M5-T1a, the person's fourth round and the third redesign"; `docs/notes/m5-t1a-redesign3.md`, sections
  1 to 8 (its `Names.java` was not run: it is the architect's own second reading).
- `docs/promise/assumptions.md`: `extracted_constants`; standing conditions 1 and 2 ("Resolution"). `docs/promise/soundness.md`
  6.1 (ASM's row).
- `docs/ir-spec.md`: 2.2, 2.6, L19 and L32 (both leave a nestmate out).
- JVMS 4.4.7, 4.7 (Table 4.7-B, and which attributes a JVM must recognize at a class-file version), 4.7.28, 4.7.29 and 5.4.4.
- For scope only, found by `grep` over `frontend/{lift,structure,own,emit,ir}`: `TypeAnalysis.crossCheck`, the one place where
  `main`'s lifter reads an attribute that HotSpot ignores at some versions (the StackMapTable).

No text and no code exist yet. The attacks are on the third redesign and on M5-T1-f2's design.

**The property** is round 1's. When a lifted `getstatic` reads a field F of an analysed class D and D1 to D5 hold, D4's constant is
a function of D's bytes alone, and every execution that satisfies A reads it at F's anchor. For CF1 to CF3, a class file that
the lifter accepts holds names that the lifter and the pinned JVM read alike, at every class-file version.

**The set:** `tests/fixtures/review/M5-T1a/`, brought to the third redesign.
- `tools/Probe5.java` reads it:
  - **the reader's rule first.** CF1 decodes every `CONSTANT_Utf8` entry as ASM's `ClassReader.readUtf` does, step for step,
    encodes the string again by JVMS 4.4.7, and compares the bytes. CF2 looks for two fields, or two methods, with one name and
    descriptor. A line per group of classes names the class files that the rule refuses, and a probe whose reader or D is one of
    them stops before D1 (CF3);
  - **D1** reads the nest attributes as the design's words and ASM read them, at every version. The line gives both class-file
    versions when either is below 55;
  - **D4's closed list** (R3-N1): `Probe5.ARG_LIST`, written from the launchers that the note's section 8 measured and the set's
    own modes. One line for Probe5's own JVM, and an "env form" line per class in each `--env` JVM;
  - **D5's names** (R3-N2): 2.2's rule for each part of D's name and for F's name, and no unpaired surrogate.
- New probes:
  - the generated `NestOld`, `NestOldA`, `NestOldB` and `Nest55` (F8), and `Fm50`, `Fm50F` and `Fm51` with `FmP` and `FmQ`
    (R4-N2);
  - a third `--env` JVM: `-Xbootclasspath/a` from `JAVA_TOOL_OPTIONS`, and `-Djava.system.class.loader=review.Probe5$Sys5` from
    an options file (`-XX:VMOptionsFile`).
- `run.sh` passes: 68 checks, about 10 CPU s at a host load of 3. `--deep` passes: 71 checks, 13.5 CPU s. Under `--deep` the L32
  line passes either way: as `main` lifts it today, or as the run stops at `Rd` once M5-T1-f2 is in.
- **The pin moves only where the form moved.** Ten `form:` lines change: the five overlong probes now stop, and five names are
  refused at D5. The new lines are the group line of CF, D5's names, the env checks, and round 4's group. Every D1 to D4 line
  and every JVM line of rounds 1 to 3 is unchanged.

### Rounds 1 to 3 under the third redesign: each one refused or handled

The second reading agrees with the table in "Task 1: the design" (step 0's probes) and with the note's section 4.
- **F1 to F6, N1, P1 to P5, and R2-N1 to R2-N3:** as round 3 recorded them. The lines are unchanged.
- **F7, handled.** `OvlTwin`, `OvlCtl`, `OvlOnly`, `OvlRef` and `Ovl48` each stop the run before D1. Each fails CF1 on its
  entry `c1 81`, and `OvlTwin`, `OvlCtl` and `Ovl48` also fail CF2 on `A:[I`. The JVM lines (`OvlTwin` 2, `OvlRef`
  `NoSuchFieldError`) keep the probes' power. CF1 and CF2 refuse no other class file of the set: one group line names exactly
  these five.
- **R3-N1, handled.** Probe5's JVM and the plain env JVM pass the closed list. The JVM with `-Xruninstrument`,
  `-Xbootclasspath/a`, `--module-path` and `--add-modules` fails it, so AgentD (`{5}` there) is a failure of the tool, as are
  the other three classes. LinkAsm in a plain run is refused at D4.
- **R3-N2, handled.** `NameNul`, `NameSurr`, `NameInit`, `NameQuote` and `NameLine` are refused at D5. `NamePair` is read,
  `{1}`. `NameClinit` is refused at D4, as before, and its name would refuse it at D5 as well.
- **R3-N3, handled.** `OldMerge` is refused, `NewMerge` gives `{6}` and `OldMergeJdk` `{7}`. LinkJdk is in, LinkPath and
  ThrowPath are refused, and IfaceJdk is outside, all unchanged. One word on version 50 (R4-N2).

### CF1 to CF3 (M5-T1-f2): no finding

- **Can a class file pass CF1 and CF2 and still hold a name that HotSpot and the lifter read apart?** Not as a name. The check
  accepts an entry only when its bytes are the standard encoding of the string ASM decodes from them. The standard encoding is
  one-to-one, so two accepted entries hold one string exactly when they hold the same bytes. Every equality of names that the
  lifter computes is then HotSpot's, whose symbols compare bytes.
  - ASM's decoder checks no continuation byte, and reads any lead byte that is neither `0xxxxxxx` nor `110xxxxx` as the start
    of a three-byte form. The comparison still holds. In a standard encoding each character's first byte tells its length, and
    that is the length ASM reads, so on bytes that CF1 accepts ASM splits the characters as the encoding does. A form that runs
    past the entry's end never equals an encoding.
  - Reflection writes a `String` as the same standard bytes. Round 3 measured that `findStaticGetter` reads `NamePair`,
    `NameNul` and `NameSurr` as `getstatic` does.
  - What HotSpot accepts beyond the standard encoding, CF1 refuses at every version. That is the overlong forms below 48 (round
    3), and any bytes at all in a loader whose classes HotSpot does not check.
- **Is "every `CONSTANT_Utf8` entry" the right reach?** Yes. No string that the JVM compares lies outside the constant pool.
  `SourceDebugExtension` is modified UTF-8 outside it, but no step of linking and no rule reads it. CF2 is HotSpot's own check
  at load, made by the lifter. Other duplicates (an interface or a `Code` attribute twice) are HotSpot's `ClassFormatError`,
  which L12 and D4 meet first. That last point is from reading, not run.
- **Does the run stop wherever the lifter parses?** L12's scratch loader and D4's loader define only bytes that the index has
  parsed. A class that the program's JVM finds elsewhere falls under standing condition 1.
- **Its cost.** The architect's counts (none refused of 283,990) were not run again.
- So **M5-T1-f2 goes on** (rule 1 (e): "whatever it finds in task 1's form"). One sentence of its section is too broad (R4-N1).

What CF1 to CF3 do not reach is not a name but a version: whether given bytes are an attribute at all. That is F8.

### Finding F8. D1 reads the nest attributes at every class-file version; the pinned JVM reads them only from 55

(The generated `NestOld`, `NestOldA`, `NestOldB` and `Nest55`, `tools/Probe5.java`: the assembler writes no nest attribute.)

*What the text says:*
- D1: "with the access check of §5.4.4, nestmates included";
- "Names are bytes": "the reader's field reference, D's fields and the names D4 hands to reflection all mean what HotSpot's
  lookups mean, at every class-file version. D1's resolution is the JVM's";
- M5-T1-f2: "So ASM is again what `docs/promise/soundness.md` 6.1 trusts it for, 'reading a class file as the JVM reads it', on
  every class file the lifter accepts".

*What the pinned JVM does.*
- JVMS 4.7, Table 4.7-B, first defines `NestHost` and `NestMembers` in version 55.0. A JVM must recognize such an attribute in a
  class file of version v only when the attribute was first defined in v or earlier, and it ignores an attribute that it does
  not recognize.
- HotSpot does not recognize either attribute below 55, on either side. Measured, D's version and the reader's: 52/52, 54/54,
  54/55, 55/54, 49/65 and 65/49 each throw `IllegalAccessError`; 55/55 and 65/65 each read 1.
- ASM reads both attributes at every version (`ClassNode.nestHostClass`, `nestMembers`).

*The probes.* Each is round 2's `NtD`/`NtC` at other versions:
- D declares `private static final T:[I` = {1}, set by a `<clinit>` in the form, and lists the reader in `NestMembers`;
- the reader's `NestHost` names D, and its `f()` reads `T[0]`;
- both pass CF1 and CF2.

Results:
- **NestOld** (reader 52, D 52), **NestOldA** (reader 55, D 54), **NestOldB** (reader 54, D 55).
  - D1 resolves T in D, accessible to a nestmate by the attributes as ASM reads them.
  - D2 and D3 hold. D4, D alone, gives `{1}` twice. D5 holds.
  - **Form: IN for N >= 1, extracted `[I{1}`. The JVM's `f()` throws `IllegalAccessError`** ("tried to access private field";
    for NestOldA, "current type is not listed as a nest member").
- **Nest55** (55, 55), the control: IN, `{1}`; the JVM's `f()` returns 1.

*Why it is a finding, and neither a note nor coverage.*
- **Inside A.** Standing condition 2, "Resolution", says that a reference to a member of an analysed class is the lifter's own
  link: "an `IllegalAccessError` there stays inside A, where it shows a wrong link". The model reads 1 where the JVM throws.
  That is a counterexample, as round 3's `OvlRef` was.
- **Not the JVM bullet of standing condition 1, and round 3's escape does not arise.** HotSpot follows the JVMS here: an
  attribute first defined in a later version need not be recognized, and one that is not recognized is ignored. The evidence
  uses the pinned JDK, and the design reads it as the JVM (D2's scan below 53; F7).
- **Not coverage:** D1 lets the read in.
- **In the round's question:** the class file passes CF1 and CF2, and holds names (`NestHost`, `NestMembers`) that HotSpot and
  the lifter read apart at a class-file version. It breaks "D1's resolution is the JVM's … at every class-file version".
- No compiler writes it: javac and ECJ write the nest attributes only for release 11 and later (55). The same was true of F7's
  overlong forms, which the person took as a finding.

*What would hold it* (closed rules; the architect's choice):
1. **At the reader** (a rule of M5-T1-f2, beside CF1 to CF3). A predefined attribute counts only where the pinned JVM reads it:
   in a class file whose version is at least the one where Table 4.7-B first defines it. Below that version the reader either
   drops the attribute, as HotSpot does, or stops the run, as CF3 does.
   - It holds by construction for every rule that reads an attribute: D1's nests; L33's nestmate constructors, if M5 links them
     (`plan/M5.md`, the L33 item); M6's `PermittedSubclasses` (`assumptions.md`, the sealed example); and L12's StackMapTable
     cross-check, which can only stop a run today.
   - **Its cost, measured:** none. No class file on record (2,692), and none of the 219,088 of the build's Gradle cache (392
     jars, 218,824 below version 61), holds a predefined attribute below its first version (`tools/attrs.py` of the set).
2. **Or in D1 only:** a nestmate counts only when both class files are of version 55 or later.

Either way, D1 refuses the three probes ("not accessible"), as the JVM does.

### Notes: the text takes their words, or they cost coverage only

**R4-N1. M5-T1-f2's sentence on 6.1 is too broad.**
- CF1 to CF3 make the *names* the JVM's, not the *attributes*. ASM reads every attribute at every version, and HotSpot reads some
  only from the version that Table 4.7-B gives them: the nest attributes (F8), StackMapTable (50), BootstrapMethods (51), Module
  (53), Record (60), PermittedSubclasses (61), and Signature and the annotations (49). Only the nests were measured.
- On `main` no rule reads one in a way that the JVM's ignoring changes. L19, L32 and L33 leave nestmates out. L12's
  StackMapTable cross-check below 50, where HotSpot ignores the table, can only stop a run, which is the sound direction.
- So this is a word for M5-T1-f2's section, not a finding against CF1 to CF3: "names as the JVM compares them", not "a class
  file as the JVM reads it". F8's first repair would make the sentence true.

**R4-N2. R3-N3's sentence at version 50** (`Fm50`, `Fm50F`, `Fm51`).
- "From 50 the type checker checks them against the frame and loads neither" does not hold at 50. When the type checker fails
  on a version-50 class, HotSpot verifies it again with the inference verifier, which loads both classes of a merge.
  - `Fm50` (round 3's merge, no StackMapTable) is refused at D4: the loader is asked for `FmP`. Over its class path it gives 8.
  - `Fm50F`, with its StackMapTable, gives `{9}`.
  - From 51 there is no second verifier: `Fm51` throws `VerifyError` in both loaders and in the JVM.
  - The pinned JVM no longer has the old `-XX:-FailOverToOldVerifier` switch.
- Coverage only, and still a function of D's bytes. The text's words: "from 51, and at 50 when the StackMapTable verifies".
  M5-T1d's module tests take `Fm50` and `Fm50F`.

**R4-N3. R3-N1's list: what the check reads, and the `-D` forms.**
- Measured, in scratch and in the third env JVM. `getInputArguments` holds:
  - the options of `JAVA_TOOL_OPTIONS`, `_JAVA_OPTIONS` and `JDK_JAVA_OPTIONS` (the design's parenthesis holds);
  - an `@argfile`'s options;
  - what an options file holds, but not `-XX:VMOptionsFile` itself. So "an options file … whatever it holds" fails only by
    what it holds, which the check reads as if it were on the command line: harmless;
  - `-XX:Flags=<file>`, listed with what the file holds.

  Also measured: the pinned product JVM ignores a `.hotspotrc` in the working directory, and ignores `-Djdk.module.*` with a
  warning.
- **The list must name each `-D` property, never `-D` as a form.** `-Djava.system.class.loader=<class>` runs a class of the class
  path before `main`; measured, through an options file. By reading (not run), so do `-Djava.security.manager=<class>` and
  `-Djava.nio.file.spi.DefaultFileSystemProvider=<class>`. The launchers' properties (`-Dinputs`, `-Dsteps`, and Gradle's own)
  are named one by one.
- Not input arguments, and the host's or the tool's own install, as the design says of an agent attached later: `LD_PRELOAD`,
  the JDK's own files, and an executable jar's `Launcher-Agent-Class` (the tool never starts with `-jar`). Not run.

### Also tried, not broken

- *A class file whose path or jar entry name differs from its name* (another case, another Unicode normalization). The JVM's
  loader looks a class up by its name and does not find it, so the run is outside A by standing condition 1, "The classes the
  code names". Not run.
- *The JDK's image and the Kotlin standard library under CF1:* the architect's counts stand. Not run again.

### For the person and the architect

**Round 4 is the last** (rule 1 (e); the person's decision of 2026-10-08). F8 shows the form admitting something wrongly, so
**task 1's guard is rejected**, as round 3's text said:
- `getstatic` stays `UNSUPPORTED_INSN:getstatic`;
- the constants tasks (M5-T1b to M5-T1d, M5-F2a, M5-F2b and their review sets) stop until the architect replans them at M5-S2;
- `ops/finish M5-T1a` stops on this status line ("round 4"), and the person decides (RUNBOOK §6).

**M5-T1-f2 goes on.** CF1 to CF3 hold for names, and R4-N1 is a word of its section. If the architect takes F8's first repair (a
reader rule for attributes by version), that rule is new in M5-T1-f2 and gets a round of its own before the text (rule 1 (e)).
The second repair stays inside task 1's form.

A replanned task 1 would need F8's repair and the words of R4-N2 and R4-N3. The set reruns on any next version.

No gate (step 0; no code). `make t0` in the hook.

## Step 0, round 5 (reviewer, 2026-10-09): the fourth redesign and M5-T1-f2's CF4, the last round, which the person allowed

**What was read.**
- `plan/M5-tasks.md`: "Task 1: the design" as redesigned a fourth time ("Names are bytes, attributes by version"; "The family,
  and why it is closed"; D1 and D4 with R4-N2 and R4-N3's words), rule 1 (e), M5-T1a's "Reviewer step 0, round 5", and
  M5-T1-f2 (CF4, "The family, closed", R4-N1's sentence). This round is also M5-T1-f2's step 0, round 2.
- `docs/decisions.md`, "M5-T1a, the person's fifth round and the fourth redesign"; `docs/notes/m5-t1a-redesign4.md`, sections
  1 to 6 (its `Family.java` was not run: the counts are the architect's, and Probe5 reads CF4 a second time from the bytes).
- `docs/promise/assumptions.md`: `extracted_constants`; standing conditions 1 ("The classes the code names", "The classes that
  linking loads") and 2 ("Resolution"). `docs/promise/soundness.md` 6.1.
- JVMS 4.7 (Table 4.7-B), 4.7.2, 4.7.28 to 4.7.30, 4.8, 4.10 and 5.4.4 (how a nest host is determined, and what follows when
  its resolution fails).

No text and no code exist yet. The attacks are on the fourth redesign and on CF4.

**The property** is round 1's. When a lifted `getstatic` reads a field F of an analysed class D and D1 to D5 hold, D4's constant is
a function of D's bytes alone, and every execution that satisfies A reads it at F's anchor. For CF4, a class file that the lifter
accepts holds no attribute that the pinned JVM reads otherwise by version, and the family's three kinds hold each member that
D1 to D5 read.

**The set:** `tests/fixtures/review/M5-T1a/`, brought to the fourth redesign.
- `tools/Probe5.java` reads CF4 from the bytes, as M5-T1-f2 writes it: by name, in every attributes table (the class's, each
  field's, each method's, each `Code` attribute's, each record component's), against Table 4.7-B's version, major and minor. When
  D1's nest host is a third class, neither the reader nor D, the D1 line says so, and a line says whether the JVM loads it.
- New probes, generated unless named: the third nest hosts `H5ok`, `H5dup`, `H5both`, `H5len`, `H5src`, `H5fin` and `H5miss`
  (each with its `D` and `R`); javac's `HfOuter` (`HfOuter.java`, then `HfBase.java` alone); `H5rdup` and `H5ddup` (kind
  (iii) at the reader and at D); `Nest551` (55.1); `Fm50W` (version 50, a frame that does not type-check); and `Old45` at 45.3,
  at 45.0, and at 45.0 with the old `Code` layout.
- `run.sh` passes: 98 checks, 11.6 CPU s at a host load of 15. `--deep` passes: 101 checks, 15.5 CPU s.
- **The pin moves only where the form moved.** Three `form:` lines change: `NestOld`, `NestOldA` and `NestOldB` now stop the run
  (CF4). One `CF` group line is new (round 4's group). The rest of the diff is round 5's probes. Every D1 to D4 line and every JVM
  line of rounds 1 to 4 is unchanged.

### Rounds 1 to 4 under the fourth redesign: each one refused or handled

- **F1 to F7, N1, P1 to P5, R2-N1 to R2-N3, R3-N1 to R3-N3:** as round 4 recorded them. The lines are unchanged.
- **F8, handled.** `NestOld` stops at the reader (`NestHost` at 52.0), `NestOldA` at D (`NaD`, `NestMembers` at 54.0), and
  `NestOldB` at the reader (`NestHost` at 54.0). `NoD` (`NestMembers` at 52.0) is in the same group line. The JVM lines
  (`IllegalAccessError`) keep the probes' power. `Nest55` is parsed and in, `{1}`.
- **CF4 refuses nothing else in the set.** That includes the assembler's listings at 49 and 52 (`Loader3.asm`, `ResetV52.asm`,
  `ClinitNotStatic.asm`), which the architect's `--probes` did not read. There are two `CF` group lines: round 3's (CF1, CF2) and
  round 4's (CF4).

### CF4 (M5-T1-f2, its round 2): no finding

- **The reach is right.** CF4 reads attributes by name in every table where one stands, so an attribute outside the place where the
  JVMS defines it stops the run too. That is only a cost, and none was measured. CF1 has already made the name the JVM's.
- **The table is right.** Probe5's `TABLE_4_7_B` was written from JVMS 21 Table 4.7-B: 30 attributes at 45.3, 49.0, 50.0, 51.0,
  52.0, 53.0, 55.0, 60.0 and 61.0. It agrees with M5-T1-f2's list, name by name.
- **Major and minor.**
  - `Nest551` and `N551D` (55.1) are parsed, and the pinned JVM reads their nests (`f()` = 1).
  - Below 56 any minor version is legal (JVMS 4.1), and HotSpot compares the major alone for the nests. So the order "major, then
    minor" is HotSpot's at every version that CF4 lets in.
- **45.0 to 45.2.**
  - `Old45` at 45.0 stops the run (`Code` below 45.3).
  - The pinned JVM reads that `Code` in the 45.3 layout, as ASM does: `g()` = 7 in both.
  - With the old layout of 45.0 to 45.2 (u1 `max_stack`, u1 `max_locals`, u2 `code_length`), both refuse it: ASM throws
    `IllegalArgumentException`, and the JVM `ClassFormatError`.
  - So at 45.0 CF4 is stricter than the pinned JVM. That costs coverage only, and the architect measured none.
- **Is any member of kind (i) left?** No, for the pinned JVM. The JVM reads an entry or an attribute otherwise by version only
  where CF1 and CF4 stop it. Inside the attributes that CF4 lets in, the layout is one at every version. Other bytes have one
  layout at every version: the constant pool's other tags, the flags, the members and the instructions. HotSpot refuses them by
  version or reads them alike.
- So **M5-T1-f2 goes on with CF1 to CF4.** CF4 can only stop a run, and it stops exactly round 4's three probes. Its words need
  R5-N1.

What CF4 does not reach is not an attribute read at a version. It is a class that the JVM must load before it can read the
attribute. That is F9.

### Finding F9. D1 reads a nest through a third class, which neither L12 nor D4 loads, and the pinned JVM may fail to load it

(Generated `H5dup`, `H5both`, `H5len`, `H5src`, `H5fin`, with `H5ok` the control and `H5miss` the contrast; javac's `HfOuter`.
All at 65. `tools/Probe5.java`, groups "(generated, round 5)" and "(javac, round 5: …)".)

*What the text says:*
- D1: "with the access check of §5.4.4, nestmates included. The nests are read from `NestHost` and `NestMembers`";
- "Names are bytes, attributes by version": "So the reader's field reference, D's fields, the names D4 hands to reflection and the
  nests D1 reads all mean what HotSpot's lookups mean, at every class-file version";
- "The family, and why it is closed", kind (iii): "That is the pinned JVM's own error: D4 meets it for D, L12 for the reader's
  class, and standing condition 1 holds any other class that the program's JVM cannot load".

*What the JVMS and the pinned JVM do.*
- JVMS 5.4.4 finds a class's nest host by resolving the class that its `NestHost` names. When that resolution fails, or the host
  does not list the class, the class is its own nest host.
- javac makes the outermost class the host of every nested class. So two nested classes B and A of `Outer`, where A reads B's
  private static field, name a third class, `Outer`, in `NestHost`.
- The pinned JVM first loads the host at the access check of the `getstatic`. Nothing loads it before then: L12 links the reader,
  D4 defines D alone, and the host is no class the reader's code names.

*The probes.* D (`H5xD`) declares `private static final T:[I` = {1}, set by a `<clinit>` in the form, and the reader (`H5xR`)
reads `T[0]` in `f()`. Both name the host `H5x` in `NestHost`, and `H5x` lists both in `NestMembers`. Every class file passes
CF1, CF2 and CF4. Results:
- **H5dup** (`NestMembers` twice), **H5both** (`NestHost` and `NestMembers`), **H5len** (`NestMembers` two bytes longer than its
  count), **H5src** (`SourceFile` twice). ASM reads the host's nest as `{H5xD, H5xR}`; for two `NestMembers` it takes the last.
  The pinned JVM cannot load the host: `ClassFormatError` ("Multiple NestMembers attributes", "Conflicting NestHost and
  NestMembers attributes", "Wrong NestMembers attribute length", "Multiple SourceFile attributes").
- **H5fin**: every class file is well-formed, but the host's superclass `Fin5` is final, and the pinned JVM throws
  `IncompatibleClassChangeError` when it loads the host.
- **HfOuter** (javac `--release 21`): `HfOuter.java` declares `class HfBase {}` and `class HfOuter extends HfBase` with nested
  `B` (`private static final int[] T = {1}`) and `A` (`f()` returns `B.T[0]`). Then `HfBase.java` alone declares
  `final class HfBase {}`. That is separate compilation, with javac's bytes only. The pinned JVM cannot load `HfOuter`.
- In each: D1 finds the field accessible to a nestmate, D2 to D5 hold, and D4 gives `{1}` twice. **Form: IN for N >= 1,
  extracted `[I{1}`. The JVM's `f()` throws `IllegalAccessError`**, with "Nest host resolution of … failed: …" in its message.
- **H5ok**, the control: the host loads, and `f()` returns 1.
- **H5miss**, the contrast: the host's superclass `Gone5` is on no class path. The JVM throws the same `IllegalAccessError`, but
  that execution is outside A: standing condition 1, "The classes that linking loads", is broken when the JVM tries to load a
  class and does not find it.

*Why it is a finding, and neither a note nor coverage.*
- **Inside A.**
  - Every class involved is analysed, found, and has the bytes that Achates read.
  - The reader's code names D, and D resolves (standing condition 1, "The classes the code names").
  - The host is loaded to link the reader, since resolution is part of linking (JVMS 5.4), and it is found with the same bytes.
    So "The classes that linking loads" holds, and "a `VerifyError` or another `LinkageError` stays inside A".
  - The `IllegalAccessError` is at a reference to a member of an analysed class, which standing condition 2 ("Resolution") keeps
    inside A, "where it shows a wrong link".
  - So the model reads 1 where the JVM throws, as in F8.
- **In the round's question.**
  - `H5dup`, `H5both`, `H5len` and `H5src` each pass CF1, CF2 and CF4, and ASM and the pinned JVM read them otherwise: ASM reads
    the nest, and the JVM refuses the class file. "Multiple NestMembers" and "Conflicting" are refused only from 55: at 54 the same
    host loads (measured in scratch), and CF4 stops it. So this is kind (iii) at a version.
  - Kind (iii) is held "where it reads the bytes" for D (D4: `H5ddup`, refused) and for the reader (L12: `H5rdup`, whose
    `ClassFormatError` L12 meets before any lift). It is not held for the host, which D1 reads and which neither of them loads.
  - Standing condition 1 does not hold it either, as above.
- **Not coverage.** D1 lets the read in.
- **Not a reader rule's to close.** A reader rule that made HotSpot's format checks (JVMS 4.8) would stop `H5dup` to `H5src`, but
  not `H5fin` or javac's `HfOuter`, whose bytes ASM and the JVM read alike. The JVM's failure there is to load the class, not to
  read it.

*What would hold it* (closed rules; the architect's choice):
1. **In D1: the nest host is the reader's class or D.** These are the two classes that the pinned JVM has loaded before the read:
   L12 links the reader, and D4 defines D. A nest whose host is a third class is "not accessible", refused at D1.
   - With the host D: D4 meets a host that the JVM refuses (`H5ddup`). With the host the reader: L12 meets it (`H5rdup`).
   - **Its cost, measured** (`build/` scratch `Third5`, which is not in the set): none.
     - On record (2,692 class files): no `getstatic` of a private field of another class at all.
     - In the build's Gradle cache (392 jars, 219,088 class files): one such read, which does not go through a third host and is
       not of D2's types.
     - In the tool's 37 library jars: 22 such reads, none through a third host and none of D2's types.
2. **Or in D1: the pinned JVM loads the third host before D1 counts the nest**, in L12's scratch loader over the class path. A host
   that does not load makes the reader its own nest host. This loads the host's supertypes from the class path on the lifter's
   path, which is F6's kind of exposure, so it would need F6's answer too.

The same exposure waits for every later rule that reads an attribute of a class that no JVM loads before the read. That includes
L33's nestmate constructors, if M5 links them through a third host, and M6's `PermittedSubclasses`.

### Notes: the text takes their words, or they cost coverage only

**R5-N1. M5-T1-f2's words: R4-N1's sentence and the family's kind (iii).**
- "On every class file the lifter accepts, ASM reads names and attributes as the pinned JVM reads them" is still too broad. These
  are attributes that CF4 lets in and that ASM and the pinned JVM read otherwise, for reasons other than version (measured in
  scratch, `Attr5`):
  - a `Record` attribute in a final class at 65 whose superclass is `Object`: ASM reads one component, and the JVM ignores the
    attribute (`isRecord()` false, `getRecordComponents()` null);
  - a `ConstantValue` on an instance field: ASM gives `FieldNode.value` = 5, and the JVM ignores it (JVMS 4.7.2), so `new
    CvI().x` is 0;
  - `H5dup`'s two `NestMembers`: ASM reads the last, and the JVM refuses the class file.
- No rule on `main` and none of D1 to D5 reads the first two. So these are words for M5-T1-f2, not a finding against CF4. Words
  that hold: "CF1 and CF4 make the names, and which predefined attributes count at a class file's version, the pinned JVM's.
  Whether the pinned JVM loads a class file (JVMS 4.8's format checks, its superclasses), and what an attribute means under another
  condition (`Record`'s superclass, `ConstantValue`'s `ACC_STATIC`), is for the rule that reads it."
- In "The family, closed", kind (iii)'s "standing condition 1" holds a class that the JVM does not find, not one that it finds and
  cannot load. A rule that reads a class the JVM has not loaded before the read must load it there, or not read it (F9).

**R5-N2. R4-N2's words: "the program's JVM does the same" at version 50.**
- The pinned JVM fails over at 50:
  - `Fm50W` (50) has a frame that does not type-check (local 0 a `float` at a join where it holds an `int`), and nothing to load.
  - The type checker fails, the inference verifier links D, and D4 gives `{11}`, as the JVM's `f()` does.
  - The pinned JVM has no switch for this. `-XX:+PrintFlagsFinal`, with diagnostic and experimental options unlocked, lists no
    failover flag.
- JVMS 4.10, however, says that at 50 a JVM "may choose" to verify by type inference when type checking fails. Standing condition
  1 admits "a JVM that implements the JVMS for Java SE 21". A JVM that does not fail over throws `VerifyError` at D's linking,
  where the form extracts `{11}`.
- The same holds for every version-50 class that `main`'s L12 links today: no StackMapTable, or one that fails, is accepted by the
  pinned JVM's failover. That is outside the round.
- Not measured: no such JVM is pinned. So this is a note for the architect and the person, not a finding:
  - either the text says that D4 and L12 take the pinned JVM's choice at 50, and the promise's "JVM" carries it (the person's
    reading; round 3 took HotSpot's behaviour as the JVM's for F7);
  - or a version-50 D is refused at D4. That costs none of the record's tables and 8 of the 254 in the Gradle cache (the
    architect's `floor-gradle.txt`).

**R4-N3's words hold.** Round 4's third env JVM measured each of them: an options file read by what it holds, and the `-D`
properties named one by one. Nothing new was tried.

### Also tried, not broken

- *Kind (ii) in a third class.* D1's access check reads no flag of a class other than the reader and D. `ACC_PUBLIC` of D and
  the field's flags are read alike at every version. By reading, not run.
- *A predefined attribute in a place where the JVMS does not define it,* such as `NestHost` in a method's table: CF4 stops it
  below 55 and both readers ignore it from 55. By reading.

### For the person and the architect

**Round 5 is the last** (rule 1 (e); the person's decision of 2026-10-08, about 23:50). F9 shows the form admitting something
wrongly, so **task 1's guard is rejected**, as round 4's text said:
- `getstatic` stays `UNSUPPORTED_INSN:getstatic`;
- the constants tasks (M5-T1b to M5-T1d, M5-F2a, M5-F2b and their review sets) stop until the architect replans them at M5-S2;
- `ops/finish M5-T1a` stops on this status line ("round 5"), and the person decides (RUNBOOK §6).

**M5-T1-f2 goes on with CF1 to CF4.** CF4 holds as a rule (no finding), and R5-N1 gives its section's words. Its builder-trusted
step can start (`plan/M5-tasks.md`, the line in "Commands").

A replanned task 1 needs F9's repair: the first, the host is the reader or D, costs nothing measured. It also needs a word on
R5-N2. The set reruns on any next version: F9's "is in the form" checks turn when D1 refuses a third host.

No gate (step 0; no code). `make t0` in the hook.

## Step 0, round 6 (reviewer, 2026-10-09): the fifth redesign, the last round, which the operator allowed under the person's standing OK

**What was read.**
- `plan/M5-tasks.md`: "Task 1: the design" as redesigned a fifth time ("Loaded before the read"; D1; D4's version-50 refusal;
  "The family, and why it is closed", kind (iii)), rule 1 (e), M5-T1a's "Reviewer step 0, round 6", M5-T1-f1 (R5-N2's half for
  L12) and M5-T1-f2 (its last paragraph, R5-N1's words).
- `docs/decisions.md`, "M5-T1a, the operator's sixth round and the fifth redesign"; `docs/notes/m5-t1a-redesign5.md`, sections 1
  to 6. Its `Access.java` was compiled and run once, on the pinned JDK's image (below).
- `docs/ir-spec.md` L19 (*Linking*, (b) and (c)). `docs/promise/assumptions.md`, standing conditions 1 and 2.
- JVMS 21 §4.10.1, §5.4.3.1, §5.4.3.2, §5.4.4 (the nestmate test and the nest host, checked against the published text), §5.5
  (steps 1 to 12, with step 8), §6.5 `getstatic`.

No text and no code exist yet. The attacks are on D1's link, on the list of the JVMS's steps (the note's section 5) and on the
words of R5-N1 and R5-N2.

**The property** is round 1's. When a lifted `getstatic` reads a field F of an analysed class D and D1 to D5 hold, D4's constant is
a function of D's bytes alone, and every execution that satisfies A reads it at F's anchor. For the fifth redesign: a read that D1
links makes the JVM load no class that no JVM has loaded before the read, and throws nothing inside A where the form extracts.

**The set:** `tests/fixtures/review/M5-T1a/`, brought to the fifth redesign.
- `tools/Probe5.java` reads D1 as the fifth redesign writes it: a "D1 link" line (the reference names D; L19's (b) and (c); no
  nest attribute, no supertype). Round 5's line, resolution by §5.4.3.2 and access with nestmates, stays as the JVMS's contrast.
  D4 refuses a D whose major version is 50 before it defines D; the pinned JVM's D4 lines stay as the contrast.
- **A recorder** (new): `f()` once more, in a loader that records every name the JVM asks it for, from the moment the reader is
  loaded, linked and initialized to the end of `f()`. These are the classes that the read itself makes the JVM load. A line per
  group counts the reads that D1 links, and a line names any class other than D and `Object` that such a read loads.
- New probes, at 65 unless named. Generated: `H6self`, `H6pkg`, `H6prot` and `review/p6/H6pub`, reads that D1 links, each D with
  a nest host that the JVM cannot load; `S6ok` (the reference names a subclass of D) and `P6` (a protected static field read by
  a subclass in another package); `Fm50W1` (`Fm50W` at 50.1). From javac: `S6R`, `S6Sub` and `S6D` (`S6.java`, then `S6D.java`
  alone, with `S6D` now final).
- `run.sh` passes: 130 checks, about 13 CPU s at a host load of 27. `--deep` passes: 133 checks, 18.5 CPU s.
- **The pin moved only where the form moved.** Exactly 17 `form:` lines changed, the architect's list:
  - at D1: F9's `H5okR` to `H5missR` and `HfOuter$A`, `NtC`, `Nest55`, `Nest551`, `H5rdupR`, `H5ddupR`, `RoE`;
  - at D4: `Fm50`, `Fm50F`, `Fm50W`.

  The rest of the diff is new lines: one "D1 link" line per probe, the version line, the recorder's lines and round 6's groups.
  Every D1 to D4 line and every JVM line of rounds 1 to 5 is unchanged, and so are the frame, chain and env JVMs' lines.
- **Power, by plants** (scratch copies, not in the set). With round 5's D1 (nestmates through any host), 18 checks fail. With a
  reference that may name a subclass, 5 fail. With the version test on 50.0 alone, 2 fail.

### Rounds 1 to 5 under the fifth redesign: each one refused or handled

- **F1 to F8, N1, P1 to P5, R2-N1 to R2-N3, R3-N1 to R3-N3, R4-N1 to R4-N3:** as rounds 1 to 5 recorded them. Their lines are
  unchanged, apart from the moves listed above.
- **F9, handled.** Each of round 5's probes is refused at D1 (a private field of another class), whether its host loads or not.
  The host lines and the JVM's `IllegalAccessError` keep the probes' power, and the recorder shows the third host asked for at
  each read (`H5ok` to `H5miss`, and `HfOuter` with `HfBase`).
- **R5-N2, handled.** `Fm50`, `Fm50F` and `Fm50W` are refused at D4 for their version.

### D1's link: no finding

**Q1. Can a read that D1 links make the pinned JVM load a class, or D1 read one, that no JVM has loaded before the read?** No.
- *By construction.* D1 reads the reader's package name, D's name and flags, and F's flags, and nothing else. In particular it
  reads no attribute and no supertype.
- *Measured.* In the 57 reads in the set that D1 links and whose reader initializes, the JVM asks the probe's loader for D and
  `java.lang.Object` only. That includes reads where the field is public, package-private or protected in D's package, and
  private read by D itself.
- *Nest hosts that do not load.* `H6self` (`NestMembers` twice), `H6pkg` (`SourceFile` twice), `H6prot` (a final superclass)
  and `H6pub` (`NestMembers` twice, the reader in another package) are each in, `{1}`, and the JVM's `f()` returns 1. The JVM
  makes no nest test on these paths: for a private field read by D itself, HotSpot returns before any nest test, and §5.4.4's
  nestmate test succeeds at its first line ("If C and D are the same class or interface, then the nestmate test succeeds").
- *The class that the reference names.* javac's `S6R` reads `S6Sub.T`, where T is declared in `S6Sub`'s superclass `S6D` (javac
  writes the qualifying type). Once `S6D` is recompiled final, the pinned JVM cannot load `S6Sub`, and the `getstatic` throws
  `IncompatibleClassChangeError`. Round 5's D1 resolved through `S6Sub` and let the read in, `{1}`: that is the second member of
  F9's family, which the decision names (item 4, last bullet). The fifth redesign refuses it at D1.

**Q2. Does the note's list of the JVMS's steps (section 5) miss one?** It misses two steps of §5.5 and §6.5, and neither loads a
class:
- `getstatic`'s check that the resolved field is static (§6.5, an `IncompatibleClassChangeError` otherwise) reads a flag, which
  D2 reads.
- §5.5 step 8, "determine whether assertions are enabled for C by querying its defining loader". The query
  (`ClassLoader.desiredAssertionStatus(String)`) is package-private in `java.lang`, so no program loader can override it: it runs
  JDK code only (shown by javac: an override does not compile). Whatever a JVM asks there, D3's grammar has no call that could read
  the answer. Whether the pinned JVM makes the query at all was not measured.

Every other step is in the table:
- the class reference, with D's superclass `Object` (§5.3.5 step 3: no sealed superclass, no superinterface);
- class access (one loader and one run-time module, standing condition 1);
- the field lookup (D declares F);
- the access paths;
- the loading constraint (none for D2's types);
- initialization (steps 6 and 7: D's own `ConstantValue` for its `static final` fields, and `Object`).

An implementation that resolves eagerly (JVMS 5.4) loads the same classes earlier, and throws at the same instruction.

**Q3. Can a read that D1 links throw inside A, where the form extracts?** No program in the set does.
- The linkage errors of `getstatic` are:
  - class access, which (b) decides;
  - field access, which (c) decides;
  - no such field (D declares F);
  - not static (D2);
  - a loading constraint (none);
  - D's load and link (D4, with the same bytes and JDK; version 50 refused).
- Initialization errors are D3's and D4's.
- *Measured.* Every probe in the form whose D4 ran has a JVM read that returns, which is a new check of `run.sh`. The five probes
  in the form that D4 does not run (counts over 10^7) are N's: the JVM's `OutOfMemoryError` is outside A, as round 1 recorded.
- A class that the reader's loader finds and refuses to define for reasons of its own, such as a sealed package in another jar,
  makes the resolution of D fail. That breaks standing condition 1, "The classes the code names" ("the resolution succeeds"),
  and it is L19's exposure for every call as much as D1's. By reading, not run.

### Notes: the text takes their words, or they cost coverage only

**R6-N1. "Version 50" is major 50, and at 50.1 and above the pinned JVM's fail-over is no choice of the JVMS.**
- JVMS 21 §4.10.1: "If, and only if, a class file's version number equals 50.0, then if the type checking fails, a Java Virtual
  Machine implementation may choose to attempt to perform verification by type inference".
- At 50.1 to 50.65535 the JVMS allows type checking only. The pinned JVM fails over there too: `Fm50W1` (50.1) links where the
  JVMS requires `VerifyError` (D4's contrast `{11}`; the JVM's `f()` returns 11).
- D4's rule holds it, since the decision (item 8) refuses a D "whose major version is 50". The text must say *major*, and its
  sentence "At 50 the JVMS lets a JVM choose" holds for 50.0 only. From 50.1, the pinned JVM's fail-over is a leniency of the
  pinned JVM, like those of kinds (ii) and (iii), not a choice.
- The same holds for L12's half (M5-T1-f1): "a lifted class of version 50" must be major 50. The person's optional promise word,
  "the JVM's choice at 50 is the pinned JVM's", would not cover 50.1 and above, where the JVMS gives no choice. So M5-T1-f1
  could not drop the refusal there.
- Cost: none on record (no class file at 50).

**R6-N2. The cost of "no nestmate" on modern javac output: 10 of 143 tables in the JDK image.**
- The architect's populations hold almost no class file where javac could read a private field of a nestmate: all 254 class
  files in the form in the Gradle cache are below 55, and 14 of the tool's 22. Before 55, javac wrote accessor methods, and the
  `getstatic` stood in D itself.
- `Access.java`, run on the pinned JDK's image (`jimage extract`; 27,846 class files at 65; 11 s), finds 143 reads of 27 classes
  in the form.
  - B, the fifth redesign, refuses 10 of them, and A takes all 10.
  - Nine have the reader as their nest host. This is the holder idiom, an outer class reading the private static table of a
    nested class: `OutputRecord` reads `OutputRecord$T13PaddingHolder.zeros:[B` (5 reads), and `XMLGregorianCalendarImpl` reads
    `$DaysInMonth.table:[I` (4).
  - One has D as its nest host: `Bits$BitsState` reads `Bits.unassignedBits:[I`.
  - None goes through a third class.
- So "the nest clause gains no table measured" holds for the measured populations. On modern javac output, though, the nest
  clause takes about 7 % of the reads in the form.
- Coverage only. It is for the later decision that the design already names (C1 or M7, with its own design), beside A+'s 32.

**R5-N1's words hold.**
- M5-T1-f2's last paragraph gives each of round 5's three cases to the rule that reads it, and D1 now reads none of them.
- Kind (iii)'s "a class that the program's JVM does not find, not one that it finds and cannot load" agrees with standing
  condition 1's bullets: "The classes the code names" for D, and "The classes that linking loads" for the rest.
- The rule for later rules is closed: a rule reads only classes that a JVM loads before the read, or loads the class there
  itself.

**R5-N2's words hold, with R6-N1.**
- "Below 50 the JVMS has one verifier … from 51 it has one" is the JVMS's text (§4.10.1, §4.10.2).
- Below 50, "every JVM that implements the JVMS gives it" rests on §4.10.2's prose, as L12 has done for every class below 50
  since M1. No probe here shows two readings: `OldMerge` and `OldMergeJdk` are unchanged.

### Also tried, not broken

- *A protected static field read by a subclass in another package* (`P6`), which §5.4.4 allows: refused at D1 by L19's (c). This
  is a cost, as the design says.
- *A reference that names a subclass, all classes loading* (`S6ok`): refused at D1, and the JVM reads 1. This is a cost: the
  Gradle cache's 32 reads are of this kind.

### For the person and the architect

**Round 6 finds nothing**, so task 1's guard stands as the fifth redesign writes it. The builder-trusted text of M5-T1a can start
(`plan/M5-tasks.md`, the line in "Commands"). It merges after M5-T1-f2.
- The text takes R6-N1's word: a D of major version 50, whatever its minor version.
- R6-N2 is coverage information for the later decision on nestmates.
- M5-T1-f1's design at M5-S2 takes R6-N1 for L12.
- The person's optional question on R5-N2 (`STATUS.md`, "Needs a human") gains R6-N1: the promise word would not cover 50.1 and
  above.

No gate (step 0; no code). `make t0` in the hook.

## The text, round 1 (reviewer, 2026-10-09): rejected

**Under review.** `git diff main...M5-T1a -- docs/ir-spec.md docs/ownership.md docs/naming.md` at `4014f94e` (the text is `d062e9ac`;
`4014f94e` adds only the hook record). I read it against:
- "Task 1: the design" (D1 to D5, the fifth redesign) and "The builder-trusted text" in `plan/M5-tasks.md`;
- the approved words the request cites: `assumptions.md` standing conditions 1 to 3, `clinit_ok`, `extracted_constants`, `unshared(p)`;
  `same-behavior.md` 3.1 item 4(b); `soundness.md` 6.1 and 7;
- the texts that read what this one adds: `docs/fixture-format.md` 6.1 and `ownership.md` 7 (the codes), and the pinned
  `lean/AchatesExec` (the names `naming.md` writes);
- the builder's `docs/notes/m5-t1a-text.md`, for its measurements only.

**The property.** A method that the text lets read a constant reads, on every execution in A, what the JVM's `getstatic` reads at F's
anchor; the constant, its record and `Consts.lean` are functions of D's bytes alone. And the text writes the closed form, not
another: D1 to D5 decide what is in, and the text's own choices (codes, order, record, N, names) neither change the form nor make a
method's verdict depend on anything but the bytes of its class path.

**Verdict: rejected (round 1).** Four findings. Each is a check of `tests/fixtures/review/M5-T1a/run.sh` that fails on `4014f94e`:
5 FAIL, 142 ok. None is a wrong model: one makes a verdict depend on the run, one leaves three codes that no fixture can name, one
writes Lean that does not build, and one lets the closed list be read two ways.

**The set** `tests/fixtures/review/M5-T1a/`, extended for the text:
- `tools/Text1.java`: a second reading of the **text**, not of the design. It takes the run's lifted methods (the entries and their
  `invokestatic` closure). At each `getstatic` it applies L38.1, L38.2, the names, L38.3 and the version. Then, per declaring class, it
  extracts the candidate fields in one loader that holds D alone, on one fresh 8 MiB thread, walks them with one identity map, and
  writes the record in 2.7's form. A float instruction is FLOAT. The checker and the structurer are not modeled.
- `AliasPair.java`: `AliasPair`, and its control `NoAliasPair`.
- `run.sh`: 17 new checks (14 of `Text1`, two Lean elaborations, the pin `expected/text1.txt`).
- Step 0's 130 checks and its pin `expected/probes.txt` are unchanged.
- `reads` adds `docs/ir-spec.md`, `docs/naming.md`, `docs/fixture-format.md` and `lean`. `scripts/gate.sh --prove-reads M5-T1a`:
  in the copy that holds only those, the same 142 ok and the same 5 FAIL.
- Cost: 16.5 CPU s alone, at load 11.
- The README has the table.

### Finding T1. Whether a read is refused for sharing depends on what else the run reads

- *The text* (2.7, "Sharing is refused"): extraction reads "the distinct candidate fields of each D", walks them "with an identity map
  shared across that batch", and refuses one array seen twice with `CONSTANT_ALIAS`. "Candidate fields are those whose reads pass
  L38.1–L38.3 and the name rule": the fields that the run's own lifted methods read.
- *The design* (D5): "Two rows that are one array, or two fields that name one array, are either recorded as such … or refused". The
  fields are D's, not the run's.
- *The probe* `AliasPair` (javac): `static final int[] A = {1, 2}; static final int[] B = A;`. The initializer is in L38.3's grammar
  (`getstatic A; putstatic B`). `f` reads `A[i]`, `g` reads `B[i]`, and `h` reads `B[i]` and is refused for FLOAT anyway.
  - entries {f}: A is the only candidate, and `f` is in, with A = {1, 2};
  - entries {f, g}: A and B are both candidates and one array, and `f` is `CONSTANT_ALIAS`;
  - entries {f, h}: the same. `h` is refused for FLOAT, and its read of B still refuses `f`. B is then pruned from the document, so `f`
    is refused for sharing with a field that the document does not hold.
- *Why it matters.* The same method gets two verdicts from the same class path. `achates extract --entry f` accepts it,
  `achates scan --all` refuses it, and a fixture's verdict depends on which method parts its header lists. M4 kept verdicts free of
  the run's other methods on purpose (`ir-spec.md` 2.6: "the document does not depend on the entries or on the closure";
  `ownership.md` 3 and 6, `type-classes`: "the reports do not depend on which methods the document has").
- *Not a wrong model.* With entries {f} no lifted method reads B, so no accepted activation can see the sharing.
- *Power.* `NoAliasPair` (two arrays of equal values) is in, in all three runs.
- *What would hold it:* walk every static final field of D whose type 2.7 allows, not only the candidates, with the one identity map
  (D's initializer can write no other field, and no other class can write D's finals); or record the sharing, D5's other option.
  Either way f's verdict is a function of D.

### Finding T2. Three of the four codes the text adds cannot be named by a fixture

- *The text.* Section 7 says that from M5 the lifter also writes `CLINIT_SIDE_EFFECT`, `CONSTANT_VERSION`, `CONSTANT_NAME` and
  `CONSTANT_ALIAS`, and `ownership.md` 7's table lists all four.
- *`ownership.md` 7's own rule.* "`docs/fixture-format.md` section 6.1 stays the table of codes and evidence … A code added here is a
  row added there in the same change, by a role that may edit it."
- *What the branch has.* `fixture-format.md` 6.1 ("exhaustive for the reason codes of PLAN §7. A code not in it is an error") has a
  row for `CLINIT_SIDE_EFFECT` only. The header parser refuses a REJECT header whose `reason` is any of the other three
  (`unknown-reason`: "'CONSTANT_ALIAS' is not a code of the table in section 6.1"). So M5-F2a and M5-F2b cannot write the fixtures
  for them, and the coverage rule (PLAN §9.3: every code triggered by a reject fixture) cannot be met.
- *Undecided with it:*
  - each code's evidence kind ("unsupported feature" or "cautious rule"; `CONSTANT_ALIAS` is a sharing that extraction saw, where
    the `ALIAS_*` codes need `monitor`);
  - V-RSN-1 still says "It is a reason code of PLAN §7", and PLAN §7 has none of the three;
  - V-RSN-4 (the codes that carry `at`) is not extended, though L38.5 gives every extraction reason the `getstatic`'s offset.
- *The checks.*
  - Each code that section 7 adds is a row of 6.1.
  - The installed header parser takes a header with each one. That takes the row and `frontend/fixture`'s `ReasonCodes` table, which
    `ReasonCodesTest` keeps equal to the row.
  - `CLINIT_SIDE_EFFECT` passes both: the power.
- *What would hold it:* the rows, with their evidence kinds, in the same merge, by a role that may edit `fixture-format.md` (a
  builder), and V-RSN-1's and V-RSN-4's words; or the existing codes in place of the new three.

### Finding T3. `naming.md` reads narrow scalars through Lean functions that do not exist

- *The text* ("Extracted constants", Scalar): "A read at the JVM access width uses `Java.ofBool`, `Java.b2i`, `Java.s2i` or
  `Java.c2i` as the field-read table does".
- *The runtime.* `lean/AchatesExec` has no `Java.b2i`, `Java.s2i` or `Java.c2i`. The field-read table reads through
  `Java.getfieldB`, `getfieldS` and `getfieldC`, which are `Java.ofByte`, `Java.ofShort` and `Java.ofChar` of the stored value
  (`naming.md`, "Fields (M4)"). So the sentence names one thing and points to another.
- *The check.* `Text1` writes `Consts1.lean` from naming.md's rules, for `Baseline`'s six tables and six scalars (`Scalars1`: Z, B,
  S, C, I and J at their extremes, by `ConstantValue`), with a read of each scalar by naming.md's names. `lake env lean` in `lean/`:
  "Unknown identifier `Java.b2i`", the same for `Java.s2i` and `Java.c2i`.
- *Power.* `Consts1ctl.lean`, the same file with `Java.ofByte`, `ofShort` and `ofChar`, elaborates. So the rest of the section's
  form is sound as written: the names, the literals, `[Z` as `Bool` lists, nested nodes, `by decide` and the rooted references.
- A generated package that follows the sentence fails to build. That is loud, not a wrong model, but the emitter's text is the
  authority M5-T1c builds from.

### Finding T4. L38.3's array clause has two readings, and one refuses step 0's control

- *The text:* "array loads and stores and `arraylength` for the primitive leaf types of 2.7".
- *The design:* "array loads and stores and `arraylength`, for the element types of D2", whose types include arrays of arrays.
- *The two readings.*
  - Read as "of arrays whose leaf type is primitive", the clause includes `aaload` and `aastore`, as D3 does.
  - Read as "the loads and stores of a primitive element type", it does not. The next bullet's "`newarray` of those primitives"
    fits either, and "Every other opcode is outside" decides.
- *The probe.* `Baseline` is step 0's control in every round: javac's `byte[][] B = {{-128, 127}, {}}` is
  `anewarray [B … aastore`. It is in under the first reading and `CLINIT_SIDE_EFFECT` under the second. So is every 2-D table literal
  of javac, ECJ and kotlinc (`arrayOf(intArrayOf(…))`).
- *Power.* `NoAliasPair` (`newarray` and `iastore` only) is in under both readings.
- *What would hold it:* name `aaload` and `aastore` (of an array of arrays of 2.7's types) in the list. That is a word, not a change
  of the form.

### What I tried that did not break it

- **The text against D1 to D5, clause by clause.**
  - L38.1 is D1's link: the reference names D, L19's (b) and (c), no nestmate, and `UNSUPPORTED_INSN:getstatic` when not linked.
  - L38.2 is D2: no superinterface, and the writer scan "whatever owner", reachable or not, with R2-N1's words.
  - L38.3 is D3 but for T4: every method named `<clinit>`, code, no handler, forward branches, raw `wide` and pool tag, constant
    counts, the exact element sum against N.
  - L38.4 is D4: major 50 at every minor (R6-N1), D alone with the platform loader as parent, a fresh 8 MiB thread, no clock limit,
    `findStaticGetter` on a private lookup, a read that throws a refusal, a `VirtualMachineError` a tool failure, the measurements
    before first use.
  - L38.5 and 2.7 are D5 but for T1: the value walked itself, `null` refused, the names by 2.6's rule, the record keyed by the triple
    in byte order.
  - The ownership paragraphs are the plan's five items. No promise word, golden, fixture verdict or code changes in the diff.
- **The record.** 2.7's two example lines, and the 13 records `Text1` writes (`Baseline`'s six tables, `Scalars1`'s six scalars,
  `AliasPair`'s A), meet my reading of V-CST-1 to V-CST-4 (byte order, ranges, postorder with the root last, component types, a tree,
  N per class).
- **Scalars at the edges.** Reflection reads what `getstatic` reads for every out-of-range narrow value, by `ConstantValue` and by
  `putstatic` (Z = 2, 3, −1, 256; B = 300; S = 70000; C = −1), and for `bastore` of 2 and 255 into a `[Z`. Step 0's P5 pins this at
  52 (`NarrowConst`); in scratch (`build/rvtext1`, not filed) at 49, 52 and 65 alike.
- **The Lean form at its extremes** (scratch, not filed).
  - `Consts1ctl.lean` compiles to C and to an object file with the pinned `leanc`, `«#constants»` included.
  - A 255-dimension chain in the emitted form (254 nodes, nested `JArrayRef` types) elaborates under `maxRecDepth 16384`: 6.6 s,
    0.8 GB.
  - The builder's `BoundNodes` covers the most nodes one field can have at N (1 + N).
- **The closed list of input arguments** against every launcher that runs the lifter.
  - The review sets give the CLI only `-XX:TieredStopAtLevel=1`, `-XX:+UseSerialGC`, `-XX:-UsePerfData` and
    `-XX:ActiveProcessorCount=1` (their `jvm` and `short` arrays).
  - The Gradle workers' properties are on the list. `own`'s `deepTest` adds `-Xmx2g`, `structure`'s `deepTest` adds `achates.repo`,
    and `lift`'s `deepTest` has no path property.
  - No other module's tests run the lifter.
- **The writer scan's completeness.** HotSpot refuses a `putstatic` of a final field from any class but the declaring one, nestmates
  included (`LinkResolver`'s `sel_klass != current_klass`). Only D's own methods can write F, and the scan reads them all.
- **Ownership.** A static-derived reference cannot leave S(F) through:
  - a store (`ALIAS_STORE`);
  - a return (`ALIAS_RETURN`);
  - a callee's write (`STATIC_ARRAY_WRITE` at the call);
  - a callee that returns or stores its parameter (`params-borrowed`, refused in the callee);
  - a constructor that stores it (`ALIAS_STORE`);
  - a call's result (5.1 rule 6: always fresh).

  Sharing between two static roots, which outside code may arrange before entry, is seen by no write and no identity test. Sharing
  with a parameter is `unshared(p)` point 2's. By reading, not a fixture.

### Notes (not counted)

- **T-N1. A D that HotSpot cannot define.** L38.4 names linking, initialization and read failures as refusals, and a
  `VirtualMachineError` as a tool failure. It does not name a `LinkageError` at `defineClass` (a `ClassFormatError` that ASM does not
  see, say a `ConstantValue` of the wrong pool type). That is "found and cannot load", inside A by R5-N1, so it must be a refusal
  too. Taking it for a tool failure would be sound, but it would stop the run.
- **T-N2. A field with a `null` row and a shared row.** The walk's code is not stated (`NULL_ELEMENTS`, `CONSTANT_ALIAS` or both),
  nor whether the walk stops at the first `null`. Under T1's present text the latter also decides whether a later field sees the
  sharing. The answer is deterministic either way.
- **T-N3. `goto_w`.** ASM's tree reads it as `goto`, the list names `goto`, and the raw reading is asked only for `wide` and the
  pool tag. Either answer is sound; a word fixes it.
- **T-N4. A static final `float` or `double`** is `UNSUPPORTED_TYPE:F` at L38.2, where L32 gives `FLOAT:F` for the same descriptor
  on a field. That is the text's choice, but the two disagree.
- **T-N5. Section 8's opening sentence** lists the constructs of M2 to M4 that sections 1 to 3 define. M5's `static` place and
  `constants` member are not in it.
- **T-N6. The closed list and the review tools.** Several sets lift in their own JVMs (`Linked`, `Structure`, `Judge` and others),
  under `-Xbatch`, `-Xcomp`, `-XX:-TieredCompilation`, `-Xverify:all` and their own `-D` properties. Once M5-T1d lifts constants
  there, each constant read in those JVMs is a tool failure. That is M5-T1d's reviewer step ("the sets … are brought to the text"),
  not this text's.

### For the builder

T1, T2 (with a builder for `fixture-format.md` and `ReasonCodes`), T3 and T4, then `status: requested` for round 2. The set's
`check FAIL` lines name what each check reads. The pins move only where a fix changes a reading: T1's runs, T2's parser lines, T3's
`lean:` line, and T4's two readings, which I collapse to the text's one in round 2.

No gate (a text round; the set ran alone, and the builder's gate is on record). `make t0` in the hook.

## The text, round 2 (reviewer, 2026-10-09): approved

**Under review.** The correction `git diff 0af49c2a..3e5cad66 -- docs/ir-spec.md docs/ownership.md docs/naming.md`, and the whole
text (`main...M5-T1a`) where round 2 touches it. Read against the sources of round 1, and also `docs/fixture-format.md` 6.1 (the
registry that T2's answer uses) and 10d's V-CST and V-RSN rows. The builder's `docs/notes/m5-t1a-text-round2.md` was read for its
measurements only; its `Batch.java` probe was not run.

**The property** (unchanged from round 1). A method that the text lets read a constant reads, on every execution in A, what the JVM's
`getstatic` reads at F's anchor; the constant, its record and `Consts.lean` are functions of D's bytes alone. The text writes the
closed form, and its own choices do not make a method's verdict depend on anything but the bytes of its class path.

**Verdict: approved (round 2).** T1 to T4 are answered, each by a check that failed in round 1 and passes now, and nothing new
fails. `tests/fixtures/review/M5-T1a/run.sh` on `3e5cad66`: **ok, 165 checks** (step 0's 130 and its pin unchanged; the text's 35).
About 18 CPU s alone at load 24. `scripts/gate.sh --prove-reads M5-T1a` passes with only what the set declares. As a power check,
the same reading run against round 1's text (a scratch root holding `git show 0af49c2a:docs/…`) gives 5 FAIL (T1's example, T2
twice, T4 twice), and its `Consts1.lean` does not elaborate (T3).

**The set**, brought to round 2's text:
- `tools/Text1.java` now reads round 2. For each declaring class D that a read passing L38.1 to L38.3 and the name rule needs, it
  takes the **fixed batch**: every static final field D declares whose type 2.7 allows, from the parsed bytes, whatever the run
  reads. The batch is defined in a loader that holds D alone and read on one fresh 8 MiB thread; a failed definition,
  initialization or getter refuses the batch. The reading builds the whole identity graph first, then gives the reasons:
  - `CLINIT_SIDE_EFFECT` at every field that reaches an array referenced twice;
  - `NULL_ELEMENTS` at every field that reaches a null.

  The version, name and sharing refusals are `CLINIT_SIDE_EFFECT`. `F`, `D` and arrays of them are `FLOAT:<descriptor>` at L38.2.
  L38.3 has one opcode set, which a check compares with the text's bullets.
- New probes:
  - `NullShare.java` and `Floats.java` (javac);
  - the generated `Batch2`, `Batch2c`, `Batch3`, `Batch3c`, `Batch4`, `Batch4c`, `BadCV` and `GotoW`.
- A new check reads each recorded constant again, in a loader over all the probe's classes: the D-alone extraction equals the
  program-loader read for all 19 records.
- The pin `expected/text1.txt` moved where round 1 said it would: T1's runs, T2's code and parser lines, T3's `lean:` line, and T4's
  two readings collapsed to one. It also has the round-2 lines, and for each refused extraction the exception that refused it.
- `reads` adds `docs/ownership.md` (its L38 rows, for T2).
- The README has the table.

### Round 1's findings under round 2's text

- **T1** (a verdict that depends on the run). `AliasPair#f` is `CLINIT_SIDE_EFFECT` with entries {f}, {f, g} and {f, h}, which is
  2.7's own example ("`AliasPair`'s A and B are refused even with just entry f"). `NoAliasPair#f` is in, in every run (the power).
  `NullShare`'s four methods each have the same verdict alone and together.
- **T2** (codes with no 6.1 row). The codes in backquotes in 2.7, L38, section 7's L38 rows and `ownership.md`'s L38 rows are
  `CLINIT_SIDE_EFFECT`, `FLOAT`, `MUTABLE_STATIC`, `NULL_ELEMENTS`, `STATIC_ARRAY_WRITE`, `UNSUPPORTED_INSN` and `UNSUPPORTED_TYPE`.
  Each is a row of 6.1, and the header parser takes a REJECT header with each. Round 1's text gives the three `CONSTANT_*` codes,
  and both checks fail.
- **T3** (Lean names that do not exist). naming.md names `Java.ofBool`, `ofByte`, `ofShort` and `ofChar`. `Consts1.lean`, written
  from the text's names for `Baseline`'s six tables and `Scalars1`'s six scalars, elaborates against `lean/`'s `AchatesExec`.
- **T4** (two readings of the array clause). L38.3's bullets name the same 96 opcodes (as ASM reads them) that the reading
  admits. They name every array load and store and `arraylength`, `aaload` and `aastore` included. `Baseline` (javac's `byte[][]`
  literal) is in.

### Round 2's new sentences: probes, each in the set

- **Attribution** (`NullShare`, javac, no `aconst_null`: the null rows are what `anewarray` leaves). X is A's row, A has a null
  row, C has a null row, and Y stands alone. The verdicts are:
  - f (X): `CLINIT_SIDE_EFFECT`;
  - g (A): `CLINIT_SIDE_EFFECT` and `NULL_ELEMENTS`;
  - h (C): `NULL_ELEMENTS`;
  - k (Y): in.

  That is "a field that reaches both has both reasons", completed before any reason is given.
- **Invalid fields participate.** `Batch2`: A shares its array with a field named `a b`, which 2.2 forbids in a record and no
  method reads. `f` is refused, and `g`, which reads `a b`, is refused by the name rule. `Batch4` (version 52): A shares with G,
  whose reads are `MUTABLE_STATIC` because `reset()` writes it. `f` is refused, and `g` is `MUTABLE_STATIC`. Both controls, with
  two arrays, are in.
- **A failed getter or definition refuses the batch.** In `Batch3`, a static final `int` named `<clinit>` (a legal field name,
  JVMS 4.2.2) makes `findStaticGetter` throw `NoSuchFieldException`, whose cause is `NoSuchFieldError`. In `BadCV`, an `int`'s
  `ConstantValue` is a `CONSTANT_Long`, which is a `ClassFormatError` at the definition (T-N1). Both are refused, and their control
  (`x:I`, an Integer) is in.
- **T-N4.** `Floats#f`'s read of a `float[]` is `FLOAT:[F` at L38.2. `Floats#g`'s `int[]` passes L38.2, and the initializer's
  `fconst_1` and `fastore` are outside the grammar: `CLINIT_SIDE_EFFECT`.
- **T-N3.** `GotoW`'s initializer jumps forward over 32,800 bytes, and ASM writes the jump as `goto_w` (checked in the bytes). It
  is in.

### What I tried that did not break it (by reading)

- **Entry independence.** A read's verdict is a function of:
  - the reader and D (L38.1);
  - D and F (L38.2, the names, L38.3, the version);
  - D's batch (extraction and walk).

  The run still decides two things: whether an extraction runs at all, which matters only for a tool failure, and which constants
  the record keeps, which V-CST-1 fixes as exactly the lifted `load static` keys. Neither is a verdict.
- **The batch sees every sharing that an accepted read could meet.** L38.3's `putstatic` names only D's static finals of 2.7 types.
  The grammar has no call, no `new`, no `putfield` and no other class. So every array the initializer leaves reachable from a
  static is reachable from the batch, and cross-class sharing cannot be built. A cycle is impossible by type: `[[I` holds only
  `[I`.
- **Aliasing after the anchor.** At version 52 a method like `Batch4.reset()` can write G later, even to A's array. No accepted
  method can read G (`MUTABLE_STATIC`) or write through A (`STATIC_ARRAY_WRITE`). Writes from outside are `extracted_constants`
  parts 1 and 3, at the anchor.
- **Cost of the attribution.** The reachability per field is fields × nodes as 2.7 words it, with nodes at most N plus
  allocations. A linear form exists: a node referenced once belongs to exactly one field's tree. Nothing in the text's bounds
  breaks.
- **Validation.** V-CST-1 ("exactly the set of lifted `load static` keys") agrees with L38.5's pruning and with 2.7's "Refused
  methods contribute no record". `FLOAT:<descriptor>` at a getstatic has the detail that V-RSN-3 requires.

### Notes (not counted)

- **R2T-N1.** L38.4 still says "For each candidate declaring class", and round 2 removed the definition of "candidate". The only
  reading is 2.7's: each D needed by a read that passes L38.1 to L38.3 and the name rule. This needs a word (M5-T11 or M5-T1d).
- **R2T-N2.** 2.7 says that "V-RSN-4 requires its `at` to be the reading `getstatic`'s offset". The validator sees no bytecode
  (2.7's last paragraph, 10d), and a refused method has no body. So V-RSN-4 can require that the `at` is present, but not that it
  is a getstatic's; that is the lifter's obligation, for M5-T1d's tests. This is for M5-T1b's rows.
- **R2T-N3.** A field name that `findStaticGetter` cannot resolve (`<clinit>`) anywhere in D refuses every read of D (`Batch3`).
  That costs coverage only, and no class on record has one. The text's "Unwrap reflective/thread wrappers" before the VME test meets
  a `NoSuchFieldError` there, a `LinkageError`, and still refuses.
- T-N6 (the closed option list and the review tools' own JVMs) stays M5-T1d's reviewer step.

No gate was run by the reviewer: this is a text round, and the set ran alone and under `--prove-reads`. The builder's gate is on
record, and the operator's merge gate runs every step. `make t0` runs in the hook. **Merges after M5-T1-f2**; M5-T1b and M5-T1c
implement this text, and M5-T1d activates it.

