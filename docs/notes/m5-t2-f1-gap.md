# M5-T2-f1, J2's gap: a dynamic constant that ASM reads by recursion

Architect, 2026-10-19, branch `M5-T2-f1` (base `53511791`, `main`'s head). The evidence for decision "M5-T2-f1, J2's gap (CF6)" and for the amendment of M5-T2-f1's section in `plan/M5-tasks.md` ("Amended at J2's gap"). Cited there as "the gap's note". The builder's stop is `docs/notes/m5-t2-f1.md`, "J2's gap", with its reproducer `m5-t2-f1/CyclicDynamic.java`.

Files beside this note, in `m5-t2-f1-gap/`:
- `GapProbe.java`: writes class files by hand (no ASM writer, so that a `CONSTANT_Dynamic` can name itself) and asks the pinned ASM, `main`'s lifter and the pinned JVM about each. Its comment gives the shapes and actions.
- `GapCensus.java`: reads the `CONSTANT_Dynamic` entries of a corpus from the bytes alone (no ASM) and computes the size and the depth that section 4 defines, with a work list.
- Outputs: `cycles.txt`, `chain.txt`, `chain-bisect.txt`, `chain-lift.txt`, `dag.txt`, `census-shapes.txt`, `census-corpora.txt`. Each starts with a line that says what it is.

Every run: OpenJDK 21.0.12.1 Temurin, ASM 9.10.1, each line a JVM of its own (`-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xmx2g`), lane S1. `main`'s lifter is `git archive main frontend/lift/src/main` compiled alone against the install's other jars, so no line of this branch's CF5 is in it (CF5 does not read the constant pool's dynamic entries in any case). Commands, from the root, after the root Gradle command and `bin/achates fixtures build --out build/fixtures`:
```
A=build/m5-t2-f1-arch; L=frontend/cli/build/install/achates/lib
mkdir -p $A/main-src $A/main-classes $A/probe $A/census $A/shapes
git archive main frontend/lift/src/main | tar -x -C $A/main-src
CP=$(ls $L/*.jar | grep -v '/lift-0.1.0.jar' | tr '\n' ':')
javac -nowarn -d $A/main-classes -cp "$CP" $(find $A/main-src -name '*.java')
javac -nowarn -d $A/probe -cp "$A/main-classes:$CP" docs/notes/m5-t2-f1-gap/GapProbe.java
javac -nowarn -d $A/census docs/notes/m5-t2-f1-gap/GapCensus.java
P="java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xmx2g -cp $A/probe:$A/main-classes:$CP achates.lift.GapProbe"
$P <shape> asm|methods|blocks|jvm|hash [k] [stack KiB]     # one JVM per line; -Xint or -XX:TieredStopAtLevel=1 before -cp for J3's modes
$P <shape> dump [k] -Ddump.dir=$A/shapes                   # (the -D goes before -cp)
java -cp $A/census GapCensus <label> jrt | <dir> | <jar>...
```

## 1. What ASM resolves by recursion (the audit of the pinned `ClassReader`)

Read: ASM 9.10.1's `ClassReader.java` from its source jar (Maven Central, the builder's copy under `build/m5-t2-f1-inspect/`). The line numbers of every `StackOverflowError` below (3815, 3820, 3824, 3828, 3868, 3877) are the lines of `readConstantDynamic` and `readConst` in that file, so the source is the pinned binary's.

