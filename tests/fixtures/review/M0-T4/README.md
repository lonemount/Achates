# Reviewer fixtures for M0-T4 (D1 spike: Java integers on `BitVec`)

Filed by the reviewer (`docs/reviews/M0-T4.md`). Run:

```
bash tests/fixtures/review/M0-T4/check.sh
```

`achates evidence` does not exist before M3; `check.sh` does what it would do here, with the two
tools M0 has: the pinned JDK and the Lean toolchain. It exits 0 only when every part passes.

| File | What it is |
|---|---|
| `D1Edge.java` | Differential program, not an `achates fixtures` fixture: it has no `// achates-fixture` marker, so the v2 lint (`docs/fixture-format.md` section 1) leaves it to `check.sh`, which compiles and runs it. Its verdict in v2 terms would be `ACCEPT` from `jvm-spec`; the grid comparison below is the evidence. One static method per instruction of the spike plus compositions (a narrowing after an operation; a long shift with a `long` count, which javac compiles as `l2i` then `lshl`). Its `main` prints one row per (operation, operands) over operand lists that lie outside the spike's grid: 46 ints, 30 longs, 43 shift counts, 42,138 rows. `javap -c` shows all 24 instructions. |
| `D1Edge.lean` | Appended to `lean/Spikes/D1.lean` (minus its `main`). Section A: values the reviewer worked out from JVMS §6.5 by hand before running the JDK on them, as `#guard`s, some repeated through the kernel with `decide`. Section B: prints the grid of `D1Edge.java` from the D1 definitions, with the exception rendered out of band. |
| `OracleWord.lean` | Pins the finding of round 1 and the shape round 2 gave the oracle: the exception is out of band (`Res.word` is `Option Word`, `renderRow` prints a result that equals the old marker `2^40` as a number and a division by zero as `ArithmeticException`, and `checksum` folds "threw" differently from "returned 0" and "returned 2^40"). Separate file, because a failing `#guard` stops `lean --run` before the grid is printed. |
| `check.sh` | Compiles and runs the Java (JIT and `-Xint` must agree), elaborates `D1Edge.lean` (guards), runs it (grid, `cmp` against the JDK), elaborates `OracleWord.lean`. |

For M1: the definitions move to `AchatesExec` (M1-T3). Re-point the `open D1` and the composition
definitions at the new names, or promote the operand lists into conformance cases (PLAN §9.3;
`tests/fixtures/CATALOG.md` section 8 gives the promoted-fixture naming). The rows `lmul 4294967297
1099511627776` and `shlLL`/`shlIL` (a shift whose count is a `long`) are the ones to keep whatever
the format: the first catches an in-band exception encoding, the second the lifter's `l2i` on the
count.
