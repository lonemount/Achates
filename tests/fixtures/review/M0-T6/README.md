# Reviewer fixtures for M0-T6 (D3 spike: `Spec`, `jstep`/`jstep*`, two models)

Filed by the reviewer on 2026-09-30 against branch `M0-T6` (`lean/Spikes/D3.lean`,
`lean/Spikes/D3mvcgen.lean`, `lean/Spikes/d3attr/`). Verdict in `docs/reviews/M0-T6.md`.

**Property.** `Spec x P Q` holds exactly when `x` returns a value satisfying `P` or throws an
exception satisfying `Q`, never when `x` is `div`; a proof that `jstep*` finishes is a proof of
that statement about the model as written (the kernel checks the term); and the operations the
spike copied from D1 and D2 give the JVMS outcome and exception class on every input, not only
on the paths the two models take.

**Run.** `tests/fixtures/review/M0-T6/run.sh [--deep] [<repo root>]` (about 35 s). It compiles
`lean/Spikes/D3.lean` and `lean/Spikes/D3mvcgen.lean` to temporary oleans, runs each `*.lean`
file here against them with `lake env lean` (fails on `sorry`), runs `D3Oracle.lean`'s `main`
and `D3Oracle.java` on the pinned JDK (JIT and `-Xint`) and compares the outputs byte for byte,
and builds the scratch package of `lean/Spikes/d3attr` (via its `gen.py`) with `attr/Review.lean`
added as a module. Needs `lake`, `java`, `javac` and `python3` (the agent image has all).

**In the gate and in `--deep` (M2-R2, 2026-10-02).** The set read 62.7 CPU seconds in M2-T6a's
loaded gate against the cap of 60 (decision "M2-S2" item 6; M2-R1 measured it at 28.5 alone and
30.1 in its gate). Measured alone on this branch, user + system seconds of the set's processes
(bash `time`, as the gate's `cpu` column), host at load 7 to 10: the whole set 33.5 CPU s (36 s
of wall); its parts: the two spikes 8.2 (`D3` 6.5, `D3mvcgen` 1.7), the four fixture files 5.6
to 6.9, `javac` and the two JVM runs 2.0, the Lean oracle 1.6, the `d3attr` package 12.2 to 14.7
(`Basic`, `Tactic` and `Test` are `D3.lean` cut in three and tagged, so the package compiles the
spike a second time; `Use.lean`, the product's own test module, is 2.6 of it). Under two busy
loops on the two-core quota the set used 30.5 CPU s in 64 s of wall: the gate's reading is the
host's and the gate's own four-way load, which this measurement does not reproduce. Lean's
`-j1` changes nothing (6.5 against 6.5 for the spikes), and this Lake has no jobs flag. No part
of the set is a sampled check (no random programs, inputs or seeds): the spikes are the
prerequisite of every file, each fixture file is its own pinned check, and the package is one
check. The one cut that drops nothing: the gate builds `attr/Review.lean` with its import closure
(`lake build D3Attr.Review`: `Basic`, `Tactic`, `Test`, `Review`), and `--deep` builds the whole
package as before (`Use.lean` too). Gate form 29.4 CPU s (34.3 s of wall, load 10); `--deep` form
31.4 (35.5 s). A planted `example : (1 : Nat) = 2 := rfl` in `Review.lean` fails the gate form
(`Type mismatch`, `build failed`). If the set reads over the cap again in a loaded gate, the next
cut would have to leave a kind of check to `--deep` (the `mvcgen` pin, `Mvcgen.lean` with the
`D3mvcgen` spike, about 3 CPU s; or the package, about 10): the architect's call, not this task's.

**Header.** `docs/fixture-format.md` does not exist yet (M0-T10); as for M0-T5, each file
carries the PLAN §6.4 fields as `--` comments with `source: review:M0-T6`, `verdict: ACCEPT`
(the file must elaborate; `warningAsError` except in `Mvcgen.lean`, where `mvcgen` warns that it
is experimental), `evidence: lean` or `jvm`. When `achates evidence` exists (M3) the runner can
be replaced; until then the gate runs `tests/fixtures/review/*/run.sh`.

| File | What it pins |
|---|---|
| `Ops.lean` | Two one-line mutants of the spike that survive its whole file and are not equivalent: `lastore` throwing `ArithmeticException` (no `#guard` or proof reaches its throw branch) and a wrong superclass chain in `JExn.arith` (nothing reads `supers`). Exact-behavior specs of `laload` and `lastore` with both exits, the negative-index redundancy for `lastore`, and the loop's exception class for every array (`Limbs.norm.loop0_exc`: for `i ≤ 4` the loop returns or throws `ArrayIndexOutOfBoundsException`, proved with `jstep*`, the exception clauses discharged by the tactic). `Spec` with both clauses `True` is `x ≠ div`; a default-`Q` spec of `laload` for every index is false; `closeIfFalse` fires only on the real contradiction from `idiv_zero_spec`, and the same statement with a value is provably false. |
| `Shapes.lean` | `jstep*` on shapes the spike lacks: `bind` of a `let`; `match` on `Option` and on literals (`switch`): `jstep` fails, `split` then `jstep*` finishes; `if h : …` with the proof used; a `let`-bound lambda; a postcondition mentioning the call's arguments; two destructured results (the first `r` becomes inaccessible, `rename_i`); a loop calling a loop (`outer_spec`, through `loop0_spec'`); `do` with early `return`; an `if` followed by statements (the `do` join point `__do_jp✝` stops `jstep`; a `zetaDelta` `simp` continues); a `bind` of `pure` (not stepped; unfolding `Bind.bind` continues). |
| `Mvcgen.lean` | The full loop spec (length, prefix, mask) through Lean core's `mvcgen`, which the spike compared on the length clause only; standard axioms, pinned with `#guard_msgs` on `#print axioms`. Evidence for the architect at M8, not a change of D3. |
| `D3Oracle.java`, `D3Oracle.lean` | 4860 JDK rows outside the spike's: the loop on rotations of twelve edge limbs (top bit set, `MASK`, `MASK + 1`, `MIN`, `MAX`, …) with every carry in the same set and `i ∈ {MIN, −1, 0..5, MAX}`, arrays of length 0–6, and `scale` on a 15³ grid of edge values (`MIN / −1`, `MAX + 1`, zero divisors, `MIN` divisors). Lean and the JDK agree byte for byte (sha256 `f709d230b6f04342…`). |
| `attr/Review.lean` | In the `d3attr` package: an untagged theorem with a `Spec` conclusion in the same module is not a candidate (`#guard_msgs`), a local hypothesis is; of two tagged lemmas matching one call the general one is tried first and wins when its precondition discharges (the note's claim; re-pin if M8 adds a priority), the specific one when given explicitly, and the one that discharges when the other does not; a nested loop proved through the registry alone (`loop0_spec'` from another module). |

The `#guard_msgs` texts are those of Lean v4.34.1; re-pin them when `lean/lean-toolchain` moves (D6, M9).
