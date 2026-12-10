status: approved

Diff range: `main...M8-T5l`, base `0de268dc6` (`Merge M8-T5k`). Implementation
commits: `f14c9f68a`, `7d602e971`; the final commit records the gate and this request.

Implements PLAN §4 D3/D7, §6.3 (emitter vocabulary), §11.6 (proof-statement
acceptance), §13 check 6; branch M8-T5's `plan/M8-tasks.md`, M8-T5l;
`docs/promise/proof-templates.md` sections 1, 2 (`$thm`) and 5;
`docs/notes/m8-t5b-binding.md`, round 6, "The scan", the round-6 "The check"
bullets and Tests item 12. No promise text, schema, fingerprint or fixture changes.

The library's `judge` reads every syntax node, including every alternative of a
choice and children of a refused node, with separate option/import-root lists.
`importClosure` parses suite headers only, refusing cycles, missing suite modules
and other import roots. The driver supplies the environment made from the
non-suite closure with extensions loaded. `scanFile` never imports a module;
its parser loop elaborates an admitted whole namespace/section/end/open only,
never the body of `open … in`. The library exposes this interface for M8-T5m's
script integration. The script must inspect closure refusals before importing.

`Templates.verify` requires `thmInfo` before tags, fingerprints, holes or types;
its witness target is checked too. Tests cover def, opaque, witness-on-def and
a temporary tagged axiom, with the environment restored afterward. The existing
template matrix still builds and verifies; a fresh local theorem/witness pair
is reverified in ScanTest.

Review the allow-list against its one criterion: no code supplied by the file
runs at elaboration. All 157 design names remain verbatim. The 17 emitter
additions, each with first fixture and criterion, are in `docs/notes/m8-t5l.md`.
Decision M8-T5l explicitly corrects the design's existential spelling:
`term∃_, _` versus pinned v4.34.1 `term∃_,_` (`Init/NotationExtra.lean:89`).
The unused design spelling remains, and the measured spelling is guarded by a
regression. This is called out separately from the emitter's additions.

Validation:

- `lake build AchatesProof` builds ScanTest's 20 plant rows, generated former
  deny-list spellings, options, positional errors, import-closure cases,
  scope/in-command cases, nested interpolation, choice and theorem-kind tests.
- All 2,128 IR goldens emit: 10,983 Lean files; strict scans admit every file.
  Measurement: 37,600 commands, 75 emitter kinds, 17 outside the design list.
- Three-prover snapshot: strict scan admits all 39 files;
  `lake build AchatesProof ProofRegression`, model regeneration and `make proofs`
  pass. Listing: 12 statements, 12 witnesses, 24 verified, zero refused.
- Checkout `make proofs`, `scripts/exec-keywords.sh`, and pre-commit t0 pass.
- Single foreground `make gate`, lane T: all 172 rows ok, 71 memoized, no set
  over cap, nothing ended at the limit. Wall 1,396.6 s, judged 5,112.7 CPU s of
  2,400 s share: over budget only, counts by the task's rule, not rerun.
  One early Gradle idle diagnostic resumed; 44 Test tasks, 42 executed,
  two no-source. Full table: `docs/notes/m8-t5l-gate.md`.

Raw evidence, sizes, checksums and reproduction drivers are in
`docs/notes/m8-t5l.md`. The exact RootVacuous review plant uses the unlisted
`contradiction` kind and is refused there; M8-T5m's separate witness-listing
plant can use a copy with the already admitted `cases hpre` to reach that check.

## Round 1 (reviewer, 2026-10-27, on `068f497f6`; implementation `f14c9f68a`, `7d602e971`): approved

**Property.** Two parts:
- `verify`: a tagged declaration whose `ConstantInfo` is not a `thmInfo` is refused by its kind before any rule reads
  its record. This holds for a statement's tag, for a witness's tag, and for the target a witness names.
- The scan: every node of every command, and every import of every suite module in the file's header closure, is judged
  against the library's lists. The judgment reads Lean's own parse in the file's import environment, without importing a
  suite module, and elaborates only the scope commands. A refusal names the file, the line and column, the subject and
  the list.

**Fixtures filed:** `tests/fixtures/review/M8-T5l/` (`run.sh`, about 1.5 s wall; `reads`: `path lean`;
`scripts/gate.sh --prove-reads M8-T5l` passes, 27 s). No wall-clock check, so not a `TIMED_REVIEW_SETS` set. Each module
must build with plain `lean` and print nothing.
- `Lists.lean` + `expected/`: the three lists equal the reviewed ones. These are the design's 157 kinds, extracted from
  `52d8c0dd1:docs/notes/m8-t5b-binding.md` and not retyped, with the 18 reviewed below, two options and four roots.
  From now on, a kind added or dropped fails this set until a reviewer updates `expected/admittedKinds.txt`.
- `Kind.lean`: these tags are refused by kind:
  - a def with a forged record (unknown template, wrong fingerprint);
  - a def with both tags;
  - a theorem witness whose target is a tagged def. The builder's tests have no case for the target.
  - a def witness with an untagged target;
  - an inductive, a constructor and a recursor.

  A theorem with a forged record passes the kind test and fails a later rule. The imported honest statement verifies.
- `Closure.lean`, over in-memory headers:
  - a diamond (no refusal, each header read once, imports collected once);
  - a three-cycle, a self-import, a cycle below the entry, and a cycle reached after a finished sibling;
  - quoted module names;
  - a refused root and a missing suite module two levels down, each refused at that module's file, line and column;
  - every import form of the pinned grammar (`public`, `meta`, `all`, `public meta import all`), refused by root at the
    identifier's column;
  - a header parse error in a dependency;
  - bodies never read.
