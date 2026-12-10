status: approved

Diff range `main...C2-T1zi`.

# C2-T1zi statement words audit

Review C2-T1zi items 1, 2 and 4, C2-T1zh item 1, and C2-T1zk items 1 and 3.
The script uses kernel values to compile the document in definitions bounded
by 192 expression nodes. The preflight charges its fuel on first inspection
of each name. The term walk introduces binders through local-context
operations so each compilation checks heartbeats within its own unit.
[Task plan](../../plan/C2-tasks.md) · [Decisions](../decisions.md)

## Builder acceptance

- `probe.sh 256`, `257`, `520`, `2080` and `256 12` and the exact five-program
  ECJ `unit.sh` all exit 0. The listings contain 256, 257, 520, 2,080,
  256 and 306 entries respectively, with equal words and zero missing.
  The ECJ IR SHA-256 is
  `6dd4d8245ef438d48038068d8ab57ea6221ce12a6e75466bcab19556921d8315`.
- Guava 32.1.2's 15,546-method document uses the pinned jar and dependency.
  `Types`, `Consts`, `Funs` and `Ir` build. The manifest listing exits 0
  with 384 entries, equal word pairs and zero missing.
- `make proofs` exits 0. It audits 54 manifest entries and 54 `Sem.tv`
  theorems. All 102 selected fixture listings match main byte for byte.
- All 13 normal impact runs and all seven supported deep runs exit 0.
  The six path-only drivers report a usage error for `--deep .`.
  The full `M12-T7e` deep run passes on retry after a cgroup OOM kill.
  Three preflight refusal cases match main's stdout and stderr byte for byte.
- `make t0` exits 0 with all steps passing.

The reviewer adds C2-T1zi item 3's case to `review/M12-T7k` and checks the
two C2-T1zk repairs. The gate follows on lane T. The note records the
commands and deciding lines. [Acceptance record](../notes/c2-t1zi.md)

## Review — Round 1 (reviewer, 2026-11-24)

**Verdict: approved.** No finding answers the question (can the change make a
real failure pass, vanish or read as something else, or record a result wrong;
a gate or deep step it makes fail at real sizes counts). `review/M12-T7k` is
green with its new case. Head reviewed: `4e7e527b4`; `main` at `27ac72fee`
(its `scripts/check_statements.lean`: SHA-256 `39efc0e0…bbafd3`).

**The property** (decision "C2-T1zh", item 1; the entry's items 1, 2 and 4;
decision "C2-T1zk", items 1 and 3). The words audit prints, for every ACCEPTED
row, the manifest's words beside `Sem.expectedWords` of the document that the
kernel value of `Ir.doc` denotes, in the same records and order as `main`, and
refuses whatever `main` refuses, while no compilation it makes grows with the
document and no compiled code of an input module runs.

### Part 1. The case in `review/M12-T7k` (the entry's item 3)

**The reason** (decision "C2-T1zh", item 1). On `main` the audit compiles the
whole closed document as one definition. The pinned compiler's simplifier nests
once for each binding of the code it simplifies
(`Lean/Compiler/LCNF/Simp/Main.lean`, line 218), and the compiler runs at a
depth of at least 8,192 (`Lean/Compiler/LCNF/Main.lean`, line 122,
`withAtLeastMaxRecDepth 8192`; the listing's own default, 512, lies below it).
A document whose closed term needs more stops with `maximum recursion depth
reached in the code generator`. The branch compiles definitions of at most 192
nodes, so the depth no longer follows the document.

**The shape, measured.** `tools/gen_ir.py unit 5` writes a unit of five
programs in the shape of the generator's `ecj/c0000` (the builder's copy under
`build/c2t1zh/unit`, IR SHA-256 `6dd4d824…921d8315`). The set's older honest
documents miss the measure because their records repeat: identical subterms
are one binding. My first draft of this shape (the same counts, uniform
bodies) needed less than 8,192 and listed on `main`; the bodies now draw their
expressions and constants from a fixed sequence, as a generator's do.

| | real unit `ecj/c0000` | `unit 5` |
|---|---:|---:|
| methods (parts of the methods list) | 306 (2) | 300 (2) |
| classes, fields (most in a class) | 30, 35 (2) | 30, 35 (2) |
| extracted constants | 10 | 10 |
| `Nat` numerals in records, in constants (`docs/notes/c2-t1zh/numerals.py`) | 265, 50 | 290, 50 |
| IR, methods as compact JSON | 541,767 bytes | 590,288 bytes |
| largest method | 22,961 bytes | 3,570 bytes |
| nodes of the closed term, distinct subterms | 99,418, 15,086 | 94,095, 15,491 |
| depth `main`'s compilation needs (the compiler has 8,192) | 8,233 to 8,240 | 9,345 to 9,350 |
| largest definition the branch compiles (U = 192) | 107 nodes, of 1,743 | 107 nodes, of 1,620 |

