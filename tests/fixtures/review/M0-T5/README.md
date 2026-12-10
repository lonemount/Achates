# Reviewer fixtures for M0-T5 (D2 spike: `JResult` and `partial_fixpoint` loops)

Filed by the reviewer on 2026-09-30 against branch `M0-T5` (`lean/Spikes/D2.lean`). Verdict in
`docs/reviews/M0-T5.md`.

**Property.** A loop written with `partial_fixpoint` over `JResult` has `div` as its bottom
(so a loop that never ends is `div`, a body that throws before it recurses gives `throw`, and
`ok` otherwise), and every such definition can be reasoned about through its generated
`fixpoint_induct` and `eq_1`, not only evaluated.

**Run.** `tests/fixtures/review/M0-T5/run.sh [<repo root>]` (about 10 s). It compiles
`lean/Spikes/D2.lean` to a temporary olean, runs each `*.lean` file here against it with
`lake env lean`, fails on `sorry`, and re-runs the JDK oracle program from
`docs/notes/partial-fixpoint.md`, diffing its output against the block pasted into the D2
entry of `docs/decisions.md`. Needs `lake` and `java` on the path (the agent image has both).

**Header.** `docs/fixture-format.md` does not exist yet (M0-T10), and these are Lean files,
not Java. Each carries the PLAN §6.4 fields as `--` comments with `source: review:M0-T5`,
`verdict: ACCEPT` (the file must elaborate with `warningAsError`), `evidence: lean`. When
`achates evidence` exists (M3) the runner can be replaced; until then the gate runs
`tests/fixtures/review/*/run.sh`.

| File | What it pins |
|---|---|
| `Fallback.lean` | Which result-type spellings make `partial_fixpoint` use `D2.JResult.instCCPO` (`JResult _`, an `abbrev`, a nested `JResult`, `JResult Unit` with no parameters) and which are silently accepted with the fallback bottom `Classical.ofNonempty` (a `def` synonym, a `Prod` of `JResult`s, a bare scalar). Also that a local instance with another bottom is picked and changes the meaning. A `#assert_uses` command inspects the elaborated value. |
| `Shapes.lean` | Loops in shapes the spike lacks, each run with `#guard` and, where it matters, proved through `fixpoint_induct` or `eq_1`: all parameters fixed; no parameters; exit by `throw` only (proved `throw` for every input, not `div`); `throw` before an unconditional recursive call; a D4-shaped subtype array as the written parameter; an `Array` parameter; `if h : …` with the proof used; `match` on `List` and `Option`; `do` with early `return` and no `else`; a `let`-bound lambda; a call under `List.forM`; two fixed parameters including `this`; a property through the mutual principle of the spike's `isEven`/`isOdd`; `partial_fixpoint` on a non-recursive body is a warning. |
| `MustFail.lean` | Shapes `partial_fixpoint` must reject, pinned with `#guard_msgs`: a `match` on the recursive call's result (a `catch`), a `match` that swallows `throw`, an `if` testing the result for `div`, and a result type with neither `CCPO` nor `Nonempty`. |

The `#guard_msgs` texts and the `#assert_uses` mechanism are those of Lean v4.34.1; re-pin
them when `lean/lean-toolchain` moves (D6, M9).
