# Reviewer set: M6-T2f (the link of KU2's seven K rows)

Rounds 1 and 2 of `docs/reviews/M6-T2f.md`. `run.sh [--deep] [--update] [<repo root>]`; the gate runs it without `--deep` (about
45 CPU s alone, 29 in the gate's form, W20 s on four cores); `--deep` adds about 230 CPU s. No file here carries the fixture marker: the probes are driven through the
CLI's install (`reads`: `cli`, `lean/`), as review/M6-T2c's are. The directory has its waiting line in `STATUS.md` (M6-T2b, M6-T2c,
M6-T2f), which concerns marked fixture parts; `run.sh` runs in every gate.

**The property** (`docs/ir-spec.md` 7.1's M6 paragraph, 7.2's KU1 to KU5, 3.2.3, L19 (d), 10g; `docs/ownership.md` 5.2 and 5.3;
`docs/naming.md`, "Unsigned boundaries and external rows (M6)"; promise v4, soundness 5). A call of one of the seven K rows links by E2
when it is an `invokestatic` of a `Methodref` naming the row's exact owner, name and descriptor, the owner is a platform class read from
the byte-pinned jar (or a byte-for-byte copy of it), and each `UByte`/`UShort` constructor argument is in range by 3.2.3 on L19's block
form. The caller's manifest lists the row and its closure's admitted members in `externals`. The emitted model calls the row's model
and reads a B/S result through the ordinary boundary to I. The model equals the JVM. Every other such call stays `UNKNOWN_EXTERNAL` at
its instruction, or is a call of the program's own method under `--closure`; a class of the jar's packages beside the jar stops the run
at P2k.

| File | What it is |
|---|---|
| `probes/N2f.asm` | 32 methods on 3.2.3's rules for the UByte/UShort rows: 12 refused (an S row result into UByte, a C element, field or parameter, `iand 255`/`65535`, `ixor 128`, -129, an overwritten B parameter, a loop's `iinc`), 20 linked (B into S, `iand 127`/`32767`, `ior -128`, Z, a B field, an S element, loop-carried results) and the B/S result in arithmetic, a sign test, B and S returns, arrays, a join, a program callee's S parameter, `toUInt`, a dropped result |
| `probes/R2f.asm` | one call of each of the seven K roots |
| `probes/Shadow2f.asm` | `kotlin/UInt` and `kotlin/UnsignedKt` with the rows' names and descriptors and other bodies (x + 1, 42) |
| `probes/K2f.kt` | kotlinc's own UByte/UShort shapes (27 functions: `inc`, `dec`, arithmetic, `inv`, bitwise, conversions both ways and to/from signed, comparisons, division, `MAX_VALUE`, `baload`/`saload`, a range test, two loops) |
| `probes/Twin2f.asm` | round 1's F1: a static and an instance field of one name with two descriptors, read for 3.2.3 rule 7 |
| `probes/Hide2f.asm` | round 2: fields hidden in a subclass under another descriptor (both ways), a superinterface's static field found first by resolution, two instance fields of one name |
| `probes/Comp2f.kt` | round 2: kotlinc's companion `@JvmField` beside a property of one name and another type (four classes), a `getstatic` of the static, three int witnesses |
| `probes/Same2f.asm` | round 2: a static and an instance field of one name and one descriptor (CF2) |
| `tools/Probe2f.java` | `asm <out> <listing>...` (the product's assembler), `list <dir> [<prefix>]` |
| `tools/judge2f.py` | `verdicts` (manifest or IR), `inputs` (narrow-boundary edge values), `lean` (each K call one model call; B/S results bound as `bN` and read with `ofByte`/`ofShort` into the IR's local at once, paired with the IR per method) |
| `tools/edits2f.py` | five 10g edits of N2f's document (V-JDK-2 at a node each) and two unedited proved arguments |
| `expected/n2f.txt` | the verdicts of N2f and R2f beside the jar (40 lines) |
| `expected/k2f.txt` | the kotlinc verdicts (27, all accepted) |
| `expected/hide2f.txt` | the IR's verdicts of Hide2f's 22 methods (the checker's leaf rule refuses its classes later) |
| `expected/comp2f.txt` | the verdicts of Comp2f's 23 methods |
| `expected/sources.txt` | R2f's seven calls with no jar, a copy, a jar of the owner classes under another name, the shadows without and with `--closure`, and the shadows before and after the jar (P2k) |

**Checks.** 1. N2f/R2f beside the jar: each verdict pinned, 19 named lines by the 3.2.3 rule that decides them, 12 refused and 28
accepted. 2. K2f through kotlinc: pinned, all accepted, named lines. 3. `achates lean` on both: each K call one model call and each B/S
result read with `ofByte`/`ofShort` at once, an I/J or dropped result with nothing; eight plants caught (the M6-F1b section).
4. 10g: the five edits refused at their nodes, the two unedited arguments valid. 5. Where the owner was read from: pinned, with the
seven no-jar, copy, other-jar and shadow verdicts counted, the shadow's program callees under `--closure`, and P2k both ways.
6. F1 (below). 7. Round 2 (below). `--deep`: the packages build with Lake's progress lines only. Every accepted method's model equals the JVM under the
heap-shape monitor on narrow-boundary inputs, for N2f/R2f and K2f, and for the shadow's program callees. Two power checks: the jar
document's `R#uint` against the JVM running the shadow differs (what a link by name alone would claim), and arith with its result
zero-extended builds and differs. F1's accepted witnesses and Comp2f's three int witnesses are run against the JVM too.

**F1 (round 1).** `CallRanges.inRange` (L19 (d), 3.2.3 rule 7) finds the field of a `field` place by its name alone. It takes the
first field of that name in the declaring class's file, static ones included. With `G { static byte b; int b; }` the read of the
instance `int b` is taken as a byte. For the UByte row (`T#twin`) the validator then refuses the lifted document, and
`achates extract` stops the whole run ("the lifted document is invalid (a bug of the lifter)") where KU2 and 7.1 give
`UNKNOWN_EXTERNAL:kotlin.UByte#constructor-impl(B)B`. For the program's `idB(B)I` the call is linked and accepted: `T#wit(I)I`'s
model returns -56 for 200, the JVM 200. With `H { static int b; byte b; }`, the byte read is refused where rule 7 links it.
Section 6 wants the text's verdicts. They pass with the repair stated in the review: `CallRanges` reads only the non-static field of
that name, as `ClassSet` and `World`'s class record do.

**Round 2: F1's repair in its neighbourhood.** Rule 7 reads the instance field of the place's `class`, which is the class that
declares the field by JVMS 5.4.3.2 (IR 3.1), not the class of the base. A wrong reading would take the field from the base's own class
or match by name across the hierarchy. With `Q extends P`, `P { byte b; }` and `Q { int b; }`, `getfield Q.b:B` reads P's byte and
links the UByte row, and `getfield Q.b:I` is UNKNOWN_EXTERNAL. With the field types swapped (`Q2`, `P2`) the verdicts swap. The
program callee `idB(B)I` gets the same verdicts, and it is also judged in a run of its own, as in section 6. A superinterface's static
`b:B` comes before the superclass's field in resolution, so `getfield` is refused there (the JVM throws ICCE). Two instance fields of
one name make the class unwritable (V-CLS-1). Section 7 pins the IR and checks that the four linked places name the declaring class.
kotlinc writes F1's shape for a companion `@JvmField` (instance field first). Its byte field links, and a `getstatic` of the static
byte stays UNKNOWN_EXTERNAL; `--deep` runs the int witnesses against the JVM. A same-descriptor static/instance pair stops the run at
CF2, as HotSpot refuses the class (ClassFormatError). A scratch install whose rule 7 reads the base local's class instead fails 11 of
section 7's checks and none of sections 1 to 6. The validator passes its document with `pUp2` linked.

**M6-F1b reviewer step: section 3 brought to F1's repair (`be08993ef`).** The judge read a B/S row's result as converted "into the
same variable" (`let t1 ← …ubyteConstructor …` then `let t1 := Java.ofByte t1`), the form that M6-F1b's F1 found against the text.
`docs/naming.md`, "Calls (M4)" case 2 and "Control flow (M2)"'s `assign x (call ...)` row, write `let bN ← <model> args` and then
`let x := Java.ofByte bN`; "The numbers of the temporaries" numbers `bN` in the method from 1, in the IR's text order over all its
functions, skipping a variable's spelling. review/M3-T4a's second emitter (review/M4-T4a `Reemit4`, its check 12) reads the same
form. `judge2f.py lean` now pairs each Lean function with its accepted method by name (quotes and a `loop<id>`/`outline<id>`/`join<n>`
component left out) and wants, per method, the multiset of (model, binder, converted local, conversion) the IR gives: `(m, bN, x,
ofByte|ofShort)` for a used B/S result, `(m, x, -, -)` for an I/J one, `(m, _, -, -)` for a dropped one. It reports a switch, a narrow
non-K call result, an unplain local and two methods of one Lean name as differences rather than guess (none in N2f or K2f). Section 3's
plants, each caught at its method alone (two differences, both naming it): N#arith's UByte result with the conversion left out, the
wrong conversion (zero-extended, as before, and `ofShort`), the wrong name (F1's in-place form, another local `t99`, `b2` for `b1`);
K2f's `andS` UShort result with `ofByte` and with `b2`. `--deep`'s power package is the zero-extension plant, as before.