- *The one recursion over the constant pool.* `readConst` (line 3849) dispatches on the entry's tag. For a `CONSTANT_Dynamic` it calls `readConstantDynamic` (3813), which reads the entry's bootstrap method, the entry of the `BootstrapMethods` table at its `bootstrap_method_attr_index`: its `bootstrap_method_ref` by `readConst` (3824, then a cast to `Handle`), and each of its `bootstrap_arguments` by `readConst` (3828). An argument, or a `bootstrap_method_ref`, that is itself a `CONSTANT_Dynamic` is read the same way. The memo `constantDynamicValues` is written only after the arguments are read (3831), so it does not stop a cycle. It does make an acyclic graph cost one read per entry.
- *No other kind recurses.* `readConst`'s other cases read a number, or one `CONSTANT_Utf8` through one index (`CONSTANT_Class`, `CONSTANT_String`, `CONSTANT_MethodType`), or, for a `CONSTANT_MethodHandle`, its reference entry, that entry's class and its `CONSTANT_NameAndType`: a fixed depth. An entry of another kind (`CONSTANT_InvokeDynamic`, `CONSTANT_Utf8`, a member reference, …) throws `IllegalArgumentException` (the `default` case). `readClass`, `readModule`, `readPackage`, `readUTF8` and `readStringish` follow one index. The constructor computes `cpInfoOffsets` and the bootstrap offsets (`readBootstrapMethodsAttribute`, 3487) in loops.
- *Where the recursion is entered.* Every call of `readConst` in `accept`'s reading: `readCode` for `ldc` (2420), `ldc_w` and `ldc2_w` (2425), and an `invokedynamic`'s bootstrap method and arguments (2464, 2470: read again at each instruction, with no memo for call sites); `readField` for a `ConstantValue` (1105); `readElementValue` for the tags `D`, `F`, `I` and `J` (3065), whose `const_value_index` ASM reads with `readConst` whatever entry it names. The last one is inside ASM's element-value recursion (CF5), so the two nest. `ClassFiles.parse` reads with `EXPAND_FRAMES`, which skips none of them. An entry that nothing names is never read.
- *Which `BootstrapMethods`.* `readBootstrapMethodsAttribute` takes the first attribute of that name in the class's attributes table, and none at another location. It computes each entry's offset from the counts, with no check against the attribute's length. With no such attribute it throws `IllegalArgumentException` from the constructor.
- *The values ASM builds.* `ConstantDynamic.hashCode`, `equals` and `toString` walk the arguments (`Arrays.hashCode`, `Arrays.equals`, `Arrays.toString`) with no memo. On a graph that shares an entry, their work is the number of paths, not of entries (section 3). On `main`, `frontend/lift` tests an `ldc`'s constant with `instanceof` only (`Refusal`, `Translator`, `ConstantGrammar`, `World`), and `Refusal` gives an `invokedynamic` its reason, and `Dispatch.dynamicRecord` finds one, by the opcode alone, without reading its arguments.

## 2. On `main`: every entry point overflows, and the JVM loads most of them

`cycles.txt`. Seven shapes, each with one cycle; `f()I` is `public static`, version 65.

| Shape | The cycle, and where it is entered | ASM's `accept` | `Lifter.methods` | `Lifter.liftBlocks` | The pinned JVM (load, initialize, call `f`) |
|---|---|---|---|---|---|
| `ldc-arg` | an argument names the entry itself; `ldc_w` in `f` | `StackOverflowError` | `StackOverflowError` | `StackOverflowError` | loads and initializes; `f()` throws `StackOverflowError` (§5.4.3.6) |
| `ldc-ref` | the `bootstrap_method_ref` is the entry itself; `ldc_w` | `StackOverflowError` | `StackOverflowError` | `StackOverflowError` | `ClassFormatError` (`bootstrap_method_index 20 has bad constant type`) |
| `ldc-two` | A's argument is B, B's is A; `ldc_w` of A | `StackOverflowError` | `StackOverflowError` | `StackOverflowError` | loads and initializes; `f()` throws `StackOverflowError` |
| `indy-arg` | `ldc-arg`'s entry as an `invokedynamic`'s argument | `StackOverflowError` | `StackOverflowError` | `StackOverflowError` | loads and initializes; `f()` throws `StackOverflowError` |
| `constvalue` | `ldc-arg`'s entry as a `static final int`'s `ConstantValue` | `StackOverflowError` | `StackOverflowError` | `StackOverflowError` | `ClassFormatError` (`Inconsistent constant value type`) |
| `annotation` | `ldc-arg`'s entry as the `const_value_index` of a class annotation's value of tag `I` | `StackOverflowError` | `StackOverflowError` | `StackOverflowError` | loads and initializes; `f()` returns 0 |
| `unused` | `ldc-arg`'s entry, named by nothing | reads | lists `f` | lifts `f` | loads and initializes; `f()` returns 0 |

So a class that the pinned JVM loads and runs (`annotation`) ends `main`'s lifter in a `StackOverflowError`, and so do three that it loads and fails only where the constant is resolved. The `unused` shape is the one that `main` reads: ASM never resolves an entry that nothing names.

