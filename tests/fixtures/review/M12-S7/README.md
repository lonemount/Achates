# Review fixtures for M12-S7: the IR semantics' environment is updated in place

Review: `docs/reviews/M12-S7.md` (round 1, approved). The change: `Sem.St.bind` (`lean/AchatesExec/Sem/State.lean`) no longer
puts a new binding in front of the environment at every assignment; `Sem.setLocal` replaces the name's first binding, or adds
the name when it has none. The proof walks (`lean/AchatesProof/Tv/Walk.lean`, `ReferenceWalk.lean`) generalize the environment
under its `Sim` witness after eight local updates.

**The property.** The semantics runs every row of every fixture's sem-diff to its value inside the harness's per-row timeout,
with the same meaning as before (values, exceptions, refusals, divergence); it stays the reference of the `tv` theorems, and
every `tv` theorem closes at the default heartbeats.

`run.sh [--deep] [<repo root>]`; the gate runs the part without `--deep` (about 35 s). No check has a wall-clock limit, so the
set is not a timed one.

| File | What it is |
|---|---|
| `probes/KtLoopEdges.kt` | probe (a fixture header without the marker line; kotlinc, 23 methods, ACCEPT, `diff+monitor`): unsigned loops and their signed twins. A range of length 0, 1 and the whole 16-bit type (65536 passes; the selector `k` keeps those rows a small part of a deep run), the 8-bit twins over every pair of edge values, a bound that is the type's last value (`UInt.MAX_VALUE`, `Int.MAX_VALUE`, `0u`, `Int.MIN_VALUE`), a nested loop with a labelled `continue` and `break`, a lifted call per pass, an `ArithmeticException` part way, an array store that throws part way, and a loop whose two locals come after twenty others. |
| `probes/LoopEdges.java` | probe (the same form; javac and ecj, 15 methods, ACCEPT, `diff+monitor`): the same in Java (`char` is the JVM's unsigned 16-bit type), a counter that overflows at the loop's bound, a loop that ends only by a `break` at 65535, two locals exchanged through a third, a `while (true)` left by `return`. |
| `tools/SetLocal.lean` | LAW: `lookup (setLocal n v ls) k = lookup ((n, v) :: ls) k` for every raw environment (hidden duplicates included), proved here on its own; the statements of the task's `Sem.lookup_setLocal` and `Sem.lookup_bind`; an assignment adds at most one binding, none for a bound name; `#print axioms`. |
| `tools/reads.py` | READS: `lean/AchatesExec` reads a state's `locals` through `lookup` alone (with LAW, that is why the meaning is kept). A text check: a line of another shape fails so that it is read against the law. It does not see a state taken apart by a pattern. |
| `tools/Rows.lean`, `tools/Twin.java` | ROWS: hand-written IR through `Sem.exec` (a counted loop of 0, 1, 2, 300 and 4096 passes, a lifted call per pass, two loops with labels, a store per pass, a raw state with a hidden second binding, a load of an unassigned name); the values equal the JVM's on the same statements, and after every run each name is bound once. Against `main`'s `St.bind` the first loop with a pass fails the length row (`["c", "c", "hi", "s", "s", "t"]`). |
| `tools/gen.py`, `tools/plant.py`, `tools/judge.py` | WALK: a document (achates-ir/0.1, assembler) of constructs behind the walks' generalization step, each as a control `rv.Ctl` and a twin `rv.Plant` whose model gets the constant 778 for the document's 777; every control theorem closes with standard axioms, every planted one fails with the tactic's failure line. Gate part 8 + 8 theorems, `--deep` 32 + 32. |

The two probes are not fixtures of the suite. A marked file needs its goldens and its evidence result recorded under
`tests/fixtures/expected/` (review/M3-T6's set fails the gate for an active fixture without a result), and those are not the
reviewer's to write; nothing was found, so nothing needs a place in the suite. `run.sh --deep` gives each probe the marker in
a scratch root (this checkout's `lean/`, `scripts/`, `bin/`, `frontend/` and `versions.toml` by links) and runs the product
on it: `fixtures build`, `diff --sem --profile deep` (53 methods, 208,869 rows at the review, no mismatch; with the default
row timeout of 2000 ms, at the review, no timeout either; the set gives the timeout room so that it judges values only), and
the three packages' theorems (23, 15 and 15, all covered, all closing). `achates evidence` on the marked copies: 53 of 53 pass.

What was tried and did not break the change is in the review file.

## C2-T1n (reviewer, 2026-11-27): the directional lines

A method with reference parameters now has its two simulations checked by two lines `achates_tv_reference_direction … <id> <function> <direction>`
above its theorem (C2-T1n: decision "C2-T1m", item 1 (a), what a theorem needs is computed before it by the library's commands). A
planted model stops there as well as at its theorem: `stuck at statement <path> (<kind>), <direction>`, with no method id.
`tools/judge.py` (step 4, WALK) called each such line "an error that is no failure line" (2 in the gate's part, 16 under `--deep`: two a planted method with reference parameters):
an old expectation, not a fault of the branch. As in `review/M12-T5c`, the judge now accepts such an error only for a planted
method, only in the command's own direction and only at the statement at which the method's one theorem error stops; a
directional stop of a control fails, and any other error outside a theorem is still "no failure line". `tools/plant.py` lifts
Lean's cap on reported errors in the planted package's own `lakefile.toml` (`-DmaxErrors=0`), so that three errors a plant
cannot end the file before its last theorem; no option of a proof changes.
