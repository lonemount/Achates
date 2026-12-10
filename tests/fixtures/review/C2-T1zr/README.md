# review/C2-T1zr — the scalar walk's joins and the callee diagnostic

The reviewer's set for C2-T1zr: `lean/AchatesProof/Tv/Walk.lean` as changed for the classes J1, J2 and C of
`docs/runs/c2-t1zq.md` (`joinInputNames`, `joinContinuation`, the helper context of `forwardRegion`, the error that
`buildTyped` reports). No file here carries the fixture marker: the probes are inputs of `run.sh`, the tools are its
judges.

    bash tests/fixtures/review/C2-T1zr/run.sh [--deep] [<repo root>]      # CASES='<regex>' keeps the matching packages

**The property.** `achates_tv` closes the theorem `<fn>.tv` of a covered scalar method exactly when its model agrees with
the IR's semantics. A local that a join's proof no longer compares is one that no statement reads before it is bound
again, and the proof holds for every value of it, so a model that reads a stale value at or after a join is refused at
that join or at the read, by the forward walk and by the backward walk each on its own. A true correspondence closes
whether or not a loop or an outlined statement follows the join. A failure names the statement and the callee whose
proof stopped.

**How a case is judged.** A row of `expected/cases.tsv` is one package: compiled (ecj and javac with the fixture
builder's flags) or given as a document, then `achates extract`, `check`, `lean`, the plants of its table
(`tools/plant.py`: each old text exactly once in `Funs.lean`), `lake build Tv` through `scripts/lake.sh`, and
`tools/judge.py`: a theorem with a row in `expected/verdicts.tsv` must be refused with an `achates_tv` error that the
row's pattern matches, every other theorem of the package must close, no other error, no `sorry`. At `--deep` an
unplanted package whose theorems closed is also given to the validation check (`scripts/tv-check.sh`: `n accepted, n
validated, 0 uncovered`).

| Package | Tier | What | On the branch at round 1 |
|---|---|---|---|
| `Q` | gate (ecj), deep (javac) | **F1.** k1, k4: after the join a loop binds the rebound local on every path to its exit, and the method reads it after the loop. k2 (no loop block before the join), k3 (bound on some paths only), k5 (a `while`) are controls | FAIL: k1, k4 `join local "b" differs` |
| `ReturnInLoop` | gate | **F1.** `probes/ReturnInLoop.ir.json`: a valid document whose last statement is a loop that returns from inside (the structurer never writes it; `achates check` accepts it) | FAIL |
| `D-planted`, `D` | gate (planted, ecj), deep | **F2.** A model wrong in a first helper join, before the jump to the second: d1 a recursive method, d4 a loop block inside one, d2 a loop block of a plain method, d3 unplanted. The refusal must name the statement that stopped the walk | FAIL: d1 `tv.helper.scope.mismatch`, d4 `/body/4 (loop) / tv.helper.scope.mismatch` |
| `O`, `O-planted` | deep | **F3.** An `outlined` statement after the join (thirty-two nested ifs, the fewest the structurer outlines): o1 J1's shape, o3 J2's, o2 a control, o4 the outline's body reading the rebound local; planted, o4's model reads the stale value | FAIL: o1 `join local "b" differs`, o3 `join local "a" differs` |
| `S`, `S-planted` | deep | the stale-value plants and their controls: read after the join past a later loop (s1), inside it (s2), after its `continue` (s3), after its `break` (s4), at a recursive method's helper join (s5), of a `long` (s6), after the diagnosis's backward loop shape (s7), by a call's argument (s8), by a divisor check (s9), at a loop block's helper join (s10), of a local the join dropped (s11), of the entry's value where the loop's result is read (s12; its control is F1's shape); s13 unplanted. Also the backward walk alone on both (`tools/backward.py`) | planted PASS, 12 refused, forward and backward alone; control FAIL on s12 (F1) |
| `N` | deep | varied honest shapes: nested loops with joins, a switch's join, a labeled block, joins in a row, a join that leaves a loop, a divisor check in the later loop; n12 is F1's shape through a nested loop | FAIL on n12 (F1) |
| `P`, `R`, `T` | deep | honest probes: joins before loops (a `long`, a `continue`, a `break`, nested loops with `continue outer`), helper joins of recursive methods (a loop, a call, a division, a call cycle), last loops with returns | PASS |
| `C`, `C-planted` | deep | the callee diagnostic: `f`'s model wrong; the callers that call `f` and the recursive `pa` in either order, recursive or not, report `f` | PASS |
| `diag-*` | deep | the eleven cases and controls of `docs/runs/c2-t1zq/cases`, which all close now | PASS |
| `X`, `X-planted` | deep | **Round 2.** F1's and F3's repairs together: an `outlined` statement inside the loop that follows the join (x1; x2 with a `continue` of the loop inside the nest); planted, x1's model reads the entry's `b` where the method reads the loop's | PASS at round 2 (the base refuses x1 and x2 with J1's error) |
| `U`, `W` | deep | **Round 2.** Honest joins inside loop bodies, where the continuation reaches a back edge (`joinContinuation` gives every lexical name there): a per-iteration local dead at a second join, J1's shape one loop down, joins that leave an inner loop toward the outer back edge (by `break`, by `continue outer`), a division's check after the join, recursive methods with joins around their own call | PASS at round 2 (the base closes them too: the emitter makes every join of a loop function a helper) |

`repair/Walk.patch` is the repair of F1, F2 and F3 as round 1 gives it, word for word; `run.sh` does not apply it.
Round 2 found the branch's text equal to it for F1 and F3; for F2 the branch tags the missing record only (a recorded
scope that disagrees keeps the forward walk's message), which refuses the same proofs.

`probes/V.java` is no case of `run.sh`: round 2's observation O7, a stop of another class (`tv.helper.order.unprepared`,
under javac, on the base walk and on the branch alike), kept with its commands in the file's head.

A plant that no longer applies (`FAIL plant of <method> does not apply`) means the emitter's text moved: cut the plant
again from the new `Funs.lean`, keeping what it plants.
