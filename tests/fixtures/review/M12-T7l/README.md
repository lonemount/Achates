# Reviewer fixtures for M12-T7l

The change (`frontend/jvmrun`): a shape request no longer loads the shape's classes (objects are classified by class
name), and preparation loads and links, without initializing, what a call first uses.

**Property** (`docs/reviews/M12-T7l.md`): the JVM side of the differential reaches every generated method's value or
exception inside the existing allowances (preparation's 60000 ms, the call's timeout), with the JVM's own values and
exceptions; a call that does not end stays a timeout (D13), never a value and never a preparation error; no method the
JVM runs leaves the step.

`run.sh [<repo root>]` compiles the probes with the install's kotlinc, lifts the rows' methods with `achates extract`,
and drives the worker as the differential drives it. No file here carries the fixture marker: the probes are helper
programs, judged by the driver against the outcome lines pinned in `rows/`.

| File | What it is |
|---|---|
| `run.sh` | the driver of the set; `M12T7L_TWIN=<class dir>` puts a compiled `achates.jvmrun` before the install |
| `tools/Fam7l.java` | package `achates.jvmrun`: rows through the real worker (`JvmRunner`), through four runners at a time, and through `WorkerMain` in one JVM whose class loader records which class it defines during which request |
| `probes/Gen7l.kt`, `rows/gen7l.tsv` | one program in the generator's kotlinc shape (companion constants, data class with a `gen` hook, sealed family, JDK array copies, a class initializer) |
| `probes/Mon7l.kt`, `rows/mon7l.tsv` | the monitor's findings by class kind, and an input object made of a class no method body names |
| `probes/Opt7l.kt`, `probes/OptDep7l.kt`, `rows/opt7l.tsv` | a library whose optional dependency is absent at run time and named only by a companion member's signature (F1) |
| `probes/Seal7l.kt`, `probes/SealJar7l.kt`, `probes/SealDir7l.kt`, `rows/seal7l.tsv` | round 2 (F4): a package sealed in a jar and one more class of it in a class directory; the class loader refuses that class with an unchecked `SecurityException`, which the JVM throws only inside the call that uses it |
| `probes/Sup7l.kt`, `probes/SupDep7l.kt`, `rows/sup7l.tsv` | round 2: a class whose superclass is absent at run time: `NoClassDefFoundError` inside the call, each time |
| `tools/Pool7l.java` | round 2: the preparation's reader of a constant pool (`RunShape.referencedClasses`) against ASM's, over every class file of kotlin-stdlib, the probes, jvmrun and asm |
| `tools/Odd7l.java` | round 3: class files made by ASM. A class of every kind that the class loader or the JVM refuses, and a sound one: the call that uses it gives the JVM's own answer, twice, with and without the preparation, and the preparation throws nothing; class files that name a class with an unusual name: the preparation throws nothing, from a directory and from a jar |
| `repair/round1.patch`, `repair/round2.patch` | the repairs of the review file, as patches |
| `probes/Loop7l.kt`, `rows/loop7l.tsv` | a body and an initializer that never end: timeouts, a new worker, the next value |
| `probes/Init7l.kt`, `rows/init7l.tsv` | initializers seen from outside: none at preparation, once at the first call, a throwing one inside the call |

A row: shape, method id, writes, timeout ms, args, the JVM's own outcome (and, after ` violations: `, the monitor's
findings), then optional system properties. The shape `prod` is the one the differential sends: a method with no
reference or flagged parameter, no reference result and no constructor runs under `RunShape.STATIC`
(`DiffUnits.java`, "`if (!references && !flagged && ...) continue;`"; `Diff.runMethod`).

Round 1 (2026-11-16): 31 of 239 checks fail on the branch (F1: the six rows of `opt7l.tsv` on the real worker and on a
new worker; F2: nineteen first calls that define a class); 257 of 257 pass on the repair of the review file; on `main`
59 of 257 fail (the shape loads every layout; the first call defines the companions).

Round 2 (2026-11-16, on `45d07e9bc`): round 1's 257 checks pass on the branch. 7 of 291 checks fail (F4: the
rows of `seal7l.tsv`: the preparation lets the class loader's `SecurityException` out, and a method the JVM runs is an
error); 306 of 306 pass on the repair (`repair/round2.patch`); on `main` 62 of 303 fail (round 1's 59, `held` twice for
the old reason, and the reader check, which `main` has no reader for).

Round 3 (2026-11-16, on `566583657`): approved. The 306 checks of round 2 pass on the branch, and `tools/Odd7l.java` with
them (307 checks). On a twin of round 2's head (`45d07e9bc`) the new tool fails at its prohibited package: a second origin
of F4's exception.
