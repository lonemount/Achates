# Review fixtures for M12-T5a: stage 1 of the automation (`achates_tv`, the covered set, the theorems)

`run.sh [--deep] [<repo root>]`; the gate runs the gate part (about 25 CPU s, one `lake build Tv` of 17 theorems);
`make deep` runs `--deep` (every shape, both twins, the fourteen gap methods, the nine mutant emitters: about 2.5 min wall
repaired, about 4 min on the branch).
Not a timed set. The property and each check are in `run.sh`'s header; the verdict is `docs/reviews/M12-T5a.md`.

- `tools/gen.py [--gate] <out>`: the document `Rv` (achates-ir/0.1, assembler): 23 shapes over the stage's constructs (int and
  long constants at both ends, `ineg`/`lneg` of them, every conversion, `i2b 128`, `i2c -1`, blocks with an unlabeled break to
  the inner and the outer block, a constant and a parameter divisor check, a throw of the user class `rv.Checked`, `in_range`
  parameters of `Z`, `S`, `C`, a thrice-assigned local, a void return; round 2: every binop operator at the int and long edges
  (`binI`, `binJ`: MIN, MAX, -1, shift counts past the width, MIN / -1 and MIN % -1 by a constant divisor check), an if inside an
  if (`ifs2`), an if inside a switch case (`swIf`), a binop inside a case body (`swArm`), keys of both signs (`swKeys`)), each as
  `rv.Ctl#<name>` (closes) and `rv.Plant#<name>` (its model carries the plants), and the `rv.Gap` methods, written once
  covered, whose theorems must close: `bin4`, `if4`, `sw4` (round 1: a binary chain, an if chain, a switch of four cases; F3,
  resolved), `keys3`, `keys7`, `chain400` (round 2: cases of three and seven keys, F4, and a line of 400 assignments, F5, both
  resolved), `fresh140`, `divs64`, `live140` (round 3's `fresh400`, `divs400`, `live150` until C2-T1zc, "Sizes" below),
  `body250`, `deep64` (round 3: 400 fresh locals, 400 divisions, 150 live
  locals across 150 reassignments, a 250-statement body the IR writer keeps inline, a 64-deep expression, the most the IR
  allows, at the end of a 185-statement inline body; F6, F7 and F8:
  on the branch at `6d3bc85f0` `fresh400`, `live150` and `divs400` reached the default heartbeats, `body250` and `deep64`
  stopped at Lean's default recursion depth in the tactic's `simp` steps; all resolved in round 4), `divJoin`, `shadowJoin`,
  `rot800` (round 4, the shapes the F6 and F7 repairs touch: a quotient live across a join, divisions in arms, in cases and
  after each join, a division repeated in one expression; a live local shadowed in an arm, in one case of a switch with an
  empty default, and after each join; 140 locals all live, reassigned in rotation across 660 statements, the most real code
  reaches by the operator's measurement of 2026-10-31; all close). `body250` is in the gate part, the others under `--deep`; the
  mutant step's document (`gen.py --mutants`) leaves these five out: their hundreds of distinct lines are not pinned.
- `patches/*.patch`: the nine emitter plants, the M3-T18 form (one deleted, one added line of one file of `frontend/emit`;
  round 2: a binop's operands swapped, a comparison's operands swapped, a switch key off by one);
  `tools/patches.py` judges them by text and pins the changed lines in `expected/changed-lines.sha256`.
  2026-11-03 (M12-T4c): `4-throw-super.patch` re-cut from the branch's `ObjectTypes.java` (a Javadoc now precedes
  `structures`): only its index line and trailing context changed; the deleted and added lines, and the pin, are as before.
- `expected/plants.tsv`: what each mutant emitter changes in the products (its exact output over `Rv`, both twins); the
  `plant` rows are what `tools/plant.py` writes into the `rv.Plant` models of the control package; a `pin-only` row is the
  mutant's text that is not planted (a fold that is invisible, a second plant on a twin another patch plants, a swapped
  `lshl`'s ill-typed operands, a line of a `rv.Gap` method). `tools/mutants.py`
  (`--deep`) compiles each patched file against the installed CLI's jars, runs the CLI with it first on the class path, and
  checks the changed lines are exactly the rows.
- `expected/verdicts.tsv`: per planted twin, `fail` with the failure line the design gives (`docs/notes/m12-t1.md` section 9:
  `achates_tv: <id>: stuck at statement <path> (<kind>), <direction>`, the stuck statement's path) or `ok`;
  `tools/judge.py` reads the build log: control theorems close with standard axioms (`#print axioms` appended by `plant.py`),
  planted theorems fail with their line (round 2: inside an if arm, `/body/0/then/0 (if)`, and a switch case,
  `/body/0/cases/0/body/0 (assign)`), gap theorems close once written, and the package builds (an ill-typed plant in
  `Funs.lean` is a failure, not a silent pass).
- `tools/covered.py`: `tv-covered.txt` holds the entry's constructs at stage 1 (F3, resolved).

Re-pinning: a plant's text changes only with the emitter's output form; regenerate the rows by `--deep`'s `mutants.py`
output (it prints the unexpected and missing rows). The changed-lines hash: `patches.py` prints the actual value.

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are
closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated
test input within the sizes real code reaches: a method of at most about 800 statements, 140 locals, 64 divisions) and names
this set: `--deep`'s 401 and 150 locals and 400 divisions, brought to 140 and 64. The set's reviewer made the change; no
comparison, rule of a result or verdict changed.

**What changed** (`tools/gen.py`, `--deep`'s document only; the gate's part is what it was): `rv.Gap#fresh400` (401 locals)
is `fresh140` (140 locals, each reading the one before and a parameter); `rv.Gap#divs400` (400 divisions) is `divs64`
(64 divisions by a parameter, each after its check); `rv.Gap#live150` (150 locals) is `live140` (140 locals live across
140 reassignments of a parameter). `chain400`, `body250`, `deep64`, `divJoin`, `shadowJoin` and `rot800` were within the
envelope and did not change.

**The purpose each keeps.** Each is a method of the covered set whose theorem must close at Lean's default limits
(`tools/judge.py`: every `rv.Gap` theorem written closes): the walk over a names list as long as real code has (F6), over
as many divisions and checks as real code has (F7). The lengths at which round 3's branch reached the default heartbeats
(401 locals, 400 divisions) lie above the envelope and are not built any more; `rot800` (140 locals, 800 statements) is
the pin at the envelope's corner. No check of the set needs a size above the envelope, so none is kept there.
