# Review set: M6-T1d (the harness for the nullable and unsigned flags), round 1

The reviewer's set for M6-T1d's round 1 (`docs/reviews/M6-T1d.md`, "Round 1"). The diff is `main...M6-T1d` (builder base `73f28f544`,
main `325f3d9a2` merged): `frontend/diff` (`ArrayInputs`, `DiffInputs`, `Diff`), `frontend/jvmrun` (`ObjectInputs`, `RunShape`),
`frontend/cli` (`HarnessShapes`, `DiffUnits.shapes`), `frontend/value` (`ClassTable`'s field flags), `frontend/verify`
(`ScalarType.unsignedEdges`), and the texts `docs/value-format.md` 12 to 14 and `docs/fixture-format.md` 9.1. The governing texts are
`docs/promise/assumptions.md` 2 (`nonnull(p)`'s two parts and their M6 exceptions), 3 and 5, `same-behavior.md` 2 (the `T?` and unsigned
rows) and 3.1 item 2, `docs/naming.md`'s unsigned boundary, and `plan/M6-tasks.md`'s four M6-T1d rows (KN4, KU4, the written null, R11).

**The property.** Every input the harness builds satisfies the manifest's words as the IR's flags except them: `null` is among a
parameter's inputs exactly when the IR marks it `nullable`, at the root only (no null row, never `this`, never an unmarked parameter);
a field is null only when its class record marks it; an `unsigned` slot draws the boundary bit patterns (0, 1, 2^(w−1)−1, 2^(w−1),
2^w−1 and their neighbours) as its signed carrier, with no change of operation or comparison; a written `nullable` parameter that was
`null` at entry is `null` in `post` and equals the model's `none` by the `T?` row, and a non-null post is a mismatch; the flags are in
every memo identity (the shape's wire); and every input of a method with no flag stays byte for byte (R11).

`run.sh [--deep] [<repo root>]` (about 15 CPU s; `--deep` about 100 more: `lake build` of the emitted package).

| File | What |
|---|---|
| `tools/probes/Flags1d.java` | javac classes for the object builder and the worker: `Box` (an unmarked `int`, marked `[I` and `[[I`, an unmarked `[I`; `touch` writes a nullable parameter, `len` reads a marked field, `drop` clears one, `count` is an instance method, a constructor with a marked declared parameter), `Bits` (unsigned carriers), `Pair`, `Node` (self-referential), `Base`/`SubBase`, two `gen` hooks |
| `tools/probes/Kt1d.kt` | a kotlinc world: `Cell` (marked field `v`, constructor with a marked parameter), `fill` and `touch` (a marked parameter, written), `clear` and `sum` (a marked field read and cleared), `mk` (a marked return), `ub` and `ul` (unsigned parameters) |
| `tools/flags.txt`, `tools/flags1d.py` | the flags set on the extracted document, as KN1 to KN3 have the lifter write them (V-FLAG-1 admits them) |
| `tools/entries.txt` | the methods extracted |
| `tools/Probe1d.java` | the driver (cli package): sections A to E below; `gen` prints the harness's lines for a method of a document with its flags |
| `tools/Pin1d.java`, `tools/pin-r11.sh`, `expected/r11.txt` | R11: 154 flag-free recipes (scalars under every profile, bounds, pins, arrays with length and element bounds and the older null option, objects, instance signatures, the builder's objects by seed, the shapes' wires), pinned from main's `ArrayInputs`, `DiffInputs`, `ObjectInputs` and `RunShape` compiled against the install |
| `tools/Dump.java`, `tools/Wire1d.java` | helpers: an object as text and as a datum; the worker's package-private wire reader |
| `tools/lines.tsv`, `expected/jvmrun.txt` | `achates jvm-run --ir --heap-check` on explicit lines (a null root, a null marked field, the unsigned bits), the outcomes derived from the Kotlin source by hand |
| `expected/manifest.txt` | every method of `Kt1d.kt` ACCEPTED, with its writes |
| `reads` | `cli`, `path lean/` |

## Findings

None at round 1: no fixture of this set fails against the branch.

## Tried, no finding

- **A. The generator's domain** (`DiffInputs.lines` with flags, smoke and quick, with and without a pinned line): twenty recipes over
  `[I`, `[[I`, `[[[J`, two arrays with one marked, an array beside an unsigned scalar, a marked `[[I` under `len` and element bounds,
  `[[B[[S` both marked, `BSIJ` all unsigned, each unsigned width alone, an unsigned `B` under a bound, `Lreview/Box;` and `Lreview/Pair;`
  marked or not. A null root appears exactly at the marked positions, first (after the pin), and never at an unmarked reference; no
  nested array row is null anywhere, including inside the object candidates; the nine unsigned bit patterns come first in order for a
  single parameter and all appear beside others; a bounded unsigned slot stays inside its bound; every line reads against the
  descriptor ranges; a flag on a `Z` or `C` slot is refused. The ten-argument entry with no flag gives the eight-argument entry's lines.
- **B. The object builder** (`ObjectInputs` with a flagged table against the same table without flags): a marked field is null exactly
  when its field seed (root seed plus declaration index) is even, and holds the unflagged builder's value when populated; the unmarked
  fields `x` and `required` are what main's builder gives; a marked `[[I` field never holds a null row; a marked object field by parity
  and the nested object's marked fields by their own seed; every unsigned field draws `unsignedEdges` at its field seed, and
  `unsignedEdges` has the nine patterns first, then the ordinary edges, no repetition; the self-referential `Node` finishes at the depth
  bound with a null marked link (and is skipped without the flag, as before); a hook's null marked field is an input, a null row in a
  marked `[[I` field and a null unmarked field are skipped, a subclass in a marked field is a fixture error, and a null unmarked field
  earlier in the record does not hide a subclass later in it.
- **C. The shape's wire**: 120 random layouts and flag sets read back equal, with their field and parameter flags and hash; distinct
  shapes have distinct wires; a field flag alone changes equality and the wire; a flag-free shape has the old wire (no extension) and
  reads back without flags; `nullable {0}`, `nullable {1}` and `unsigned {0}` are three shapes; a negative position, an unknown
  extension version, a truncated extension and a repeated position are refused.
- **D. Positions**: `HarnessShapes` counts the receiver of an instance method and omits the allocated receiver of a constructor, and
  carries the record's field flags; `DiffUnits.shapes` gives a scalar-only unsigned method a shape and a scalar-only unflagged one none,
  keeps a shape for an unflagged reference method with the field flags in its table, does not share shapes that differ in a parameter
  flag, and its `writes` use the same positions. On the real `Kt1d` document: `touch`, `fill` and `Cell#<init>` nullable `{0}`, `ub` and
  `ul` unsigned `{0, 1}`, `Cell.v` marked and `Cell.n` not.
- **E. The worker and the differential** (`JvmRunner` with a memo, `Diff` with a hand model and the real JVM side): the worker's
  `objectInput` alternates `Box`'s marked fields; `touch(null)` gives `post [null]`, a box with null marked fields is written back whole,
  the monitor is quiet on a null argument; the same shape is memoized and the shape without flags is another identity; the `T?` row:
  `null` post equals `none`, and against `some` (an object, or `[]` in a marked field) a mismatch; `len` throws `NullPointerException` on
  a null marked field; `drop` leaves the cleared field `null` in `post`; `count` runs on a receiver with null marked fields, unwritten,
  monitor quiet; the constructor takes `null` for its marked declared parameter and returns the object with null marked fields; the
  unsigned edges reach `ubyte` as their signed carriers and the JVM reads their bits. `Diff` on `touch`, `drop`, `count` and the
  constructor: PASS flagged and plain; the null root and a null marked field are inputs exactly with the flag, so is the constructor's
  null argument; a model that writes `some` for an entry null fails each marked method with a mismatch, and passes without the flag
  (the corruption is never reached); the third flagged run is memoized, and the field flags without the parameter flag are another key
  with no null root.
- **The kotlinc document** (steps 2 and 5): every method ACCEPTED with the flags set (`clear` once its read precedes the store, as
  `docs/ownership.md` section 5 has it); the 21 explicit outcomes are the hand derivations, including `touch(null)` → `-1, post [null]`,
  `fill(null, 5)` → `post [null]`, `clear` leaving `v: null`, `ub(255 as -1, -1)` → 262, `ul(2^64−1 as "-1", 65535 as -1)` → `"65534"`,
  and `Cell(null, 4)` → `{n: 4, v: null}`.
- **`--deep`** (step 6, run once by hand at round 1): the emitted model equals the JVM on the explicit lines and on the harness's generated
  smoke lines of `fill`, `mk`, `ub`, `ul` and `Cell#<init>` (a null root among them, the unsigned bits).
- **Read, not a finding.** `jvm-run` adds the Kotlin standard library to the class path only for a recognised fixture build directory;
  elsewhere a kotlinc class that calls `Intrinsics.checkNotNullParameter` throws `NoClassDefFoundError` as an outcome (pre-existing;
  the set passes the library itself). The worker materializes an object of a class with neither a no-argument constructor nor a hook as
  an error (fixture-format 9.1, item 3, pre-existing): `Cell` got a secondary constructor. The older explicit null-row option of
  `ArrayInputs` is dead (no caller sets it; `nonnull(p)` is never absent) and stays as the text describes it.
