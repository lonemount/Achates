# Review fixtures for M8-T5l

Task M8-T5l (builder-trusted) changes two files:
- `lean/AchatesProof/Scan.lean`: the source scan, which reads a file with Lean's own parser and admits only the kinds on a
  list;
- `lean/AchatesProof/Templates.lean`: `verify` first tests that the declaration is a theorem.

The spec:
- `plan/M8-tasks.md` on branch `M8-T5`, M8-T5l;
- `docs/notes/m8-t5b-binding.md` at `52d8c0dd1`: round 6, "The scan", "The check" (the round-6 bullets) and Tests,
  item 12;
- `docs/promise/proof-templates.md`, sections 1, 2 (`$thm`) and 5.

The verdict is in `docs/reviews/M8-T5l.md`.

**The property.** A tagged declaration that is not a theorem is refused by its kind before any rule reads its record:
for a statement's tag, for a witness's tag, and for a witness's target. The scan judges every node of every command, and
every import of every suite module in the file's closure. It reads by Lean's own parse in the file's import environment.
Each refusal names the file, the line and column, and the subject and its list. The scan elaborates only the four scope
commands, and the library's three lists are exactly the reviewed ones.

`run.sh [<repo root>]` builds `AchatesProof` with lake. It then runs each module below with plain `lean`, and any message
fails. The run takes about 1.5 s wall. `REVIEW_M8T5L_PLANT=<olean dir>` puts a planted `AchatesProof/` olean directory
first. `Lists.lean` reads `expected/` through `REVIEW_M8T5L_EXPECTED`, which `run.sh` sets.

| File | What it holds |
|---|---|
| `lean/ReviewM8T5l/Lists.lean` | Tests that `admittedKinds`, `admittedOptions` and `admittedImportRoots` equal `expected/*.txt`, by `Name.toString`. |
| `expected/admittedKinds.txt` | 176 names: the design's 157 (extracted from `52d8c0dd1:docs/notes/m8-t5b-binding.md`, not retyped), the pinned existential spelling `«term∃_,_»`, the emitter's 17 additions reviewed in round 1, and `Lean.Parser.Tactic.contradiction`, reviewed in M8-T5n round 1 (Lean's `MVarId.contradiction` closes the goal; the syntax has no configuration). |
| `expected/admittedOptions.txt`, `expected/admittedImportRoots.txt` | The design's two options and four roots. |
| `lean/ReviewM8T5l/Kind.lean` | `verify` on tags set by the public setters, each inside `restoring`. The cases: a def with a forged record (unknown template, wrong fingerprint), a def with both tags, a theorem witness whose target is a tagged def, a def witness with an untagged target, and an inductive, a constructor and a recursor. Each is refused by its kind (`defnInfo`, `inductInfo`, `ctorInfo`, `recInfo`). A theorem with a forged record passes the kind test and fails a later rule. The imported honest statement verifies. |
| `lean/ReviewM8T5l/Closure.lean` | `importClosure` over in-memory headers. A diamond: no refusal, each header read once, each non-suite import collected once. Refused: a three-cycle, a self-import, a cycle below the entry, and a cycle reached after a finished sibling. Quoted module names. A refused root (`Std.Data`) and a missing suite module two levels down, each refused with that module's file, line and column. Each import form of the pinned grammar (`public`, `meta`, `all`, `public meta import all`) and `Lake`/`Lean.*` refused by root, at the identifier's column. `Init.*`, the library and the root `ProofRegression` admitted. A header parse error in a dependency. Bodies are never read. |
| `lean/ReviewM8T5l/Loop.lean` | `scanSource` and `judge`. Positions: lines counted from the file's first line, columns in characters after multi-byte text. An option judged at its identifier by its whole name (`linter.unusedVariables.funArgs` and `linter` refused). A refused node's refused children named too. `open … in` parsed as Lean's `withOpen` parses it (the opened namespace's scoped notation read as notation in the body). `namespace` activates scoped syntax for the next command. Scope errors (`end` mismatch, unknown namespace) refused once each. `structure`/`inductive` admitted bare and refused with `deriving`. The existential kind is `«term∃_,_»`, never `«term∃_, _»`. A `choice` node read to its grandchildren. |
| `tools/plants.sh <root> <fresh dir>` | The reviewer's plants, not run by `run.sh` (about 40 s). Each copies `Scan.lean` or `Templates.lean`, weakens one rule, compiles the copy alone with the package's other `AchatesProof` oleans linked beside it, and runs `run.sh`. The null plants pass. Each of the 13 others fails the module its row names: judge stops below a refused node; judge reads only the first alternative of `choice`; option admitted by its prefix; scope errors dropped; imports judged in the entry only; missing suite module taken as a library import; `imp[3]` for the module name; no kind test in `verify`; no kind test for a witness's target; a kind added; a kind dropped; an option added; a root added. |

Not judged here: whether each listed kind runs no code the file supplies. That is the reading the verdict records. This
round has no fixture that tries to run code of the file past the list (see the verdict, "What this round did not try").
