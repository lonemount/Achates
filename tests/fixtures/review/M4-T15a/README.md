# Review fixtures: M4-T15a (objects in `achates-value/0.1`)

Reviewer, 2026-10-06. Request: `docs/reviews/M4-T15a.md`, diff `main...M4-T15a`. The trusted change is commit `b1a38404`: three
`default` branches in `frontend/emit/src/test/java/achates/emit/ArrayHarness.java`, the emitter's test harness for primitives and arrays.
The rest is the untrusted codec (`frontend/value`) and `docs/value-format.md` sections 2, 5, 6 and 9, which the harness and the
differential read. Run: `run.sh [--deep | --plants] [<repo root>]`. The gate runs it with no flag: about 5 CPU s besides Gradle, no
wall-clock limit (not a timed set). `--deep` adds 400,000 random lines (about 50 CPU s). `--plants` runs the power checks (about 18 CPU s).

**The property.**
1. *The harness* (the trusted change): on every type it had before (the six primitives, arrays of them), `javaClass`, `toJava`,
   `fromJava`, `valueType(s)`, `jvmMethod`, `rows`, `line` and `jvm` give what they gave before, so `ArraysRunTest` compares the model with
   the JVM as before. On the object types and data that the sealed interfaces gained, every way in fails with an `AssertionError` and
   gives no value.
2. *The codec* (sections 2, 5 and 9):
   - it reads exactly the values section 5 defines, for exactly the signatures that sections 2 and 5 make readable, and every other
     signature is `unsupported-type`;
   - its errors are the ids of section 9, in section 9's order;
   - it writes the canonical line;
   - its writer throws exactly where its reader stops (section 9).

