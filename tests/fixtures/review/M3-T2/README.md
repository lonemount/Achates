# Review fixtures: M3-T2 (`AchatesExec`: arrays and narrow types)

The diff under review (`docs/reviews/M3-T2.md`): `lean/AchatesExec/Java/Array.lean` (new: `JArray`, `JArrayRef`, `JArrayRefN`, the
32 operations of `docs/naming.md` "Arrays (M3)"), `lean/AchatesExec/Java/Conv.lean` (`i2b`, `i2s`, `i2c` and the six boundary
conversions), `lean/AchatesProof/{Sealed,Array,JvmArrays}.lean`. The sealed-definition side of the change (every new operation a
`sealed def`, the kernel probes, the compiled code) is judged by the extended set `../M3-D2spike/` (77 operations since this review).

**The property.** Each operation computes what JVMS §6.5 gives its instruction, with the JVM's order of exceptions (the reference,
then the index; every count of a `multianewarray` before anything is made, also below a zero count) and the JVM's narrowing and
widening (`bastore` into a `boolean[]` keeps the low bit; `baload` and `saload` sign-extend, `caload` zero-extends; `ireturn` narrows a
`byte`, `short`, `char` or `boolean` result; a narrow parameter enters as its value), and the compiled code of a model does no work the
JVM does not do (a `multianewarray` builds nothing below a zero count).

`run.sh [--deep] [<repo root>]` runs everything (the gate runs it without `--deep`; about 10 CPU s alone when the strictness check
passes, about 16 while it fails; `--deep` about 66 s of wall). The summary counts the `ok` and `FAIL` lines against the number of
checks (8; 13 with `--deep`), so a block that is cut short is a failure, not "all ok". Check 2 gives `Strict.lean` 8 s of wall clock: the set belongs in `TIMED_REVIEW_SETS` of
`scripts/gate.sh` (asked for in `STATUS.md`, "Needs a human"; the reviewer cannot edit the gate), or a loaded gate can fail it
once the model answers.

| file | what |
|---|---|
| `cases.txt` | 258 cases, one per line, that both probes answer: `<probe> <ints>` or `sum <probe> <lo> <hi>` (acc = acc × 31 + probe(v), wrapping). The round trips of the six element types (the store narrows, the load widens; `bastore` of 2, 3, -1, 254, 65537 into a `boolean[]`), `i2b`/`i2s`/`i2c`, `ireturn` of a `byte`/`short`/`char`/`boolean` method, a `byte`/`short`/`char` parameter, the reference before the index (`null` with index -1, MIN, MAX, on a load, a `bastore`, `arraylength`, `aaload`), the index test on lengths 0 to 3 with MIN, -1, length, MAX, a store's frame and a second store of the same element, `newarray` with a count of 0, -1, MIN and the zero of each type, `multianewarray` with every pattern of a negative count below a zero or a positive one, the operation alone without the IR's `check.newsize` steps (`multiBare`, `multiBareJ3`: `docs/naming.md` says the operation tests every count itself, and `AchatesProof.Array`'s `multianewarray…_spec` proves it; only counts whose wrong answer is finite), its shape to three dimensions (`new int[2][3][4][i][j]`), a `null` row stored and read, a row allocated apart and stored, two rows written and read back, `ifnull`; and 14 exhaustive sums over -70000..70000 (every 16-bit and 8-bit pattern, with both signs beyond it) |
| `tools/Probe.java` | the pinned JVM's answers: a class made with ASM whose static methods hold the raw instructions, so a value `javac` would never let reach the instruction does (`castore` without the `i2c` javac puts before it; a `null` typed as `int[]`; a `multianewarray` with a zero count above a negative or a huge one); reflection calls each probe and prints `<case> => <value>` or `=> throws <class>`. Independent of the builder's experiment (`docs/notes/arrays-m3/Exp.java`): other shapes, other values, the exhaustive sums |
| `tools/Runtime.lean` | the same cases through `lean/AchatesExec`, each probe written as the emitter will write the IR of its bytecode (`docs/ir-spec.md` L23 to L28): `Java.checkNonnull`, `checkIndex`, `checkNewsize` as steps in the JVM's order, then the operation; a store rebinds its local to `some` of the result; a row read with `aaload` and written through is stored back with `aastore` (`rows`). `run.sh` diffs the two outputs line for line (the three `zeroOuter` cases excepted: the model is asked in `Strict.lean`, because today it does not answer) |
| `tools/Strict.lean` | **the finding of round 1, fixed in round 2** (`JArray.allocDims` tests the count before it makes the row; the plant `lazy` of `--deep` puts the first draft back and must be killed). Round 2 adds the zero at the third of four dimensions and in the middle of an `int` array (`new int[1][1][0][MAX]`, `new int[2][0][MAX][MAX]`, and `new int[1][0][MAX][-1]` still throws). The finding as filed: `new int[0][Integer.MAX_VALUE]` is an empty array on the JVM at no cost (JVMS §6.5 `multianewarray`: "If any of the count values is zero, no subsequent dimensions are allocated"; `Probe.java` prints `zeroOuter 0 2147483647 => 0`; `docs/ir-spec.md` 3.2: "a count below a dimension of length 0 is checked and builds nothing"). `JArray.allocDims zero n (m :: rest)` is `filled n.toNat (some (allocDims zero m rest))`, and Lean evaluates the argument first: the model builds the dimension below a zero count. With `m = 20,000,000` the answer takes 2 s and 500 MB; with `m = 2^31 - 1` it needs about 50 GB, and the process dies where the JVM returns 0. A legal program in M3's scope (`static int f(int n, int k) { return new int[n][k].length; }` on the edge inputs `(0, MAX)` of PLAN §9.2) is a differential timeout (D13) with no assumption to cover it (`no_oom` is about the JVM's memory, and the JVM allocates nothing here). `run.sh` gives the file 8 s and 1.5 GB of resident memory (an RSS watchdog; `ulimit -v` does not work for `lean`) |

`--deep` (`make deep`) also checks that the JVM's answers are the same in the interpreter, with C1 and by default, and that three
plants in copies of `lean/` are each caught by check 1: the `boolean[]` store's mask dropped (`v != 0` for `(v &&& 1) == 1`),
`caload` sign-extending, and the counts below the first of a `multianewarray` unchecked. The first two differ from the JVM on 8 and
14 lines. The third is seen only by the bare cases (through the IR's steps the dropped test is masked: a `check.newsize` per count
precedes the node), and today it is seen as the watchdog's kill, not as a line: with the test gone, `new int[0][-1]` builds the
dimension below the zero count (the strictness finding of check 2) and the copy needs 2^31 cells where the JVM throws at once.
The planted run is bounded (300 s, 3 GB); a kill counts as the plant seen, an error does not. Since round 2 (`JArray.allocDims`
builds nothing below a zero count) the same plant is 6 lines (`multiBare 0 -1 => 0` against `throws NegativeArraySizeException`).
A fourth plant, `lazy`, puts round 1's draft back (`if n.toNat = 0 && false`: the row is made before `filled` looks at the
count) and must be caught by check 2's watchdog (killed over 1.5 GB within a second; 8 s and 1.5 GB), not by check 1, whose
values it does not change.

Round 2 also fixed the set's own watchdog: `run_bounded` summed an empty `VmRSS` for a child that had exited and was not reaped
(a syntax error in the arithmetic ended the `--deep` block early, and the summary still said "all ok"; the builder's finding in
`STATUS.md`). The empty value counts 0 now, and the summary counts its checks.
