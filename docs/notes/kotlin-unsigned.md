# Kotlin unsigned rows: M6-T2a's text inputs and reading guide

Written 2026-10-13 by builder-trusted on lane S (4 CPUs, 12–15), starting at
`8b24cf10`. Step 0 is closed by decision "M6-T2a-r3": the second redesign,
with the person's sentence for part (b). This session writes specifications
only. No product code, fixture, golden, promise, main merge, gate or store
probe is part of the text-writing step. The lane-T continuation runs the gate
and requests review; the final table of admitted rows waits for the closure
listing and its review.

## 1. What was inspected

- `docs/notes/m6-t2a-r1.md` and its saved `probe.txt`, sections 1–6;
  `docs/notes/m6-t2a-r2.md` and its saved `probe.txt`, sections 1–7;
  `docs/reviews/M6-T2a.md`, all three step-0 rounds, including N17–N25 and
  `expected/forms.txt`. The r1 assertions superseded by r2/r3 are history,
  not new claims in the text: ranges need their positions, P2k reads every
  element, and v2 does not place definitions outside the parsed class path.
- `plan/M6-tasks.md`, KU1–KU5, "The notes, placed", "Every text task", the
  text's section and its implementation tasks; PLAN sections 3, 4, 6, 7, 8.
- M5's E1–E3, G and P1–P5 in IR 7.2, call and narrow-boundary rules; the
  existing ownership and naming tables, and the approved promise v2's
  unsigned bit comparison and external scope. The metadata text read from
  `M6-T1a` at `1548d2e8`, IR 6a: all three guards for the whole member,
  same-class signatures, context/extension/value order, no dispatch-receiver
  fact and no guessed hidden argument. No files were copied from that branch.