The depth was read with a diagnostic copy of `main`'s script whose context
sets the `maxRecDepth` option (the context's field alone is overwritten by
`withOptions`, `Lean/CoreM.lean`, lines 278 to 288), by bisection. A copy of
the real unit's `Ir.lean` holding its first 303 records lists on `main`; with
305 it stops. The nodes and
the definitions' sizes were read with diagnostic copies too. All copies are
under `build/`, none is committed, and no document larger than the unit was
built. `unit 5` lies inside the envelope: its largest method has 14 statements and
5 locals.

**Both results** (the set's own listing command, on the case directory of the
`--deep` run below, `build/m12-t7k-review.xBTKcP/unit5`; IR SHA-256
`daf4422c…3246b96b`):

```sh
LEAN_PATH="$d/pkg" bash scripts/lake.sh --root "$PWD" -C "$PWD/lean" env lean --run <script> \
  Ir --manifest Ir.doc "$d/mf.json" "$d/ir.json"
```

- `main`'s script (`git show main:scripts/check_statements.lean`, at a path
  ending in `scripts/check_statements.lean`): exit 1, no record on stdout,
  stderr `check_statements: cannot audit …/unit5/mf.json against Ir.doc:
  maximum recursion depth reached in the code generator` / `function inline
  stack:` / `instOfNatNat` / `...`. In the set this is `FAIL unit5: the audit
  overran Lean's default recursion depth on an honest document`.
- The branch's script: exit 0, 300 `entry` records, every pair of words
  equal, no `missing`, empty stderr; the decision accepts.

**What the set gained.**
- `--deep`: `unit5` (the case) and `unit5-weak`. The weak manifest drops
  `extracted_constants` from the last program's reader of a constant; it must
  be refused, so the audit still reads the words from the evaluated document
  at this shape.
- The default run: `resid`. It plants a residual input constant in `dims255`'s
  emitted module (`tools/resid.py`) and asserts the refusal `the reduced term
  still names input constant`. No set pinned the residual-input scan, which
  the change moved into each compiled definition. With the scan taken out of a
  copy of the branch's script the planted document lists (exit 0, two entries,
  words equal), so the check is not vacuous; `main` refuses it too.
- `tools/weaken.py` takes an optional word to drop and now fails when it drops
  nothing. `gen_ir.py`'s older kinds write the same bytes as before (compared
  for `flat 800 140`, `nest 6 127`, `dims 255`, `depth 64`, `nesting 32`,
  `methods 300`, `mixed`).

**`bash tests/fixtures/review/M12-T7k/run.sh .`** on the branch, in the
foreground: exit 0, 50 s (56 CPU s user and 12 system by the shell's `time` on
lane S1 at load 1.4 to 2; the gate reads this set at 27 to 31 CPU s on `main`,
`docs/runs/C2.md`, and its cap is 60).

```
PASS: flat800: 2 honest entries audited and accepted under default options
PASS: nest6: 2 honest entries audited and accepted under default options
PASS: dims255: 2 honest entries audited and accepted under default options
PASS: depth64: 2 honest entries audited and accepted under default options
PASS: nest32: 2 honest entries audited and accepted under default options
PASS: flat800-weak: refused at the decision (check-proof-statements: REFUSED, IR Ir.doc, method review.T7k#first([I)I: manifest assumes are clinit_ok,no_stack_overfl)
PASS: flat800-phantom: refused at the listing (exit 1)
PASS: resid: a residual input constant is refused at the listing (exit 1)
M12-T7k review: ok
```

**`bash tests/fixtures/review/M12-T7k/run.sh --deep .`** on the branch, in the
foreground: exit 0, 382 s (408 CPU s). The eight lines above, the same, then:

```
PASS: methods300: 300 honest entries audited and accepted under default options
PASS: methods600: 600 honest entries audited and accepted under default options
PASS: mixed: 2 honest entries audited and accepted under default options
PASS: methods600-weak: refused at the decision (check-proof-statements: REFUSED, IR Ir.doc, method review.T7k#m0599([I)I: manifest assumes are clinit_ok,no_stack_overfl)
PASS: unit5: 300 honest entries audited and accepted under default options
PASS: unit5-weak: refused at the decision (check-proof-statements: REFUSED, IR Ir.doc, method review.U4#tableSum()J: manifest assumes are clinit_ok,no_stack_overfl)
M12-T7k review: ok
```

### Part 2. The diff `main...C2-T1zi`

Product code: `scripts/check_statements.lean` only. Read whole, with decision
"C2-T1zh", item 1, decision "C2-T1zk", items 1 and 3, the entry, and the
pinned Lean's `Meta/Eval.lean`, `Meta/Closure.lean`, `Meta/Basic.lean`,
`CoreM.lean` and `Compiler/LCNF`.

