# M5-T1a, the second redesign: the evidence

Architect, 2026-10-09, branch `M5-T1a` at `51a3bf8d` (round 2 of step 0 committed; `main` at `07eef605`). The evidence for decision "M5-T1a, the second redesign" and for "Task 1: the design" in `plan/M5-tasks.md` as redesigned after round 2's F6 and notes R2-N1 to R2-N3 (`docs/reviews/M5-T1a.md`, "Step 0, round 2"). Every number here was read on this tree, in this container, with the pinned JDK (Temurin 21.0.12.1+1), at a host load of 10 to 13 from other containers. The first redesign's evidence is `docs/notes/m5-t1a-redesign.md`; this note does not repeat it.

## 1. The program

`docs/notes/m5-t1a-redesign2/Form.java` is the first redesign's `Form.java` brought to this version. It is a measurement, not a check, and not the lifter. What changed:
- **D2:** D declares no superinterface. The walk over superinterfaces for a `<clinit>`, and the reading of the JDK's interfaces (step 0's N3), are gone.
- **D4:** D is defined in a loader that holds D alone (`Alone`): its parent is the platform loader, and asked for any other name it throws `ClassNotFoundException` and records the name. For comparison, `OverPath` is the first redesign's loader, which defines any class of the given class path when the JVM asks.
- **D4:** a read that throws (not a `VirtualMachineError`) is printed as a refusal (R2-N2).
- **D5:** a value of a primitive type is a scalar constant (R2-N3).
- New modes: `--link` (each class file linked alone and over its own class path, as L12 forces linking: `findVirtual` of `getClass`, no code of the class runs); `--jdk` (the pinned JDK's deepest superclass chain and largest interface set, from `jrt:/`); `--deepjdk` (a class in the form whose linking loads a given JDK class); `--chain` (round 2's chains, from `tools/Probe5.java`'s own generator, called by reflection, so the bytes are the reviewer's).

What it simplifies, as before: ASM hides a `wide` that is not needed, so `wide` is seen only where it is needed; D1's resolution is JVMS 5.4.3.2's order over the probe's classes and the JDK, with 5.4.4's private and package checks and **no nestmates**, so `NtC` reads as refused at D1 here, where the reviewer's reading (with nestmates) has it accessible. Nothing below depends on D1.

Runs, from the root (`W` a scratch directory):
```
L=frontend/cli/build/install/achates/lib
javac -nowarn -cp "$L/*" -d $W/p5 tests/fixtures/review/M5-T1a/tools/Probe5.java
javac -nowarn -cp "$L/*:$W/p5" -d $W/form docs/notes/m5-t1a-redesign2/Form.java
find build/fixtures -name '*.class' -print0 | xargs -0 grep -l '<clinit>' | sort > $W/clinit-files.txt     # 107, the same as at M5-plan
java -cp "$L/*:$W/form" Form --record $(cat $W/clinit-files.txt) > docs/notes/m5-t1a-redesign2/record.tsv
java -cp "$L/*:$W/form" Form --link $(find build/fixtures -name '*.class' | sort)                         # link.tsv (trimmed: counts, and the lines that do not link alone)
java -cp "$L/*:$W/form" Form --jdk > docs/notes/m5-t1a-redesign2/jdk.txt
java <-Xint|-Xcomp> -cp "$L/*:$W/form" Form --deepjdk <stack bytes> sun/awt/X11/GtkFileDialogPeer         # deepjdk.txt
java -Xss1m <-Xint|-Xcomp> -cp "$L/*:$W/form" Form --frame <stack bytes> <depth>                         # frame.txt
java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC <-Xint|-Xbatch|-Xcomp> -cp "$L/*:$W/p5:$W/form" Form --chain iface|super <n> [10 600]   # chain.txt, chain-cost.txt
java -Xmx512m -cp "$L/*:$W/p5:$W/form" Form --probes tests/fixtures/review/M5-T1a 1000000 > docs/notes/m5-t1a-redesign2/probes.txt
```
Each run takes at most a few seconds (`--link`: 4 s for 2,692 class files; `--probes`: 1.3 s).

## 2. The record under this version