- [Integer, Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Integer.html#divideUnsigned(int,int))
  and [Long, Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Long.html#divideUnsigned(long,long)):
  unsigned quotient/remainder interpret the carrier bits as non-negative
  magnitudes, and the widening conversion zero-extends. The comparison API
  promises a sign; the exact −1/0/1 is the pinned implementation's measured
  result, not a stronger claim about all JDK implementations. The saved
  step-0 edge cells establish the zero-divisor exception on this pin.
- [JVMS 21, 4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1):
  the magic is `CAFEBABE`; the module flag marks a module rather than a class
  at versions that define it. The below-53 interpretation and definition
  failure cases are also read from round 3's pinned JVM probes, not inferred
  from a file named `module-info.class`.
- [JarFile.getManifest](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/jar/JarFile.html#getManifest())
  and [Attributes.Name](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/jar/Attributes.Name.html):
  CP2 reads the manifest through that API and its main attributes, using the
  case-insensitive attribute-name comparison. The r2/r3 loader probes hold
  the file-name/continuation cases. A search for an uppercase manifest name or a raw
  `Class-Path:` line would miss the planted case/continuation forms.
- The installed pinned jar's `UnsignedKt` and `Intrinsics` bytecode:

  ```sh
  javap -c -p -classpath frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar kotlin.UnsignedKt kotlin.jvm.internal.Intrinsics > build/m6-t2a-unsigned-javap.txt
  ```

  `uintCompare` flips the two int sign bits then calls `compare(II)I`;
  `ulongCompare` flips the long sign bits then calls `compare(JJ)I`. The two
  Intrinsics bodies are signed three-way comparisons returning −1, 0 or 1.
  Only the int overload is a root row. A closure edge is not an external row.

## 2. Measurement used, without another run

The saved r1 measurement reads the review set's 243 shapes, 16 added loop
functions, 45 closures, 898 edge cells, 615 C2 cells and 224 metadata facts.
R2 reads every class-naming instruction, not only calls, over 338 compiled
range functions (42 ill-typed progression tests retained as comments). R3
adds 26 functions and 21 class-path forms to the r2 forms, for 49 forms in
its reading. These are the text's evidence, not a new sample or input count.

The positional grammar in IR 7.2 includes tests of in-place closed/open/until
ranges and loops of those, downTo, and reversed closed/downTo ranges. It
does not include a reversed until/open loop, a tested downTo or reversed
range, a stored/passed/returned range, `contains` by name, `step` or a range
member. Equivalent spellings are judged by the resolved function; an
outside spelling that folds to listed calls is harmless. An operand's own
boxing or null operation is still its own construct.

The table has seven JDK and seven Kotlin descriptors, all with JVM meaning
sentences. The constructor rows are identity operations, not allocations;
the unsigned flag leaves JVM carriers and JSON spellings unchanged. J has
v2's scope; K requires the approved v4 text and its activation. P2k counts
magic-bearing descriptors even under trusted names, checks after-jar
elements too, and identifies the pinned jar by all its bytes. The person's
part-(b) clause is reproduced exactly and is attributed to v4 alone. It
neither relies on v2's standing condition 2 nor excuses the open L29 member.

Round 2's saved reach measurement is eleven roots, 94 methods, 20 classes,
zero reflective loaders and zero invokedynamic. Main's listing at the merge
(`4cf7bbba`, `reach counts`) records twenty roots, 104 methods of 24 classes,
zero reflective loaders and zero dynamic sites: the seven K rows, L29's
four signatures and KS4's nine constructors. IR 7.2 now uses that listing's
numbers (decision "M6-T2a-wording", item 5). The saved jar census remains
994 root classes and a versioned module descriptor; 47 packages. The
405-jar census stops 14 under CP1–CP4. No repeated census, gate, differential
or review-set record was run on lane S.

## 3. Written fixtures read by these rules (rule 3 (c))

The first search, retained as `kotlin-unsigned-inventory.py` and its output,
used suffix and path filters and missed eleven written constructs (text
round 1, F2). The repair repeats the search over **every tracked file**, with
**no filter on file type, suffix or path**, including pins, documentation,
module tests and generated-input drivers. Run from the repository root:

```sh
python3 docs/notes/kotlin-unsigned-search-all.py > docs/notes/kotlin-unsigned-search-all.txt
```

This is the method used to find the metadata text's missing inventory
entries. `git grep -a -l -E` searches every tracked blob on this task's
round-1 review head, main and the eight other current M6 branch heads;
`-a` searches binary blobs as text too. The saved output pins all ten
commit ids and the patterns and lists every distinct matching path/blob,
its categories and trees. No expected file is filtered out. Marked source
files retain complete headers, including default `*` parts. The patterns
cover unsigned classifiers, literals, conversions and helper names, then
class paths, module descriptors, versioned entries, manifests, jar writers,
links, backslash spellings, wrong-place/non-class files and library shadows.
The search found 2,846 distinct matching path/blobs, including 24 marked
source blobs; the full headers are saved. Candidates are read against the
constructs below; a helper's mention or a pin is evidence to inspect, not a
new verdict. Later files are outside this
committed snapshot.

| Written fixture or probe | What the text reads; scope of header derivation |
|---|---|
| `tests/fixtures/{java,kotlin}/pitfall/PitByteCompare.{java,kt}` | Both file parts (`*`): masked-byte comparisons remain ordinary signed-int operations. The method named `compareUnsigned` is user code, not a row. No unsigned metadata classifier or external J call is inferred. |
| `tests/fixtures/{java,kotlin}/tricky/AlgoLimbAdd.{java,kt}` | Both file parts (`*`): carry and comparisons built from bias/arithmetic, including the source comments naming a helper they avoid. No operation changes. |
| `tests/fixtures/java/spec/ConstInt.java`, `ConstLong.java` | Both file parts (`*`): search hits on the magic-number bit constants. They are scalar constant controls, not class files or class-path definitions; no new flag or row. |
| `tests/fixtures/java/spec/NamesRuntimeClasses.java` | All twelve explicit selectors in the saved header, including `UInt32#f(I)I`: a user name that is not a Kotlin classifier. The existing name-collision rule remains. |
| `tests/fixtures/review/M3-T1a/Intrinsics.kt` | All 29 header selectors are retained in the output; `ub-*([B)I` is the unsigned-array case read directly. It stays `UNKNOWN_EXTERNAL:kotlin.UByteArray#getSize-impl([B)I`, with no unsigned element flag. Its unmarked `programs/Intrinsics.asm` is a separate driver input. |
| `tests/fixtures/review/M3-T1c/Refusals.asm` | All 29 selectors retained; the analysed shadow Intrinsics is read on the assembler directory without a pinned-library element. P2k asks nothing of that run; L29's platform-owner rule still does. |
| `tests/fixtures/review/M4-T2a/tools/Scenarios.java`, `Index2a.java`, `Build2a.java` and `run.sh` | K1's user Intrinsics without a platform element remains analysed. **S26** holds a jar entry `p\Sub.class` declaring `p\Sub`: the backslash is part of the binary name, CP4 holds, and the existing class-record/name rule still refuses the method. **I1 to I4** cover non-class `p/Junk.class` files in a directory and jar (I1/I2: CF3 stops), a root module descriptor (I3: no class), and `p/Wrong.class` declaring `q/Other` (I4: CP4 stops as today). **S8 and S9** cover both first-hit orders of a name in two elements: CP4 reads both positions, and the index keeps the first definition. **D20 and D21** put `ACC_MODULE` on a dispatch target at 52 and 45.3: both are classes, so both remain dispatch candidates. CP1 stops S22, S27, S28; I6 stops with CP1's diagnostic; I5's versioned module descriptor is held. S23 and S29–S37 (directory/jar META-INF and classes named module-info) retain their class reading. These are generated scenario inputs, with their pins and run.sh read together. |
| `tests/fixtures/review/M5-T1-f1/tools/Form2f1.java`, `expected/form2.txt` | The class-path `module-info.class` with `ACC_MODULE` at version 53 declares a module, not a class. Its link remains `NOT_LINKED`; no model is inferred from its name. |
| `tests/fixtures/review/M5-F3b-f3/tools/lift/ReviewF3.java`, `expected/checks.txt` | L18.cf2, L18.asm and L18.crash read the root `module-info.class` through the index: a CF2 failure, an ASM refusal and an internal crash. Read their pinned class-path failure messages again in the class-path implementation's reviewer step if naming the element/entry changes the diagnostic. No pin is changed by this text. |
| `tests/fixtures/review/M5-T2a/Template.asm` | Its user's `kotlin/ranges/RangesKt___RangesKt` path has no platform element: P2k asks nothing. The missing/platform/user template rule retains its form. `JavaPkg.asm` supplies the separate java-package prohibition control. |
| `tests/fixtures/review/M6-T2a/kt/{Unsigned2a,Ranges2a,Extra3a,Side3a}.kt`, `java/kotlin/jvm/internal/Intrinsics.java` | All four Kotlin source files and the shadow are unmarked probes. The output retains their declarations, not verdict headers. Unsigned2a supplies the row/metadata census; Ranges2a and Extra3a the positional boundary; Side3a.g the part-(b) extracted-constant counterexample. |
| `tests/fixtures/review/M6-T2a/tools/{Rows2a,P2k2a,Forms3a}.java` and the set's other inputs | The set's complete `run.sh` inputs include Meta2a and Reach2a as well as those search hits. Read the saved `expected/{probes,meta,p2k,forms}.txt` and `reading.md`: J-only/call-free shapes need no K; K calls stay unknown until approved v4; CP/P2k shapes stop as IR 2.6 says. The JVM `member`, `mr`, `reflect` and `inject` readings are retained as evidence. |
| `M6-T1a` at `054389b9`, `review/M6-T1a/probes/{Ctx,Kn12,Kn2r3,Probe1}.kt` | Written metadata probes on that branch, not copied fixtures: their unsigned values and receiver/context slots read KU4. Their source blobs are pinned in the replacement search. |

The fifteen additional marked-source hits of the broader pattern are also
accounted for (all their selectors, including file-default parts, remain
in the output):

| Candidate | Reading |
|---|---|
| `java/ownership/OwnTypeLeafExtended.java`, `java/spec/DispatchUnreferencedImpl.java`, `kotlin/spec/DispatchUnreferencedImpl.kt`, `review/M4-T2a/LeafRule4.java` | Ordinary compiled classes in directories; the comments discuss class-path enumeration for leaf classes/dispatch. CP1–CP4 keep those definitions and their order. No special jar entry or shadow is supplied. |
| `java/spec/VerifierChoice{Class,Supertype}.asm` | Class-path supertype/version-50 refusal controls. The listings introduce no module descriptor, versioned path or library shadow; their verifier-choice rules stay in force. |
| `java/spec/ConstStringToExn.java`, `kotlin/spec/ConstStringToExn.kt` | Backslashes in exception-message strings, not entry names or binary names; CP4 does not judge those strings. |
| `kotlin/tricky/KtStep.kt` | Signed progression helpers are platform methods discussed in a class-path comment, outside KU1's unsigned rows. No flag or new row is inferred. |
| `review/M2-T1e/{AbsentRef,Closure,IrreducibleCaller,Linking}.asm`, `RefArgument.java` | Comments about absent/analysed/platform classes and the ordinary directory class path. Keep their ordinary linking, closure and type refusals; these are no CP1–CP4 special forms or P2k shadows. |
| `review/M4-T3a/Paths.java` | The broad class-path pattern also matches the source's `class Paths` and `class PathsDriver`. These are ownership cases, not class-path definitions with a special spelling. |

The inventory includes all marked candidate files' complete headers rather
than only one remembered method. CP1–CP4 also apply to every fixture's
class path globally; product fixture class paths are directories plus the
pinned library and need none of the refused jar forms (r2 5). The targeted
class-path inputs that exercise those forms are the generated review
scenarios above. The additional unmarked candidates in the full tracked-file output
include UTF-8 sort helpers using `Arrays.compareUnsigned`, bytecode plant
helpers using `defineClass`, and existing reader controls; they are not new
unsigned roots or new fixture verdicts.

At these F branch heads the U-group catalog entries (`KtUnsignedTypes`,
`KtUnsignedAdd/Mul/DivRem/Compare/Conv/Shift`, `JdkUnsignedInt/Long`,
`PitUnsignedHelper`) have no committed matching fixture. They are planned,
not a written inventory. The test writer derives their eventual headers
from the three specs, with the J/K activation boundary and out-of-place
forms; neither this note nor the search assigns a verdict from a catalog
name. No unsigned conformance case was found in these trees. Its operation
names are now fixed in naming.md for the cases to be written.

## 4. Forms kept for existing readers

The text was checked against `frontend/ir`'s `SpecDoc`/`SpecExamplesTest`
and `review/M1-T1a/tools/Canon.java`. The section-10 Violation column is
executable patches only; all original rows/cells are unchanged, and no
explanatory backtick span is appended to a patch. Sections 10a–10d and every
example block also stay byte for byte. M6's validator amendments are prose
in a separate 10g, not malformed historical violations. The code tasks will
add their own tests for the activated subset.

`review/M5-T2a/run.sh` takes naming.md from the M5 heading through the
external-template heading and requires exactly 29 models and 34 operations.
That slice is unchanged; the M6 table is after the entire external-template
section. Its template example block and header/model/site grammar are
unchanged, as are the IR external-template section and dropped-fill text.
Ownership 5.2's existing summaries/examples remain unchanged; unsigned
summaries are the separate 5.3. Class-path changes are additions in 2.6,
with the existing module-descriptor shorthand corrected to its flag/version
test, not changes to the class-record table's columns or shape.

No review file is reclassified on lane S. `docs/reviews/M6-T2a.md` keeps the
three rounds, and the person's closing decision is `8b24cf10`. The lane-T
continuation writes `status: requested` with `main...M6-T2a` after its gate;
the listing, code and activation tasks have their own reviewer updates.

## 5. Validation and handoff

The acceptance for this writing step is the document/reader-form audit,
`git diff --check`, and the normal t0 including its commit hook. The final
result is appended here after those checks. No T1/T2 result is claimed;
their table belongs to the lane-T continuation and the runs writer.

First foreground `make t0`: every check row ok; lint 1,227/1,227, no
affected fixture or differential, Lean build successful. Exit 2 solely
over the CPU budget: W93.9/180 s, C249.0, f1.00, C/f249.0/240.0 s, Q4/1;
Gradle W86.0 s, accounted daemon CPU237.0 s. Both probe readings CPU1.4 s,
f1.00. No failed step or limit end. Lane S's required retry follows,
without a load wait or any limit change. The separate meaning sentences
for each index stop were completed before that retry.

Second foreground `make t0`: **PASS, exit 0**, every row ok. W73.5/180 s,
C216.1, f1.00, C/f216.1/240.0 s, Q4/1; the wall-over-budget note is not a
CPU-budget failure. Gradle W65.8 s, daemon CPU205.4 s; lint 1,227/1,227;
build/goldens/diff have zero affected fixtures; Lean build successful.
The complete final table, with no step failure or limit end:

| Step | Result | Wall s | Remaining limit s | Own CPU s |
|---|---|---:|---:|---:|
| content hash of the checkout | ok | 1.2 | — | — |
| gradle test (excluding deep, gate) | ok | 65.8 | 176.2 | 0.8 |
| install the achates command | ok | 0.1 | 109.7 | 0.2 |
| achates fixtures lint | ok | 0.4 | 109.5 | 0.6 |
| achates fixtures build (--affected) | ok | 0.5 | 109.1 | 0.8 |
| achates fixtures list | ok | 0.5 | 108.5 | 0.7 |
| golden IR and Lean of the fixtures (--affected) | ok | 0.5 | 108.0 | 0.8 |
| lake build AchatesExec | ok | 0.1 | 177.7 | 0.0 |
| achates diff --affected --profile smoke | ok | 0.3 | 107.4 | 0.5 |
| gradle daemons | accounting | — | — | 205.4 |
| the gate's own shell | accounting | — | — | 6.1 |

Q comes from cpuset 12–15 and cpu.max 400000/100000. The probe at 0.0 s
took 0.9 wall s, 1.4 CPU s, factor 1.00 (quiet CPU 1.9 s). No host-load
wait, bypass or timing-rule change. The document audit passed for the old
validator/example/template/summary slices and all fourteen candidate,
meaning, model and operation rows; each of five index stops has an explicit
section-4 sentence. `git diff --check` passed. The normal commit hook runs
t0 again on the staged handoff. No gate or review request on this lane.
