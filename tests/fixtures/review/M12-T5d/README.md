# Review fixtures for M12-T5d: stage 4 of the automation (constants, JDK rows, dispatch by hierarchy, flags, markers, closed trees)

`run.sh [--deep] [<repo root>]`; the gate runs the gate part (one `lake build Tv` of the GATE subset of tools/gen.py); `make deep`
runs `--deep` (every shape in both twins and the fourteen mutant emitters). Not a timed set. The property and each check are in
`run.sh`'s header; the verdict is `docs/reviews/M12-T5d.md`.

- `tools/gen.py [--gate] <out>`: the document `Rv` (achates-ir/0.1, compiler kotlinc: V-FLAG-1 admits the flags only in an
  entirely kotlinc document) over the stage's constructs, each shape as `rv.Ctl#<name>` (closes) and `rv.Plant#<name>` (its model
  carries the plants; its callees, classes and constants are its own: `rv.PlantS`, `rv.PlantK.T`, ...). The shapes aim at: static
  places of every scalar kind and of tables (`rdK`, `rdN`, `rdB`, `rdT`, `rdM`); the Slot shape of design F23, `k()` reading `T[1]`
  after `g()` with a callee that only reads and `kw()` after a callee that writes its parameter; a slot-rooted scalar array passed to
  a reader (`passT`) and beside a parameter it may alias on both sides of the word (`passBoth`); the overlap shapes that must stay
  uncovered, two slot-rooted arguments (`twoSlots`, `twoLoads`: one slot loaded twice), a slot with reference elements (`slotRef`)
  and their caller (`callOverlap`), beside the checker's own refusal of a callee that reads a table (`slotReader`, ALIAS_ARGS);
  the JDK rows at their boundaries (`absI`, `absL`, `minMax`, `bits`, `bitsL`, `rotR`, `rotL`), the unsigned rows (`divU`, `remU`,
  `ltU`, `uMax`, `toUL`, `divUL`, `remUL`, `cmpUL`, `uintCtor`, `ulongCtor`, `uintCmp`, `ulongCmp`, `kCmp`), fill, copyOf and
  arraycopy through a lifted callee and direct, with a byte array and equal paths (`fillDirect`, `fillB7`, `fillL`/`callFillL`,
  `callCopy`, `copyB`, `cp`/`callCp`, `shift`/`callShift`); `cha` calls on a parameter and on a fresh object of a leaf class with
  two instance methods (`rv.Base`, `areaOf`, `areaNew`); a nullable parameter, return and field with their null paths (`nullOr`,
  `nullRet`/`callNullRet`, `rv.NHold`, `getLen`, `mkHold`); unsigned parameters, returns and fields at both widths (`ubToInt`,
  `usToInt`, `uHalf`, `rv.UBox`, `getU`, `getB`, `mkUBox`); marker helpers that are scalar, that write their array parameter, that
  read a static and that only read a reference, each with its caller (`mask$default`/`useMask`, `fill$default`/`fillUse`,
  `rdK$default`/`useRdK`, `len$default`/`useLen`); a closed tree of two variants with the exhaustive chain on a non-null subject
  (`tag`, its default arm dead) and on a nullable one reached by null (`tagN`, `tagNull`), lone tests (`isA`, `isB`) and the
  variants injected (`mkA`, `mkB`).
- `patches/*.patch`: the fourteen emitter plants, the M3-T18 form (one deleted, one added line of `Translator.java`,
  `ConstantEmitter.java`, `ObjectTypes.java` or `TvEmitter.java`): the mask 255 written 127 (1: `ubToInt`, `getB`, and
  `mask$default`'s body, which fails its caller `useMask` and `mkUBox` at their calls), an unsigned shift written signed (2:
  `uHalf`), the exhaustive chain's default arm throwing IllegalStateException (3: `tagN` fails on the null subject; `tag` closes,
  its arm is dead under `check.nonnull`), a negative constant's sign dropped (4: `rdN`, `rdB`), an array constant's rows swapped
  (5: `rdM`), the unsigned division rows calling the remainder rows (6: `divU`, `divUL`), a JDK row's arguments reversed (7:
  `rotR`, `cmpUL`, `kCmp`, `remU`, `remUL`, `uintCmp`, `ulongCmp`; `minMax` closes, min and max are symmetric; the rows of mixed
  types would not type and are pin-only), compareUnsigned written as the signed compare (8: `ltU`, `uMax`, a row that holds for
  most inputs), a cha call of area() running perim() (9: `areaOf`, `areaNew`), a tree's test leaving the last variant out (10:
  `isB`), a test's arms swapped (11: `isA`), a null comparison with the other operator (12: `nullOr`, `callNullRet`, `getLen`, and
  `mkHold` at its call), an injection tagging the next variant (13: its lines do not type, the payload's type is the variant's;
  pin-only, `mkA` and `mkB` close), a marker helper's row dropping its written positions (14: `fillUse`). Each applies strictly
  outside any repository; the changed lines hash to `expected/changed-lines.sha256` (`tools/patches.py`).