- `Loop.lean`:
  - Positions: lines counted from the file's start, columns in characters after multi-byte text.
  - Options are judged by the whole name (`linter.unusedVariables.funArgs` and `linter` are refused).
  - A refused node's refused children are named too.
  - `open … in` is parsed as Lean's `withOpen` parses it: the opened namespace's scoped notation is read as that
    notation in the body. I checked that `lean` itself does this.
  - `namespace` activates scoped syntax.
  - A scope error refuses the file, and each error is refused once.
  - `structure` and `inductive` are admitted bare and refused with `deriving`.
  - The existential kind is `«term∃_,_»`, and `«term∃_, _»` never appears.
  - A `choice` node is read to its grandchildren.

All pass against the branch.

**Plants** (`tools/plants.sh <root> <fresh dir>`, committed, not run by `run.sh`; 40 s). Each plant is one weakened rule
in a copy of `Scan.lean` or `Templates.lean`. Both null plants pass, and each of the 13 others fails the module its row
names:
- `judge` stops below a refused node (Loop);
- only the first `choice` alternative is read (Loop);
- an option is admitted by its prefix (Loop);
- scope-command errors are dropped (Loop);
- imports are judged in the entry file only (Closure);
- a missing suite module is taken as a library import (Closure);
- the module name is read from `imp[3]` (Closure);
- no kind test in `verify` (Kind);
- no kind test for the target (Kind);
- a kind added, a kind dropped, an option added, a root added (Lists).

**What ran:**
- The set and `tools/plants.sh` (scratch `build/rv5l/plants2`).
- The seven sets on `main` that read the library: M8-F1, M8-T1b, M8-T5e, M8-T5i, M8-T5j, M3-S1 and M3-D2spike. All
  exit 0.
- An independent snapshot made from git objects (`build/rv5l/snap.py`, in `build/rv5l/snap1`): `main`'s
  `lean scripts docs/promise Makefile`, the branch's `lean/AchatesProof*`, the three prover branches'
  `lean/ProofRegression/` and `M8-T5`'s doc.
  - A strict scan by my own driver (`build/rv5l/scan_main2.lean`, independent of the note's driver): 39 files,
    5 environments, 0 refusals. A driver that imported an environment for each file was killed for memory (exit 137);
    the grouped one is the run that counts.
  - `lake build AchatesProof ProofRegression`: exit 0.
  - `check_statements.lean`: `39 modules, 536 declarations, 379 … left out, 4 axioms left to the audit, 24 verified,
    0 refused`.
- I did not rerun `make gate`. The builder's gate table is in `docs/notes/m8-t5l-gate.md`, and my set's reads are proven
  by `--prove-reads`.

**The list against its criterion.**
- The 157 names are verbatim and in order (compared mechanically).
- The pinned spelling is right: `macro "∃" xs:explicitBinders ", " b:term` (`Init/NotationExtra.lean:89`) names its kind
  from the atoms with their spaces trimmed. It expands to `Exists` by `expandExplicitBinders`.
- I read each of the 17 emitter additions against the elaborator it reaches:
  - `str` makes a literal (`BuiltinTerm.lean`).
  - The six `structInst*`/`optEllipsis` kinds and `«term{}»` are Lean's structure-instance and empty-collection
    notation. Every field value is a term, judged by the same list.
  - `structure`, `structureTk`, `structFields`, `structSimpleBinder`, `inductive` and `ctor` declare data by Lean's own
    elaborators. Their binders, defaults and types are judged subtrees. `deriving` stays refused: `optDeriving` is
    admitted only empty (fixture).
  - `«term_||_»` is `or`.
  - `choice` holds alternatives, and every alternative is read (fixture).
- None of these needs code the file supplies.
- No golden, `assumes` word, schema, fingerprint or `docs/promise/**` path changed (`git diff main...HEAD --stat`).
- My M8-T5j O1(b), that `verify` passed a tagged axiom, is closed by this diff. The builder tests the axiom; my
  `Kind.lean` adds the other kinds and the target.

**What this round did not try.** This round did not build programs that try to make code of the file run at
elaboration past the list. That line of work was stopped in this session and left out. The criterion was read
descriptively, kind by kind, as above. If the person wants that attack covered, it is for another round or the second
opinion.

**Observations** (none is a failing fixture):
- **O1** (M8-T5m, architect). A top-level `open` of a namespace that only a suite module declares, such as
  `open _root_.tricky.AlgoAdler` without `in`, is refused (`unknown namespace`), because the scan imports no suite
  module. Lean builds such a file. This errs on the refusing side. Today the provers write `open AchatesProof` and
  `open _root_.tricky.X in`, and the `in` form is not elaborated. `docs/proof-regression.md` could say so.
- **O2** (architect). The design note's list still reads `«term∃_, _»`, and its table's rows p13 and p14 name
  `structure` and `str` first. The emitter's additions now admit both, so ScanTest refuses those rows by their other
  names. The design foresaw this ("until the emitter's vocabulary adds them"). The note's text is stale; the decision
  records the correction.
- **O3** (M8-T5m). Tests item 12's corpus cases are run by `docs/notes/m8-t5l/scan.lean` over `build/` copies, not by
  ScanTest: the 39 snapshot files, the census, and the `AchatesExec`-only file with `jstep`. ScanTest's `jstep` case runs
  in the test module's own environment. The script's self-test is the natural home for an `AchatesExec`-only
  environment.
