# Reviewer fixtures for M12-T4

The IR term writer (`frontend/ir`: `IrLeanWriter`, `IrWriter`'s projection, the order of initialization of `Ir.Type`),
the emitter's `Ir.lean`, `Tv.lean` and `Main --sem` (`frontend/emit`), the receiver adapter of `lean/AchatesExec/Sem/Exec.lean`,
and the goldens, against `docs/notes/m12-t1.md` sections 1, 7 to 9 (as M12-T1's step 0 approved it, round 10),
`docs/ir-spec.md` section 9, `docs/ownership.md` section 8 and `plan/M12-tasks.md`, M12-T4. The review is
`docs/reviews/M12-T4.md`.

**The property.** For every document that `achates lean` accepts: `Ir.lean` elaborates to a term whose `Sem.Ir.canonical` is
the IR file's projection (the canonical bytes with `compiler`, `line` and `at` deleted); `Ir.sha256` is the digest the
manifest's `ir_sha256` names; `Ir.entries` holds the accepted entries in manifest order with their written positions and
words over the ordinary parameters; since M12-T5d `Ir.helpers` holds, exactly when S* has a marker method, one row per such
method with its written positions and the words assumptions.md section 4 gives it (decision "M12-T5d, marker helpers");
`Tv.lean` records each accepted method, and no marker method, with its construct kinds and, since M12-T5a, its theorem
when it is eligible (every kind in the covered set, every lifted callee eligible, a marker callee eligible with no record;
since C2-T1n a method with a function in a block above the validation's bound has the kind `call.component`, outside the set);
`Main --sem run` serves the lines the model serves; and the package builds at a cost that grows with a method as `Funs`'s
does. The IR's classes initialize whole whatever class the JVM initializes first (M8-T5t).

`run.sh [<repo root>]` runs the checks below; exit 0 when all pass. Not a timed set. On `6b3ed9bb2` it takes about 37 s
wall and 56 CPU-s (F3's failing shape is most of it; after its repair about 45 CPU-s).

| Check | Files | On the branch |
|---|---|---|
| INIT | `tools/InitOrder.java` | ok: 90 orders (first and second class initialized, fresh loader each); fails on `main`'s `Ir.java` (10 orders: `Ir$Prim` or `IrReader` first leaves `Type.Z` null) |
| GOLDENS | `tools/goldens4.py` (with `tools/bound4.py`) | ok: 2,184 packages (5 with `Ir.helpers`, 15 rows, 15 helper lines; at C2-T1x 2,230 packages, 420 `mutual` commands counted, 48 methods of 15 packages above the validation's bound); with a base revision it also checks the golden path set and each `Main.lean` (the review ran it with `main`). On M12-T5a's branch: fails on its F1 only (below) |
| PLANTS | `tools/plants4.py` | ok: on a fake root of nine packages the control passes and 45 plants are each refused (M12-T5d R4, R4' and the stage, header and order pins; since C2-T1n nine on the preparation lines' form; since C2-T1x nine on the validation's bound) |
| CANON | `tools/canon4.py` | ok: 14 golden packages (the review ran all 2,184: 0 failures) |
| F1 | `tools/k/KelvinAxiom.java` | **FAILS**: `achates lean: internal: Ir.lean holds a word that generated code must not hold` |
| F2 | (Arith's golden IR, re-indented) | **FAILS**: `Ir.sha256` is the canonical rewrite's digest, not the manifest's `ir_sha256` |
| F3 | `tools/long4.py` | **FAILS**: Lean with `.ilean` about 8 s CPU against about 1 s without, on 1,200 statements (straight and nested) |
| SEM | `tools/c/Ctors.java` | ok: six entries (three constructors) agree line for line; `--list`; `--sem print` is the projection |

Tools:

- `goldens4.py <root> [<base>]` — reads only goldens (no product code): `Ir.sha256` against the IR file's SHA-256 and the
  manifest; `Ir.entries` against the manifest's accepted entries (positions over non-marker parameters, words as
  `Sem.Word`); `Tv.lean`'s header and records, with the kinds computed from the design's list (section 9) on the IR and the
  manifest (`call.overlap` needs the checker's resolution: reported, not compared); since M12-T5a also the coverage (every kind
  in the covered set, read as data from the emitter's file, and every lifted callee covered) and each covered method's theorem
  (section 7's form: the manifest's lean name, a definition of `Funs.lean`, the id, the entry's positions and words); the header's
  stage (the table's highest, pinned to 4 since M12-T5d, when a method is covered; the stage-2, stage-3 and stage-4 rows pinned
  to design section 9's lists (b), (c) and (d)); the imports exactly naming.md's three. `call.overlap` and the emitter's
  `call.external` are in no stage: a method using one stays uncovered. Since C2-T1x the computed kinds hold
  `call.component` for a method with a function in a `mutual` command of `Funs.lean` above the validation's bound
  (`bound4.py` below; "The validation's bound" at the end); the kind is in no stage either. Since M12-T5d the records stand callee-first (plan
  M12-T4 item 2; `callee_first`: components contiguous in IR order, callees before callers, each IR-order root's reachable
  block before the next root's), not in IR order; the order of two independent components is pinned by no rule. Since the
  decision "M12-T5d, marker helpers" (plan M12-T5d, "The reviewer's set M12-T4 then pins", R1 to R3): the marker methods
  of S* are the lifted methods with a `kind: "marker"` declaration whose function `Funs.lean` defines (their entries
  `REJECTED`); they are nodes of the order's graph and of the eligibility fixpoint (a caller through a marker callee is
  covered when both are eligible) and have no record (R1: the class of the 31 lines of the earlier form stays refused);
  `Ir.helpers`, of `Ir.entries`' type, is present exactly when they exist, its rows those methods once each in document
  order with no id of `Ir.entries`, positions strictly increasing over the reference parameters (a constructor's receiver
  excluded) and agreeing with the function's `JResult` tuple (`check_helper_signature`; a class type is matched by shape,
  `Option _root_.<name>.«#T»`), words the list of assumptions section 4 in ownership section 8's order computed from the IR
  (`helper_words`: nonnull, unshared, disjoint pairs, in_range, clinit_ok; extracted_constants when a `static` place occurs
  in the method or its transitive lifted callees; closed_world on a `cha` call or when ownership 8 item 7's set N, read
  over class types only, holds a leaf class or a `sealed` node; the two closing words), and a row's `extracted_constants`
  and `closed_world` among every accepted direct caller's manifest words. Nothing else stands between `def entries` and
  `end Ir`.
- `bound4.py <Funs.lean> [v]` — the validation's bound counted on a model's text: every `mutual` command's n, R, J, N, Q,
  P, A, the decision's integer sum, its methods, and `within` or `above` with each reason (`v`: one line a function).
  `goldens4.py` loads it by its path. The constants are the decision's numbers; no product code or data is read.
- `plants4.py <root> <scratch>` — a fake root (the covered data file; TvKtDefault, KtDefaultArgs and Arith's IR, manifest,
  `Ir.lean`, `Tv.lean`, `Funs.lean`) on which the control passes and each of 27 text plants makes `goldens4.py` fail with
  the named message: R4's five (a helper record with `theorem <helper>.tv`; a `def _root_.Ir.tvMetadata_…`; a helper row
  moved into `Ir.entries`; a row dropped while its caller is covered; an activation word that no caller lists), the row's
  positions on a scalar parameter, a written position dropped, a `Funs` result tuple that disagrees, a `nonnull` dropped,
  a table under a package with no marker method, another type line, a definition between the tables, a stage-5 row, a
  stage-4 row at 3, a stage-3 header over a covered method, and two record orders (a direct caller before its callee; a
  caller through a marker callee before the callee's record). The Lean plants of R4 (an id in both tables; a row whose
  words the call's input cannot meet) belong to the round, not this set. R4' (round 2's repair; decision items 10 to 19): a
  helper line for an accepted method; for a marker method that is not eligible (`wide$default`'s first `icmpne` made an op of
  no stage in the IR golden, the digest recomputed into `Ir.lean` and the manifest); a second line for one method; a line
  after a caller's theorem outside its component; a line naming another function; a line for an id with no `Ir.helpers`
  row; a line dropped while its method is eligible; a line with text beside the form.
- `canon4.py <root> <scratch> <jobs> <batch> [<pkg>|<pkg>=<ir>]...` — each package's `Ir.lean` in its own namespace of one
  batch file, run through `scripts/lake.sh env lean`; `Sem.Ir.canonical` and `Ir.sha256` against a projection made by text
  edits of the IR file (expanded `,\n<indent>"compiler"`/`"line"` members, compact `,"line"`/`,"at"` members).
- `InitOrder.java <install lib>` — a fresh `URLClassLoader` per order over the install's jars.
- `long4.py <out> <n>` — two canonical IR documents of `n` statements: straight, and in `n/100` `if`s of 100.
- `k/KelvinAxiom.java`, `c/Ctors.java` — helper programs (no fixture marker).

`reads`: the Lean library and route (`path lean`, `path scripts/lake.sh`), the goldens the two scripts read, and the CLI
(`cli`: extract, check, lean, validate-ir, and the install's jars for INIT).

## Round 2 (reviewer, 2026-10-31)

F1, F2 and F3 pass on the branch (`8df850a9b` and after) by the checks above: F1 writes the package and its term prints the
projection; F2's `Ir.sha256` is the manifest's `ir_sha256` and the file's digest (option B, `docs/notes/m12-t1.md` section 7);
F3 straight 1.04 / 2.72 s and nested 0.95 / 2.41 s (plain / with `.ilean`). The six goldens F3 changed equal round 1's files
once the `#statements` definitions are expanded in place (`List.flatten` of consecutive parts, in order), and `canon4.py`
prints the projection for all six.

**F4** (new check, `tools/long4.py cases|fields <n>`): the F3 repair bounds statement lists only. A switch of 1,700 cases of
one statement gives 1,445 case bodies their own definition, each wrapped as `(_root_.List.flatten [d])` inside the one switch
statement, and `Ir.lean` stops at `maxRecDepth` (round 1's inline text elaborated: 2,000 cases 4.1 / 26.9 s); a class of
2,000 fields, written inline in `Ir.doc`, costs 12.7 s against 1.3 s at 500 (3,000: 27.1 / 98.5 s), quadratic like F3's
statements. The check: the 1,700-case `Ir.lean` elaborates; the 2,000-field `Ir.lean` costs at most 5x the 500-field one plus
1 s. Both FAIL on the branch. Measured but not checked (cost): 3,000 locals 9.0 / 21.5 s (model 7.4 s); 1,000 class records
21.9 / 49.3 s (model 23.4 s), 3,000 over 390 s; 3,000 methods 28.5 / 37.5 s (linear, no change asked). The cure, measured by
hand-chunked files: lists of records in definitions of at most 256 inline nodes, a bare name for one definition (switch 2,000
3.4 / 5.6 s; fields 3,000 4.6 / 11.5 s; locals 3,000 4.7 / 10.2 s; classes 3,000 44 / 71.5 s). The model (`Funs`, `Types`)
fails on its own for a 1,000-case switch (LCNF heartbeats), 2,000 outlines and a 2,000-field class (`maxRecDepth`), so no
package that built before fails now; the finding is the writer's rule and cost, F3's kind. The F4 documents are
`json.dumps` bytes (valid, not canonical) since option B makes `achates lean` take any valid file.

Cost of the set alone on the branch: 46.7 s wall, 77 CPU s (F4 fails: the 1,700-case compile and the 2,000-field 12.7 s);
on a tree with F4's repair, about 53 CPU s (F4 about 8 s). Not timed.

**M12-T5a (reviewer, 2026-10-31): sets before the gate, theorems in Tv.lean.** `goldens4.py` reads the new shape as above (the
whole text rebuilt from imports, header, records and theorems and compared). Power: eleven plants on a copy of one package (a word
dropped, the name, the function, the id, `yes` to `no`, the theorem removed, a kind, `sorry` for the tactic, an extra theorem, the
stage, a blank line) each fail; the control passes (scratch, `build/rv5a/power5a.py`). On the branch at `b62cef529` every package
passes every check but one: the 621 `Tv.lean` with a covered method import `AchatesProof.Tv.Tactic`, which `docs/naming.md` "The
package" does not list for Tv (`AchatesProof`, `Ir`, `Funs`): finding F1 of M12-T5a, owner builder-trusted; the set passes once
`lean/AchatesProof.lean` imports the tactic's module and the emitter writes the three imports. The failure list, cut at 40, ends with
a count by kind. M12-T5a round 4 (F8, the person's choice of 2026-10-31): the header's rule gains the one option line
`set_option maxRecDepth 16384` between the imports and the comment, the option `Funs.lean` carries (naming.md "The package") so
that `achates_tv`'s simp steps may traverse an inline record of up to 256 statements; a `Tv.lean` without it fails.

**M12-T5d (reviewer, 2026-11-08): the marker helpers.** The decision "M12-T5d, marker helpers" (form (b)) replaced the branch's
15 `def _root_.Ir.tvMetadata_…` constants and 15 helper records and theorems, which this set refused as outside section 7's
form, by `Ir.helpers` in `Ir.lean`; `goldens4.py` pins the decided form as plan M12-T5d R1 to R3 say (above) and `plants4.py`
R4's plants with the earlier stage, header and order plants (PLANTS). On `3c799e475` every check passes: 2,184 packages, five
with `Ir.helpers` (15 rows: 14 `$default` helpers and `tricky.Box`'s marker constructor), 51 `call.overlap` methods, 21 callers
covered through a marker callee. The set does not run Lean on `Ir.helpers`; its reading of the words is its own
(`helper_words`), not the checker's.

**M12-T5d round 2's repair (reviewer, 2026-11-09): the helper lines.** The decision's items 10 to 19 (architect, 2026-11-09) add
to `Tv.lean` one line `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>` per eligible marker method, at its proof-order place.
`goldens4.py` reads it as plan M12-T5d R1' says: the lines are exactly the eligible marker methods of S* (the fixpoint over
S*'s kinds and callees), each once, `<f>` the function `Funs.lean` defines for the id, none at stage 0, and `callee_first` runs
over records and lines together (a marker method is an emitted node: after every line and theorem of its callees outside its
component, before every theorem of its callers outside it); any other text stays refused. `plants4.py` gains R4' (eight plants,
above). On the branch after the repair: 2,184 packages, 15 helper lines in the five packages (1, 4, 2, 3, 5), 0 failures;
27 plants refused. The order of two independent components a root reaches is still pinned by no rule (the probe `rv.M`'s ten
`hf` lines come out in a hash-like order before `fillTen`; deterministic, pinned by the goldens, not by this reading).

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are
closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated
test input within the sizes real code reaches: a method of at most about 800 statements, 140 locals, 64 divisions) and names
this set: F3's bodies and F4's switch, brought to about 800 statements. The set's reviewer made the change; no comparison,
rule of a result or verdict changed.

**What changed.** `run.sh`: F3's `long4.py <out> 800` (was 1,200: `straight` 802 statements for 1,202, `nested` eight `if`s of
100 for twelve); F4's `long4.py <out> cases 800` (was 1,700). `tools/long4.py` did not change. F4's classes of 500 and 2,000
fields stay: the fields of a class are a document's list, not a size of the rule.

**The purpose each check keeps.** F3: on the longest body real code has, Lean's CPU with the `.ilean` is at most 3x its CPU
without it plus 2 s (on branch `C2-T1zc`: straight 1.21 / 2.34 s, nested 1.06 / 2.08 s). F4: a switch of as many cases as a
method has statements elaborates (2.00 s). By the numbers recorded above for round 1's and round 2's branches (about 8 s
against about 1 s at 1,200 statements, quadratic; `maxRecDepth` at 1,445 case bodies in one list), round 1's cost at 800
statements would be about 3.6 s against a limit of about 5 s: at this size the F3 check holds the cost real code meets and no
longer separates round 1's defect, which was a cost above the envelope (a measurement since the size scope of M12-T5b, not a
finding). No check of the set needs a size above the envelope, so none is kept there.

**C2-T1n's preparation lines (reviewer, 2026-11-27).** Decision "C2-T1m", item 1 (a) and (b), has every fact over a whole
document or call cycle computed before the theorems by "library commands that the emitter writes there, as it writes
`achates_tv_helper` today", with no option and no declaration of another kind; decisions "C2-T1r" to "C2-T1zj" settle what the
commands read. On the branch 1,748 of the 2,185 packages hold such lines (405,908 lines, 99 command names), and
`goldens4.py`'s form (header, records, theorems, helper lines, "any other text fails") refused every one: an old expectation of
the form, not a fault of the branch. The form now also admits a preparation line: one command `achates_tv_<name>` on one line
(never `achates_tv_helper`, whose rule R1' stays), its arguments closed terms of a fixed token set (a string, a number, `true`,
`false`, `?`, `!`, a constant `_root_.<name>`, a constructor `.<name>`, a library term head `achates_tv_<name>%`, balanced
brackets and commas). No command name is pinned: what each command prepares is the library's (`lean/AchatesProof/Tv/**`) and
C2-T1n's review; a line the library does not know fails the package's build. Everything the old form refused is still
refused, and a preparation line at stage 0 fails. `plants4.py` gains nine plants on the form (an option before or in a line, a
comment, a proof, an open bracket, a continued line, a theorem and an axiom among the lines, a helper line without its blank
line): 36 plants refused. The records' order (callee-first) is read over the records and helper lines as before.

**The validation's bound (C2-T1x, reviewer, 2026-11-27).** C2-T1n's merge added a rule the model did not read: the 15 golden
packages `MutualBoundTv{Plain,LoopParams,LoopResults,CallEach,CallAll}Past` (ecj, javac, kotlinc; the test writer's fixtures of
C2-T1x) stand at stage 0 with `call.component` and no theorem, and `goldens4.py`, which computed coverage from the stage-4
kinds alone, expected stage 4 and a covered method. The goldens follow the texts; the model was short, and no golden,
verdict or product file changed. The rule, in the texts' words:

- `docs/naming.md`, "The IR semantics": "A method one of whose functions is in a block above the validation's bound has the
  construct kind `call.component`, which the covered set does not hold (decision "C2-T1v"). A block is above the validation's
  bound when its five measures exceed `TvEmitter`'s J_TV, N_TV, Q_TV, P_TV and A_TV by the form of the bound of "Recursion
  and the order of definitions", when one of its functions has more parameters, or more components of its result, than
  `TvEmitter`'s WIDTH_TV, or when one of its methods has more parameters than `TvEmitter`'s CALL_WIDTH_TV or its methods more
  parameters in all than `TvEmitter`'s CALL_PARAMS_TV (decision "C2-T1ze")."
- decision "C2-T1ze", item 2 (`docs/decisions.md`): J_TV = J_MAX, N_TV = 2,048, Q_TV = Q_MAX, P_TV = P_MAX, A_TV = 16,384, "in
  integers `512 J + 4,096 N + Q + 8 P + 512 A <= 8,388,608`"; `WIDTH_TV` = 48, `CALL_WIDTH_TV` = 16, `CALL_PARAMS_TV` = 128;
  "A method of the block is a function of it that is a method's own model, not a loop's or a join's"; "A method one of whose
  functions is in a block above the bound or past a limit has `call.component`, and its callers lose coverage by the existing
  rule. It keeps its model and its checker verdict".
- the unit and the measures: `docs/ownership.md` section 7, "Mutual-block bound" (a block of at least two functions, the
  model's `mutual` command; a lone definition, a self-recursive one included, is not judged: decision "C2-T1v", item 2).

**How the model reads it.** `tools/bound4.py` counts every `mutual` command of a package's `Funs.lean` by section 7's words
(the count this reviewer wrote for C2-T1w's set, `review/C2-T1w/tools/count.py`, which that set compares with every detail
the checker prints; copied, so this set reads no other set's file), applies the decision's integers and the three limits,
and tells a method's own function from a loop's, an outline's or a join's by the comment over each definition (`-- <id>
(<compiler>)` against `-- <id> loop <n>`). `goldens4.py` adds `call.component` to the kinds it computes for each method with
a function in a block above; the existing comparison of kinds, the covered set (which does not hold the kind) and the
eligibility fixpoint (callers) do the rest. So a record with the kind where the bound does not give it fails, as does one
without it where the bound gives it. Nothing is read from `TvEmitter` or from a data file of the emitter's: the numbers are
the decision's. Every other assertion of the model and its expected outcome are as before.

**What it found.** On `e8e64c982`: 2,230 packages, 420 `mutual` commands; 48 methods of 15 packages have a function in a block
above the bound, exactly the methods whose records carry `call.component` (the 15 `Past` packages, each for its fixture's
own reason: the five measures 8,401,172 of 8,388,608 (Kotlin 8,392,916), 49 parameters, 49 result components, a method of 17
parameters, 129 parameters in all); the ten `At` twins lie at their limits (8,379,833; 48; 48; 16; 128) and are covered.
Each constant moved one step either way in a scratch copy of `bound4.py` (48 to 47 and 49, 16 to 15 and 17, 128 to 127 and
129, N_TV to 1,024 and 4,096) makes `goldens4.py` fail on 3 or 6 of those packages, so the goldens hold each limit from both
sides; J_TV, Q_TV, P_TV and A_TV have no golden at their own ends (the envelope's rule: no larger probe is built).

**Plants.** `plants4.py`'s fake root gains six javac packages (`CallEachAt`, `CallEachPast`, `LoopParamsAt`, `LoopResultsAt`,
`CallAllPast`, `PlainAt`); the control passes only when the reading gives the kind to the twelve methods of the two blocks
past a limit and to none of the four at one. Nine plants, each refused with its message: the kind dropped from a record one
past a limit; the kind in a record at the limit; the caller of a method above the bound said covered; and on the model's
text, one step across each limit, where the reading must follow and the unchanged `Tv.lean` is refused: a method's 17th
parameter, a loop's 49th parameter, its result's 49th component, the ninth method's parameter removed (129 in all to 128:
stage 4 expected), a loop's comment written as a method's (its 48 parameters then past the limit on methods), and one more
assignment in the long function at the face. 45 plants refused.

**Not read here.** Whether a block at the bound validates within the count is C2-T1n's set (`review/C2-T1n`, the cycle part
at the validation's face) and the build of the goldens; this model pins which methods carry the kind and that coverage
follows it.
