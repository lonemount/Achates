# Review M5-T2b: the JDK models of `lean/AchatesExec/Jdk`

Reviewer's set of M5-T2b's round 1 (`docs/reviews/M5-T2b.md`). No file here is a judged fixture: none carries the
`// achates-fixture` marker. STATUS.md's line `tests/fixtures/review/M5-T2b/` (M5-T2b, M5-T2c) is the architect's planning
line for the JDK tasks; it holds back judged fixtures, and the gate runs this `run.sh` as every other set's.

**The property** (`docs/ir-spec.md` 7.2, `docs/naming.md` "JDK models (M5)", `docs/ownership.md` 5.2): on every input of its
row, each of the 29 models gives the pinned JDK's outcome: the value, or the exact exception class with its superclasses;
`null` before every range or size; `System.arraycopy` copies a saved source slice when the source and the destination are one
array; `copyOf` pads with the element's zero and checks `null` before a negative length. The models have exactly the names and
types of naming.md's table, and a generated package runs them through their `csimp` theorems. The sealing itself (holders, the
kernel, the compiler's table, the count 116, the assumptions) is checked by `review/M3-D2spike`, which M5-T2b's reviewer step
brought to the `Jdk` namespaces.

| File | What it is |
|---|---|
| `run.sh` | the checks below; `--deep` adds the plants |
| `reads` | what the set reads: `lean/` and `docs/naming.md` (the JVM and `lake` are tool versions) |
| `tools/Jdk2b.java` | `cases <seed> <random per op> <keep %>`: the cases, one a line; `run <cases> [warm]`: the pinned JVM's answer to each, `<case> => ok <value>` or `throws <class> < <superclass> < … < java.lang.Object`, and two `check` lines (no exception of arraycopy, fill or copyOf leaves an argument array changed; copyOf's result is a new array at every length) |
| `tools/Run2b.lean` | the same cases answered by the public sealed models (`Jdk.<Class>.<f>`), printed the same way; the one-array call (`same`) passes the source's value for both arrays and prints the returned destination |
| `tools/types2b.py` | naming.md's JDK table as `#review_type` lines: each model's declared type must equal the table's (`A_T` expanded as the text defines it) up to binder names, with the same binder annotations; `--plant` writes one wrong type |
| `tools/plants2b.py` | 15 wrong readings of the models (14 of behaviour, one plain `def` for the scan), one at a time in a copy of `lean/` |

## The checks

| Check | Gate part | `--deep` |
|---|---|---|
| 1. the cases: every edge value of the 16 scalar models (MIN, MAX, zero, each single bit, rotation distances around 0, 32, 64 and negative); arraycopy at each of the six element types on a grid of positions and counts at and around both lengths (negative, MIN, MAX, MAX − 1), nulls in each place, and the one-array call at every legal and many illegal positions; fill on empty, null and edge values; copyOf to every length around the old one, zero, negative, MIN and null; random cases | seed 20261009, 200 random a model: 21,346 cases, 2,522 one-array calls | two seeds, 1,000 random a model |
| 2. the pinned JVM: `-Xint`, and C2 only after warming each call site 20,000 times (`-Xbatch`, trap limits 0 so that a call site's first exception does not leave the later cases to the interpreter); the answers must be equal; the two `check` claims | whole | whole |
| 3. `tools/Run2b.lean` against the JVM, line for line | whole | whole |
| 4. the 29 declared types against naming.md's table; three planted wrong types (arraycopy's arguments swapped, its element type explicit, `fill_c` with its arguments swapped) each named | whole | whole |
| the plants: each behaviour plant must change at least one answer of check 3 and still answer every case; the plain `def` of `Jdk.Math.abs_j` must fail `AchatesProof.Sealed` with its name | not run | runs |

At the review (2026-10-09, load 10 to 20): the gate part 12.4 CPU s alone; all 21,346 answers equal, 9,750 of them exceptions
(9,465 `ArrayIndexOutOfBoundsException`, 165 `NegativeArraySizeException`, 120 `NullPointerException`); C2 compiled the call
sites with the intrinsics of `System.arraycopy`, `Object.clone`, `Math.min`, `max`, `abs` and the six counts
(`-XX:+PrintIntrinsics`).

The plants (`tools/plants2b.py`): `abs-saturates` (abs(MIN) = MAX), `min-unsigned`, `max_j-is-min`, `ntz-zero-is-0`,
`rotr-negative-is-0` (a negative distance read as 0), `long-nlz-low-word`, `long-bitcount-low-word`, `long-rotl-mod-32`,
`copy-zero-length-skips-ranges` (length 0 skips the position checks), `copy-reads-destination` (the slice taken from the
destination), `copy-ioobe` (`IndexOutOfBoundsException` for `ArrayIndexOutOfBoundsException`), `copyOf-pads-with-first`,
`copyOf-length-before-null`, `fill-null-is-ok`, and `sealed-abs_j`.
