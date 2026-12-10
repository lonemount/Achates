# Reviewer fixtures for M1-T3 (`AchatesExec`: int/long operations, booleans, `JResult`, `JExn`)

Filed by the reviewer on 2026-09-30 against branch `M1-T3` (round 1: `BottomSmuggle.lean`, `RuntimeOracle.java`, `RandDiff.*`, `BoolRet.*`; round 2: `FixInstance.lean`). Verdict in `docs/reviews/M1-T3.md`.

**Property.** Every `Java.*` definition of `AchatesExec` gives, on every operand, the outcome the
JVMS §6.5 instruction gives (the value, or `ArithmeticException` for a zero divisor), and every
`partial_fixpoint` definition over `JResult` that the bottom check accepts has `div` as its bottom.

**Run.** `tests/fixtures/review/M1-T3/run.sh [<repo root>]` (about 20 s cold, 12 s warm; set
`RANDDIFF_N` to change the rows per operation, default 2000). Needs `lake` and `java` on PATH.

**Header.** None of these files is an `achates fixtures` fixture: no file here starts with the
`// achates-fixture` marker, so under `tests/fixtures/review/` the lint leaves them to `run.sh`
(`docs/fixture-format.md` section 1). `RandDiff.java` and `BoolRet.java` are drivers with a `main` and
no judged method; what a v2 header would say is in each one's leading comment. The Lean files and
`RuntimeOracle.java` are the reviewer's own. When `achates evidence` exists (M3) the runner can be
replaced; until then the gate runs `tests/fixtures/review/*/run.sh`.

| File | What it pins |
|---|---|
| `BottomSmuggle.lean` | **Failed on round 1 of `M1-T3`, passes since round 2.** On round 1 `#assert_jresult_fixpoint` and the module scan accepted `spinSmuggle`, a loop whose bottom is provably `ok 0` (`spinSmuggle_ok`): the round-1 check tested that the value *mentions* `JResult.instCCPO` anywhere, and the body mentions it in an unused `let` while the result type resolved to a shadowing instance. `#must_reject` asks the branch's `problem` to report it, independent of the message text. The second half is a reference check that reads the instance argument of each `Lean.Order.fix` (`fixInstances`, `instOk`: `JResult.instCCPO` alone, under `instCCPOPi` or `instCCPOPProd`); it separates the eight shapes of `Fixpoint.lean` from the four of `FixpointNegative.lean` and from `spinSmuggle`, with the outputs pinned. Also pins three shapes that pass both checks and reach `div` pointwise (a function-typed result, `ExceptT`, a `×'` pair). |
| `FixInstance.lean` | Round 2 (the check reads the instance argument of every `Lean.Order.fix`). Must reject: `letFix`, a `fix` partially applied under a `let` with a shadowing instance, provably `ok 0` (`letFix_ok`). Must accept, with a divergence proof each: `spinFunShadow` (a shadowing instance at the *function* type, which `partial_fixpoint` does not synthesize: it builds `instCCPOPi` from the result type's instance), `spinOptT`, `spinStateT`, `spinReaderT`, `spinExcOpt` (the transformer instances in `structural`), `mA`/`mB` (a `mutual` pair with different parameter types), `outer` (a `partial_fixpoint` definition whose body holds a hand-assembled `fix` under our instance). Boundary, not pinned as a verdict: `wrapped`, a plain `def` around a hand-assembled `fix` under our instance that maps `div` to `ok 0` (`wrapped_ok`); the check accepts it on round 2, since it is not a `partial_fixpoint` definition the property does not cover it, and its verdict is logged and dropped. |
| `RuntimeOracle.java` | The JDK program `docs/notes/runtime-check.md` describes (the `D1Oracle` listing of `docs/notes/lean-bitvec.md`, renamed, plus the six bitwise lines after `lcmp`). `run.sh` re-runs it and checks the output's sha256 against the note and its 26 `# checksum` lines against the `expected` table of `lean/AchatesProof/JdkGrid.lean`, so the pinned checksums are the JDK's and not Lean's own. |
| `RandDiff.java`, `RandDiff.lean` | Values not in the edge list: the same SplitMix64 stream on both sides, 2000 operand pairs per operation (52,000 rows), divisors masked to 0..7 so that zero divisors occur, compared byte for byte; the JDK with the JIT and with `-Xint` must agree. Covers the 24 binary and unary operations, and `i2l`/`l2i` through `l2i (lushr (i2l a) 32)` (the high word of the sign extension) and `i2l (l2i a)`. |
| `BoolRet.java`, `BoolRet.lean` | D10 on HotSpot, with a class assembled by the JDK's internal ASM: `static boolean f(int x) { iload 0; ireturn }` returns the low bit (JVMS §6.5 `ireturn`), to reflection and to a bytecode invoker, under the JIT, `-Xint` and C2 (`-XX:-TieredCompilation`, warmed); this is `Java.toBool` on 13 ints. And `static int h(boolean b) { iload 0; ireturn }` called with a raw int sees that int unchanged: nothing narrows a `Z` parameter, so `Java.ofBool` (0 or 1) can only model callers that pass 0 or 1, which javac, kotlinc and the M1 bridge do and a hand-assembled caller need not. |

The `#guard_msgs` texts in `BottomSmuggle.lean` are those of Lean v4.34.1's `Lean.Order` names;
re-pin them when `lean/lean-toolchain` moves.
