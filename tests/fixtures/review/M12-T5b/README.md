# Review fixtures for M12-T5b: stage 2 of the automation (loops, labels, outlines, calls, recursion)

`run.sh [--deep] [<repo root>]`; the gate runs the gate part (one `lake build Tv` of the gate twins); `make deep` runs
`--deep` (every shape in both twins, the gap methods, the seven mutant emitters). Not a timed set. The property and each
check are in `run.sh`'s header; the verdict is `docs/reviews/M12-T5b.md`.

- `tools/gen.py [--gate|--mutants] <out>`: the document `Rv` (achates-ir/0.1, assembler) over the stage's constructs, each
  shape as `rv.Ctl#<name>` (closes) and `rv.Plant#<name>` (its model carries the plants; its callees are its own), and the
  `rv.Gap` methods (closing tests at the sizes real code reaches: a loop body of 300 statements, eight nested loops, a loop
  with twelve exits, forty calls in a loop body, 120 live locals rotated in a loop, a cycle of thirty (ten from M12-S7's review to C2-T1n's) mutually calling
  methods). The shapes aim at a loop's join and back edge (`loopJoin`, `loopJoins2`), a state written on one path only
  (`onePath`), a break out of two loops (`brk2`), continue inside a switch (`contSw`), of an outer loop (`contOuter`), as the
  repeat itself (`contEnd`), to the middle of three loops (`nest3`), outlines (`outlineLoop`, `outlineBrk`, `outlineCont`,
  `nestedOutline`), mutual recursion (`evenP`/`oddP`, `evenL`/`oddL` through loops), direct recursion with a check (`gcdR`), a
  callee that diverges (`spin`, `nullRec`) or throws (`thrower`), a loop in a recursive method (`loopInRec`) and a recursive
  call in a loop (`recInLoop`), a nullary and a void method with a loop (`nullLoop`, `vloop`), a return inside a loop
  (`retInLoop`, `whileTrue`), two same-typed components (`tuple2`), long state (`longLoop`), a switch and a block in a loop
  (`swBrk`, `blkInLoop`), a loop in a block (`loopInBlk`), a loop after a join (`joinBefore`), two loops in sequence
  (`twoLoops`), a division in a loop (`divLoop`), calls with the result assigned (`callArgs`, `resLoop`, `resDrop`), dropped
  (`callThrowStmt`, `callVoid`), widened from B and Z (`callByte`, `callBool`), a recursive void call (`recVoid`).
- `patches/*.patch`: the seven emitter plants, the M3-T18 form (one deleted, one added line of `Translator.java`):
  a region's exit hands back a dummy for the state (1), a continue of an enclosing loop leaves by the inner loop's own exit
  (2), so does a labeled break (3), the exit tags are read shifted by one (4), a call's first two arguments are swapped (5),
  an assigned call's result is dropped (6), the loop's repeat passes its last two arguments swapped (7); `tools/patches.py`
  judges them by text and pins the changed lines in `expected/changed-lines.sha256`.
- `expected/plants.tsv`: what each mutant emitter changes in the products (its exact output over the twins document, both
  twins); the `plant` rows are what `tools/plant.py` writes into the `rv.Plant` models, each twin planted by one patch; a
  `pin-only` row is the mutant's text that is not planted (the twin is planted by another patch, or the line would not
  build). `tools/mutants.py` (`--deep`) compiles each patched file against the installed CLI's jars, runs the CLI with it
  first on the class path, and checks the changed lines are exactly the rows.
- `expected/verdicts.tsv`: per planted twin, `fail` with the failure line the design gives (`docs/notes/m12-t1.md` section
  9: `achates_tv: <id>: stuck at statement <path> (<kind>), <direction>`) or `ok`; `tools/judge.py` reads the build log:
  control theorems close with standard axioms (`#print axioms` appended by `plant.py`), planted theorems fail with their
  line, gap theorems close, and the package builds.
- `tools/goldens.py <root> main 772 1106`: PLAN 11.6, the golden change of the task as data (the header's stage, records
  turned covered, their theorem lines, nothing else; the counts). `tools/covered.py`: the covered set's stage-2 rows.


**M12-S7 (review, 2026-11-16): the cycle.** `run.sh --deep` failed on `main` (`d95cafe33`) and on `M12-S7` alike: the first
theorem of the cycle of thirty mutually calling methods (`rv.Gap#f0(I)I`) reaches Lean's default 200,000 heartbeats at `whnf`
(it closed on 2026-11-01, 11 s a theorem; the deep part had not been run since). Elaborated together, as the planted package
was, all thirty failed and the build held 11 GB. A cycle of twenty closes, each theorem in about 12 s. By the person's
repetition rule (2026-11-02: a repeated shape tests correctness at about ten; no count over real libraries shows a recursive
component of thirty) the cycle is filed at ten, and the thirty is a measurement in `docs/reviews/M12-S7.md` (O3), not a
finding. `tools/plant.py` now builds the theorems one at a time (`Elab.async false`, as M12-T5c's planter). No verdict of
`expected/verdicts.tsv` and no plant changed: the cycle has no planted twin.

**C2-T1n (review, 2026-11-27): the cycle of thirty again, built together.** Task item 5 and decision "C2-T1u", item 2: the
branch computes what a theorem needs before it, by commands over bounded parts, and a block within the validation's bound is
one part. `tools/gen.py` writes the cycle of thirty again and `tools/plant.py` no longer puts `set_option Elab.async false`
into the planted package, so its theorems build as the tool's package builds. `run.sh --deep .` exits 0 on the branch both
ways (one theorem at a time, 265 s; together, 360 s, lane S1 beside two other builds): the thirty `rv.Gap#f<k>(I)I` close with
the standard axioms. No verdict of `expected/verdicts.tsv` and no plant changed.