- `expected/plants.tsv`: the lines each patch changes in the products (`tools/mutants.py --derive`), marked `plant` or `pin-only`;
  the three rows without a patch are the Lean plants: a marker helper's id in both tables (`lean-1`: `useLen` fails), a row word
  the call's input cannot meet (`lean-2`: `(.inRange 0)` on `rdK$default`'s int, which `Sem.read` reads as False for an `I`
  parameter, `useRdK` fails; `(.nonnull 0)` on a scalar holds, its reach is empty, and does not test this), and a theorem whose words drop
  `.extractedConstants` (`tv-1`: `rdT` fails). `tools/plant.py` applies them to the control package; `tools/judge.py` reads the
  build log against `expected/verdicts.tsv`.
- `tools/covered.py`, `tools/goldens.py` (PLAN 11.6, against `main`), `tools/refused.py` (the entry's refusals: the marker
  declaration omitted, a variant outside the list, a listed class not below the root, an external row, a flag outside kotlinc).

- `tools/helpers.py <pkg> <id>...` (round 2's repair; decision "M12-T5d, marker helpers" items 10 to 19): `Tv.lean` has no record or
  theorem of a marker method and exactly one line `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>` per eligible marker method of the
  document (the ids `run.sh` names per part: eight in `--deep`, two in the gate part), `<f>` its `Funs.lean` function, each after the
  theorem or line of every function its Funs block calls and before the theorem of every function that calls it; no other such line.

**Round 1 (2026-11-08, `status: rejected, round 1`)**: F1, a theorem's cost grows with the document and the callers and constructors
of the 164-method `--deep` document exceed Lean's default heartbeats, so the deep part is red until the repair; the gate part (31
methods, 15 theorems, about 38 CPU-s alone) passes. The duplicate-id plant (`lean-1`) is judged alone (`tools/alone.py`, deep):
a duplicate id refuses every reference call of a package. `tools/refused.py` runs in the deep part (JVM cost). See `docs/reviews/M12-T5d.md`.

**Round 2 (2026-11-09, `status: rejected, round 2`)**: F1's repair holds at the set's 170-method document (both parts pass, the
170-method package also closes as written, with Lean's default parallel elaboration) and two findings on what it left: F2, a caller's
cost grows by about 2 s per distinct marker helper it calls (a helper has no theorem to pay for its own certificate, and its marker
parameter sends a scalar helper down the relational walk), so a caller of ten distinct helpers fails at the default heartbeats
(`tools/markers.py`, deep step 7, red until the repair); F3, a theorem's cost still grows with the document through the position
of its record and its callees' records in `Ir.doc.methods` (the selection equation's proof chains one step per skipped record,
each carrying the remaining records): with 300 trivial methods sorted before the used records (470 methods) `areaNew` fails at the
default heartbeats, with the same 300 sorted after them every theorem closes (`tools/pad.py`, `tools/mini.py`, deep step 8, red
until the repair). See `docs/reviews/M12-T5d.md`.