## 3. An acyclic chain, and a shared graph

*A chain* (`chain`): k entries, each with one argument, the entry below; `ldc_w` of the top. The constant pool holds at most 65,535 entries, so k is at most about 65,500: a bound of the format (J2 (a)).
- `chain.txt`: k = 1,024 reads on the default stack; k = 8,192, 32,768 and 65,000 overflow it, under the default compiler and under `-Xint`.
- `chain-lift.txt`: at k = 8,192, `main`'s `Lifter.methods` and `Lifter.liftBlocks` end in `StackOverflowError` on the default stack and give their answers on a 32 MiB thread (`f` listed; `f` refused, `UNSUPPORTED_INSN` `ldc`). `main`'s outcome on these bytes depends on the stack: a member of the family. The pinned JVM loads the chain of 1,024, and `f()` throws `StackOverflowError` on the default stack: HotSpot's own resolution of a dynamic constant recurses too.
- `chain-bisect.txt`, J3's three modes, the smallest stack on which ASM reads the chain:

| k | default compiler | `-Xint` | `-XX:TieredStopAtLevel=1` |
|---|---|---|---|
| 1,024 | over 256 KiB, at most 512 KiB | over 256 KiB, at most 512 KiB | over 256 KiB, at most 512 KiB |
| 65,000 | over 32 MiB (twice), at most 40 MiB | at most 32 MiB (`chain.txt` and twice here) | over 32 MiB (twice), at most 40 MiB |

At the format's bound, ASM's recursion needs more than S/8 = 32 MiB under the default compiler and under C1 alone, while `-Xint` reads it in 32 MiB: the compiled frames are the larger ones here (J3's reason for three modes). So J2 (a)'s bound by the constant pool fails J3's margin, and J3's rule for ASM's recursions says the builder stops and asks. A bound that is a constant of the reader's own check is needed. At 1,024 levels the stack is at most 512 KiB in every mode, 64 times under S/8.

*A shared graph* (`dag`): k entries, each with two arguments that both name the entry below. `dag.txt`: at k = 1,024 ASM reads it in 16 ms and `main`'s `Lifter.methods` lists `f` (ASM's memo: one read per entry, 13,648 bytes). `ConstantDynamic.hashCode` of the top value takes 16, 38, 123 and 460 ms at k = 20, 22, 24 and 26: it walks 2^k paths. A bound on the depth alone (1,024) leaves such a walk at 2^1,024. A bound on the number of paths, which section 4 calls the size, bounds the depth and every walk of the value together.

## 4. The design: CF6, sized by paths, every entry, before ASM

The rule's text is in `plan/M5-tasks.md`, M5-T2-f1, "Amended at J2's gap" (CF6). In short:
- The *size* of a `CONSTANT_Dynamic` entry is 1 plus the sizes of the `CONSTANT_Dynamic` entries among its bootstrap method's `bootstrap_method_ref` and `bootstrap_arguments`, each counted as often as it occurs. An entry that reaches itself has no size. Every `CONSTANT_Dynamic` entry, named or not, has a size of at most **N_D = 1,024**.
- The size is the number of nodes in the tree of the value that ASM builds, counted along every path, so the depth of ASM's recursion and the work of any walk of the value are both at most N_D. A depth bound (one number per entry) would leave the shared graph's walks exponential; a count of the distinct entries reached would leave them too (the `dag` at k = 11 reaches 11 entries and has 2,047 paths).
- The walk reads the structure that ASM reads, and stops where it cannot be sure ASM reads the same: one `BootstrapMethods` in the class's attributes table (JVMS §4.7.23: "There must be exactly one `BootstrapMethods` attribute in the `attributes` table of a `ClassFile` structure if the `constant_pool` table of the `ClassFile` structure has at least one `CONSTANT_Dynamic_info` or `CONSTANT_InvokeDynamic_info` entry. There may be at most one `BootstrapMethods` attribute in the `attributes` table of a `ClassFile` structure."), one structure with every length inside it, an index that names an entry of the table, and references that name entries of the pool.
- *Every entry, named or not,* as CF1 reads every `CONSTANT_Utf8` and CF5 every attribute: the claim does not rest on a list of the places where ASM calls `readConst` (section 1 has six, one of them inside another recursion), and a later ASM that resolves an entry in another place is covered. The cost is the `unused` shape, which `main` reads and CF6 stops. No class file of the corpora has a dynamic constant at all (section 5).
- *The failure* is CF3's: the class file cannot be parsed, the run stops with the class's name and writes no document, with no reason code (PLAN §7 is unchanged, as for CF1 to CF5). Like CF5, it stops the run for a class file of the JDK's image too. Nothing catches a `StackOverflowError`: the check runs before `new ClassReader`.

