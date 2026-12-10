# Review set M5-T1d-d3: the evidence kind `static-read`

The reviewer's fixtures for M5-T1d-d3 (`plan/M5-tasks.md`, "M5-T1d-d3"; decision "M5-T1d-d3", items 1 to 5;
`docs/fixture-format.md` 3, 6.1, 6.2 and 12.1). Step 0 attacked the form (SR1, SR2, the choice rule) before any code; the reviewer
step (step 2) turned its probes into this set, run against the built check (`achates.cli.StaticReadEvidence`, step 1). The record
is `docs/reviews/M5-T1d-d3.md`.

**The property.** `static-read` passes for a judged method exactly when SR1 and SR2 hold on the class files of the fixture's build
output under the compiler under test, and its detail names the read SR1 took (the first in code order; for one read, (a) before
(b)) by byte offset and triple, or what failed. Measured against the text: no writer passes, and every method that L38 refuses with
`MUTABLE_STATIC` from a read alone passes. Which code a read gets is the reason comparison's (12.1 item 1), as the decision's item 5
says.

**Run:** `tests/fixtures/review/M5-T1d-d3/run.sh [--deep] [--update] [<repo root>]`. About 15 CPU s, 35 with `--deep`. It needs
java, javac and the CLI's install (`bin/achates --version` builds it). `reads` declares what it reads. `--update` rewrites
`expected/probes.txt`; read its diff.

**No marker.** No file here starts with `// achates-fixture`. On `main` the lifter refuses every read with
`UNSUPPORTED_INSN:getstatic`, and several probes are meant to fail (a writer under `static-read`, the GAP probes). So the probes are
fixtures only in a scratch root that `run.sh` makes, whose `STATUS.md` holds them back with a waiting line on M5-T1d (fixture-format
3.1). There `run.sh` puts the marker on each probe's first line.

## The checks

0. **Headers** (`tools/headers.txt`): 33 headers that this reviewer read from the text (the choice rule under 6.1's table, section
   3's `evidence` and `witness` rows, 6.2), each with its outcome: `ok` or the first lint code. Each becomes a header-only listing
   of a scratch root (never built), and `achates fixtures lint --with-waiting` must give exactly that outcome. 10 are valid:
   `static-read` alone and beside a `none` code, `static-write`, both beside `STATIC_ARRAY_WRITE`, and `static-read` beside
   `monitor`, `shared-vs-copied` or both. The others are refused: `none`, neither kind, both kinds alone, `static-read` on
   any other row, a witness on `static-read` alone, `static-read=` as a witness kind, and the wrong witness form.
1. **Probes** (`probes/`, and `Fat.java`, which `run.sh` writes). They are judged through `achates evidence --with-waiting
   --verbose`, the check's line alone (the verdict and reasons are the lifter's). `tools/ReadForm.java` reads each `static-read`
   line beside three other readings:
   - the **form**: SR1 and SR2 in the plan's words, with ASM's `ClassReader`, and offsets from the raw code bytes;
   - the **text**: section 7's `putstatic` row, and `tools/Statics5.java` (L38) for each `getstatic`;
   - the **JVM**: the method run once, and each static writer of SR1's field run with the field read before and after.

   Before `--with-waiting`, nothing of them is built or judged. Two classes that no compiler writes go to the product's class
   directly. The pin is `expected/probes.txt`: 92 methods, the product's line equal to the form's on every one, 11 GAP, no
   FINDING.
2. **Sweep.** Every method with code of every fixture build of the tree (`fixtures build --with-waiting`, at least 15,000 methods)
   goes to the product's class directly, beside the form and the text. There must be no difference and no FINDING. The 20 readers
   on record (`tools/readers.txt`) must pass. Where the tree's manifests say `MUTABLE_STATIC`, it must pass at `getstatic`
   offsets alone and fail at a `putstatic`. On `main` the manifests have no read with that code yet. M5-T1d brings them, and the
   check then reads them.