**What I tried that did not break it.**
- *A wrong document.* Each definition is the piece closed over its locals
  (`mkValueTypeClosure`), checked by the kernel (`addDecl`) and applied to
  those locals, so the rewritten term is the closed term up to unfolding. The
  root's type is compared with `Sem.Ir.Doc` as `Meta.evalExpr` compared it,
  and the root must be a constant with no argument. A `let` local taken as a
  parameter fails the kernel's check when a body needs its value: a refusal.
  The honest cases print 300, 600 and 306 pairs of equal words; a wrong list,
  class or constant would show in a pair.
- *Records and order.* `main`'s and the branch's listings are byte-equal
  (stdout and stderr) on `flat800`, `nest6`, `dims255`, `depth64`, `nest32`,
  `methods300` and `mixed`, and on the largest fixture package of the
  builder's selection (`kotlinc/review/M6-T4e/Round4e`, 53 entries, with `Tv`).
  The builder's 102 comparisons stand beside these.
- *A weak or absent row.* `flat800-weak`, `flat800-phantom`,
  `methods600-weak` and `unit5-weak` are refused.
- *Refusals.* The preflight runs before the audit, unchanged but for the fuel.
  `review/M12-T7f` (7 PASS) and `review/M12-T7j` (3 PASS) pass on the branch.
  The residual-input scan covers every piece: a piece kept in its parent is
  scanned with the definition that holds it, and the root is always compiled.
  A constant of an input module that is no definition stays in the term and is
  refused (`resid`).
- *Compiled code of an input module.* A definition's name is private and
  fresh in an environment made for one document; a name already declared makes
  `addDecl` fail. Each manifest gets its own state from the same inert
  environment, so no definition of one document reaches another's evaluation.
  A compilation that fails throws (`compileDecls`, `logErrors`), so no later
  definition is evaluated over a missing one.
- *Options.* `evalWordsDoc` sets the three options `Meta.evalExprCore` set on
  `main` (`Elab.async`, `compiler.postponeCompile`,
  `compiler.relaxedMetaCheck`), marks each definition `meta` and gives it
  opaque hints, as there. No limit, heartbeat maximum or depth is set.
- *The fuel* (decision "C2-T1zk", item 1). Same stack, set and pushes; a name
  already seen costs nothing; the refusal fires only before a first
  inspection, with the same text, naming that name. The first inspections come
  in `main`'s order, so every other refusal is found in the same place. The
  fuel starts at one or more.
- *The count between units* (decision "C2-T1zk", item 3).
  `withLocalDeclNoLocalInstanceUpdate` is a fresh id and a reader over the
  local context (`Meta/Basic.lean`, lines 1843 to 1846); the `let` step is the
  same with `mkLetDecl`. Outside `compileWordsUnit` the walk makes lookups,
  level substitution, `instantiate1`, `abstract` and `spendWordsNodes`: none
  reads the count. Everything that reads it is inside `withCurrHeartbeats`.
- *A refusal of an honest document at real sizes.* The largest definition is
  107 nodes of 192 on the real unit and on `unit 5`; guava's whole document
  lists (the builder's record). A piece is at most 97 nodes (145 for a `let`)
  before its type and its locals are counted, and the writer's binders are
  list chunks.
- *Cost at the gate.* The five default listings cost 0.1 to 0.8 CPU s more
  than on `main`; the largest fixture package costs the same (18.2 and 18.3
  CPU s).

### Observations (they block nothing)

- **O1. The residual refusal can name another constant than `main`'s.** A
  document whose closed term names two residual constants is refused on both,
  with the same text and exit, but the scan is now per definition, so the
  constant it names first can differ. A module with `inductive Pick` and
  `methods := (match Pick.a with | .a => [] | .b => [])`: `main` names
  `Ir.Pick`, the branch `Ir.Pick.a`. Decision "C2-T1zh", item 1, makes the
  scan per unit; no set or script pins the name. The builder's note claims
  byte equality for the preflight's refusals only, which holds.
- **O2. The note's margin is stated against the wrong number.**
  `docs/notes/c2-t1zi.md`, "Design": "The compiler's default recursion depth
  is 1,000. U is 808 nodes below that number." The pinned compiler runs at the
  larger of 8,192 and the `maxRecDepth` option, and inside the listing's
  `withOptions` that option's default is 512. The margin is to 8,192. A unit's
  need is far below either number, so nothing depends on it.
  `docs/notes/c2-t1zh.md`, section 2, has the same 1,000.
- **O3. `--deep` costs more.** `unit5` and its weak twin add about 55 s; the
  whole `--deep` run took 382 s here.

### Tools

Everything below is under `build/c2t1zi-review/` and is not committed.
`need.sh` bisects the depth `main`'s audit needs (the probe script reads the
depth from a file and sets the option). `count.lean` counts the closed term's
nodes and distinct subterms. `inst/` is the branch's script printing each
definition's node count. `noscan/` is the branch's script with the residual
scan's refusal removed. A script copy must sit at a path ending in
`scripts/check_statements.lean`, or `scripts/lake.sh` does not pass it the
checkout.
