# M5-T1a, the fourth redesign: the evidence

Architect, 2026-10-09, branch `M5-T1a` at `d6556381` (round 4 of step 0 committed; the lifter is `main`'s: the branch changes no code). The evidence for decision "M5-T1a, the person's fifth round and the fourth redesign", for "Task 1: the design" and for M5-T1-f2's new rule CF4 in `plan/M5-tasks.md`, after round 4's F8 and notes R4-N1 to R4-N3 (`docs/reviews/M5-T1a.md`, "Step 0, round 4"). Every number here was read on this tree, in this container, with the pinned JDK (Temurin 21.0.12.1+1) and the CLI's install (ASM 9.10.1). The earlier evidence is in `docs/notes/m5-t1a-redesign.md`, `-redesign2.md` and `-redesign3.md`; this note does not repeat it.

The person asked for a choice, by measurement, between two repairs that close the whole family "ASM reads an old class file differently from HotSpot" (rounds 3 and 4 each found one):
- **(a)** a class-file version floor for task 1's classes (55 or later), if it costs nothing on the record;
- **(b)** a general rule of the class-file reader (M5-T1-f2): a predefined attribute counts only from the class-file version where JVMS 4.7, Table 4.7-B first defines it.

## 1. The program

`docs/notes/m5-t1a-redesign4/Family.java` is a measurement, not a check, and not the lifter. It reads class files byte by byte, and for (a) uses the second redesign's static reading of D2 and D3 (`docs/notes/m5-t1a-redesign2/Form.java`, compiled beside it).
- `--attrs` prices (b). For every attribute in every attributes table (the class's, each field's, each method's, each `Code` attribute's, each record component's), it checks whether the name is one of Table 4.7-B's and the class file's version, major and minor, is below the version where the table first defines it. It also counts the versions, with the minor version for 45.
- `--floor` prices (a). It counts the class files that declare a constant field (D2's types, `static final`) and whose every `<clinit>` passes D2 and D3, by class-file version. This is D's version only. The readers' versions are not counted, so the floor's real cost is at least this.
- `--probes` runs (b) on the reviewer's generated probes of rounds 1 to 4. These are the bytes of `tests/fixtures/review/M5-T1a/tools/Probe5.java`, got by calling its generators by reflection.

Runs, from the root (`W` a scratch directory, `L=frontend/cli/build/install/achates/lib`, `J` the 392 jars under `/cache/gradle`):
```
javac -nowarn -cp "$L/*" -d $W/fam docs/notes/m5-t1a-redesign2/Form.java docs/notes/m5-t1a-redesign4/Family.java
javac -nowarn -cp "$L/*" -d $W/p5 tests/fixtures/review/M5-T1a/tools/Probe5.java
java -cp "$L/*:$W/fam" Family --attrs build/fixtures            > attrs-record.txt   # 0.7 s
java -cp "$L/*:$W/fam" Family --attrs jrt                       > attrs-jrt.txt      # 3 s
java -cp "$L/*:$W/fam" Family --attrs $L/kotlin-stdlib-2.4.20.jar > attrs-stdlib.txt
java -cp "$L/*:$W/fam" Family --attrs $L/*.jar                  > attrs-libs.txt     # 2 s
java -cp "$L/*:$W/fam" Family --attrs $J                        > attrs-gradle.txt   # 9 s
java -cp "$L/*:$W/fam" Family --floor build/fixtures            > floor-record.txt
java -cp "$L/*:$W/fam" Family --floor $L/*.jar                  > floor-libs.txt     # 3 s
java -cp "$L/*:$W/fam" Family --floor $J                        > floor-gradle.txt   # 11 s
java -cp "$L/*:$W/fam:$W/p5" Family --probes                    > probes.txt
```

## 2. (b), the reader's rule: what it stops

| Class files | Files | Versions | Attributes read | Predefined, below their first version |
|---|---:|---|---:|---:|
| The record (`build/fixtures`) | 2,692 | 49: 6, 52: 72, 61: 15, 65: 2,599 | 49,154 | **0** |
| The pinned JDK's image (`jrt:/`) | 27,846 | 52: 1, 65: 27,845 | 942,791 | **0** |
| The pinned Kotlin standard library | 995 | 52: 994, 53: 1 | 52,703 | **0** |
| The tool's 37 library jars | 33,369 | 48 to 65 | 1,314,713 | **0** |
| The build's Gradle cache (392 jars) | 219,088 | 45.3: 692, 46: 318, 47: 1,584, 48: 214, 49: 8,786, 50: 15,889, 51: 10,837, 52: 178,204, 53: 2,169, 54: 4, 55: 77, 59: 48, 60: 2, 61: 6, 65: 258 | 7,367,835 | **0** |

- No class file read here, of 283,990, holds a predefined attribute below the version where Table 4.7-B first defines it, at any location. The reviewer's count (`tools/attrs.py`: the record and the Gradle cache, majors only, and without the nine attributes of 45.3) agrees.
- Every class file of major version 45 is 45.3. None is of 45.0 to 45.2, where Table 4.7-B defines no attribute at all, `Code` included.
- **Round 4's probes** (`probes.txt`). Every probe of rounds 1 to 3 passes the rule; this rule changes none of them, and CF1 still stops round 3's overlong probes. Of round 4's:
  - `NestOld`: the reader (52) holds `NestHost` and D (`NoD`, 52) holds `NestMembers`. Both stop the run.
  - `NestOldA`: D (`NaD`, 54) holds `NestMembers`. The run stops at D; the reader, at 55, passes.
  - `NestOldB`: the reader (54) holds `NestHost`. The run stops at the reader; D (`NbD`, 55) passes.
  - `Nest55` and its D: both at 55, parsed (the control).
  - `Fm50`, `Fm50F`, `Fm51`, `FmP` and `FmQ` are parsed: a StackMapTable at 50 is at its first version.

  So F8's three probes stop before D1, which they no longer reach, and the control is parsed as before.

## 3. (a), a version floor for task 1's classes: what it refuses

| Class files | With a `<clinit>` | In D2 and D3's form, with a constant field | Below 55 | Below 61 |
|---|---:|---:|---:|---:|
| The record | 107 (all at 65) | 6 (all at 65), 6 fields | **0** | 0 |
| The tool's 37 library jars | 9,240 | 22 (50: 1, 51: 2, 52: 11, 61: 4, 65: 4), 72 fields | 14 | 14 |
| The build's Gradle cache | 47,603 | 254 (49: 4, 50: 8, 51: 2, 52: 190, 53: 50), 1,264 fields | **254** | 254 |

- **On the record, (a) costs nothing.** The six classes in the form are at 65, and so are their readers: every written fixture is compiled for release 21 (`frontend/fixture`, `Compilers.java`: javac and ECJ `--release 21`, kotlinc `-jvm-target 21`). The 78 class files on record below 55 are the assembler's (the spec's and the review sets'), and none of them names one of the six. M5-F2a's and M5-F2b's fixtures compile the same way, so they would not move either.
- **Beyond the record, (a) refuses every table measured in a real library.** All 254 class files of the Gradle cache that the form takes are below 55: 1,264 constant fields, in 31 jars (among them `bcprov` 63, `gradle-api` 108, the Kotlin compiler 12, `commons-compress` 8, `jgit` 8, `guava` 2, `commons-codec` 1, `jackson-core` 2). So are 14 of the 22 in the tool's own jars, the pinned Kotlin standard library's one among them (it is all at 52). Under (a), each read of such a table stays `UNSUPPORTED_INSN:getstatic`.
- A floor at 55 is the lowest that closes F8. A floor at 61 or 65 costs the same here, since nothing in the cache's form is at 55 or later.

## 4. The family, member by member, against (b)

What the JVMS 21 makes depend on the class-file version, read from §2.9.2, §4.1, §4.4, §4.4.7, §4.6, §4.7, §4.10, §5.4.4 and §6.5. "Measured" names who measured it on the pinned JVM; the rest is by reading, not run. There are three kinds. For each, the column says what holds it once (b) is in.

**(i) Bytes the pinned JVM reads otherwise at that version: two readings of one class file.** This is the family proper. ASM reads one class file at every version; HotSpot reads these bytes as something else.

| Member | Versions | What holds it |
|---|---|---|
| An overlong form of a character, read by HotSpot as its bytes (F7) | below 48; HotSpot refuses it from 48 (round 3 measured) | CF1, at every version |
| `NestHost`, `NestMembers` (F8) | below 55 (round 4 measured: 52/52, 54/54, 54/55, 55/54, 49/65, 65/49) | **CF4** |
| The rest of Table 4.7-B: `StackMapTable` (50), `BootstrapMethods` (51), `Module`, `ModulePackages`, `ModuleMainClass` (53), `Record` (60), `PermittedSubclasses` (61), `Signature`, `EnclosingMethod`, `SourceDebugExtension`, `LocalVariableTypeTable`, the four annotation attributes and `AnnotationDefault` (49), the two type annotation attributes and `MethodParameters` (52) | below each one's version | **CF4** |
| The nine attributes of 45.3 (`ConstantValue`, `Code`, `Exceptions`, `SourceFile`, `LineNumberTable`, `LocalVariableTable`, `InnerClasses`, `Synthetic`, `Deprecated`), so the code itself | 45.0 to 45.2, and below 45 | **CF4**: such a class file stops the run, whatever the JVM does with it |

So every place where the JVMS lets HotSpot read a class file's bytes as something else by version is either a `CONSTANT_Utf8` entry or an attribute. Every other structure of §4.1 (the constant pool's other entries, the flags, the members, the instructions inside `Code`) has one layout at every version. CF1 makes the entries the JVM's at every version, and CF4 does the same for the attributes. Who reads an attribute that CF4 guards: D1 (the nests), L12's StackMapTable cross-check (`TypeAnalysis.crossCheck`, which today can only stop a run), L33 if M5 links a nestmate's constructor (`plan/M5.md`, the L33 item), M6's sealed classes (`PermittedSubclasses`, `assumptions.md`), and every lift (`Code`).

**(ii) The same bytes, which the JVMS gives another meaning at a version.** The reading is one; the rule that gives the meaning must read it at the class file's version.

| Member | Versions | What holds it in task 1 |
|---|---|---|
| Which method initializes the class (§2.9.2): any `<clinit>()V`, whatever its flags | below 51 (round 1 measured) | D3 reads every method named `<clinit>` (F2) |
| A `static final` field written by `putstatic` outside the initializer (§6.5) | below 53 (round 1: `Reset52`, `Reset53`) | D2 scans every `putstatic` at every version (N1) |
| Which verifier runs (§4.10): inference only; at 50 type checking, then inference if that fails (R4-N2: `Fm50`, `Fm50F` measured); type checking only | below 50; 50; from 51 | the pinned JVM's own verifier, in D4 as in the program's JVM; D4's words (R3-N3, R4-N2). Not a reading by ASM |
| An interface without `ACC_ABSTRACT`: HotSpot sets the flag | below 50 (by reading) | D2 refuses an interface as D |
| `ACC_STRICT` and floating point | below 61 | the form has no `float` or `double`; the pinned JVM computes strictly at every version (JEP 306, by reading) |

**(iii) Bytes the pinned JVM refuses at that version.** Constant-pool tags before their version (Table 4.4-B: `MethodHandle`, `MethodType` and `InvokeDynamic` before 51, `Dynamic` before 55, `Module` and `Package` outside a module). An `ldc` of a class below 49. `jsr` and `ret`, or a missing StackMapTable, from 51 (`Fm51`: `VerifyError`, round 4 measured). Interface methods that are not `public abstract` below 52. Versions the pinned JVM does not load (above 65, or a preview minor version without its flag).
- Each is a `ClassFormatError`, a `VerifyError` or an `UnsupportedClassVersionError` of the pinned JVM itself, which reads the bytes.
- In task 1, D4 defines and links D in that JVM (a refusal: an initialization that throws), and L12 links each lifted method's class in its scratch loader.
- A class that the program's JVM cannot load is standing condition 1's ("The classes the code names"), as D4 already says of a class in a JDK module's package.

So (b) closes the family where it arises, in the reader and for every rule, just as CF1 did for names. What remains is either (ii), which is no second reading but a rule's meaning (task 1's form gives each its version, D2 and D3), or (iii), which the JVM refuses on its own.

## 5. Why (b) and not (a)

- **(a) holds for task 1 only.** F7's kind reached `main`'s L32 and L19, and F8's kind reaches L12's cross-check, L33's nestmates and M6's `PermittedSubclasses` (section 4). A floor for task 1 would leave each of them its own floor, or a rule of its own: a list of cases (rule 1). (b) holds once, where class files are read.
- **(a) holds only by what the form reads.** A floor at 55 leaves `Record` (60), `PermittedSubclasses` (61) and `ACC_STRICT` (61) above it. The floor is closed only because D1 to D5 read none of them, and every later rule would have to say that again. Under (b), the attributes are the JVM's at every version, whatever a rule reads.
- **(a) costs the real libraries' tables, (b) costs nothing.** Both cost nothing on the record (sections 2 and 3). Beyond it, (a) refuses all 254 class files in the form in the Gradle cache and 14 of the tool's 22, while (b) stops none of 283,990.
- **Stop, not drop.** Below an attribute's version, the reader stops the run (CF3) rather than dropping the attribute "as HotSpot does".
  - JVMS 4.7 makes a JVM recognize a predefined attribute from the version where Table 4.7-B defines it. Below that version it does not say what the JVM does. HotSpot ignores the nest attributes there (measured), and the JVMS would allow it to read another attribute, or the code of a 45.0 class file, some other way.
  - Stopping rests on nothing of HotSpot's, as CF1 rests on no check of HotSpot's, and its cost is the same: none measured.

## 6. The notes of round 4: where their words go

- **R4-N1** (M5-T1-f2's sentence on `soundness.md` 6.1). With CF4 the sentence is "names and attributes as the pinned JVM reads them, on every class file the lifter accepts", not "a class file as the JVM reads it". The meaning a rule gives a flag (section 4, (ii)) is the rule's. `docs/promise/soundness.md` is not touched.
- **R4-N2** (R3-N3's sentence at version 50). D4: "from 51, and at 50 when the StackMapTable verifies, the type checker checks a merge against the frame and loads neither class; at 50, when it does not verify, the pinned JVM verifies D again with the inference verifier, which loads both". The pinned JVM has no switch for this (`-XX:-FailOverToOldVerifier` is gone), and the program's JVM does the same, so the answer is still a function of D's bytes and the pinned JDK. M5-T1d's module tests take `Fm50` and `Fm50F`.
- **R4-N3** (D4's closed list). An options file (`-XX:VMOptionsFile=<file>`, an `@argfile`) is read by what it holds: `getInputArguments` lists its options as if they were on the command line, so the check reads them. `-XX:Flags=<file>` is itself an input argument, and off the list. The list names each `-D` property, never `-D` as a form: `-Djava.system.class.loader=<class>` runs a class of the class path before `main` (measured, round 4), and so would `-Djava.security.manager=<class>` and `-Djava.nio.file.spi.DefaultFileSystemProvider=<class>` (by reading). `LD_PRELOAD`, the JDK's own files and an executable jar's `Launcher-Agent-Class` are not input arguments. They are the host's or the tool's own install, as an agent attached later is; the tool never starts with `-jar`. M5-T1d's module tests add round 4's third env JVM.
