# M5-T2a redesign: the evidence

Architect, 2026-10-09, branch `M5-T2a` at `1fa3c64c` (`main` at `07eef605` with the reviewer's step 0). This is the evidence for decision "M5-T2a redesign" and for the redesigned "Task 2: the design" of `plan/M5-tasks.md`. Every number here was read on this tree, in this container, with the pinned JDK (Temurin `21.0.12.1+1-LTS`).

## 1. What was measured, and how

- **The form, over the 35 rows.** `GClosure.java` (this directory) reads the pinned JDK's own class files through `jrt:/` with the CLI's pinned ASM. For each row of E1 it prints the class and method flags, then walks the closure by G's two edges: an `invokestatic`, resolved in the class and then its superclasses (JVMS §5.4.3.3), and the array clone. It prints each method with its verdict: in G, `System.arraycopy`, or the first instruction outside G, where the walk stops. With `--listing`, it checks each closure's methods against M5-T2d's listing at `07298a28` (SHA-256 `9563e1e2…`, the root masks decoded). Output: `g-closure.txt`. It is a measurement, not the gate's check: M5-T2d's program, step 2, is that.
  ```
  L=frontend/cli/build/install/achates/lib
  java -cp $L/asm-9.10.1.jar:$L/asm-tree-9.10.1.jar:$L/asm-util-9.10.1.jar docs/notes/m5-t2a-redesign/GClosure.java --listing <the listing at 07298a28>
  ```
  2.6 s.
- **The calls on record.** `bin/achates fixtures build --out /tmp/m5t2a/fixtures` (19 s, 1,610 compiles from the memo, 1,664 built), then `GClosure.java --calls /tmp/m5t2a/fixtures`. It lists every invoke instruction whose class, name and descriptor are a row, with its kind, its reference's kind (`Methodref` or `InterfaceMethodref`) and the row's narrow parameters. Output: `calls.txt`.
- **The scan.** `bin/achates scan --classpath /tmp/m5t2a/fixtures --all --report /tmp/m5t2a/scan.md` (3 min 15 s at load 15; 40.6 CPU s; exit 2 on the two ECJ classes HotSpot rejects, as at M4-T9b): 1,664 units, 13,756 methods, 11,037 accepted, 2,719 rejected. These are the counts of M5-plan's scan at `eaa76b15` (`docs/notes/m5-plan.md`, section 1).
- **G alone, over the JDK callees on record.** The 51 distinct `UNKNOWN_EXTERNAL:java*` callees of the scan's report, each with its count of report lines, were given to `GClosure.java --ids`. A method that is not static is outside at once, since a row is static and G has no dispatch. Output: `ids.txt`.

## 2. E3, redesigned, over the 35 rows (`g-closure.txt`)

- **29 admitted, 6 blocked.** The six are `Arrays.fill([TIIT)V` for the six element types. Each is in G itself, and calls `Arrays.rangeCheck(III)V`, whose instruction 4 is `new java/lang/IllegalArgumentException`: the message is built with a `StringBuilder` before the `athrow`. The 29 are the same rows as step 0's reading R1 (`tests/fixtures/review/M5-T2a/expected/probes.txt`, "summary: R1").
- **The closures:**
  - `abs`, `min`, `max`, the `Integer` rows, `Long.bitCount`, the `Long` rotations and the whole-array `fill`s: one method each;
  - `Long.numberOfLeadingZeros` and `numberOfTrailingZeros`: two, with the `Integer` method of the same name;
  - `copyOf`: three (`copyOf`, `Math.min(II)I`, `System.arraycopy`), and the array clone on its own type (`[I.clone()` and so on);
  - `System.arraycopy`: itself, the named native.
- **Every instruction of the 29 closures** (24 distinct methods with code, read again with `javap -c -p`) is one of: `int` and `long` constants (`iconst_*`, `bipush`, `sipush`, `ldc_w` of an `int`, `ldc2_w` of a `long`, `lconst_0`), local loads and stores, `iinc`, `int` and `long` arithmetic, shifts and logic, `lcmp`, `l2i`, conditional branches and `goto` (the `fill`s loop), primitive array stores, `arraylength`, `newarray`, `checkcast` of the clone to its array type, `invokestatic` (`Math.min`, `System.arraycopy`, `Integer.numberOf…Zeros`), the array clone, and returns. None has an exception handler, and none is `synchronized`.
- **The classes a call can initialize** (left to `clinit_ok`): the row's own class, and for `copyOf` also `Math` and `System`, and for the two `Long` rows `Integer`.
- **The listing agrees.** For each of the 35 rows, every method of the closure is among the listing's methods (and natives) for that root at `07298a28`: 35 of 35. The listing has more, from the initialization edges and the whole-image expansion that the redesign takes out.
- **P1 holds for every row.** Each class is `public final` (`Integer` and `Long` extend `Number`, the others `Object`), and each row is `public static`.

## 3. E2 on the calls on record (`calls.txt`)

- **Ten calls of a row in the built tree**, each in its own method:
  - `Arrays.copyOf([II)[I`: 5 (`KtIntrinsicsCheckNotNull#copyOfCall` and four witness drivers);
  - `Math.abs(I)I`: 3 (`review/M2-T1e/IrreducibleCaller#intCallee`, `review/M2-T1a/Calls2#cyc2`, `UnsupMethodRef#viaAbs$abs`);
  - `Math.max(II)I`: 2 (`Calls2#viaJdk`, `review/M2-T2b/Nops#usesMaxOf`).
- **These are the 13 report lines** that "Task 2: the design" measured at M5-plan. The scan's report has a heading line for each callee (`### UNKNOWN_EXTERNAL:… (n)`) beside its method lines, so the lines are 6, 4 and 3.
- **Every call is an `invokestatic` of a `Methodref`**, so L19 (a) holds. None of the three rows has a `Z`, `B`, `S` or `C` parameter, so (d) is vacuous. (b) and (c) hold for every row. So E2 links all ten. Each caller's other reasons stay its own: the drivers are no judged parts, and `IrreducibleCaller` keeps its structurer's reason.
- **No call on record passes an argument to a narrow parameter of a row**: no `fill` of any kind is called. So L19's (d) refuses nothing on record. It refuses step 0's `NarrowFill.asm`, whose calls a link "by the callee" would take.
- The written fixtures among the ten are M5-T2a's rule 3(c) list, unchanged.

## 4. G alone, beside E1 (`ids.txt`)

Of the 51 JDK callees refused with `UNKNOWN_EXTERNAL` in the scan:
- **G admits 6:**
  - three rows of E1: `Arrays.copyOf([II)[I`, `Math.abs(I)I`, `Math.max(II)I`;
  - three that E1 does not list: `Integer.hashCode(I)I` (5 report lines), `Integer.sum(II)I` (2) and `Boolean.hashCode(Z)I` (2).
- **34 are not static** (instance methods and constructors, `PrintStream.println(String)` and `AssertionError.<init>()` among them).
- **11 reach an instruction outside G:**
  - a `dload` (4: `Math.sin`, `cos`, `pow`, `round`);
  - a `getstatic` (3: `Integer.valueOf` through `IntegerCache`, `System.lineSeparator`, `String.valueOf(I)` through `String.COMPACT_STRINGS`);
  - a `new` (2: `Objects.requireNonNull`, `System.setProperty`);
  - an `invokevirtual` (2: `System.gc`, `Enum.valueOf`).

So G is necessary, not sufficient. The three that it admits outside E1 are pure, but a row needs a model, conformance cases and a review, and "No row is added by a rule" keeps them out.

## 5. Why the six range fills stay out (step 0's F1, repair 2)

`Arrays.rangeCheck(int arrayLength, int fromIndex, int toIndex)` throws `IllegalArgumentException("fromIndex(" + fromIndex + ") > toIndex(" + toIndex + ")")` when `fromIndex > toIndex`, and then `ArrayIndexOutOfBoundsException(fromIndex)` or `(toIndex)`. `java.base` is compiled with inline string concatenation, so the first builds its message with a `StringBuilder`, which reaches `StringUTF16`'s assertions, natives and dynamic sites (step 0, R1 and R2). Step 0 proposed leaving out each instruction from which every path ends in an `athrow`. It is not taken:
- no call of a range fill is on record (section 3);
- an exception's class is what D11 compares, but the code before the `athrow` runs, and no listing would show it. An `Error` or another exception raised there, such as an assertion of the string code under `-esa`, would replace the one the model throws. The rule would then rest on a reading of the JDK's string code rather than on the form;
- it adds a post-dominance analysis to the check program.

If C1 or M7 finds callers of a range fill, it is a later decision with its own design.
