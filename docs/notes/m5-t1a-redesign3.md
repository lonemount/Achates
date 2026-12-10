# M5-T1a, the third redesign: the evidence

Architect, 2026-10-09, branch `M5-T1a` at `3b8e19e5` (round 3 of step 0 committed; the lifter is `main`'s: the branch changes no code). The evidence for decision "M5-T1a, the person's fourth round and the third redesign", for "Task 1: the design" and for the new task M5-T1-f2 in `plan/M5-tasks.md`, after round 3's F7 and notes R3-N1 to R3-N3 (`docs/reviews/M5-T1a.md`, "Step 0, round 3"). Every number here was read on this tree, in this container, with the pinned JDK (Temurin 21.0.12.1+1) and the CLI's install (ASM 9.10.1). The earlier evidence is `docs/notes/m5-t1a-redesign.md` and `docs/notes/m5-t1a-redesign2.md`; this note does not repeat it.

## 1. The programs

`docs/notes/m5-t1a-redesign3/Names.java` is a measurement, not a check, and not the lifter. For each class file it reads:
- the class-file version;
- every `CONSTANT_Utf8` entry: its bytes, decoded as ASM 9.10.1's `ClassReader.readUtf` decodes them (step for step), then encoded again by JVMS 4.4.7 (the standard modified UTF-8). It lists each entry whose bytes differ from that encoding;
- the fields and the methods that a class declares twice with one name and descriptor (JVMS 4.5, 4.6), as ASM reads them;
- the files that ASM cannot parse.

`Ver.java` prints, for each jar, how many of its class files are below version 48. `StaticNames.java` lists the static fields and class names on record that 2.2's rule forbids (R3-N2).

Runs, from the root (`W` a scratch directory, `L=frontend/cli/build/install/achates/lib`):
```
javac -nowarn -cp "$L/*" -d $W/p5 tests/fixtures/review/M5-T1a/tools/Probe5.java
javac -nowarn -cp "$L/*" -d $W/names docs/notes/m5-t1a-redesign3/Names.java
java -cp "$L/*:$W/names" Names --files build/fixtures                       > record.txt   # 3 s
java -cp "$L/*:$W/names" Names --jrt                                        > jrt.txt      # 8 s
java -cp "$L/*:$W/names" Names --files $L/kotlin-stdlib-2.4.20.jar          > stdlib.txt
java -cp "$L/*:$W/names" Names --files $L/*.jar                             > libs.txt     # 3 s
java -cp "$L/*:$W/names" Names --files <the 392 jars under /cache/gradle>   > gradle.txt   # 13 s; then java Ver.java <the same jars>
java -cp "$L/*:$W/p5:$W/names" Names --probes                               > probes.txt   # Probe5's generated(), generated2(), generated3()
java -cp "$L/*:$W/names" Names --l19 $W/l19                                 # l19.txt, with the JVM's run and main's lifter
java -cp "$L/*" docs/notes/m5-t1a-redesign3/StaticNames.java build/fixtures > static-names.txt
```
`l32.txt` reads the reviewer's own `Rd` and `Fp` (from its `--l32` run) with `Names`, and lifts `Rd#g` with `main`'s lifter.

## 2. The record

`record.txt`: the 2,692 class files of `build/fixtures` (the same tree as the earlier notes and as round 3's count).

| | |
|---|---:|
| versions | 49: 6, 52: 72, 61: 15, 65: 2,599 |
| below 48 | 0 |
| `CONSTANT_Utf8` entries | 78,764 |
| entries that are not the standard encoding of their string | **0** |
| fields declared twice with one name and descriptor | **0** |
| methods declared twice with one name and descriptor | **0** |
| files ASM cannot parse | 0 |

So the reading rule (CF1 and CF2 of M5-T1-f2) stops no run on record, and no golden moves. The six initializers in the form are at version 65, as before, and keep their values.

## 3. The platform's class files, and beyond the record

| Class files | Files | Below 48 | `CONSTANT_Utf8` entries | Not standard | Field twice | Method twice |
|---|---:|---:|---:|---:|---:|---:|
| The pinned JDK's image (`jrt:/`; `jrt.txt`; versions 65, and one at 52) | 27,846 | 0 | 2,995,372 | 0 | 0 | 0 |
| The pinned Kotlin standard library (`kotlin-stdlib-2.4.20.jar`; `stdlib.txt`) | 995 | 0 | 75,153 | 0 | 0 | 0 |
| The tool's 37 library jars (`libs.txt`; ASM, Jackson, ECJ, kotlinc's, kotlinx …) | 33,369 | 0 | 3,027,736 | 0 | 0 | 0 |
| The 392 jars of the build's Gradle cache (`gradle.txt`) | 219,088 | **2,594** | 16,454,228 | 0 | 0 | 0 |

- No class file read here, of 283,990, holds a string that is not its standard encoding, or declares a member twice. Every compiler and tool that wrote them (javac of every era, ECJ, kotlinc, Groovy's, the JDK's build) writes the standard encoding.
- **The version floor's cost.** 2,594 of the Gradle cache's class files are below 48 (versions 45: 692, 46: 318, 47: 1,584), in seven jars: all of `commons-lang-2.6.jar` (133) and `xml-apis-1.4.01.jar` (346), 1,542 of `groovy-3.0.22.jar`'s 4,748, 498 of `gradle-api-8.10.jar`'s, 19 of `kryo-2.24.0.jar`'s, and 28 of each kotlin-gradle-plugin jar's. Since a class file that the reader refuses stops the whole run (2.6), a floor at 48 would stop every run whose class path holds commons-lang 2.6 or xml-apis. The rule of standard encodings stops none of them.

## 4. The probes

`probes.txt`: the reviewer's generated probes of every round (`tools/Probe5.java`, its own bytes, called by reflection).
- `generated()` (4 class files) and `generated2()` (11): every string standard, no member twice.
- `generated3()` (round 3, 10 class files): **five are refused by CF1** (`OvlTwin`, `OvlCtl`, `OvlOnly`, `OvlRef`, `Ovl48`: one entry each, `c1 81`, which reads `"A"`), and **three of them by CF2 as well** (`OvlTwin`, `OvlCtl`, `Ovl48`: `A:[I` twice once the names are read as strings). `OvD`, `NameNul` (U+0000, written `c0 80`), `NameSurr` (an unpaired surrogate, `ed a0 80`), `NamePair` (a supplementary character as its two surrogates) and `ScalarCV` are standard and pass the reader; R3-N2's rule (D5) is what refuses `NameNul` and `NameSurr`.
- The listings and Java files of the set are written by the test assembler (ASM's writer) and javac, which write the standard encoding.
- **R3-N2 on the record** (`StaticNames.java`, `static-names.txt`): of the 251 static fields of the 2,692 class files of `build/fixtures`, none has a name that 2.2's rule forbids (U+0000 to U+0020, U+007F, `. ; [ / # ( ) < > " \`) or that holds an unpaired surrogate, and no class name does. So D5's rule of names refuses nothing on record.

## 5. `main`'s lifter today: L32 and L19 read names as strings

- **L32** (`l32.txt`, the reviewer's `Rd` and `Fp`). `Rd` (version 47) holds one entry that is not standard (`c1 b8`, which reads `"x"`). `main`'s lifter lifts `Rd#g(Lreview/Fp;)I` with the field place `review.Fp.x`; the JVM throws `NoSuchFieldError` (round 3's record).
- **L19** (`l19.txt`; the reviewer read it from the text and did not run it). `review/Q` (65) declares `static int g()` = 1; `review/R19` (47) has `h()`, which calls `Q.g()I` through an overlong `"g"` (`c1 a7`).
  - The JVM: `java -cp l19 review.R19` throws `NoSuchMethodError: 'int review.Q.g()'`.
  - `main`'s lifter, `bin/achates extract --closure --entry 'review.R19#h()I'`: both methods lifted, `R19#h` as `call review.Q#g()I`. Its model returns 1.
  - By standing condition 2, "Resolution" (a reference to a member of an analysed class: the lifter linked it), that execution is inside A: a counterexample on `main` today, as round 3's for L32.
- After M5-T1-f2, both runs stop at `Rd` and `R19` (CF1), with the class's name.

## 6. What the reader's rule leaves to HotSpot, and why every entry

- From version 48 HotSpot refuses a class file that holds an overlong form (`ClassFormatError`, "Illegal UTF8 string in constant pool": the reviewer measured 48, 49, 50, 52, 53 and 65). Below 48 it loads it and keeps the bytes: its symbols, its field lookup and its check for duplicate fields compare bytes (measured at 45, 46 and 47). So from 48 HotSpot itself refuses what CF1 refuses for overlong forms, and below 48 CF1 is the only guard; it rests on no check of HotSpot's.
- **Why every entry, and not the names that a rule reads.** HotSpot recognizes more than names by their bytes: an attribute is `Code`, `ConstantValue` or `StackMapTable` by its name's bytes (JVMS 4.7), and ASM by the decoded string. A `ConstantValue` attribute whose name is overlong is one that HotSpot ignores and ASM reads (read from JVMS 4.7 and HotSpot's lookup by symbol; not run). A list of the entries that matter would be a list of cases; "every `CONSTANT_Utf8` entry" needs none, and costs nothing on any class file measured here.
- **Why also the members twice.** With CF1 a string is its bytes, so two fields of one name and descriptor are two equal byte strings, which HotSpot refuses at load (`ClassFormatError`: `review/M4-T1c` measured it for a field, `DupField`, and a method, `DupMethod`). The lifter's own check makes every lookup by name and descriptor find at most one member, so no rule (L19, L32, L34, task 1's D1 and D4) has to say which of two it takes, whatever HotSpot's checks. Two fields of one name and different descriptors are legal (JVMS 4.5) and stay as they are (2.6: the class cannot be written; `review/M4-T1c`'s `TwoX`).

## 7. The reviewers' sets that hold a class file the rule refuses

From their READMEs and tools (not run here; the gate shows any other):
- `review/M4-T1c`: `LoadDup` (`DupField`, `x:I` twice), `Load4` (`DupMethod`, `m()V` twice, beside the set's other probes), `NullFieldDup` (`getDupF`), `NullDup5` (`NullPutDup`, `NullSuperDup`), `DupNames5`'s `TypeDup` (`DupT`, `x:I` twice). Each run whose class path holds one stops. `TwoX` (`x:I` and `x:J`) is untouched.
- `review/M5-T1a`: `--l32` (`Rd`), and the round-3 probes of section 4. The set waits for the constants tasks and is not in the gate.

## 8. R3-N1: what the lifter's JVM is started with today

- The CLI's start script (`frontend/cli/build/install/achates/bin/achates`) passes no JVM option of its own (`DEFAULT_JVM_OPTS=""`): only `JAVA_OPTS`, `ACHATES_OPTS` and the environment's `JAVA_TOOL_OPTIONS`.
- The gate's short runs set `JAVA_OPTS` to `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData` (`scripts/gate.sh`, `short_jvm`). The JVM options that the reviewers' `run.sh` files and `scripts/gate.sh` write (read with `grep`, for their own JVMs and, through `JAVA_OPTS`, for the CLI's): `-XX:-UsePerfData`, `-XX:+UseSerialGC`, `-XX:TieredStopAtLevel=1`, `-XX:ActiveProcessorCount=1`, `-Xss64m`, `-Xss256m`, `-Xmx3000m`, `-Xmx3500m`, and the properties `-Dinputs=…` and `-Dsteps=…`.
- The module tests' Gradle workers get `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData` (`build-logic`, `JavaModulePlugin`), `maxHeapSize` where a module sets it, the path properties of `PathProperties`, and Gradle's own (not measured here).

None of these loads code or changes what the platform loader gives. The list is the text's: M5-T1a's text writes it from a measurement of each launcher's input arguments (`RuntimeMXBean.getInputArguments()` in each), and M5-T1d's module tests check it.
