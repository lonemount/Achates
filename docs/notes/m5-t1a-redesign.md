# M5-T1a, the redesign: the evidence

Architect, 2026-10-09, branch `M5-T1a` at `be0189b5` (`main` at `07eef605`, with the commit of step 0, round 1). The evidence for decision "M5-T1a, the redesign" and for "Task 1: the design" in `plan/M5-tasks.md` as redesigned. Every number here was read on this tree, in this container, with the pinned JDK (Temurin 21.0.12.1+1).

## 1. The program

`docs/notes/m5-t1a-redesign/Form.java` reads the redesigned form with ASM (the CLI install's pinned jars). It is a measurement, not a check, and not the lifter.
- **D2:**
  - the class: an interface, a superclass other than `java/lang/Object`, a superinterface (direct or indirect, read from the unit's class files and then the JDK's) that declares a method named `<clinit>`;
  - the field: the scan for a `putstatic` with the name and descriptor of a `static final` field of D2's types, in every method not named `<clinit>`.
- **D3:** every method named `<clinit>`, whatever its descriptor and flags:
  - code, handlers, and branch targets after their branches;
  - the grammar, with `ldc` by the constant's tag;
  - field references that name D, to `static final` fields of D2's types;
  - the counts: the k pushes just before an allocation, in one block, none negative;
  - the elements each allocation creates, summed exactly (`BigInteger`).
- **D4 and D5,** on the classes in the form:
  - a fresh loader whose parent is the platform loader, and a fresh thread of a given stack size;
  - `Class.forName(…, true, …)` on that thread;
  - the read by `findStaticGetter` on a private lookup;
  - the walk by identity, the value itself included.

  A `VirtualMachineError` prints as "a failure of the tool".

What it simplifies:
- ASM hides a `wide` that is not needed (`wide iload 3` reads as `iload 3`), so `wide` is seen only where it is needed: an index above 255, or an `iinc` outside a byte. The compilers on record never write one.
- D1's resolution, used only for the probes, is JVMS 5.4.3.2's order over the probe's classes and the JDK. Its access check is 5.4.4's private and package rules, without nestmates.

Runs, from the root:
```
bin/achates fixtures build --out build/fixtures          # 1,664 built from the compile memo, 2,692 class files, as at M5-plan
L=frontend/cli/build/install/achates/lib
find build/fixtures -name '*.class' -print0 | xargs -0 grep -l '<clinit>' | sort > /tmp/clinit-files.txt     # 107, as at M5-plan
java -cp "$L/*" docs/notes/m5-t1a-redesign/Form.java --record $(cat /tmp/clinit-files.txt) > docs/notes/m5-t1a-redesign/record.tsv
javac -cp "$L/*" -d /tmp/p5 tests/fixtures/review/M5-T1a/tools/Probe5.java       # for its generated probes only
java -cp "$L/*:/tmp/p5" docs/notes/m5-t1a-redesign/Form.java --probes tests/fixtures/review/M5-T1a 1000000 > docs/notes/m5-t1a-redesign/probes.txt
javac -cp "$L/*" -d /tmp/form docs/notes/m5-t1a-redesign/Form.java
java -Xss1m -Xint  -cp "$L/*:/tmp/form" Form --frame <stack bytes> <depth>        # and -Xcomp: frame.txt
```
The `--record` run takes 2 s. The probes take 3 s.

## 2. The record under the redesign

The 107 class files that declare a `<clinit>` (M5-plan's note, section 2), read again (`record.tsv`, one line each):

| | M5-plan's form | the redesign |
|---|---:|---:|
| in the form | 6 | **6, the same files** |
| outside | 101 | **101, the same files** |

- **The six:** `OwnStaticArrayWrite`, `OwnStaticArrayWriteLocal` and `OwnStaticArrayWriteNested`, under javac and ECJ. They create 4, 4 and 8 elements. So the bound N refuses nothing on record for any N of at least 8. The sum of counts, the first form's measure, was 4, 4 and 5.
- **Every method named `<clinit>` on record is a static `()V`, at version 65** (107 of 107). So F2's rule, "every method of the name", reads exactly what the first form read.
- **No class on record writes a `static final` field of D2's types outside its `<clinit>`** (0 of 107). So the scan of D2 (step 0's N1) refuses nothing on record.
- **The frames on record are at most 4 slots** (`max_locals` + `max_stack`). D4's thread holds 65,535 + 65,535.
- **The 101 are outside for the reasons of M5-plan's note**, now read per clause:
  - kotlinc: 45 `object` initializers and 41 companions (`new`, `invokespecial`; the companions with `aconst_null`): 86;
  - javac and ECJ: the object creations, 2 each (`new`, `invokespecial`); the two `assert`s (`ldc` of a class, `invokevirtual`); and javac's nine of `review/M2-T1c/NoInit` (calls, `ldc` of a `String`, an `invokedynamic`, an `athrow`, a superclass other than `Object`, an interface, a superinterface with a `<clinit>`): 15.

  None is outside only by a rule that the redesign adds.

## 3. The frame (F3)

A generated class whose `<clinit>` is in the form (`iconst_1`, `newarray int`, `putstatic`, `return`), with `max_locals` and `max_stack` of 65,535 each: the largest frame the format allows (`frame.txt`). The caller is the main thread of a JVM started with `-Xss1m`, 0 or 1,000 frames deep. The extraction runs on a fresh thread of the given size, and then, for comparison, on the caller's own thread.

| JVM | fresh thread, 1 MiB | fresh thread, 1.5 MiB | fresh thread, 8 MiB | the caller's thread (1 MiB) |
|---|---|---|---|---|
| `-Xint`, depth 0 | `StackOverflowError` | extracted | extracted | `StackOverflowError` |
| `-Xint`, depth 1,000 | `StackOverflowError` | extracted | extracted | `StackOverflowError` |
| `-Xcomp`, depth 0 | `StackOverflowError` | extracted | extracted | `StackOverflowError` |
| `-Xcomp`, depth 1,000 | `StackOverflowError` | extracted | extracted | `StackOverflowError` |

- The pinned JVM honours the stack size of `new Thread(group, task, name, stackSize)`: the same frame fails at 1 MiB and passes at 1.5 MiB.
- On a thread of its own, the outcome does not depend on the caller's depth or on the compiler.
- 8 MiB is over five times the smallest size measured to pass. It is reserved address space, committed as the stack grows, and one thread runs per extraction.
- A frame bound in D3 (the reviewer's other option) would not have removed the dependence on the caller's depth. An extraction started near the end of the caller's stack overflows whatever D's frame. Only a thread of its own fixes the depth.

## 4. Step 0's probes under the redesign

The fifteen probes of `tests/fixtures/review/M5-T1a/` (`probes.txt`). The listings are assembled by the test assembler. `Baseline.java` and `SharedRows.java` are compiled by javac. The four generated probes come from `tools/Probe5.java`'s own generator, called by reflection, so their bytes are the reviewer's. Each class with an `f()` is read through D1 to D5 as redesigned, with N set to 1,000,000 for the run. This is a second reading of the redesign. It is not the reviewer's round 2, which reads the same probes with its own tool.

| Probe | First form (step 0) | The redesign |
|---|---|---|
| `Baseline` | in, extracted | in (29 elements), extracted `{3, 1, 4}` |
| `MultiWide` | in (sum 2,000), extracted | outside for every N below 1,001,000 |
| `MultiDeep` | in (sum 6,000), `OutOfMemoryError` | outside for every N below 8,004,002,000 |
| `MultiTall` | in (sum 120), `OutOfMemoryError` | outside for every N below 2^61 − 2 |
| `ClockInit`, `ClockInit3` | in under reading S, a clock | outside: the `<clinit>()V` that is not static has `invokestatic` |
| `ClockInit2` | in under reading S, a clock | outside: of its two `<clinit>`s, the `()V` one has `invokestatic` |
| `BigFrame` | in; at depth 1,000, overflow when interpreted | in; extracted on the fresh thread (16 MiB in this run; section 3 for 8 MiB) |
| `DupNames` | in; by name alone, the `[I` field `{11}` | in; by name and descriptor, `{22}` |
| `NullTop`, `NullCopy` | in; the value `null` passes | refused by D5: the value itself is `null` |
| `RoE` | D2 refuses (an interface) | the same |
| `PrC`, `PkC` | D1: not accessible | the same; the text names the code (P2) |
| `SiD` | D2 refuses (a superinterface's `<clinit>`) | the same |
| `CondyClock` | D3 refuses (a dynamic constant) | the same, by the constant's tag |
| `Reset52`, `Reset53` | in (a note: `reset()` writes T at 52) | outside: D2's scan finds `putstatic T:[I` in `reset()` |
| `MissingType` | in; core reflection throws `NoClassDefFoundError` | in; `findStaticGetter` reads `{4}` |
| `SharedRows` | in; 2^40 leaves as a tree | in; 41 arrays, 40 reached again, by identity |
| `NarrowConst` | P5: reflection reads what `getstatic` reads | not read here (no `f()`); D4's read is still the JVM's |

Each extraction gives the same value in a second fresh loader. No extraction of a class in the form fails.