*JVMS §4.4.10* allows the cycle ("`CONSTANT_Dynamic_info` structures are unique in that they are syntactically allowed to refer to themselves via the bootstrap method table. Rather than mandating that such cycles are detected when classes are loaded (a potentially expensive check), we permit cycles initially but mandate a failure at resolution (§5.4.3.6)."). CF6 stops at reading what the JVM stops at resolution; the lifter never resolves a dynamic constant (section 6).

## 5. CF6 on the corpora

`census-corpora.txt` (`GapCensus`, the bytes alone): no class file has a `CONSTANT_Dynamic` entry.

| Corpus | Class files | With a `CONSTANT_Dynamic` |
|---|---|---|
| the record (`build/fixtures`: assembler, ecj, javac, kotlinc) | 3,189 | 0 |
| the tool's 38 jars | 33,505 | 0 |
| the Gradle cache's 392 jars | 219,088 | 0 |
| the JDK's image (`jrt:/`) | 27,846 | 0 |

The counts of class files are those of the builder's CF5 census (`docs/notes/m5-t2-f1.md`, "CF5 on record"). `census-shapes.txt` is the census's own check on `GapProbe`'s shapes: the seven cycles found, the chains of 1,024 and 1,025 sized 1,024 and 1,025, the `dag` at k = 10 and 11 sized 1,023 and 2,047. So N_D costs nothing measured, and its value is set by the stack and the walks (section 3), not by real code. The builder measures CF6 on record again with its own reader (the amendment, "CF6 on record").

## 6. What stays outside CF6, stated

- *The JVM's own resolution.* HotSpot resolves a dynamic constant by recursion (section 3: a chain of 1,024 overflows `f()` on the default stack). The lifter never asks it to: L12's link verifies a class and resolves no `ldc` (lazy resolution), and L38.4's closed form admits an `ldc` only of a `CONSTANT_Integer` (`ConstantGrammar`, line 148: the raw tag must be 3), so no class initializer that the extraction runs loads a dynamic constant. J2's audit states both; if either changes, the builder stops and asks.
- *`CONSTANT_InvokeDynamic`.* Not resolved by recursion: ASM reads an `invokedynamic`'s bootstrap method once per instruction, and a `CONSTANT_Dynamic` among its arguments is an entry of the pool that CF6 sizes.
- *The kinds of the references.* JVMS §4.7.23 asks a `CONSTANT_MethodHandle` for the `bootstrap_method_ref` and loadable entries for the arguments. CF6 reads only whether a reference is a `CONSTANT_Dynamic`; ASM fails on another kind without recursion (a `ClassCastException` or its `default` case), which is CF3's "cannot parse" as on `main`. The JVM's format check refuses `ldc-ref` and `constvalue` (section 2).
- *The reader's work outside recursions.* ASM re-reads an `invokedynamic`'s arguments at each instruction and builds an argument array for each, so its memory can be the product of a method's call sites and a bootstrap method's arguments. That is the heap's (J4) and time (J5), never an outcome. J2's audit states the reader's work and memory in the class file's size.
- *ASM's readers outside the lifter.* `achates scan`'s `Scanner.read` (it reads with `SKIP_CODE`, which still reads a field's `ConstantValue`), `GoldenIr`, `StaticReadEvidence`, `Coverage`, `Weave` and `JdkImage` call `ClassReader` directly, outside the analysis thread and outside J2. On an adversarial class file they can fail with a `StackOverflowError`, a failure of an untrusted command that writes no document. Not planned here; M6-T2h, which changes how `achates scan` reads the index's classes, is where `Scanner`'s reads would go through `ClassFiles` if the person wants it.