**Pins brought to round 2's repair (reviewer, 2026-11-09; not a verdict)**: the builder's F2 part 1 (a marker parameter is not a
reference: a scalar helper is walked inside its caller) and part 2 (the architect's amendment, items 10 to 19: one `achates_tv_helper`
line per eligible marker method, the certificate built once at its line) changed what three checks read. `run.sh`'s `$default` grep
(no marker method text at all) became `tools/helpers.py` (above). `tools/judge.py` attributes `achates_tv_helper: <id>: ...` errors
to the helper and judges every command: `rv.Ctl` commands raise no error; `rv.Plant#fill$default`'s is pinned to fail at its
certificate (`reference callee ...: stuck at statement /body/3 (return)`, its written position dropped by patch 14; `fillUse` still
fails at its call `/body/0 (call)`); the scalar helpers' commands add nothing. `expected/verdicts.tsv`: `useMask` now fails at
`mask$default`'s planted return, which the failure line reports as `/body/0 (return)` under the caller's id (before: the caller's
`/body/0 (assign)`); the four `rv.Plant` helper rows. `tools/markers.py` requires the twenty helper lines (naming `rv.M.«h…$default»`,
each before its callers' theorems) and that every command raises no error. `tools/alone.py` keeps `len$default`'s line with
`useLen`'s theorem and pins the command's refusal of an id in both tables beside the caller's failure. No probe was dropped and every
plant still fails at its planted statement.

**Round 3 (2026-11-10, `status: rejected (three rounds)`)**: round 2's repairs hold (F2: steps 7 and the helper lines; F3: step 8;
both parts passed at `9bc30e9ca` before the steps below were added). Two findings of F1's kind on what no earlier padding
varied, both `--deep`, red until their repairs:
- `tools/padr.py <repo root> <Rv.ir.json> <out> <n> <prefix> [both|call|read]` (step 9, F4): `pad.py` with padding real code has,
  methods that call `rv.Ctl#rdK` and read `rv.CtlK.K`, so each has a non-empty row in the document's call index and read index
  (`pad.py`'s rows are empty and are dropped once for the document). At 470 methods `rdK`, `rdT`, `absI`, `areaNew` and `k` must
  close in one sequential build; today `areaNew` exceeds the default heartbeats from 270 methods on, wherever the padding sorts.
  The repair, word for word and checked on a copy of the library, is `docs/reviews/M12-T5d-f4-repair.patch`.
- `tools/padc.py <repo root> <Rv.ir.json> <out> <n>` (step 10, F5): the set's document plus n classes that no used method names
  (each named by one trivial method, V-CLS-2). At 313 classes (n = 300) the same five must close; today `areaNew` exceeds the
  heartbeats from 113 classes on (with F4's patch alone 113 classes close and 313 do not).
- `tools/rec.py <repo root> <out>` (step 11, passes): marker helpers in a recursive component with their own method (`down` and
  `down$default`, scalar; `wr` and `wr$default`, writing the array parameter), a caller of each outside the component: both helper
  lines, four theorems with the standard axioms; with each helper's default value planted, the four theorems fail at their lines
  and the relational helper's command fails at its line.

**Round 4 (2026-11-11, `status: approved`)**: F4's patch is on the branch word for word and F5's class module (`ClassFacts.lean`)
holds at the sizes real documents reach; steps 9 and 10 pass. Two deep steps added, both passing:
- `tools/padv.py <repo root> <Rv.ir.json> <out> <groups> [struct|value|one]` (step 12): `padc.py`'s classes have no final field, so
  its documents hold no value candidate and the document-wide value checks take their short path. `padv.py` pads with what real
  documents have: closed trees with a nested node, value classes (one with a value-class field), a class with a subclass, a
  self-typed holder (`struct`), final classes of a final int field (`value`), or a single value candidate (`one`). Pinned: the
  twenty class theorems in step 10's document; those and the first group's eight readers at two groups (35 classes); `mkHold`
  (the theorem that reads the document's value layout) with 66 value classes among 79 and with one candidate among 112. Beyond
  (a measurement, not pinned; the verdict's O18): `mkHold` exceeds the default heartbeats with 99 value classes among 112, with one
  candidate among 321, and at 28 structured groups (321 classes); real documents measured have at most 24 classes.
- `tools/names.py <repo root> <Rv.ir.json> <out>` (step 13): `rv.Pre`, `rv.Pre$X`, `rv.PreX` and `rv.Preé`; the three ASCII-named
  readers close, the fourth is the checker's refusal and its record stays in the class list; with field a read for b in two
  models those two fail at `/body/1 (assign)` and the third closes.
- `tools/realdocs.py <repo root> <out> <jar>...` (no check of `run.sh`): the count behind the size rule, per library jar the
  documents of 25 accepted methods with their closure (docs/scan.md section 8) and the largest class set among them.

**M12-S7 (review, 2026-11-16): the deep part's sizes and one failure line.** `run.sh --deep` failed on `main` (`d95cafe33`) and
on `M12-S7` alike, at seven checks; none is of M12-S7's change (each was rebuilt against `main`'s library with the same result).

- *The dropped word.* `tv-1` takes `.extractedConstants` from `rdT`'s theorem line. Since `0a7e13cdd` (M12-T7a, "require complete
  words") the theorem's first conjunct compares the words with the document's, so the planted theorem is refused there, before
  the walk asks for the word: `reference signature metadata mismatch` where `expected/verdicts.tsv` had `missing manifest word
  Sem.Word.extractedConstants`. The plant is refused as before, one step earlier; the row is re-pinned to the new line.
- *The sizes.* Steps 8, 9, 10 and 12 judged documents of 470 methods, 313 classes, 66 value classes among 79 and one value
  candidate among 112. Since M12-T7a's commits of 2026-11-11 and 12 (`0a7e13cdd` to `01ef491e1`, the totality certificates; the only
  changes to `lean/AchatesProof/Tv` between the two dates, not bisected) the first theorem of such a build reaches the default 200,000
  heartbeats at `whnf` (the theorems after it close, O19's effect). Measured at the review, theorems closing of those built:
  padding of 30 methods (200 methods) 4 of 4 and 5 of 5, of 100 (270 methods) 3 of 4 and 4 of 5, of 300 none; 30 classes (200
  methods, 43 classes) 20 of 20, 60 classes (230 methods, 73 classes) 19 of 20, 300 classes none; `mkHold` with 11 and 22 value
  classes (181 and 192 methods) closes, with 33, 44, 55 and 66 it does not; with one value candidate among 68 classes (225
  methods) it closes, among 90 and 112 it does not. The largest recorded document (`tests/fixtures/expected/ir`, 2,193 documents)
  has 68 methods and 75 classes; a real chunk at most 34 methods and 24 classes (`tools/realdocs.py`, 2026-11-11). The steps now
  run at 200 methods (three times the largest recorded document), 43 classes, 22 value classes among 35 and one candidate among
  68; what lies beyond is a measurement (the person's size rule of 2026-10-31), recorded in `docs/reviews/M12-S7.md`, O4. No
  theorem's verdict changed: every theorem these steps name must still close with the standard axioms.

## C2-T1n (reviewer, 2026-11-27): pins and tools brought to the branch's `Tv.lean`

Each was an old expectation of the form of `Tv.lean` or of `TvEmitter.java`'s lines; no finding.
- **Patch 14** (`14-helper-write-dropped`): `TvEmitter.helpers` collects its rows before it writes them, so the planted line
  is `rows.add(row(m, helper.writes(), helper.assumes()));` and the mutant `rows.add(row(m, List.of(), helper.assumes()));`.
  Re-cut; the same mutation, the same two rows of `expected/plants.tsv`. `expected/changed-lines.sha256` re-pinned (the other
  thirteen patches' lines are unchanged: the old digest is reproduced with the old patch 14).
- **`tools/judge.py`**: the directional lines. A method with reference parameters now has its two simulations checked by two lines `achates_tv_reference_direction … <id> <function> <direction>`
above its theorem (C2-T1n: decision "C2-T1m", item 1 (a), what a theorem needs is computed before it by the library's commands). A
planted model stops there as well as at its theorem: `stuck at statement <path> (<kind>), <direction>`, with no method id.
  Accepted only for a planted method pinned `fail`, in the command's own direction, at the statement at which its theorem stops;
  the pinned failure lines of `expected/verdicts.tsv` are required as before, and none changed.
- **`tools/plant.py`, `tools/alone.py`**: Lean's cap on reported errors (100) is lifted in the scratch package's own
  `lakefile.toml` (`-DmaxErrors=0`). Under `--deep` the planted package raised more than 100 errors (three a plant), Lean stopped
  reading the file, and 76 controls had no `#print axioms` line.
- **`tools/alone.py`** (step 6): the id in both tables is now refused where the tables are prepared: the visit of `Ir.helpers`
  stops with `tv.metadata.repeated_part`, once, at its own line (pinned); the helper's command (`achates_tv_helper: <id>:
  tv.metadata.unprepared`) and the caller's theorem still fail, as the step requires.
- **`tools/rec.py`** (step 11): helper lines are counted by the command's whole name (`achates_tv_helper_scope` and
  `achates_tv_helper_order_*` are preparation lines), and a failing method's directional line is its method's.
- `tools/mini.py` is unchanged: it keeps what stands above the first record and the named records. The directional lines of a
  kept record that is not the first are not kept, and its theorem closes without them (the tactic checks the two simulations
  itself). The steps that use it (8, 9, 10, 12, 13) pass as before.

## C2-T1n (review, 2026-11-27): steps 8, 9, 10 and 12 at the filed sizes again

Task item 5 and decision "C2-T1m", item 1 (e): the sizes M12-S7's review cut are restored. Step 8 pads to 470 methods, step 9
the same with call and read rows, step 10 adds 300 classes (470 methods, 313 classes), step 12 builds the twenty class
theorems in step 10's document, `mkHold` among 66 value classes of 79 and beside one value candidate among 112 classes. On the
branch every theorem these steps name closes with the standard axioms (the run's lines are in the review file). No verdict
and no pin changed; the sizes are documents' (methods, classes), which decision "C2-T1zb" leaves as they are.

