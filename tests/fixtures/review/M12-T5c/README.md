# Review fixtures for M12-T5c: stage 3 of the automation (arrays, objects, fields, calls, written parameters)

`run.sh [--deep] [<repo root>]`; the gate runs the gate part (one `lake build Tv` of 21 theorems, about 30 CPU-s); `make deep`
runs `--deep` (every shape in both twins, the gap methods, the twelve mutant emitters; about 600 CPU-s). Not a timed set. The
property and each check are in `run.sh`'s header; the verdict is `docs/reviews/M12-T5c.md`.

- `tools/gen.py [--gate|--mutants] <out>`: the document `Rv` (achates-ir/0.1, assembler) over the stage's constructs, each
  shape as `rv.Ctl#<name>` (closes) and `rv.Plant#<name>` (its model carries the plants; its callees and classes are its own:
  `rv.PlantBox`, ...), and the `rv.Gap` methods (twelve stores per loop pass, a class of twelve fields written by its
  constructor and read back, a chain of eight calls each writing an array parameter and passing it on). The shapes aim at: a
  read loop (`sumArr`); one, two same-typed and two differently-typed written parameters and their callers (`storeArr`,
  `storeTwo`/`callTwo`, `storeMixed`/`callMixed`); a fresh array filled and returned (`fresh`); a written parameter beside a
  returned fresh array (`mkArr`/`callMk`); a two-dimensional allocation and a store through its row (`multi`); an array and
  its element array as a written parameter (`rowFill`/`callRow`); a store through one row and a read through another, which a
  shared row would make meet (`rowStoreRead`); a store into one parameter and a read of the other, `disjoint` on both sides
  (`aliasStore`, `lenArg`); three checks whose order decides the exception (`checks`, `checksOrder`); a store on a path a throw
  leaves (`storeThrow`); null comparisons (`nullLocal`, `notNull`); a written parameter in a loop and through a recursion
  (`storeLoop`, `recFill`/`callRec`); field reads and writes (`getX`, `setXY`, `callSet`), the same field name in another
  class (`sameName`); constructors with two stores, a dependent store, an early store before `this(1, 2)` (`rv.Box#<init>`
  three times, `mkBox`, `mkBox1`, `mkBox0`, `callMkBox`); an object with an array field moved in by its constructor and
  written through the field path (`rv.Holder`, `holderSet`, `mkHolder`); a value class read, the Val shape `k(a, b)` calling
  `g(b)` (`valRead`, `valPair`), a value beside a written owned object (`valBeside`), its constructor (`mkVal`); classes for
  the binder-order and stale-receiver plants (`rv.Ord`, `rv.Cell`); and what must stay uncovered: two rows of one array
  passed to one call (`twoRows`, call.overlap) and its caller (`callOverlap`), beside one array passed twice (`overlap`, the
  checker's ALIAS_ARGS).
- `patches/*.patch`: the twelve emitter plants, the M3-T18 form (one deleted, one added line of `Translator.java`, or of
  `ObjectTypes.java` for 12): a write-back hands back the argument's entry value (1), the write-backs are bound to the written
  parameters in reverse order (2), a store into `x` writes `y` (3), a read of `x` reads `y` (4), an element store writes the
  next element (5), a bounds check is written as a null check (6), a bounds check is hoisted above the statements before it
  (7), a new array has one element more (8), a multidimensional allocation takes its last count first (9), a call's result and
  write-backs are bound in reverse order (10), a constructor returns its entry receiver (11), a class's binders are written in
  reverse record order (12); `tools/patches.py` judges them by text and pins the changed lines in `expected/changed-lines.sha256`.
- `expected/plants.tsv`: what each mutant emitter changes in the products (its exact output over the twins document, both
  twins), derived by `tools/mutants.py --derive`: a block (a Funs function, a Types class, a Tv record) that keeps its length
  is compared line by line, so a moved line (7) is a chain of replacements `tools/plant.py` applies in one pass. The `plant`
  rows are what `plant.py` writes into the `rv.Plant` models and classes, each twin planted by one patch: 1 plants `callRow`,
  `callSet`, `callRec`, `mkHolder`, `mkBox`, `valBeside`; 2 `callTwo`; 3 `setXY`, `rv.PlantBox#<init>(II)V`, `(I)V`; 4
  `sameName`, `getX`, `callMkBox`; 5 `storeArr`, `storeThrow`, `aliasStore`, `rowStoreRead`, `storeLoop`; 6 `checks`; 7
  `checksOrder`; 8 `fresh`, `rv.PlantHolder#<init>`, `mkArr`; 9 `multi`; 10 `callMk`; 11 `rv.PlantVal#<init>`,
  `rv.PlantCell#<init>`, `rv.PlantBox#<init>()V`; 12 the class `rv.PlantOrd`. A `pin-only` row is the mutant's text that is not
  planted (the control twin, a twin planted by another patch, or a line that would not type: the swap of two differently-typed
  write-backs). `tools/mutants.py` (`--deep`) applies each patch by `git apply`, compiles the file against the installed CLI's
  jars, runs the CLI with it first on the class path, and checks the changed lines are exactly the rows.
- `expected/verdicts.tsv`: per planted twin, `fail` with the failure line the design gives (`docs/notes/m12-t1.md` section 9:
  `achates_tv: <id>: stuck at statement <path> (<kind>), <direction>`, at the planted statement; or the first conjunct's
  `reference signature metadata mismatch` for the reversed binders) or `ok`; `tools/judge.py` reads the build log: control and
  gap theorems close with standard axioms (`#print axioms` appended by `plant.py`), planted theorems fail with their line, and
  the package builds. A caller of a planted callee (`mkBox1`, `mkCell`, `mkVal`, `mkBox0`, and `rv.PlantBox#<init>()V` at its
  `this(1, 2)`) is stuck at the call. `rv.Plant#mkOrd` closes under the reversed binders of `rv.PlantOrd`: its signature names
  no class, so the mismatch is the constructor's.
- `tools/goldens.py <root> main 1558 4933`: PLAN 11.6, the golden change of the task as data (the header's stage, records
  turned covered with only stage 1 to 3 kinds, their theorem lines, nothing else; the counts). `tools/covered.py`: the covered
  set's stage-3 rows at 3 (stages 1, 2 and 4 at theirs since M12-T5d), and no `call.overlap` or `call.external` row.

**M12-S7 (review, 2026-11-16): the uncovered records' order.** `run.sh` compared the uncovered ids of `pkg/Tv.lean` as one
string in document order (caller first: `callOverlap` sorts before `twoRows`). Since `83cdcb7ef` (M12-T5d, 2026-11-07) the
emitter writes the records callees before callers (plan/M12-tasks.md, M12-T4 item 2; `TvEmitter.proofOrder`), so with `--deep`
the comparison failed on `main` and on every branch since, at the same four ids. `tools/uncovered.py <root> <Rv.ir.json>
<pkg/Tv.lean> [<uncovered id> ...]` now judges what the comparison was filed for and more: which records are uncovered (the
same four ids, as a set), why (a record is uncovered exactly when a kind of its own is outside `tv-covered.txt`, and that kind
is `call.overlap` alone, or when it calls an uncovered method of the document), and the order of all 108 records, not only
of the four (a callee's record before its caller's; a recursive component adjacent and in document order). No case is weaker:
the four ids, their reasons and their relative places are all still decided, and the judge refuses four doctored record lists
(the old caller-first order, `call.overlap` taken from a callee, a covered record marked uncovered, a caller of an uncovered
method marked covered).

## C2-T1n (reviewer, 2026-11-27): the directional lines

A method with reference parameters now has its two simulations checked by two lines `achates_tv_reference_direction … <id> <function> <direction>`
above its theorem (C2-T1n: decision "C2-T1m", item 1 (a), what a theorem needs is computed before it by the library's commands). A
planted model stops there as well as at its theorem: `stuck at statement <path> (<kind>), <direction>`, with no method id.
`tools/judge.py` called each such line "an error that is no failure line" (20 in the gate's part, 64 under `--deep`): an old
expectation of where a plant may stop, not a fault of the branch. The judge now reads such an error by its line: the command's
method and direction, and the statement of the message. It is accepted only for a planted method pinned `fail`, only in the
command's own direction, and only at the statement at which the method's theorem stops; the theorem's pinned failure line of
`expected/verdicts.tsv` is required as before (no verdict changed), and a directional stop of a control or of a method pinned to
close fails. Any other error at a preparation line is still "no failure line". Five doctored logs were tried against it (the
statement moved, the other direction, a control's line, another command's line, the theorem's own line removed): each is refused.

Three errors a plant reach the number Lean reports by default (100, `maxErrors`; 97 under `--deep` here), after which it stops
reading the file and the later theorems have no result. `tools/plant.py` lifts that cap in the planted package's own
`lakefile.toml` (`moreLeanArgs = ["-DmaxErrors=0"]`; the report reads the option from the command line, not from the file or
`leanOptions`). No option of a proof changes.
