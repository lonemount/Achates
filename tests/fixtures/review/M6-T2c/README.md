# Review set M6-T2c: the lifter links KU2's seven J rows

The reviewer's rounds 1 and 2 of M6-T2c (`plan/M6-tasks.md`, M6-T2c; the record is `docs/reviews/M6-T2c.md`, "Round 1" and
"Round 2"; round 2 added section 6 of `run.sh` and the `--deep` checks marked round 2). No file here carries the fixture marker: the
probes are helper programs that `run.sh` compiles, lifts, checks and runs; the verdicts are read in the record against the texts.
The directory's waiting line in STATUS.md (M6-S1, group U's review sets) went at the activation (`ad2fe4d48`); the gate ran
`run.sh` before it all the same, and no part of it is a fixture.

**The property** (`docs/ir-spec.md` 7.2: E1 to E3, KU2 to KU5; section 4's rows; 10g; `docs/ownership.md` 3, 5.2, 5.3;
`docs/naming.md`, "Unsigned boundaries and external rows (M6)"). A call of one of the seven J rows links by E2 unchanged: an
`invokestatic` of a `CONSTANT_Methodref` whose owner, name and descriptor are the row's, with no JDK record. The caller's manifest
lists the row and the members of its E3 closure that are rows in `externals`, through every lifted caller. The emitted model calls
the row's model, and it equals the JVM, the row's own `ArithmeticException` included. Every other spelling stays
`UNKNOWN_EXTERNAL` at its instruction, or is a call of the program's own method: another opcode or constant kind, another
descriptor, a lookalike owner, the signed `compare` helpers of the closures, a G method with no row (`UInt.equals-impl0`,
`hashCode-impl`; KU1, "One owner"). The flags are KU4's.

**Since M6-T2f's reviewer step before round 1** (`docs/reviews/M6-T2f.md`, "Step before round 1"): after approved promise v4 and
M6-T2f the seven K rows link too (KU2, KU5). `judge2c.py table` wants the listing's 43 admitted roots, K included, each of the
fourteen rows with `docs/naming.md`'s model and types; the nine Kotlin functions that were `UNKNOWN_EXTERNAL` at a K row are accepted
with that row and its admitted closure in `externals` (5.2: `uintCompare` brings `Intrinsics.compare(II)I`); the 10g edit that made a
K row V-CALL-2 now names `ulongCompare`'s closure edge `Intrinsics.compare(JJ)I` (no row; 7.1), and the edits add J arguments to a
K row (V-JDK-1), a UByte constructor argument with no 3.2.3 proof (V-JDK-2), and two that must leave no line (an activated K row; a
UByte constructor on a `B` parameter's `ofByte` copy).

| File | What it is |
|---|---|
| `probes/J2c.java`, `probes/Look.java`, `probes/look/Integer.java` | Java callers of the seven rows (javac and ECJ): each row; a dropped result (`pop`, `pop2`); rows nested across widths; argument evaluation (null, index, `idiv`) before the row's zero check; conditions, loops, a `switch`; wrappers, recursion and M5's rows beside; constants and an extracted static table; instance fields; narrow arguments and results; fresh arrays; a program class `review2c.look.Integer` with the rows' names and descriptors |
| `probes/K2c.kt`, `probes/K2cDecl.kt` | Kotlin callers (the install's kotlinc): `UInt`/`ULong` `/`, `%`, `floorDiv`, `mod`, comparisons, `compareTo`, equality, conversions to signed types, constants, explicit Java calls, loops, `when`, unsigned fields, extension receivers, `@JvmName`, a value class over `UInt`, a member extension, `@JvmStatic` in a companion and an object, a typealias, an inline function; and K constructs that stay unknown (arithmetic, a `UByte` comparison, a range, a conversion to an unsigned type, cross-width division) |
| `probes/E2c.asm`, `probes/Shadow.asm` | assembled with the product's assembler: an `InterfaceMethodref`, `invokevirtual` and `invokeinterface` of a row (ICCE on the JVM), a wrong descriptor, the signed `Integer.compare`/`Long.compare`, other unsigned JDK methods, `Z`/`C`/`B`/`S` values passed to an `(II)I` row, a class of version 49; a class file `java/lang/Integer` on the class path whose `divideUnsigned` returns 42, beside a caller |
| `probes/Dead2c.java` (round 2) | Java (javac and ECJ): J rows in arms that no execution reaches (a null test after a dereference of the same array): a row, a lifted callee whose only call is there, nested rows, rows in both arms. Ownership 5.2 counts the rows "called by it or by its transitive lifted callees, reachable or not", and section 4 judges such a statement by nothing |
| `probes/Clash2c.java`, `probes/clash/Integer.java` (round 2) | a program class `Jdk.Integer` whose methods have the Lean names of two J models, called beside the real rows: both lifted and accepted (E2: the exact owner); the emitted package imports `AchatesExec.Jdk.Integer` and declares the same names, so `lake build` fails with `already declared` (`docs/naming.md`, "What the emitter cannot see": nothing silently replaced) |
| `tools/Probe2c.java` | lists the method ids of a class directory; assembles a listing; prints the product's admitted table (`JdkModels.admitted()`) |
| `tools/judge2c.py` | `table`: the product's table against `docs/jdk-model-closure.txt` (the admitted roots less the K roots; each closure the root and its in-G members that are rows) and `docs/naming.md`'s M6 table (model, parameter and result types); `verdicts`: one line per method; `externals`: ownership 5.2 read independently; `leancalls`: each J call one call of its model, the module imported; `inputs`: edge inputs for `--deep` |
| `expected/table.txt` | the pin of the product's table (43 rows: 36 before M6-T2f, and the seven K rows) |
| `expected/verdicts.txt` | the pin of every method's verdict, flags, externals, callees and reasons, for javac, ECJ, kotlinc and the assembler |
| `expected/round2.txt` (round 2) | the same pin for `Dead2c` (javac and ECJ) and the clash (javac) |
| `reads` | the gate's declaration: `cli`, `lean/`, the listing and `docs/naming.md` |
| `run.sh` | `run.sh [--deep] [--update] [<repo root>]`; about 41 CPU s; `--deep` adds the six Lake builds that must pass, each read by the gate's rules for the build of generated code (Lake's progress lines only, imports, the four words, `--list`, the fixpoint count), the clash's build that must fail, and the model against the JVM under the heap-shape monitor on about 21,500 inputs, about 690 CPU s more. `--update` rewrites the three pins (read their diff) |

`--deep` leaves out `review2c.Meters`' box, accessors and constructor: the harness builds no object of a value class.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). The deep reading of the build of generated code: imports and the four words over the six executable modules (`Ir` allowed as Main's import, `AchatesExec.Sem` as Ir's), not `Tv` (the proof module); the fixpoint check over the six. `--deep` alone: exit 0 (190 s). Run alone on the branch: exit 0.
