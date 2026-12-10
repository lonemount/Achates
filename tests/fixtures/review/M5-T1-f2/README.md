# Reviewer fixtures for M5-T1-f2: the class-file reader's checks CF1 to CF4

Filed by the reviewer on 2026-10-09 (round 1; section 5b, `tools/AppLoad.java`, two plants and note N5 in round 2) on branch `M5-T1-f2`, against `git diff main...M5-T1-f2` (`frontend/lift`:
`ClassFiles`, `ClassPath`, `Code`, `Lifter`, `World`; `docs/ir-spec.md` 2.6 and L12). The design is M5-T1-f2's section of
`plan/M5-tasks.md` on branch `M5-T1a` (CF1 to CF4, "The family, closed", R5-N1's paragraph). The request and the verdict are
`docs/reviews/M5-T1-f2.md`.

**Property.** Every class file that the lifter parses (an entry's class, every analysed class of the class path through the index, a
class read from the pinned Kotlin standard library or from the JDK's image) passes through one reader that checks three things before
any rule reads it. CF1: every `CONSTANT_Utf8` entry is the standard modified UTF-8 of the string ASM decodes from it. CF2: no class
declares two fields, or two methods, with one name and descriptor. CF4: no predefined attribute of JVMS Table 4.7-B stands below the
version, major and minor, where the table first defines it, in any attributes table. A class file of the class path that breaks one of
them stops the whole run with the class's name and no document (for `achates scan`, the unit), in every mode, before any lift (CF3). So
names compare as HotSpot compares their bytes, and the predefined attributes the lifter reads are those the pinned JVM reads at the
class file's version.

**Run.** `tests/fixtures/review/M5-T1-f2/run.sh [--deep] [<repo root>]` (about 13 CPU s alone; `--deep` about 180 CPU s with the plants).
It needs `java`, `javac` (the pinned JDK 21) and the CLI's install (`bin/achates --version` builds it). `--deep` also needs `python3`
and reads `frontend/lift/src/main/java/achates/lift/{ClassFiles,World,Lifter}.java` for the plants. The gate part reads nothing of
the tree but the install (`reads`).

| File | What it is |
|---|---|
| `tools/Raw.java` | A class-file writer from JVMS section 4, byte by byte (not ASM's writer): any bytes in a `CONSTANT_Utf8` entry, any member twice, any attribute with any payload in any table, at any version. |
| `tools/Reader2.java` | The second reading of CF1, CF2 and CF4 from the JVMS: CF1 as a grammar of the standard units (`01..7f`, `c0 80`, `c2..df 80..bf`, `e0 a0..bf 80..bf`, `e1..ef 80..bf 80..bf`), where the product decodes as ASM does and encodes again; CF2 by the raw bytes of name and descriptor; CF4 by its own copy of Table 4.7-B, walking the five tables (class, field, method, a method's `Code`, a class's `Record` components); a walk as strict as the JVMS structure (the first problem in file order is the verdict). |
| `tools/Probe1f2.java` | The judge, seven sections and 5b. (1) CF1 against HotSpot: an unused `CONSTANT_Utf8` entry of 6,280 byte strings (all one-byte strings, every second byte after thirteen leads, three-byte forms around the boundaries, surrogate pairs, 2,000 seeded random strings) at 45.3, 47.0, 48.0 and 65.0: the product stops exactly when the second reading says "not standard", naming the class; from 48 HotSpot's `defineClass` accepts exactly the standard ones; at 45.3 and 47 HotSpot also accepts 143 overlong forms, and the product stops them (CF1 is the only guard there). (2) F7's twin: two fields `A`, one overlong, which HotSpot at 47 loads as two fields that reflection names `[A, A]`. (3) CF2 against HotSpot: 52 classes at 45.3, 47, 52 and 65, a field or a method twice whatever the flags (static and instance, abstract, `<init>`, `<clinit>`, not adjacent) and the controls of another descriptor or name; HotSpot's "Duplicate … name" `ClassFormatError`, the product's CF2 stop and the second reading agree on each. (4) CF4: the 30 attributes in the five tables, at the version where the table first defines them and just below it (45.2 and 45.0 for the nine of 45.3; the major below with minors 0 and 65535 for the others), with payloads ASM reads where it reads them: 392 class files, the product against the second reading's table, naming the attribute. (5) CF3: five bad classes (an overlong name at 47, a field twice, `NestHost` at 54, `Code` at 45.2, `StackMapTable` in a `Code` at 49) as an unrelated class, as the entry's class and as a callee's class, through the nine entrances (`Lifter.lift`; `liftBlocks` and `liftDocument`, M3 and M4, closure off and on), over in-memory and directory class paths (and a jar under `--deep`): every run stops with a `LiftFailure` that names `p.Bad` first, by its rule; the 54 controls with a standard `p.Bad` run. (5b, round 2) CF3 by name: ten class-path files with a field twice, named like classes of the image in modules of the boot layer (`java.lang.Math`, `java.sql.Date` of the platform loader, `javax.swing.JButton`), like a class of the image in a module that the boot layer does not resolve (`jdk.incubator.vector.IntVector`), like no class of the image in a package of each (`jdk.incubator.vector.Mine`, `java.lang.Mine`, `javax.swing.Mine`, `jdk.internal.misc.Mine`), like a class of the tool (`org.objectweb.asm.ClassReader`), and `p.Bad`, each beside an entry, through the nine entrances: each file that a plain `java -cp` JVM's application loader reads (its `ClassFormatError` of the duplicate) stops every entrance by CF2, naming it, and the entrances agree; the other outcomes are pinned (note N5). (6) Mutations of 51 real class files (javac at releases 8, 11, 17 and 21 with records, a sealed interface, lambdas, nest members, annotations and generics; twelve classes of the JDK's image; twelve of the Kotlin standard library): 50 seeded mutants each (truncation, flipped bits, an overwritten u2, a version) and the version sweep (44 to 66, minors 0, 1, 2, 3 and 65535): the product parses nothing that the second reading stops, and what the second reading accepts and the product stops ASM alone cannot read; nothing but a parse or a `LiftFailure` comes out. (7) Note N2 (pinned, not judged): ASM reads CLDC's `StackMap` attribute as frames. |
| `tools/AppLoad.java` | Section 5b's program JVM: run as `java -cp <class path>:<tools> review.AppLoad <name>...`, it asks the application loader for each class without initializing it and prints the module, `class path`, or the error. |
| `tools/plants.py` | `--deep`: the power of the probes. Twelve copies of `ClassFiles`, `World` or `Lifter` with one rule changed (CF1's comparison off; U+0000 in one byte; CF2 off; CF4 off; the minor ignored; `Code` or `Record` not walked; `NestHost` at 54; the index skipped in the M3 world; the index skipped by `Lifter.lift`; round 2: a class-path file left unread by its name, since M6-T2g in `PathIndex.inspect`: a candidate skipped when its path is a class of any module of the image's `jrt:/modules`, and one skipped by the prefix `jdk/`; until M6-T2g `World.jdkClass` by the whole image and `World.index` skipping every `jdk/` name), each compiled first on the class path: every plant makes the probes fail (1 to 409 `FAIL` lines). Since M6-G3's reviewer step on the sets (2026-10-20), a thirteenth: the reader without UD1 (`docs/notes/m6-g3.md`; an entry cut inside a character decoded past its end), which no probe fails but which moves `expected/summary.txt`'s line 22 (0 mutants "stopped under another rule" with UD1, 19 without); that plant alone is seen by the summary leaving the pin. |
| `expected/summary.txt`, `expected/summary-deep.txt` | The probes' `sum` lines, line for line: the counts of each section, the platform notes and the `StackMap` readings. |
| `run.sh` | Compiles the tools against the install, runs the probes, compares the summary, then drives the CLI: `achates extract` over an entry and an unrelated class with an overlong name at 47 exits 2, writes no document and names `p.Bad` (CF1); `achates scan` over a class with a field twice exits 2 with the unit stopped at the class-path index (`subject` `""`, one failure, no class counted) and `p.Bad` named (CF2), no method with a verdict. `--deep` adds the plants and extract's control. |

**Notes the probes pin (no finding).**
- N1, the Kotlin standard library: the index leaves the platform element out (`ClassPath.classes()` drops it), so a bad class of it that
  no rule reads does not stop the run (`cf3 platform dup unrelated`), and one that a rule reads does (`… callee`). The plan's CF3 says
  "the index parses every class file of the class path"; the text of 2.6 says "every analysed class". The platform element is the jar
  byte-equal to the pinned one, whose 995 class files parse, so no run can tell.
- N2, ASM's `StackMap`: ASM 9.10.1 reads an attribute named `StackMap` in a `Code` (CLDC's layout) as full frames, at every version,
  and the last of `StackMapTable` and `StackMap` wins; HotSpot reads no `StackMap`. The lifter uses frames only for L12's cross-check,
  which can only stop a run: `[SMT, float]` at 52 and `[float]` at 49 stop where HotSpot verifies and runs `k`; `[SMT, int]` is lifted,
  checked against frames the verifier never read.
- N5 (round 2), names the program's loader never reads from the class path: the index skips a class-path file whose name is a class of
  the image as the tool's system loader sees it (a `jrt` resource), so the boot layer's modules decide, as they do for the program's
  `java -cp` JVM (`jdk.incubator.vector.IntVector` is not skipped, and the program's loader reads the class path's file). A file named in
  a package of a module of the boot layer that the image has no class of (`java.lang.Mine`, `javax.swing.Mine`, `jdk.internal.misc.Mine`)
  is parsed and stops the run, though the program's loader never reads it (`ClassNotFoundException`): the sound direction. From
  main's 2.6 (M5-T2a's text: "for a `java.*` class, the source is the JDK image") `java.lang.Mine` is no analysed class, so that stop
  goes beyond "every analysed class"; no finding.

**Run lengths.** Gate part about 11 CPU s alone in round 1, 12.7 in round 2 with 5b (the probe JVM about 9; javac, the application
loader's JVM and two CLI runs); `--deep` 181 CPU s in round 2 (the probes and the twelve plants). M6-G3 (UD1, 2026-10-20): line 22 of both pins is 0 (19 and 559 before UD1; every mutant that left the count is an entry cut inside a character, `docs/reviews/M6-G3.md`).

**M5-T2-f1's reviewer step before round 1 (reviewer, 2026-10-19; `docs/reviews/M5-T2-f1.md`, "Step before round 1").** The branch
adds CF5 and CF6 to the reader (ir-spec 2.6), and section 6's mutations met them: mutant `javac8:q/Shapes$Tag.class #9` has an
element-value tag outside JVMS 4.7.16.1 (72, `H`), which ASM skips as three bytes when no visitor consumes the annotation
(`ClassReader.readElementValue`, the `annotationVisitor == null` branch) and the second reading did not look at, so "the second
reading and ASM accept it and the product stops: CF5: unknown element_value tag 72" was the one mutant judged otherwise. The text
says the product is right (CF5: "the tags and target types that JVMS §4.7.16.1 and §4.7.20.1 define ... one that does not breaks
CF5"), so `tools/Reader2.java` now reads CF5 and CF6 from the text as it reads CF1, CF2 and CF4: `Kind.CF5` is a grammar of the seven
element-value attributes at every location (one structure, every length, nothing after, the tags, the target types and the type
path of 4.7.20, no value deeper than N_J = 1,024, by a stack of groups in byte order with no recursion; a structure cut short inside
such an attribute is CF5's, not STRUCT), and `Kind.CF6` sizes every `CONSTANT_Dynamic` entry from the one `BootstrapMethods`
attribute (its count of attributes, its structure, each entry's method index, each reference and argument of a method an entry
names, the sizes by a depth-first walk on an explicit stack saturating past N_D = 1,024, a method open on the stack reached again
being an entry that reaches itself). `expected/summary.txt`'s mutation line moved by exactly that: 4,174 → 4,173 parsed by both,
4,082 → 4,092 stopped by both (the tag-72 mutant and nine that ASM could not read either), 159 → 150 accepted by the second reading
that ASM alone cannot read, 19 under another rule as before, 0 judged otherwise; `expected/summary-deep.txt` likewise from one
`--deep` run. Everything else of the seven sections and the CLI part is as pinned.

**M6-T2g's reviewer step before round 1 (reviewer, 2026-10-20; `docs/reviews/M6-T2g.md`, "Step before round 1").** The branch
makes the class-path index (`PathIndex`, 2.6's CP1 to CP4 and P2k as `main`'s text has them since M6-T2a, "Stops and their order":
"reading a candidate establishes its magic, version, flags and name through the shared reader ... A read failure stops there as CF3
does"; CP4 reads "every class file of every element at every position"). So the index no longer skips a class-path file whose name is
a class of the image: section 5b's three files named like classes of modules of the boot layer (`java.lang.Math`, `java.sql.Date`,
`javax.swing.JButton`, each with a field twice) now stop every entrance by CF2, naming the class, as the other seven did. The three
`names` lines of `expected/summary.txt` and `expected/summary-deep.txt` moved from "the lifter runs (9 entrances)" to "the lifter stops:
<name>: the class file cannot be read: CF2: duplicate field x:I (9 entrances)" and nothing else moved (the gate part run alone on the
branch; the deep file by the same three lines, the section does not depend on `--deep`). The judge did not change: the program's
loader never reads those three files (a class of the image wins), so their outcome is pinned and not judged, and a stop there is the
sound direction, as note N5 says of `java.lang.Mine`. Note N5's description of the skip is the index before M6-T2g. At the merge of `main` into the branch (M6-T2g's ordered step (4), 2026-10-20) the two round-2 plants, which `main`'s
copy of `tools/plants.py` holds in their form before the index (`World.jdkClass`, `World.index`), are re-planted on `PathIndex.inspect` beside M6-G3's
thirteenth, and this paragraph returns; `expected/summary.txt` and `expected/summary-deep.txt` hold `main`'s line 22 (UD1) and this branch's three
`names` lines, as the merge wrote them.

**M6-T2g's merge of `main` after C1-N1 (reviewer, merge step (3), 2026-10-21; `docs/reviews/M6-T2g.md`).** On the merged branch,
`main`'s M6-T2h (each unit of `achates scan` takes its classes from the shared index; `docs/scan.md` 2, "The index chooses the
classes") meets this branch's index, which parses every class file when the class path is made (2.6 CF3, "One reading"). So the scan
over `dup` stops its unit when the unit's index is made: the one failure is `"subject":"","message":"unit stopped: cannot read the
class-path index: p.Bad: the class file cannot be read: CF2: duplicate field x:I"` (`""` for the unit, `docs/scan.md`'s failures
table), the unit counts no class and no method has a verdict. Until the merge it was the lifter's precondition (`"subject":"p.Bad"`,
`unit stopped: cannot parse an analysed class: p.Bad#*: ...`). Check 8 pins the new line exactly, and now also the one failure and the
class count; the class and CF2 are named as before. The probes, both pins and extract's line did not move.
