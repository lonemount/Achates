# Review set M5-T1a: step 0 on the closed form of `CLINIT_SIDE_EFFECT`, rounds 1 to 6, and the text's rounds 1 and 2

The reviewer's step 0 of M5-T1a (`plan/M5-tasks.md`, "Task 1: the design" and M5-T1a's "Reviewer step 0"). The record is
`docs/reviews/M5-T1a.md`: "Step 0" for round 1, on the first form; "Step 0, round 2" for the redesign (decision "M5-T1a, the
redesign"); "Step 0, round 3" for the second redesign (decision "M5-T1a, the second redesign"); "Step 0, round 4" for the third
redesign and M5-T1-f2's reader rule CF1 to CF3 (decision "M5-T1a, the person's fourth round and the third redesign"), which the
person allowed; "Step 0, round 5" for the fourth redesign and M5-T1-f2's CF4 (decision "M5-T1a, the person's fifth round and the
fourth redesign"), which the person allowed; "Step 0, round 6" for the fifth redesign (decision "M5-T1a, the operator's sixth
round and the fifth redesign"), the last round, which the operator allowed under the person's standing OK. There is no text and no
code yet: the probes attack the design D1 to D5 and CF1 to CF4.

**The property** (`plan/M5.md`, "Reviewer scope"; `docs/promise/assumptions.md`, `extracted_constants` part 1 and the anchor):
when a lifted `getstatic` reads a field F of a class D and D1 to D5 hold, the constant that D4 extracts is a function of D's bytes
alone, and it is what every execution under the promise reads at F's anchor. The extraction neither fails, hangs, nor differs between
runs or hosts.

**Run:** `tests/fixtures/review/M5-T1a/run.sh [--deep] [--update] [<repo root>]`. The gate runs it. About 18 CPU s (165 checks: step
0's 130 and the text's 35; measured alone at load 24), and about 5 more with `--deep` (168) (MultiTall's JVM read, and the L32 probe through `bin/achates extract`). It needs java, javac, jar and the
CLI's install (`bin/achates --version` builds it): the test assembler (`achates.fixture.Assembler`) assembles the listings, and the
pinned ASM jars generate the probes the assembler cannot write. `reads`: `cli`. No golden and no product code are read; `--deep`
runs the CLI's `extract` on two generated class files.

**No marker.** The probes carry no `// achates-fixture`: the reason codes are for M5-T1a's text to name, and the directory waits
for the constants tasks (`STATUS.md`, "Waiting fixtures"). M5-T1d's step 1 makes them module tests. Once M5-T1a's text names its
codes, a later round can give some of them headers.

## How a probe is read (rounds 4 to 6: the third to fifth redesigns)

`tools/Probe5.java` first prints, for each group of classes (one class path), the class files that **the reader's rules** refuse
(round 4; M5-T1-f2's CF1: a `CONSTANT_Utf8` entry that is not the standard modified UTF-8 of the string that ASM's `ClassReader`
decodes from it, decoded step for step as ASM does and encoded again by JVMS 4.4.7; CF2: two fields, or two methods, with one name
and descriptor; round 5's CF4: an attribute whose name is one of JVMS Table 4.7-B's in a class file whose version, major and
minor, is below the one where the table first defines it, read from the bytes in every attributes table: the class's, each
field's, each method's, each `Code` attribute's, each record component's). Then it takes each class with a method `f()` (the read a lifted method makes: its first `getstatic`) and prints:
- **CF3** (round 4): "the run STOPS before D1" when the reader's class file or D's is one that the rule refuses. The other lines
  still print what D1 to D5 would do, as evidence.
- **D1:** the field that the reference resolves to by JVMS 5.4.3.2 (the class, then its superinterfaces, then its superclass,
  over the probe's classes and the JDK's), by the names as ASM decodes them, and whether it is accessible from the reader by
  5.4.4, nestmates included: a class's `NestHost` counts only when the host is in its package and lists it, at every class-file
  version, as the design's words and ASM read it; round 4 adds both versions to the line when either is below 55, where the pinned
  JVM does not read the two attributes (F8). Round 5: when the nest host is a third class, neither the reader nor D, the line
  says so, and the next line says whether the JVM loads that class over the probe's classes (F9). When D declares more
  than one field that ASM reads as F's name and descriptor, the line says so; when the reader's or D's class file holds a name
  whose bytes are not the modified UTF-8 that its decoded string encodes to (an overlong form), a line gives the bytes (round 3).
  Since round 6 this line is the JVMS's reading, the contrast. **The form's D1 is the next line, "D1 link"** (the fifth redesign,
  "Loaded before the read"): the `getstatic` is linked as `docs/ir-spec.md` L19 links a call, in its strict form. The reference
  names D (the class that the instruction names declares the field, by name and descriptor; a field that JVMS 5.4.3.2 finds only
  in a supertype is not linked); D is public or in the reader's package; F is public, or protected or package-private with D in
  the reader's package, or private with the reader D itself. No nest attribute and no supertype is read. A reference to a class
  that is not analysed is `UNSUPPORTED_INSN:getstatic`, as before.
- **D2:** D is a class, its superclass is `java/lang/Object`, and it **declares no superinterface**; F is `static final` with
  D2's types; and **the scan**: no method of D not named `<clinit>` has a `putstatic` with F's name and descriptor, whatever
  class it names.
- **D3:** every method of D named `<clinit>`, whatever its descriptor and flags: a method of the name without code, handlers,
  backward branches, the instruction list (with `ldc` by the constant's tag), `wide` (read from the code bytes, which ASM hides),
  the counts (the int constant pushes just before an allocation, none negative), and the **elements created**, summed exactly
  with `BigInteger`, beside the first form's sum of counts. The line also gives the frame. "IN for N >= E" names the element
  count E.
- **D4:** on a **fresh thread of 8 MiB**, D defined from its bytes in **a loader that holds D alone**: its parent is the platform
  loader, and asked for any other name it records the name and gives what the platform loader gives, or nothing. D is
  initialized, and F read by **`findStaticGetter`** on a private lookup in D. A `VirtualMachineError` is "a failure of the tool";
  another throwable of the initialization, or of the read, is a refusal. Twice, each time in a fresh loader; a line lists the
  names the loader was asked for until the read. Then once over the probe's classes (the first redesign's loader): a "contrast"
  line when that differs. Where core reflection by name alone (the first form's "by reflection") reads otherwise, another
  "contrast" line says so. D4 is not run where D3 counts more than 10^7 elements. Round 6 (R5-N2): a D whose **major** version is
  50 is refused before D4 defines it; a line says so, and the D4 lines that follow are the pinned JVM's, as the contrast.
- **D5:** the walk **from the value itself**, by identity: a `null` value, `null` elements, arrays reached more than once, and the
  leaves of the value as a tree; a value of a primitive type, a **scalar constant**; and two static final array fields of D that
  name one array. Round 4 (R3-N2): **names the IR can write**, by `docs/ir-spec.md` 2.2 for each part of D's name and for F's
  name (none of U+0000 to U+0020, U+007F, `. ; [ / # ( ) < > " \`), with no unpaired surrogate.
- **form:** the first of D1 to D5 that refuses, or "IN for N >= E" with the value.
- **JVM:** what `f()` does in a fresh loader over the probe's classes, twice, on the main thread; and `f()`, `reset()`, `f()` for
  a class with a `reset()`. Round 6: `f()` once more, in a loader that records every name the JVM asks it for from the moment
  the reader is loaded, linked and initialized to the end of `f()`: the classes that the read itself makes the JVM load. For a
  read that D1 links, any name but D and `java.lang.Object` gets a line (none does). For a read that D1 does not link, the names
  beyond the reference's class and `Object` get a "contrast" line (F9's hosts: the recorder's power). A line per group counts
  the reads that D1 links.

More runs, in child JVMs (`run.sh`):
- `--frame` under `-Xint` and under `-Xcomp`: BigFrame and MaxFrame (65,535 + 65,535 slots, the format's largest), the caller on a
  1 MiB thread 0 or 1,000 frames deep, extracted on the caller's own thread (the first form) and on a fresh thread of 8 MiB.
- `--chain` (round 2's F6): DeepIface (D implements the first of a chain of 1,420 interfaces, none with a `<clinit>`) and
  DeepSuper (a second method of D, `static C1559 g(C0)`, makes the verifier load a chain of 1,560 superclasses), each on the fresh
  thread: under `-Xint`; under `-Xbatch` as the first extraction; under `-Xbatch` after ten extractions of chains of 600 over the
  class path (the same flags). Each JVM extracts D alone (the second redesign), then over the class path (round 2's loader: the
  contrast that shows F6). The mode `topdown` (round 2's tried repair) stays for M5-T1-f1; `run.sh` no longer runs it.
- `--env` (rounds 3 and 4), in three JVMs: D4's check before first use against JVM options: round 3's check (no input argument
  starts with `-javaagent`, `-agentlib` or `-agentpath`) beside round 4's (every input argument on a closed list, which
  `Probe5.ARG_LIST` writes from the launchers the architect measured and the set's own modes), with an "env form" line per class. The second JVM loads `tools/Agent5.java` as a Java agent by `-Xruninstrument:<jar>`, puts
  two classes on `-Xbootclasspath/a`, adds the incubator module `jdk.incubator.vector`, and puts the pinned ASM on the module
  path as a named module. Four classes, each extracted D alone: AgentD (T = {1} by its bytes; the agent rewrites it), LinkVec,
  LinkBcp and LinkAsm (a second method of D whose verification needs an IntVector as a Vector, a `review/bcp` Derived as a Base,
  an ASM ClassWriter as a ClassVisitor). The third JVM (round 4) takes `-Xbootclasspath/a` from `JAVA_TOOL_OPTIONS` and
  `-Djava.system.class.loader=review.Probe5$Sys5` from an options file (`-XX:VMOptionsFile`).
- `--l32` (`--deep` only; outside the round): writes `review/Fp` (65) and `review/Rd` (47, a `getfield Fp.x` through an overlong
  name), prints the JVM's `Rd.h()`, and `run.sh` lifts `review.Rd#g(Lreview/Fp;)I` with `bin/achates extract`.

In the main JVM, after the groups (round 5): `Old45`'s `g()I` (`bipush 7`, `ireturn`) at 45.3, the same bytes at 45.0, and at
45.0 with the `Code` attribute in the layout of 45.0 to 45.2 that the old JVMS gave: what the reader's rules do, what ASM reads,
and what the JVM's `g()` does.

`expected/probes.txt` pins the gate part's output. `run.sh` compares the output with it, and checks by the lines that carry them
that each finding of rounds 1 to 3 is now refused or handled (F7 by the reader's rule; R3-N1 to R3-N3 by the third redesign's
words), that F6 and F7 still show to the JVM or over the class path, that round 4's F8 is handled by CF4 and still shows to the JVM, and
that round 5's F9 is refused at D1 by the fifth redesign and still shows to the JVM. Round 6 adds: the reads that D1 links with a
nest host the JVM cannot load (in, and the JVM reads them), the class that the reference names (javac's `S6R`), the costs,
version 50 by its major, the recorder's line for each group and its power, and that every probe in the form whose D4 ran has a
JVM read that returns. Under `--deep` the L32 line passes as `main` lifts it today or as the run stops at `Rd` once M5-T1-f2 is
in.

## Round 1's probes, under the first form and under the redesign

| File | Classes | The first form (round 1) | The redesign (round 2) | The pinned JVM |
|---|---|---|---|---|
| `Baseline.java` | `Baseline` | in: javac's tables, `new long[3][4]` as `multianewarray [[J 2` (sum 21) | in for N >= 29 (the elements created), extracted `{3,1,4}` | extracted value = JVM reads |
| `MultiProduct.asm` | `MultiWide`, `MultiDeep`, `MultiTall` | in, with sums 2000, 6000, 120: **F1** | counts 1,001,000, 8,004,002,000 and 2^61 − 2 elements: outside for every N below | 1,001,000 elements; `OutOfMemoryError`; `OutOfMemoryError` (`--deep`) |
| `ClinitNotStatic.asm` + generated `ClockInit3` | a public, a private synchronized, an abstract-with-code `<clinit>()V` at version 49 | in under reading S: **F2** | outside: every method named `<clinit>` is read, and the one HotSpot runs calls `System.nanoTime` | T differs between two fresh loaders |
| generated `BigFrame`, and `MaxFrame` (round 2) | 60,000 + 50,000 and 65,535 + 65,535 slots | in; overflow at depth 1,000 interpreted: **F3** | extracted on the fresh 8 MiB thread, the caller 0 or 1,000 deep, interpreted and compiled | on the caller's 1 MiB thread: overflow |
| `DupNames.asm` | `T:[I` and `T:[J` | by name alone, `{11}`: **F4** | `findStaticGetter` by name and type: `{22}` | `f()` = 22 |
| `NullTop.asm` | `NullTop` (no `<clinit>`), `NullCopy` | the value `null` passes: **F5** | refused: D5 walks the value itself | `NullPointerException` |
| `ResolveOrder.asm` | `RoE`, `RoI`, `RoD` | D2 refuses (an interface): P1 | the same | `f()` = 2 |
| `PrivateRead.asm` | `PrC`, `PkC` | not accessible: P2 | refused at D1 | `IllegalAccessError` |
| generated `CondyClock` | a dynamic constant on the clock | outside: P3 | outside, by the constant's tag | T differs between loaders |
| `SuperIface.asm` | `SiD` implements `SiI` (a `<clinit>`, a default method) | D2 refuses: P4 | the same | `SiI`'s `<clinit>` runs |
| generated `NarrowConst` | narrow values out of range | P5 | unchanged | reflection reads what `getstatic` reads |
| `ResetV52.asm` | `Reset52`, `Reset53` | in: N1 | outside: D2's scan finds `putstatic T` in `reset()` | at 52, `reset()` replaces T |
| `SharedRows.java` | `A40`, 41 arrays, 2^40 leaves | in: N2 | in; walked by identity, 41 arrays | `f()` = 1 |
| `MissingType.asm` | a field of a type on no class path | in; core reflection throws: N4 | in; `findStaticGetter` reads `{4}` | `f()` = 4 |

## Round 2's probes

| File | Classes | What the redesign does | The pinned JVM | Verdict |
|---|---|---|---|---|
| `Counts2.asm` | `Wrap64` (`[[[I`, 239075442, 110376, 699052), `Wrap32` (65536, 65536), `LdcMax` (2^31 − 1 by `ldc`) | counts 2^64 + 2, 4,295,032,832 and 2^31 − 1 elements, exactly: outside for every N below. In 64-bit (or 32-bit) arithmetic the first two wrap to 2 (65,536) | `OutOfMemoryError` | pass (pins M5-F3b's fixed-width mutant) |
| `Counts2.asm` | `ZeroFirst` (0, 2^31 − 1), `ZeroMid` (3, 0, 2^31 − 1), `NegAfterZero` (0, −1) | 0 and 3 elements: in, extracted; a negative count: outside | the empty `[[I`, three empty rows; `NegativeArraySizeException` | pass |
| `Counts2.asm` | `FewerDims` (`multianewarray [[[I 2`), `FewerFilled` (`multianewarray [[I 1`, rows by `newarray`) | 8 elements, six `null`: refused at D5; 4 elements: in | `NullPointerException`; `{{0},{0}}` | pass |
| `Clinits2.asm` | `AllClinit` (an inert `<clinit>(I)V` that calls the clock), `NoCodeClinit` (an abstract `<clinit>(I)V`), `ClinitIWrites` (an inert `<clinit>(I)V` that writes T), `WideLocal` (`istore 300`) | outside, outside, in (`{7}`), outside | `{7}`; `ClassFormatError` (below 51 HotSpot makes every `<clinit>` static, so it needs code); `{7}`; 1 | pass (coverage only) |
| `Writes2.asm` | `InitWrite` (`<init>` writes T), `SubWrite` (`putstatic SubWriteE.T`) | outside: the scan | `reset()` replaces T | pass |
| `Writes2.asm` | `UnsafeWrite` (52), `UnsafeWrite65` (65): `reset()` writes T through `sun.misc.Unsafe` | in: the scan sees no `putstatic` | `reset()` replaces T at 52 and at 65 | note (R2-N1) |
| generated `MhWrite52`, `MhWrite53` | `reset()` invokes an `ldc` of a `REF_putStatic` method handle of T | in | `IllegalAccessError` at every version: no write | pass |
| generated `NameClinit`, `NameInit`, `NameQuote`, `NameLine` | fields named `<clinit>`, `<init>`, `a b"c`, `a\nb»«` | `findStaticGetter` throws `NoSuchFieldException` for `<clinit>`; reads the others | `f()` reads each | note (R2-N2) |
| generated `NtD`/`NtC`, `NlD`/`NlC` | a private field read by a listed nestmate, and by a class whose `NestHost` does not list it | accessible; refused at D1 | `f()` = 1; `IllegalAccessError` | pass (pins D1's nestmate reading) |
| `Values2.asm` | `ScalarConst` (`T:I` = 5, `U:J` = −3) | D5's sentence, as written, refuses a value that is not an array | `f()` = 5 | note (R2-N3) |
| `Values2.asm` | `SharedFields` (T and U one array), `SharedRow` (`{r, r}`) | walked by identity; the record's choice is M5-T1a's | `f()` = 7 | pass (pins it) |
| generated `DeepIface`, `DeepSuper` (`--chain`) | D's supertypes from the class path: 1,420 interfaces, or 1,560 superclasses the verifier loads | D2 and D3 hold. On the fresh 8 MiB thread: `StackOverflowError` (a failure of the tool) interpreted and as a first extraction under `-Xbatch`; extracted after ten extractions under the same flags | extracted with a loader that defines supertypes first | **F6** |

**F6 is a finding**: the form admits a class whose extraction fails or not depending on what the JIT has compiled. **The notes**
(R2-N1 to R2-N3) are carried by the promise or cost coverage only. The record has each one's reasoning.

## Round 3's probes, under the second redesign

| File | Classes | What the second redesign does | The pinned JVM | Verdict |
|---|---|---|---|---|
| generated `OvlTwin` (version 47) | T:[I named `A` in plain bytes (41) = {1}, and one named `A` in an overlong form (c1 81) = {2}; `f()` reads the overlong one | D1 resolves `A:[I` (ASM sees two fields `A:[I`), D2 and D3 hold, D4 reads `findStaticGetter(D, "A", int[].class)`: the plain field, `{1}`. IN | `f()` = 2 | **F7** |
| generated `OvlRef` (47) and `OvD` (65) | `OvlRef.f()` reads `OvD.A` through the overlong name; `OvD` declares the plain `A` = {1} | D1 resolves it to `OvD.A`; IN, `{1}` | `NoSuchFieldError` | **F7** |
| generated `OvlCtl`, `OvlOnly`, `Ovl48` | the plain field read (control); the overlong field alone; `OvlTwin` at version 48 | `{1}`; refused at D4 (the read throws `NoSuchFieldException`); refused at D4 (`ClassFormatError`) | 1; 2; `ClassFormatError` (HotSpot rejects overlong forms from version 48) | pass |
| `Loader3.asm` | `LinkJdk` (the verifier loads `AbstractList`, `ArrayList`), `LinkPath` (`LpBase`, `LpDerived` of the listing), `ThrowPath` (`athrow` of the listing's `LpExn`), `IfaceJdk` (implements `Serializable`) | in, `{1}`; refused at D4 (`NoClassDefFoundError`), extracted over the listing; refused the same way; OUTSIDE at D2 | 1, 2, 3, 4 | pass (coverage, as `docs/notes/m5-t1a-redesign2.md` section 3 measured) |
| `Loader3.asm` | `OldMerge` (49) and `NewMerge` (52): the same join of `MgP` and `MgQ`; `OldMergeJdk` (49): of `ArrayList` and `LinkedList` | refused at D4: the inference verifier loads both to merge them; in, `{6}`: the split verifier checks both against the frame's `Object` and loads neither; in, `{7}` | 5, 6, 7 | pass (pins the verifier's questions for M5-T1d) |
| `Scalars3.asm`, generated `ScalarCV`, `NarrowConst` | a scalar with no initializer, `C` = −1, `Z` = 2, a `ConstantValue` of 7 for a `J`; the narrow values | 0, 65535, false, 7: scalar constants; `findStaticGetter` D alone reads every narrow value as `getstatic` does | the same | pass |
| generated `NameNul`, `NameSurr`, `NamePair` | fields named `a\u0000b`, `a\ud800b` (an unpaired surrogate), `a\ud83d\ude00b` | read, `{1}` | `f()` = 1 | note (R3-N2: the IR's strings cannot carry an unpaired surrogate) |
| `--env` | `AgentD`, `LinkVec`, `LinkBcp`, `LinkAsm`, without and with `-Xruninstrument`, `-Xbootclasspath/a`, `--add-modules jdk.incubator.vector,org.objectweb.asm`, `--module-path <asm>` | D4's check finds no agent in both JVMs. Without the options: `{1}`, and the three others refused at D4. With them: `{5}`, and the three others extracted | | note (R3-N1) |
| `--chain` | DeepIface, DeepSuper | refused at D4 D alone (`NoClassDefFoundError`) interpreted, first under `-Xbatch` and after ten extractions over the class path; DeepIface also OUTSIDE at D2. The contrast over the class path still overflows first and extracts after the warm-up | | F6 handled |
| `--l32` (`--deep`) | `Rd` (47) reads `Fp.x` (65) through an overlong name | the product lifter lifts `review.Rd#g(Lreview/Fp;)I` with the field place `review.Fp.x` | `NoSuchFieldError` | outside the round: L32 has F7's road (a follow-up) |

**F7 is a finding**: the form admits a class whose extracted constant is not what the pinned JVM's `getstatic` reads (OvlTwin),
and a read that the pinned JVM cannot resolve (OvlRef). D1 to D5 read a field's name as the string ASM decodes; HotSpot compares
the class file's bytes, and below version 48 accepts two encodings of one string. The record has the reasoning and the repairs.

## Round 4's probes, under the third redesign

| File | Classes | What the third redesign does | The pinned JVM | Verdict |
|---|---|---|---|---|
| generated `OvlTwin`, `OvlCtl`, `OvlOnly`, `OvlRef`, `Ovl48` (round 3) | an overlong `A` (c1 81) | the run stops before D1: CF1 (all five), CF2 (`A:[I` twice in `OvlTwin`, `OvlCtl`, `Ovl48`) | 2; 1; 2; `NoSuchFieldError`; `ClassFormatError` | F7 handled |
| every earlier probe | | CF1 and CF2 refuse no other class file (one `CF` line in the output) | | pass |
| generated `NameNul`, `NameSurr`, `NameInit`, `NameQuote`, `NameLine`, `NamePair` | names with U+0000, an unpaired surrogate, `<`, a space, a line break; a supplementary character | refused at D5 (names the IR can write); `NamePair` in, `{1}` | 1 each | R3-N2 handled |
| `--env`, three JVMs | `AgentD`, `LinkVec`, `LinkBcp`, `LinkAsm` | the plain JVM passes the closed list (`{1}`, the three others refused at D4); the JVM with `-Xruninstrument`, `-Xbootclasspath/a`, `--module-path`, `--add-modules` fails it, and so does the third, whose `-Xbootclasspath/a` comes from `JAVA_TOOL_OPTIONS` and whose `-Djava.system.class.loader` comes from an options file: every method that reads a constant is a failure of the tool | the class that `-Djava.system.class.loader` names runs before `main`; `-XX:VMOptionsFile` itself is no input argument, what it holds is | R3-N1 handled; note R4-N3 |
| `Loader3.asm`; generated `Fm50`, `Fm50F`, `Fm51` (versions 50, 50, 51) | round 3's merge of two classes of the class path; `Fm50` has no StackMapTable, `Fm50F` has it, `Fm51` has none | `OldMerge` refused at D4, `NewMerge` `{6}`; `Fm50` refused at D4: the type checker fails, and HotSpot verifies a version-50 class again with the inference verifier, which loads `FmP`; `Fm50F` `{9}`; `Fm51` refused (`VerifyError`) | 8, 9, `VerifyError` | R3-N3 handled; note R4-N2 (the sentence at version 50) |
| generated `NestOld` (reader 52, D 52), `NestOldA` (reader 55, D 54), `NestOldB` (reader 54, D 55), `Nest55` (55, 55) | round 2's `NtC`/`NtD` (a private static final `T` read by a nestmate) at other versions | D1: accessible to a nestmate (ASM reads `NestHost` and `NestMembers` at every version); D2 to D5 hold: IN, `{1}` each | `IllegalAccessError` for the three below 55 (HotSpot reads the two attributes only from 55); `Nest55`: 1 | **F8** |

**F8 is a finding**: the form admits a constant where the pinned JVM's `getstatic` throws `IllegalAccessError`. D1's "nestmates
included" reads `NestHost` and `NestMembers` as ASM does, at every class-file version; HotSpot reads them only from 55, on both
sides. The record has the reasoning and the repairs.

## Round 5's probes, under the fourth redesign

| File | Classes | What the fourth redesign does | The pinned JVM | Verdict |
|---|---|---|---|---|
| generated `NestOld`, `NestOldA`, `NestOldB` (round 4) | a nest attribute below 55 | the run stops before D1: CF4 (`NoD`, `NestOld` at 52, `NaD` at 54, `NestOldB` at 54) | `IllegalAccessError` | F8 handled |
| every earlier probe, the listings included | | CF4 refuses no other class file: two `CF` lines in the output, round 3's (CF1, CF2) and round 4's (CF4) | | pass |
| generated `H5dup`, `H5both`, `H5len`, `H5src` with their `D` and `R` (all 65) | D (`private static final T:[I` = {1}) and the reader name a third class, the nest host, which lists both; it holds `NestMembers` twice, `NestHost` and `NestMembers`, a `NestMembers` two bytes longer than its count, `SourceFile` twice | CF1, CF2 and CF4 pass. D1: nestmates through the host as ASM reads it; D2 to D5 hold: IN, `{1}` each | the host does not load (`ClassFormatError`), so each class is its own nest host (JVMS 5.4.4): `IllegalAccessError` | **F9** |
| generated `H5fin` (the host's superclass `Fin5` final); javac's `HfOuter$A`, `HfOuter$B`, `HfOuter` (`HfOuter.java`, then `HfBase.java` alone with `HfBase` final) | the same shape, every class file well-formed; javac writes it for two nested classes | IN, `{1}` | the host does not load (`IncompatibleClassChangeError`): `IllegalAccessError` | **F9** |
| generated `H5ok`; `H5miss` | the control; the host's superclass on no class path | IN, `{1}` each | 1; `IllegalAccessError`, where the JVM does not find `Gone5` (outside A, standing condition 1) | pass; contrast |
| generated `H5rdup` (the reader holds `NestHost` twice, D the host), `H5ddup` (D the host holds `NestMembers` twice) | | IN (L12 links the reader, and meets its `ClassFormatError` before any lift); refused at D4 (`ClassFormatError`) | `ClassFormatError` | pass: kind (iii) holds for the reader and D |
| generated `Nest551` and `N551D` (55.1) | round 2's nestmates at major 55, minor 1 | parsed (CF4 by major and minor); IN, `{1}` | 1 | pass |
| generated `Fm50W` (50) | T = {11}; `h(I)I` joins with a frame that says local 0 is a `float` | IN, `{11}`: the type checker fails, the inference verifier links D and loads nothing | 11 | pass (R4-N2's words); note R5-N2 |
| generated `Old45` (main JVM) | `g()I` at 45.3; at 45.0; at 45.0 with the old `Code` layout | parsed; the run stops (CF4: `Code` at 45.0); the reader cannot parse it | 7; 7 (HotSpot reads `Code` at 45.0 in the 45.3 layout, as ASM does); `ClassFormatError` | pass (CF4 is stricter than the pinned JVM there: cost only, none measured) |

**F9 is a finding**: the form admits a constant where the pinned JVM's `getstatic` throws `IllegalAccessError`, inside A (standing
conditions 1 and 2). D1 reads the nest through a third class that no JVM has loaded before the read: neither L12 (the reader)
nor D4 (D alone). The fourth redesign's kind (iii) says a class file the JVM refuses is met "where it reads the bytes: D4 for D,
L12 for the reader's class, and standing condition 1 for any other class that the program's JVM cannot load"; for the nest host,
standing condition 1 keeps the `LinkageError` of a class found with the same bytes inside A. The record has the reasoning and the
repairs.

## Round 6's probes, under the fifth redesign

| File | Classes | What the fifth redesign does | The pinned JVM | Verdict |
|---|---|---|---|---|
| round 5's `H5ok`, `H5dup`, `H5both`, `H5len`, `H5src`, `H5fin`, `H5miss`; javac's `HfOuter$A` | a private field of another class, through a third nest host | refused at D1 (not linked: F private, the reader not D), whether the host loads or not | `IllegalAccessError` where the host does not load; the recorder sees the host asked for at the read | F9 handled |
| round 2's `NtC`, round 4's `Nest55`, round 5's `Nest551`, `H5rdupR`, `H5ddupR` | nestmates whose host is D | refused at D1 | 1 (`H5rdupR`, `H5ddupR`: `ClassFormatError`) | pass (a cost: the JVM reads 1) |
| round 1's `RoE` | the reference names the reader; T is declared in its interface `RoI` | refused at D1 (the reference names a class that declares no T) | 2 | pass |
| round 4's `Fm50`, `Fm50F`, round 5's `Fm50W` (50.0) | version 50 | refused at D4 for the version; the pinned JVM's D4 lines stay as the contrast (`NoClassDefFoundError`; `{9}`; `{11}`) | `NoClassDefFoundError`; 9; 11 | pass (R5-N2) |
| generated `H6self`; `H6pkgD`/`H6pkgR`; `H6protD`/`H6protR`; `review/p6/H6pubD` with `H6pubR` (all 65) | reads that D1 links (F private read by D itself; package-private and protected in D's package; public from another package), each D with a nest host the JVM cannot load (`NestMembers` twice, `SourceFile` twice, a final superclass) | linked; IN, `{1}` | 1: no nest test (`H6self`: D reads its own private field, JVMS 5.4.4's nestmate test succeeds at its first line; the other paths read no nest) | pass |
| javac's `S6R`, `S6Sub`, `S6D` (`S6.java`, then `S6D.java` alone with `S6D` final) | `S6R` reads `S6Sub.T`; T is declared in `S6Sub`'s superclass `S6D` (javac writes the qualifying type, JLS 13.1) | refused at D1 (the reference names `S6Sub`, which declares no T). Round 5's D1 resolved through `S6Sub` and let it in, `{1}` | `IncompatibleClassChangeError` (`S6Sub` cannot inherit from final `S6D`) | pass: the second member of F9's family, closed by the link |
| generated `S6okD`/`S6okSub`/`S6okR`; `review/p6/P6D` with `P6R` | the same reference shape, all loading; a protected static T read by a subclass in another package | refused at D1 | 1; 1 | pass (costs; L19 (c)) |
| generated `Fm50W1` (50.1) | `Fm50W` at minor 1 | refused at D4 (major 50) | 11: HotSpot fails over at 50.1 too, where JVMS 4.10 gives the choice at 50.0 only | pass; note R6-N1 |

Every read that D1 links in the set (the recorder's lines) makes the JVM ask the probe's loader for D and `java.lang.Object` only.
Every probe in the form whose D4 ran has a JVM read that returns (the pin holds both values). Round 6 found nothing; notes R6-N1
(version 50 is major 50) and R6-N2 (the cost of no nestmate on the JDK image) are in the record.

## Files

- `*.asm`, `*.java`: the probes. Each header says what D1 to D5 do with it and what the JVM does; round 1's headers speak of
  the first form, the round-2 line in each says what the redesign does, and a round-3 line where the second redesign changes it.
- `tools/Probe5.java`: the second reading and the driver; also the generated probes and the frame, chain, env and l32 runs, and
  `Probe5$Sys5` (the system class loader of the third env JVM). Round 5: CF4 (`cf4`, `TABLE_4_7_B`), the third nest host
  (`generated5`, `javac5`), `Old45` (`old45`). Round 6: D1's link (`link`), D4's version rule, the recorder (`readLoads`,
  `Recorder`), and `generated6`, `javac6`.
- `tools/Agent5.java`: the Java agent of the env run (no marker: a driver).
- `tools/attrs.py` (round 4; not run by `run.sh`): counts the predefined attributes that class files hold below the version where
  JVMS Table 4.7-B first defines them (F8's first repair, its cost: none in `build/fixtures` nor in the build's Gradle cache; a
  version-52 nest pair gives two).
- `expected/probes.txt`: the pinned output (`run.sh --update` rewrites it; read its diff).
- The text, rounds 1 and 2: `tools/Text1.java` (the second reading of the text and its checks; round 2 also generates the batch
  probes `Batch2`, `Batch2c`, `Batch3`, `Batch3c`, `Batch4`, `Batch4c`, `BadCV` and `GotoW`), `AliasPair.java` (`AliasPair`,
  `NoAliasPair`), round 2's `NullShare.java` and `Floats.java`, `expected/text1.txt` (its own pin, which `--update` rewrites too).
- `reads`: `cli`; from the text's round 1 also `docs/ir-spec.md`, `docs/naming.md`, `docs/fixture-format.md` and `lean`; from
  round 2 also `docs/ownership.md` (its L38 rows, for T2's check).

## The text, round 1 (the builder-trusted text, `d062e9ac`)

Step 0 read the design. This round reads the text that writes it: `docs/ir-spec.md` L38.1 to L38.5, 2.7 and 10d (9a since the merge reconciliation `c87b1c97`), `docs/ownership.md`'s
`statics`, and `docs/naming.md`'s "Extracted constants" (`docs/reviews/M5-T1a.md`, "The text, round 1"). `tools/Text1.java` is a second
reading of the **text**, not of the design: the run's lifted methods (the entries and their `invokestatic` closure), at each
`getstatic` L38.1, L38.2, the names, L38.3, the version, then per declaring class the candidate fields extracted in one loader that
holds D alone on one fresh 8 MiB thread, walked with one identity map, and the record in 2.7's form; FLOAT for a float instruction;
nothing of the checker or the structurer. It prints `check ok|FAIL` lines, which `run.sh` counts, and writes two Lean files that
`run.sh` elaborates against `lean/`'s `AchatesExec`. Step 0's pin and its 130 checks are unchanged.

| Check | Probe | What the text gives | Verdict |
|---|---|---|---|
| T1 | `AliasPair` (`B = A`, one array): `f` reads A, `g` reads B, `h` reads B and is refused for FLOAT | `f` with entries {f}: in, A = {1, 2}; with {f, g} or {f, h}: `CONSTANT_ALIAS` (2.7 refuses sharing among "candidate fields", the fields the run's reads name) | **T1**: fails |
| T1 power | `NoAliasPair` (two arrays of equal values) | in, in every run | pass |
| T2 | the codes that section 7 adds from M5 | `CONSTANT_VERSION`, `CONSTANT_NAME`, `CONSTANT_ALIAS`: no row of `fixture-format.md` 6.1; the header parser refuses a header with each (`unknown-reason`); `CLINIT_SIDE_EFFECT` has its row | **T2**: fails |
| T3 | `Consts1.lean`: naming.md's forms for `Baseline`'s six tables and six scalars (`Scalars1`, generated, by `ConstantValue`), and a read of each scalar with naming.md's names | `Unknown identifier` `Java.b2i`, `Java.s2i`, `Java.c2i` | **T3**: fails |
| T3 power | `Consts1ctl.lean`: the same with the field-read table's `Java.ofByte`, `Java.ofShort`, `Java.ofChar` | elaborates | pass |
| T4 | `Baseline` (javac's `byte[][]` literal: `aastore`), under the two readings of "array loads and stores and `arraylength` for the primitive leaf types of 2.7" | read as arrays whose leaf type is primitive (the design's D3): in; read as loads and stores of a primitive element type: `CLINIT_SIDE_EFFECT` | **T4**: fails |
| T4 power | `NoAliasPair` (`newarray` and `iastore` only), the narrower reading | in | pass |
| controls | `SharedRows`; `Scalars1`; 2.7's two example records and the 13 records this reading writes, against a reading of V-CST-1 to V-CST-4 | `CONSTANT_ALIAS`; six scalars; valid | pass |

## The text, round 2 (the corrected text, `3e5cad66`)

`tools/Text1.java` now reads round 2's text: per declaring class D that a read passing L38.1 to L38.3 and the name rule needs, the
**fixed batch** of 2.7 (every static final field D declares whose type 2.7 allows, from the parsed bytes, whatever the run reads),
defined in a loader that holds D alone and read on one fresh 8 MiB thread (a failed definition, initialization or getter refuses
the batch); the whole identity graph first, then the reasons: `CLINIT_SIDE_EFFECT` at every field that reaches an array referenced
twice, `NULL_ELEMENTS` at every field that reaches a null; the version, name and sharing refusals as `CLINIT_SIDE_EFFECT`; `F`, `D`
and arrays of them `FLOAT:<descriptor>` at L38.2; L38.3's list as one opcode set (`OPCODES`), compared with the text's list. Round
1's rows above are the round-1 text's results; on round 2's text every check below passes. Run against round 1's text (`git show
0af49c2a:docs/...` in a scratch root), the same reading gives 5 FAIL (T1's example, T2 twice, T4 twice) and T3's Lean error.

| Check | Probe | What round 2's text gives | Verdict |
|---|---|---|---|
| T1 | `AliasPair`, entries {f}, {f, g}, {f, h} | `f` is `CLINIT_SIDE_EFFECT` in every run, as 2.7's own example says | pass |
| T1 power | `NoAliasPair` | in, in every run | pass |
| T2 | the codes in backquotes in 2.7, L38, section 7's L38 rows and `ownership.md`'s L38 rows | `CLINIT_SIDE_EFFECT`, `FLOAT`, `MUTABLE_STATIC`, `NULL_ELEMENTS`, `STATIC_ARRAY_WRITE`, `UNSUPPORTED_INSN`, `UNSUPPORTED_TYPE`: each a row of 6.1, each taken by the header parser | pass |
| T3 | `Consts1.lean` with naming.md's names (now `Java.ofByte`, `ofShort`, `ofChar`) | elaborates | pass |
| T4 | `Baseline`; L38.3's bullets against `OPCODES` | in; the list is the reading's 96 opcodes (as ASM reads them), every array load and store and `arraylength` named | pass |
| attribution | `NullShare` (javac): X is A's row, A has a null row, C a null row, Y alone; each method alone and the four together | f (X): `CLINIT_SIDE_EFFECT`; g (A): `CLINIT_SIDE_EFFECT` and `NULL_ELEMENTS`; h (C): `NULL_ELEMENTS`; k (Y): in; the same in every run | pass |
| batch | `Batch2`: A shares with a field named `a b` that no method reads (2.2 forbids the name); `Batch2c` its control | f refused; g (reads `a b`) refused by the name rule; control in | pass |
| batch | `Batch4` (v52): A shares with G, which `reset()` writes (G's reads `MUTABLE_STATIC`); `Batch4c` its control | f refused; g `MUTABLE_STATIC`; control in | pass |
| batch | `Batch3`: a static final `int` named `<clinit>` (findStaticGetter: `NoSuchFieldException`); `BadCV`: an `int`'s `ConstantValue` is a `CONSTANT_Long` (`ClassFormatError`, T-N1); `Batch3c` their control | refused; refused; in | pass |
| T-N4 | `Floats`: a `float[]` and an `int[]` whose initializer has `fconst_1` and `fastore` | f: `FLOAT:[F` at L38.2; g: `CLINIT_SIDE_EFFECT` | pass |
| T-N3 | `GotoW`: A's initializer jumps forward over 32800 bytes (ASM writes `goto_w`) | in | pass |
| controls | `SharedRows`; `Scalars1`; 2.7's examples and the 19 records this reading writes (V-CST-1 to V-CST-4); each recorded constant against the same field read in a loader over all the probe's classes | `CLINIT_SIDE_EFFECT`; six scalars; valid; equal | pass |

## M5-T1-f1, step 1a4 (2026-10-11): the text's new words

M5-T1-f1 gave PLAN §7 a code, `VERIFIER_CHOICE`, which L38.4 writes for a D of major version 50 and section 7's L38 row lists; it
has its row in fixture-format.md 6.1 (20 rows), and the header parser takes it. Step 1a3 put four environment variables in L38.4:
the three option variables (`JAVA_TOOL_OPTIONS`, `_JAVA_OPTIONS`, `JDK_JAVA_OPTIONS`, which supply JVM arguments) and the harness
channel's prefix `ACHATES_`. `Text1.textCodes` reads backquoted capitals in L38 as codes, so it now sets these aside as it set
aside `LD_PRELOAD`, by the words that call them environment variables. `expected/text1.txt` moved by exactly those lines: the code
among L38's, 20 rows, and the parser's line for it.

## M6-T3a-f2, sets before the gate (2026-10-20): `OBJECT_METHOD`'s row

M6-T3a-f2 (builder, untrusted) adds the code `OBJECT_METHOD` with evidence `none` ("cautious rule: an instance method with an
Object-method signature", ownership.md section 6) to fixture-format.md 6.1 (last row) and to `ReasonCodes` (last of the `none`
codes), with a parser regression. Its lane-T gate (`a7b0e5ec`) stopped at this set: `FAILED (1)`, the one failing check
`the text: tools/Text1.java's output differs from expected/text1.txt`, at the pinned line
`text: fixture-format.md 6.1 rows: 20; of those codes without a row: []` (now 21). The same failure alone on `a788fb5c`
(165 checks, 1 FAIL, 11.4 s wall, 14.5 CPU s).

- **The reading.** The line counts the rows of 6.1 as the text writes it; T2 itself (every code the M5 text writes is a row, each
  taken by the parser) passes on both texts. The branch's text has 21 rows: the set pinned what the text now changes. The branch
  agrees with the text: the row is word for word the row that `docs/notes/m6-t3a-text.md` section 2 requires (ownership.md section 6,
  `object-methods`, and section 7's table: `OBJECT_METHOD`, evidence `none`); the install's `ReasonCodes.table()` equals 6.1's 21 rows
  in order and in evidence kinds; and the install's `HeaderParser` takes a bare `OBJECT_METHOD` with `none`, gives
  `evidence-mismatch` for `monitor`, `static-write`, `static-read` and `shared-vs-copied`, `witness-forbidden` for a witness with
  `none`, `evidence-mismatch` for `OBJECT_METHOD, ALIAS_STORE` with `none` and takes it with `monitor` and a witness. No finding.
- **The pin, brought to the text.** `run.sh --update` moved `expected/text1.txt` at exactly that line (20 to 21);
  `expected/probes.txt` did not move. The check is as exact as before (a count, now the text's). Power: in a scratch root whose
  `docs/fixture-format.md` is `main`'s (no `OBJECT_METHOD` row) the set fails at that line alone (`1 FAIL, 164 ok of 165`).
- **The run alone after the update:** `M5-T1a review: ok (165 checks)`, 11.3 s wall, 14.3 CPU s, 1-minute load 2.2.
- **Other sets that read 6.1 or `ReasonCodes`, each alone, all ok:** the judges with a copy of 6.1 (M6-F4 `headers7.py`, M6-F1
  `headers6.py`, C1-S4 `headers4.py`, M3-T6 `results.py`; M5-F4, M5-T1d-d3, M4-T3b), M5-t0warm (fixture-format.md as a T0 input of
  `HeaderParserTest`), and the sets that reach `ReasonCodes` through `achates fixtures lint`, `fixtures list` or the parser
  (M5-deeprow-f1, M2-T3b, M4-T1e, M5-T2c, M3-T3c, M1-S1, M2-S1). The four copies of 6.1 in M6-F4, M6-F1, C1-S4 and M3-T6 pinned the
  old text (each refused a bare `OBJECT_METHOD` with `none`, as an unknown code, or `?` in M3-T6); each gained the one row, and a
  probe found each copy equal to the branch's 6.1 and deciding the vectors above as the parser does (on `main`'s text: one extra row).
  No header names the code yet, so no set's output moved; their READMEs say so.

## M12-T10a, sets before the gate (2026-10-30): `CTOR_EARLY_STORE`'s row

M12-T10a (builder, untrusted) adds the code `CTOR_EARLY_STORE` with evidence `none` ("cautious rule: every constructor of a class `C`
one of whose constructors holds a `putfield` whose field reference names `C` and a field of array or class type and an `invokespecial`
of `C.<init>`", ir-spec L33, M12; detail `CTOR_EARLY_STORE:<id>`, the storing constructor's id) to fixture-format.md 6.1 (last row)
and to `ReasonCodes` (last of the `none` codes). Its lane-T gate (`e6595462e`) stopped at this set: `FAILED (1)`, the one failing
check `the text: tools/Text1.java's output differs from expected/text1.txt`, at the pinned line
`text: fixture-format.md 6.1 rows: 21; of those codes without a row: []` (now 22). The same failure alone on `e62d9a306`
(`1 FAIL, 164 ok of 165`, 6.9 s wall, 8.3 CPU s).

- **The reading.** The line counts the rows of 6.1 as the text writes it; T2 passes on both texts. The branch's text has 22 rows:
  the set pinned what the text now changes. The branch agrees with the plan: the row is word for word the "Why" and detail of
  `plan/M12-tasks.md`'s entry M12-T10a (branch `M12-T1`, `git show M12-T1:plan/M12-tasks.md`); the install's `ReasonCodes.table()`
  equals 6.1's 22 rows in order and in evidence kinds; and the install's `HeaderParser` takes a bare `CTOR_EARLY_STORE` and
  `CTOR_EARLY_STORE:p.Self#<init>()V` with `none`, gives `evidence-mismatch` for `diff+monitor`, `monitor`, `static-write`,
  `static-read` and `shared-vs-copied`, `witness-forbidden` for a witness with `none`, `evidence-mismatch` for
  `CTOR_EARLY_STORE, ALIAS_STORE` with `none` and takes it with `monitor` and a witness, `bad-reason` for the code twice or in lower
  case, `unknown-reason` for `CTOR_EARLY_STOR`. On `main`'s 6.1 the same probe fails (21 rows against the install's 22). No finding.
- **The pin, brought to the text.** `run.sh --update` moved `expected/text1.txt` at exactly that line (21 to 22);
  `expected/probes.txt` did not move. Power: in a scratch root whose `docs/fixture-format.md` is `main`'s (no `CTOR_EARLY_STORE`
  row; `lean/`'s three configuration files copied, as `scripts/lake.sh --check` refuses links) the set fails at that line alone
  (`1 FAIL, 164 ok of 165`).
- **The run alone after the update:** `M5-T1a review: ok (165 checks)`, 7.0 s wall, 8.4 CPU s, 1-minute load 8.6.
- **The copies of 6.1, each gained the row, each alone ok:** M6-F4 `headers7.py`, M6-F1 `headers6.py`, M6-F1b `headers1b.py`
  (`EVIDENCE_OF`), C1-S4 `headers4.py` (`NONE_CODES`), M3-T6 `results.py` (`TABLE`, which judges every evidence result and so
  needs the row once a header names the code). Each refused a bare `CTOR_EARLY_STORE` with `none` (unknown code, or `?` in
  M3-T6); a probe found each copy equal to the branch's 6.1 and deciding the vectors above as the parser does, and on the
  copies before the change three vectors of nine differ in each. No header names the code yet, so no set's output moved; their
  READMEs say so. **Left as they are:** M6-F2 `headers8.py` and M6-F5 `headers9.py` (`EVIDENCE_OF` without `OBJECT_METHOD` either:
  each judges its own fixed list of files, none of which names either code) and M6-F5 `catalog9.py`'s `CODES` (a filter on the
  codes M6-F5's catalog rows name; a code outside it is ignored, not refused, and those rows are fixed).

## C2-T1w, the set at the gate (2026-11-21): `FIXPOINT_BLOCK`'s row

C2-T1w adds the checker's code `FIXPOINT_BLOCK` (decision "C2-T1v", item 2: a method with a function in a `mutual` block above the
model's bound is `REJECTED` with it; the constants by decision "C2-T1za"). Its builder's session added the code with evidence `none`
("cautious rule: a method with a function in a `mutual` block above the model-size bound (`docs/ownership.md` section 7)") to
fixture-format.md 6.1 (last row) and to `ReasonCodes` (last of the `none` codes). Its lane-T gate (`2772d7c98`) stopped at this set:
`FAILED (1)`, the one failing check `the text: tools/Text1.java's output differs from expected/text1.txt`, at the pinned line
`text: fixture-format.md 6.1 rows: 22; of those codes without a row: []` (now 23). The same failure alone on `2bd83069e`, whole:
`run.sh .` exit 1 (`1 FAIL, 164 ok of 165`, 6.8 s wall, 9.1 CPU s) and `run.sh --deep .` exit 1 (`1 FAIL, 167 ok of 168`, 9.3 s
wall, 12.3 CPU s).

- **The reading.** The line counts the rows of 6.1 as the text writes it; T2 passes on both texts. The branch's text has 23 rows:
  the set pinned what the text now changes. The branch agrees with the plan and the decisions: `plan/C2-tasks.md`'s entry C2-T1w asks
  for "`docs/fixture-format.md` section 6.1, the code's row" by a builder's session, and decision "C2-T1za" keeps it ("the row names
  no measure and does not change"); `docs/ownership.md` section 7's row of the code gives evidence `none`; the install's
  `ReasonCodes.table()` equals 6.1's 23 rows in order and in evidence kinds; and the install's `HeaderParser` takes a bare
  `FIXPOINT_BLOCK`, `FIXPOINT_BLOCK:Refuse.c0` and `FIXPOINT_BLOCK, UNKNOWN_EXTERNAL` with `none`, gives `evidence-mismatch` for
  `diff+monitor`, `monitor`, `static-write`, `static-read` and `shared-vs-copied`, `witness-forbidden` for a witness with `none`,
  `evidence-mismatch` for `FIXPOINT_BLOCK, ALIAS_STORE` with `none` and takes it with `monitor` and a witness, `bad-reason` for the
  code twice, bare beside a detail, or in lower case, `unknown-reason` for `FIXPOINT_BLOC`. On `main`'s 6.1 the same probe fails
  (22 rows against the install's 23). No finding.
- **The pin, brought to the text.** `run.sh --update` moved `expected/text1.txt` at exactly that line (22 to 23);
  `expected/probes.txt` did not move. The check is as exact as before (a count, now the text's). Power: in a scratch root whose
  `docs/fixture-format.md` is `main`'s (no `FIXPOINT_BLOCK` row; `lean/`'s three configuration files copied) the set fails at that
  line alone (`1 FAIL, 164 ok of 165`).
- **The runs after the update, whole:** `run.sh .` exit 0, `M5-T1a review: ok (165 checks)`, 6.6 s wall; `run.sh --deep .` exit 0,
  `M5-T1a review: ok (168 checks)`, 9.1 s wall; 1-minute load 1.1 to 1.3.
- **The other sets that read fixture-format.md, a reason table, `ReasonCodes` or a list of reason codes, each alone before any
  change: 88, all exit 0** (the sets of `grep -lE 'fixture-format|ReasonCodes|reason code|FIXPOINT_BLOCK|UNKNOWN_EXTERNAL'` over every
  set's `run.sh`, `tools/*` and `expected/*`, without this one; `run.sh .` one after another, 980 s in all, 1-minute load 1.1 to
  2.0). So this set's pin was the only red of the kind.
- **The copies of 6.1, each gained the row, each alone ok:** M6-F4 `headers7.py`, M6-F1 `headers6.py`, M6-F1b `headers1b.py`
  (`EVIDENCE_OF`), C1-S4 `headers4.py` (`NONE_CODES`), M3-T6 `results.py` (`TABLE`). They were green, because no header names the
  code yet; C2-T1x's fixtures will, and each copy refused a bare `FIXPOINT_BLOCK` with `none` (unknown code, or `?` in M3-T6). A
  probe found each copy equal to the branch's 6.1 (23 codes, the same kinds) and deciding the vectors above as the parser does; on
  the copies before the change four vectors of twelve differ in each (four of the ten that M3-T6's `derived_kinds` decides). After
  the change, `run.sh .` and `run.sh --deep .` of each: all exit 0, `all ok` (C1-S4 5.4 s and 16.0 s, M3-T6 16.1 s and 52.8 s, M6-F1
  7.1 s and 16.2 s, M6-F1b 10.5 s, which has no `--deep`, M6-F4 11.9 s and 24.2 s). Their READMEs say so. **Left as they are**, as
  before: M6-F2 `headers8.py`, M6-F5 `headers9.py` and M6-F5 `catalog9.py`'s `CODES` (fixed file lists and a filter; none names the
  code).
- **Observation (it blocks nothing).** The code's detail as the checker writes it (`Refuse.c0: n=130, R=130, N=2600, Q=2080,
  P=10400, A=130`) holds `, `, the separator of a header's `reason` list, so a header cannot list it (`bad-reason`); 6.1's row names
  no detail form, and by 3.2 rule 2 a bare `FIXPOINT_BLOCK` takes any detail. A fixture names the code bare; the counts are pinned
  by documents (`tests/fixtures/review/C2-T1w`), not by headers.