| file | what |
|---|---|
| `run.sh` | the checks; builds the emit test classes and the `ir` and `value` jars with Gradle |
| `reads` | the declaration (`scripts/gate.sh --prove-reads M4-T15a`: the set runs in a copy with only these paths, to the same result) |
| `tools/Review15a.java` | the harness driver, compiled into `achates.emit` against the compiled test classes, so it calls the real `ArrayHarness`. `pins` prints every result on the old types. `loud` runs the 16 object checks; it reaches the object classes by reflection, so the file compiles against the base's codec too |
| `tools/Review15aSubjects.java` | 11 static methods over every primitive and array type, with writes, nulls and throws, called through `jvmMethod` and `jvm`, plus an object class for the `loud` checks |
| `expected/pins.txt` | `pins` on the **base of the branch** (`24323088`: base `ArrayHarness` and base codec, compiled in scratch). 29 types, 642 data with round trips, 144 harness rows, 352 JVM calls (54 throw). The branch prints the same bytes |
| `tools/codec2.py` | **a second reading** of sections 2, 5 and 9, written from the text and not from `frontend/value`. It has a strict JSON reader with section 9's depth rule, the codable set as a greatest fixed point, and the reader and writer of lines. `gen` writes seeded class tables (any kind, bad names, `F`, `D`, `String`, missing classes, arrays of objects, 29 to 31 dimensions, cycles) and lines, valid and mutated (dropped, unknown, duplicate and escaped members, wrong kinds, ranges, number formats, nulls in primitive fields, arity, chains to depth 27 to 34). Since round 2 it also spells table classes with dots left in, all of them or all but one (`Lp.q.A;`, `Lp/q.A;`, `Lp.q/A;`), in field types and in signatures. `probes` turns `probes.jsonl` into the judge's input; `vectors` checks the reading on a vector file |
| `tools/CodecJudge.java` | the product codec on those files: `ClassTable.refusal` for each class, then `OK <canonical>` or `ERR <id>` for each line. `depth` writes chains of objects (with `null`, `{}` and array fields at the end) in `args`, `ok` and `post` at depths 1 to 36, through the codec's writer and reader |
| `probes.jsonl` | 48 hand-written verdicts with their reasons: 3 tables (28 classes) and 45 lines. Each verdict is the text's. The table `dots2` and the 16 lines after it are round 2's |
| `expected/depth.txt` | the deepest chain each place reads: 30 objects in `args` and `post`, 31 in `ok` (section 9's example) |
| `tools/plant.py` | copies a source with one replacement, failing when the text to replace is not there as many times as expected |

## The finding (round 1): a descriptor spelled with dots is read as the class

`ValueType.read` and `ClassTable.own` turn the class part of a descriptor into a name with `replace('/', '.')`, and check only that the
result is an ASCII binary name. So `Lp.A;` is read as the class `p.A`, in a signature and as a field's type. A dot cannot occur in a
class's internal name (JVMS §4.2.1, §4.3.2), so `Lp.A;` is not a descriptor at all. The text reads only the class-file spelling:
section 2 says "a class type `Lp/A;`" and calls every other descriptor `unsupported-type`; section 5 says "the descriptor of the
signature gives it (`Lp/A;`, the binary name with slashes)", and the table's field types are "in the class file's spelling". The
probes that fail (`probes.jsonl`, table `dots`):
- `dotted-param` `(Lp.A;)V`, `dotted-return` `()Lp.A;` and `dotted-post`: read, where the text says `unsupported-type`;
- `dotted-mixed` `Lp.q/A;`: refused, but only because `p.q.A` is not in the table;
- `p.H` (field `Lp.A;`) and `p.K` (which holds a `p.H`): codable, where the text says refused;
- `field-dotted` and `field-dotted-deep`: read, where the text says `unsupported-type`.

No signature from a valid IR document has this spelling (`Ir.ClassType.descriptor()` writes slashes), so no run of today misreads
a line. But the vectors are "the shared test of every reader", and M4-T4b writes the Lean reader of objects from section 5 and compares
it with this codec, as M3-T16b did for arrays. A Java reader looser than the text either teaches the Lean one the same looseness or
shows up as a difference that the text cannot settle. A fix: refuse a `.` in the internal name in both places, with an
`unsupported-type` vector (or a vector plus a refused class in the M4 file's table).

## Plants (`run.sh --plants`, round 2: 13 of 13 caught)

In round 1 the probes failed on every codec plant, since the finding was on the branch, so the table names the other check that caught
each. In round 2 the probes pass on the branch and also catch every codec plant (C1 to C8).

| plant | where | caught by |
|---|---|---|
| H1 `javaClass`'s default gives `Object.class` | `ArrayHarness` | loud (1 check) |
| H2 `toJava`'s default gives `null` | `ArrayHarness` | loud (6) |
| H3 `fromJava`'s default gives `Datum.NULL` | `ArrayHarness` | loud (5) |
| H4 `toJava` makes a `char` a `short` | `ArrayHarness` | pins (5 lines) |
| H5 `fromJava` reads a `Character` signed | `ArrayHarness` | pins (67 lines) |
| C1 codable in one pass, not to the fixed point | `ClassTable` | random |
| C2 no `unknown-member` in an object | `ValueCodec` | random |
| C3 the writer one level deeper than the reader | `ValueCodec` | depth (the writer writes lines the reader refuses) |
| C4 kind `class` not codable | `ClassTable` | random, depth |
| C5 no `missing-member` in an object | `ValueCodec` | random |
| C6 `null` read for a primitive field | `ValueCodec` | random |
| C7 (round 2) a dot in a signature's class name read again | `ValueType` | probes, random |
| C8 (round 2) a dot in a field's class name read again | `ClassTable` | probes, random |

## What held (round 1)

- The pins: the branch's harness and codec print the base's bytes on all 1,168 lines, so the trusted change and the codec's change alter
  nothing that `ArraysRunTest` compares.
- The 16 object checks:
  - `javaClass`, `toJava` (whatever the type), `fromJava` and `jvm` with an object argument all throw `AssertionError`;
  - `valueType`, `valueTypes` and `jvmMethod` of an IR class type throw `AssertionError` (the codec, with no table, says
    `unsupported-type`);
  - `jvm` on a method that returns an object throws `AssertionError` (the harness has no descriptor for it).
- Random, gate seed: 12,000 lines and 1,203 classes. `--deep`: five seeds, 400,000 lines and about 41,000 classes. No difference from the
  second reading, and no exception other than `ValueFormatException`.
- Depth: on 15 shapes and places, the writer throws exactly where the reader says `syntax`. The pinned depths are the text's.
- The second reading passes all 386 vectors of the three files. The M1-T4b and M3-T16b sets pass on the branch: the Java codec and the
  Lean bridge agree on about 60,000 old-type lines and their error ids, after the `range` message gained its path.

**Notes, not findings:**
- *N1.* `ClassTable.Layout` has no `super`. If a caller built a table from every record of a document, a subclass record (rule 4 of
  `docs/ir-spec.md` 2.6) would be codable and coded without its inherited fields. That is unreachable from the checker's types: a value
  or owned class is final, its `super` is `Object` or `Record`, and its fields are scalars, primitive arrays or type classes
  (`docs/ownership.md` section 3). M4-T15b and M4-T4b should build the table from the classes the checker types, as the plan's
  "decide by the checker's type classes" says.
- *N2.* `fromJava(null, t)` answers null before its switch, for an object type too. Through `jvm` it is not reached with one,
  because `valueType` refuses object types first (`loud` prints it as `info`).
- *N3.* `Datum.Obj` equality depends on member order. The reader and `ClassTable.object` give declaration order. A datum built by hand
  in another order is unequal and is written in that order, so M4-T15b's JVM side should build its objects through `ClassTable.object`.
- *N4.* Section 9 counts levels from the line's object, and its two examples and the code agree with that count. The sentence "every
  value counts, a scalar or a null too" reads as one level too many: a wording point only.

## Round 2 (reviewer, 2026-10-06): the repair holds

The repair (`9e467585`) refuses a `.` in the internal name in `ValueType.read` and in `ClassTable.own`, before the slashes become dots.
The seven verdicts of round 1 pass. What was added to the set, aimed at the repair:
- **probes**, table `dots2` and 16 lines:
  - the mixed spellings `Lp.q/A;` and `Lp/q.A;` with `p.q.A` in the table, so only the dot can refuse them (round 1's `dotted-mixed` was
    refused because `p.q.A` was not in the table), in a parameter, a return and a written parameter;
  - a holder declared before the class it holds;
  - a dotted self-reference (`p.N`, `next: Lp.N;`), refused where the slashed one (`p.M`) is codable;
  - a cycle through a dotted field;
  - a dot at either end of the name, and a dotted array;
  - a dotted parameter after two good ones;
  - a dotted signature with the line `{`, which is `unsupported-type`, not `syntax` (section 9: the signature first).
- **random**: the generator spells table classes with dots left in (`misspelled` in `tools/codec2.py`). The gate seed now has 107 such
  field types among 3,012 fields and 41 such signatures; it reads 12,000 lines (6,990 read) and 1,207 classes (461 codable).
- **plants** C7 and C8: each half of the repair undone alone is caught by the probes and by the random check.
- **The old codec**: the round-1 codec (`e8eff34a`'s `frontend/value`, compiled in scratch) fails 23 probe verdicts (7 of round 1, 16 of
  round 2) and 78 random verdicts of the gate seed. The branch fails none.

What held: everything of round 1 (pins, the 16 object checks, depth, vectors), `--deep` (five seeds, 400,000 lines, no difference) and
`scripts/gate.sh --prove-reads M4-T15a`.

Note N5: no vector pins the dotted spelling. Round 1 suggested an `unsupported-type` vector, and the repair added none. The probes keep the
Java codec right. The Lean reader of objects (M4-T4b) is compared with this codec on the vectors and on generated lines, so its
author should spell a dotted descriptor in that comparison, or add the vector to the M4 file.