3. **Plants** (`--deep`). Eight copies of `StaticReadEvidence.java`, compiled ahead of the install and never into the tree. Each
   must be reported on some probe:
   - SR2 dropped;
   - (b) dropped;
   - `<clinit>` counted as a writer;
   - (b) only through D's own name;
   - fields matched by name alone;
   - the last read instead of the first;
   - instruction index for the byte offset;
   - a supertype search.

`tools/Statics5.java` is a copy of `review/M1-S1/tools/Statics5.java` at `7232dcb3` (branch M5-T1d), with a two-line header
added. Branch M5-T1d's copy is the same at `d57c5991`. It is pinned so that this set's verdicts do not move with the M1-S1 copy.

## The probes (`expected/probes.txt`)

| Probe | What it attacks | Verdict |
|---|---|---|
| `Readers.java` `inc`, `same` | a writer that also reads; a write of the value it read (`counter = counter`, both compilers write it) | agree: SR2 fails, a writer |
| `Readers.java` `read`, `two`, `own`, `Holder#<init>`, `enumRead`, `bumpThenRead`, `arr` | readers of a non-final static: static, instance, a constructor, an enum's field, two reads (the detail names the first), a reader whose callee writes, a reader with `STATIC_ARRAY_WRITE` | agree: SR1 (a) |
| `Readers.java` `readCallee`, `nestRead`, `viaFinal`, `asserts`, `enumSwitch`, `ctorRead` | a read only in a callee; a final table (`CLINIT_SIDE_EFFECT`); `$assertionsDisabled`; javac's `$SwitchMap`; ECJ's `$SWITCH_TABLE` call | agree: SR1 fails, no `MUTABLE_STATIC` |
| `Readers.java` `Readers$In#peek` | a private nestmate read (javac and ECJ write it directly at release 21) | GAP: L38.1 does not link it |
| `KReaders.kt` | a facade `var` (getter, setter, reader, `@Volatile`), a companion `var`, `@JvmField`, an `object` `var`, `lateinit`, a facade `val` table | agree |
| `Final52.asm` | a static final field written outside `<clinit>` at version 52: directly, through a subclass's name, through another class's name | agree: SR1 (b) |
| `Final65.asm` | the same at 65 (the writer throws `IllegalAccessError`); a reader whose own `putstatic` always throws | agree |
| `Supers.asm` | a field of a superclass; an interface's field, directly and through an implementing class; an interface field that a static method of the interface writes | agree, and GAP for the last |
| `Order.asm` | static final fields written outside `<clinit>`, refused first by L38.2's class or descriptor clauses | GAP |
| `Access.asm` | a private field of another class, a package-private field across packages, a protected static field of a superclass in another package | GAP: L38.1 does not link them |
| `Platform.asm` | a `java/lang` class in the build output (a platform class by 2.6) | GAP: not analysed |
| `Instance.asm` | a `getstatic` of an instance field, plain and final (no `method:` part: the implicit entry) | agree: SR1 (a) |
| `Dead.asm` (version 49) | a reader with a dead `putstatic`; a dead read | agree |
| `Desc2.asm` | one name, two descriptors | agree |
| `Offsets.asm` (step 2) | the detail's offset after a `tableswitch` and a `lookupswitch` with each of the four paddings and after `wide`; reads SR1 skips before the one it takes; (b) before (a) and (a) before (b) by code order; overloads; an interface's static method | agree |
| `Offsets49.asm` (step 2) | a read after `jsr` and a `wide` `astore`/`ret` (offset 14); a writer of D that is dead code | agree |
| `Writers.asm` (step 2) | a final field that only another class's method writes (not D's: SR1 fails); one that an instance method of D writes ((b)) | agree |
| `Fat.java` (step 2, written by `run.sh`) | a method of more than 32 KiB, so that the read is after a `goto_w` (offset 33,493 under javac, 33,488 under ECJ) | agree |
| generated `CV` | a `ConstantValue` on a non-final static; one on a final static; an interface field that is not final | agree |

Step 0's own pins (`expected/step0.txt`, `expected/sweep.txt`) and its driver `probes.sh` are at `a0f17c2a`. `expected/probes.txt`
holds the same readings, and the product's line beside them.