The same 107 class files that declare a `<clinit>`, of the same 2,692 built at `be0189b5` (`build/fixtures`; the file list is the first redesign's, compared line for line). `record.tsv` has one line each; for the classes in the form it also runs D4 and D5 on every constant field, D alone and over the class file's own directory.

| | M5-plan's form | the first redesign | this version |
|---|---:|---:|---:|
| in the form | 6 | 6 | **6, the same files** |
| outside | 101 | 101 | **101, the same files** |

- **The six** (`OwnStaticArrayWrite`, `OwnStaticArrayWriteLocal`, `OwnStaticArrayWriteNested`, under javac and ECJ) declare no superinterface. Each links alone and is extracted alone with the value it has over its class path: `{0, 0, 0, 0}` for the two one-dimensional tables, and a `[[I` of 3 arrays and 8 elements for the nested one.
- **Five of the 107 declare a superinterface:** `review/M2-T1c/NoInit` (javac), and four kotlinc classes (`OwnDispatchInterfaceOne`'s `Sq`, `CallInterfaceSingle`'s `Impl`, `UnsupInterfaceMulti`'s `Square` and `Tri`). Each was already outside: `NoInit` by its superclass and D3, the four by D3 (`new`, `invokespecial`, `aconst_null`). So no class on record is outside only by the new D2 clause.

## 3. The link test: what "D alone" refuses beyond the record

The six are the only classes on record in the form. To see what the loader would refuse in classes that have no table today, every class file of the record was linked twice (`link.tsv`): in a loader that holds it alone over the platform loader, and in one over its own directory and the pinned Kotlin standard library.

| D2's class clauses (a class, superclass `Object`, no superinterface) | links alone | needs a class of the class path | does not verify on either |
|---|---:|---:|---:|
| met: 2,515 | 2,477 | 36 | 2 (ECJ's `MergeFrame`, `MergeRefuse`: HotSpot rejects them, decision "M4-T9b") |
| not met: 177 | 83 | 94 | 0 |

- **Of the 2,513 class files that meet D2's class clauses and link over their class path, 36 (1.4 %) do not link alone.** Had they held a table in the form, D4 would refuse it. By compiler: javac 15 of 937, ECJ 14 of 880, kotlinc 4 of 610, the assembler 3 of 86.
- **What their linking asks for** (the first class the loader was asked for, and its own kind):
  - 21 an exception class of the program (`AppFailure`, `CodeFailure`, `Fatal`, `Checked`, `E1`, `MyExn`, …, extending `RuntimeException`, `IllegalStateException`, `Exception` or `Error`): the verifier checks that what `athrow` throws, or a handler catches, is a `Throwable`;
  - 8 an interface of the program (`Shape`, `Sized`, `VShape`, `JShape`): a value passed or returned where the interface is expected;
  - 7 a class of the program (`Base`, `Plain`, `Leaf`, `RefArgument$Base`): a subclass passed or returned where its superclass is expected.
- Of the 94 that are not D2 classes and do not link alone, 90 ask first for their own superclass (62) or a superinterface (28) of the program, the road D2's clauses close; the other 4 (`review/M4-T1c/ExnMembers` and its `Def`, under javac and ECJ) ask for an exception class of the program.

## 4. The path: the pinned JDK's part, and the frame

**The pinned JDK** (`jdk.txt`; 27,777 classes and interfaces in its modules):
- the deepest superclass chain is `sun/awt/X11/GtkFileDialogPeer`'s: 9 superclasses, `java/lang/Object` included. The platform loader gives it (module `java.desktop`);
- the largest set of superinterfaces, direct or not, is 31 (`com/sun/java/accessibility/util/SwingEventMonitor$SwingEventListener`).

**The JDK's part of the path** (`deepjdk.txt`). A generated class in the form (`iconst_1`, `newarray int`, `putstatic`, `return`) with a second method `static XDialogPeer g(GtkFileDialogPeer k) { return k; }`. To check the return, the verifier loads `XDialogPeer` and `GtkFileDialogPeer`, with its 9 superclasses (`-Xlog:class+load` under `-Xint` shows `GtkFileDialogPeer` and its eight superclasses below `Object`, all of `java.desktop`, loaded after the class is defined). D alone, in a fresh JVM, on a fresh thread:

| JVM | 64 KiB | 128 KiB | 256 KiB | 1 MiB | 8 MiB |
|---|---|---|---|---|---|
| `-Xint` | extracted | extracted | extracted | extracted | extracted |
| `-Xcomp` | the thread dies (`StackOverflowError` outside the handler) | the same | extracted | extracted | extracted |

So the deepest load that D's linking can ask of the pinned JDK fits a thread of 256 KiB in both modes, and 8 MiB holds it 32 times over. It and the initializer's frame are not on the stack together: linking ends before the initializer starts.

**The frame, D alone** (`frame.txt`; F3's measurement of the first redesign, run again with the new loader): the format's largest frame (65,535 + 65,535 slots), the caller 0 or 1,000 frames deep on a 1 MiB main thread.

| JVM | fresh thread, 1 MiB | 1.5 MiB | 8 MiB |
|---|---|---|---|
| `-Xint`, depth 0 and 1,000 | `StackOverflowError` | extracted | extracted |
| `-Xcomp`, depth 0 and 1,000 | `StackOverflowError` | extracted | extracted |

The same as with the first redesign's loader (`docs/notes/m5-t1a-redesign.md`, section 3).

## 5. F6's chains under this version

`tools/Probe5.java`'s `DeepIface` (D implements I0, and each I(k) extends I(k+1)) and `DeepSuper` (a second method `static C(n−1) g(C0)`, so the verifier checks C0 against C(n−1)), its own bytes. JVM flags as `run.sh`'s (`-XX:ActiveProcessorCount=1 -XX:+UseSerialGC`). The warm-up is the reviewer's: ten extractions of chains of 600 over the class path (the nesting loader), so that the nested loading path is compiled first.

| Chain | `-Xint`, first | `-Xbatch`, first | `-Xbatch`, after the warm-up | `-Xcomp`, first |
|---|---|---|---|---|
| `DeepIface`, 1,420 | outside at D2 (a superinterface); D4: refused, `NoClassDefFoundError` (`review.di.I0`) | the same | the same | the same |
| `DeepSuper`, 1,560 | in at D2 and D3; D4: refused, `NoClassDefFoundError` (`review.ds.C1559`) | the same | the same | the same |

- Round 2 measured, on the same bytes and flags with the nesting loader: a `StackOverflowError` on the first extraction, and the value after the warm-up (`docs/reviews/M5-T1a.md`, F6). Under this version every mode gives the same refusal.
- **The cost no longer grows with the chain** (`chain-cost.txt`, default flags): at 20,000, `DeepIface` and `DeepSuper` are refused in 11 ms and 13 ms, at a peak resident set of 97 to 99 MB for the whole JVM (the generator holds the 20,000 class files in memory). Round 2 measured the nesting loader's 4,000 interfaces at 6.9 CPU s and 221 MB, and stopped 20,000 at 2.4 GB.
- Both refusals come from the first class of the class path the JVM asks for. For `DeepSuper` that is `C1559`, the target of the check, which the verifier loads first to learn whether it is an interface.

## 6. Both rounds' probes under this version

`probes.txt`: every class with an `f()` in the 15 files of the set and Probe5's two generators, at N = 1,000,000. For each class in the form, D4 runs D alone twice and once over the probe's classes.
- **Every class in the form gives the same outcome D alone as over the probe's classes, and the same in a second fresh loader.** No probe of either round needs another class of its set to link.
- **What changes from round 2's reading** (the reviewer's pin, `expected/probes.txt`):
  - `SiD` is outside at D2 by "declares a superinterface", where it was outside by "a superinterface declares a `<clinit>`";
  - `NameClinit` is refused at D4: the read throws `NoSuchFieldException` (R2-N2's rule). `NameInit`, `NameQuote` and `NameLine` are read;
  - `ScalarConst` is a scalar constant, `5` (R2-N3's words);
  - `DeepIface` and `DeepSuper`: section 5.
- **What stays:** F1 to F5 handled as in round 2 (`MultiWide`, `MultiDeep`, `MultiTall` outside for every N below their counts; `ClockInit` to `ClockInit3` outside; `BigFrame` and `MaxFrame` extracted on the fresh 8 MiB thread; `DupNames` `{22}`; `NullTop` and `NullCopy` refused by D5); `Counts2`, `Clinits2`, `Writes2` and `Values2` as round 2 recorded them (`Wrap64`, `Wrap32`, `LdcMax` outside below their exact counts; `ZeroFirst`, `ZeroMid`, `FewerFilled` extracted; `FewerDims` refused by D5; `NegAfterZero`, `AllClinit`, `NoCodeClinit`, `WideLocal`, `InitWrite`, `SubWrite` outside; `ClinitIWrites` `{7}`; `UnsafeWrite`, `UnsafeWrite65`, `MhWrite52`, `MhWrite53` `{1}`; `SharedFields` and `SharedRow` walked by identity); `MissingType` `{4}` alone.

## 7. A road the rounds did not take: a class the program's JVM cannot load

`jdkpkg/` (`Gen.java`, `Alone.java`, `out.txt`): a class `javax/sql/Tbl` on the class path, in the form, and a reader `r/Reader` that does `getstatic javax/sql/Tbl.T`.
- A loader that holds it alone defines and initializes it (`T.length` = 1, in the loader's unnamed module). So would the first redesign's loader, and L12's scratch loader.
- `java -cp cp r.Reader` throws `NoClassDefFoundError: javax/sql/Tbl`: the application loader sends every name in a package of a module of the boot layer (`javax.sql` is `java.sql`'s) to that module's loader, which lacks it, and never looks on the class path.
- So the model would read a constant where the program throws. The promise carries it: `docs/promise/assumptions.md`, standing condition 1, "The classes the code names" (a resolution that throws `NoClassDefFoundError` breaks the bullet), puts every such execution outside A. It is a note for the text, not a rule of the form, and the same holds today for L31's `new` and L34's calls of such a class.

## 8. L12's linking (the follow-up, M5-T1-f1)

Round 2 reasoned from L12's text that its linking has F6's exposure ("Not D4's alone"). For the follow-up's scope only, the architect read `frontend/lift/src/main/java/achates/lift/JvmVerifier.java` (not run):
- one scratch loader per verifier, which defines a class of the class path when the JVM asks for it, so each load nests inside its subtype's, on the lifter's own thread, and the loaded classes stay for the next class of the run;
- `require` (the verifier first, L12) turns a `StackOverflowError` into a failure of the tool; `loadable` (L31's `new`, L32's fields) turns it into `false`, a refusal (`UNSUPPORTED_INSN:new`, `:getfield`, `:putfield`).

So a verdict of L31 or L32, and whether the tool fails, can depend on the lifter's depth and on what its JIT has compiled, and the work on the class path's hierarchy. D4's repair does not fit L12, whose task is to link a class against the class path. What is known for its design: round 2's loader that defines supertypes first, from a work list, does not nest (`tools/Probe5.java --chain … topdown`: both chains linked); a thread of its own fixes the depth; the cost needs its own bound.
