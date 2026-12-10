# M8-T5l: the parser-based source judgment

Base: `0de268dc6` (`Merge M8-T5k`). Design: branch `M8-T5`,
`plan/M8-tasks.md`, M8-T5l; `docs/notes/m8-t5b-binding.md`, round 6,
"The scan", "The check" and Tests item 12; `docs/promise/proof-templates.md`
sections 1, 2 and 5. No schema, fingerprint, promise or fixture was changed.

## API inspection (pinned Lean v4.34.1)

The sources inspected are under the toolchain's `src/lean/Lean/`:

- `Parser/Module.lean`, `parseHeader` (75), `parseCommand` (135): the header
  parser reports positional errors and returns the parser state at the body;
  command parsing takes the environment, options, namespace and open declarations.
  Parsing recovers after errors, so an error must itself refuse the file.
  Only `Command.eoi` ends this scanner; an `exit` or a late `import` is judged
  rather than hiding the remainder of the file.
- `Elab/Import.lean`, `HeaderSyntax.imports` (30): implicit Init imports are
  included (unless `prelude`); public/meta/import-all flags are retained.
  The closure parses suite headers and substitutes their non-suite imports;
  a cycle or a missing `ProofRegression` module refuses it. It imports no suite
  module, including while reading a dependency's header.
- `Elab/Frontend.lean`, `processCommand` (65) and `runCommandElabM` (37): the
  command state supplies the parser's namespace and scoped syntax. This scan
  elaborates an admitted whole top-level namespace/section/end/open only.
  It never elaborates `Command.in`, whose entire body is parsed and judged.
  The Lean.Order bottom-notation test distinguishes activating scoped syntax
  from a parser error.
- `Elab/Command.lean`, `elabCommandTopLevel` (841): errors may be logged in
  command state rather than thrown. Both logged errors and exceptions refuse.
- `Declaration.lean`, `ConstantInfo`: `thmInfo` is distinct from `defnInfo`,
  `opaqueInfo` and `axiomInfo` even when their types are propositions. `verify`
  checks the declaration kind before inspecting tags or holes, and checks a
  witness's target kind as well. Guarded tests restore the environment after
  inserting a temporary axiom or setting a test tag.

## Driver interface

`AchatesProof.Scan.importClosure suite file` returns `imports` and `refusals`.
The script must refuse on any refusal **before** loading imports. It makes an
import environment from exactly those non-suite imports with extensions loaded,
then calls `scanFile suite file env`. `scanSource env file source` is the same
parser loop with measured kinds/command count, used by the census driver.
The environment is trusted input from the driver. The library never enables
initializer execution or imports modules. `importClosure`'s optional reader
permits the in-memory cycle/missing-header tests; its default is the file reader.

Refusals retain file, one-based line, zero-based column, subject and list name.
`judge` visits every node, including children of a refused node; leaves are
inert. It separately reads `Command.set_option`'s identifier with Lean's own
identifier representation. Only linter.unusedVariables and maxRecDepth pass.

## Vocabulary measurement and the spelling correction

All 157 names of the design note remain verbatim. The strict snapshot scan
exposed one spelling error in that note: `«term∃_, _»` contains a space, but the
pinned parser produces `«term∃_,_»`. Initial measurement mode counted kinds but
ignored kind refusals, so its zero was zero *non-kind* refusals, not admission.
The final strict scan is the admission result below. Decision **M8-T5l** records
the correction: retain the note's name and add the pinned spelling. The source
`Init/NotationExtra.lean:89` expands exactly this existential notation to
`Exists` using `expandExplicitBinders`; it executes no file-supplied code. A
new guarded existential test covers the actual spelling.

The full census builds the fixtures first, invokes `achates lean` once for each
of the 2,128 IR goldens and their manifests, and copies every emitted Lean file:
10,640 package modules plus 343 comment-only external templates, 10,983 total.
Internal imports are renamed to `ProofRegression.Models.C<index>.<module>`;
no term changes. Each independently emitted package is its own suite in the
census, so an accidental import into another package is refused. Header
closures give 16 distinct trusted import environments. The parser loop measures
37,600 commands and 75 kinds, of which these 17 are outside the design's list:

| Added kind | First fixture and file | Criterion |
|---|---|---|
| `str` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Core string literal elaborator returns `mkStrLit`; interpolation kinds remain refused. |
| `Lean.Parser.Term.structInst` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Structure literal/update field syntax; every field term is judged. |
| `Lean.Parser.Term.structInstFields` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Structure literal/update field syntax; every field term is judged. |
| `Lean.Parser.Term.structInstField` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Structure literal/update field syntax; every field term is judged. |
| `Lean.Parser.Term.structInstLVal` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Structure literal/update field syntax; every field term is judged. |
| `Lean.Parser.Term.structInstFieldDef` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Structure literal/update field syntax; every field term is judged. |
| `Lean.Parser.Term.optEllipsis` | `assembler/java/spec/AllStaticField.ir.json` / `Bridge.lean` | Structure literal/update field syntax; every field term is judged. |
| `Lean.Parser.Command.structure` | `assembler/java/spec/AllStaticField.ir.json` / `Types.lean` | Structure declaration/field syntax; generates data declarations, not effects. |
| `Lean.Parser.Command.structureTk` | `assembler/java/spec/AllStaticField.ir.json` / `Types.lean` | Structure declaration/field syntax; generates data declarations, not effects. |
| `Lean.Parser.Command.structFields` | `assembler/java/spec/AllStaticField.ir.json` / `Types.lean` | Structure declaration/field syntax; generates data declarations, not effects. |
| `Lean.Parser.Command.structSimpleBinder` | `assembler/java/spec/AllStaticField.ir.json` / `Types.lean` | Structure declaration/field syntax; generates data declarations, not effects. |
| `Lean.Parser.Command.optDeriving` | `assembler/java/spec/AllStaticField.ir.json` / `Types.lean` | Optional wrapper, empty in the census; derivingClass remains refused. |
| `choice` | `assembler/java/spec/VerifierChoiceClass.ir.json` / `Types.lean` | Container of parser alternatives; every alternative is judged (guarded test). |
| `«term{}»` | `assembler/java/spec/VerifierChoiceClass.ir.json` / `Types.lean` | Empty structure/collection notation constructs data. |
| `«term_\|\|_»` | `assembler/review/M2-T1d/Switches2.ir.json` / `Funs.lean` | Core Boolean disjunction; both operands are judged. |
| `Lean.Parser.Command.inductive` | `assembler/review/M6-T4c/ParamJoin.ir.json` / `Types.lean` | Kernel datatype/constructor declaration; no supplied code runs. |
| `Lean.Parser.Command.ctor` | `assembler/review/M6-T4c/ParamJoin.ir.json` / `Types.lean` | Kernel datatype/constructor declaration; no supplied code runs. |

The set has 175 names: the 157 verbatim, the 17 emitter kinds and the pinned
existential spelling. The actual snapshot/census union has 174 kinds; the
unused spelling from the note accounts for the difference. No command that
runs file-supplied code was found in the emitter output. Attributes, syntax
registration, tactic/term evaluation escapes, native_decide, config items and
all but the two named options remain outside their lists.

Extra source inspection: `Lean/Elab/BuiltinTerm.lean:198` constructs a literal
expression for `str`; `Lean/Elab/StructInst.lean:36–62` describes the field
subtrees, all visited by `judge`. The datatype additions are the sealed-class
sum types (`ParamJoin`, `Types.lean:20–22`), not a deriving handler. A guarded
choice tree containing a forbidden alternative confirms that it is visited.

## Tests and final acceptance evidence

All generated evidence stays in this worktree's `build/m8-t5l/`.
The root cold Gradle command passed, without a MutationNativeTraceTest stop.
The claim's `make t0` and hook passed (7.2 s and 5.5 s wall); the implementation's
explicit t0 passed (8.5 s wall) and its hook passed too.

```
bin/achates fixtures build --out build/fixtures
python3 docs/notes/m8-t5l/prepare.py emit
python3 docs/notes/m8-t5l/prepare.py snapshot
python3 docs/notes/m8-t5l/prepare.py plants
(cd lean && lake build AchatesProof)
python3 docs/notes/m8-t5l/scan-processes.py --measure-census build/m8-t5l/census.tsv
python3 docs/notes/m8-t5l/scan-processes.py --scan-census build/m8-t5l/census.tsv
(cd lean && lake env lean --run ../docs/notes/m8-t5l/scan.lean --scan ../build/m8-t5l/snapshot.tsv)
(cd lean && lake env lean --run ../docs/notes/m8-t5l/scan.lean --scan ../build/m8-t5l/plants/admitted.tsv)
(cd lean && lake env lean --run ../docs/notes/m8-t5l/scan.lean --scan ../build/m8-t5l/plants/refused.tsv) # expected exit 1
scripts/exec-keywords.sh
make proofs
```

Fixture build: 2,215 built, zero errors, 2,019 compile memos reused.
Emitter: 2,128 goldens, 10,983 Lean files, zero emitter refusals.
Measurement: 10,983 files, 37,600 commands, 75 kinds, zero non-kind refusals,
16 environments, 91.52 s wall. Strict census scan: all 10,983 admitted,
zero refusals, 97.72 s wall. Strict snapshot scan: all 39 admitted, zero
refusals, five import environments. The snapshot has 11 statement modules,
27 model modules and main's root module. Its revisions are:

- base `0de268dc6053971a7494728429ec66f4ae0b4d08`;
- M8-T3a `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`;
- M8-T3b `132a3b71ee58fefa2b816ed46a0d8db642d8441d`;
- M8-T3c `c8f261e6e0f015c04062986ab9e5f57be85f9889`;
- M8-T5 `52d8c0dd177950421c77c1048de4ba1a22fee705`.

`ScanTest.lean` builds. It covers the 20 plant rows, nested interpolation,
all former command/attribute spellings, options, positional import/parse errors,
namespace/scoped syntax and in-commands, header cycles/missing modules/refused
roots, and kind refusals for a tagged def, opaque, witness-on-def and temporary
axiom. The local tagged theorem/witness pair is reverified; TemplatesTest still
reverifies its entire local matrix at zero, one and two parameters. Actual
pinned parser names in the table include `Lean.Parser.Term.attrInstance`,
`Lean.Parser.Command.guardCmd`, `Lean.byElab`, and `Tactic.tacticSorry` for a
`tactic` sorry versus `Term.sorry` for a term. Expected kinds ending in a
forbidden keyword are string data too, because exec-keywords scans quoted Name
components. No guard or comparison was changed.

Former command/attribute names were generated from M8-T5k's lists at `0de268dc6`,
not retyped, including quoted commands and each attribute with/without local,
scoped and guillemets. This data remains when M8-T5m removes the old lexer.
Review plants are copied with `git show M8-T5:<path>`, never edited in fixtures.
Their only possible effects are log messages or build errors. The AchatesExec-only
file containing a function/identifier `jstep` passes in AchatesExec's own parser
environment, as does the review model. The four import-Lean plants are refused
at their import root; the module tests additionally inspect the nested offending
syntax. The exact RootVacuous plant is refused at its unlisted `contradiction`
kind. For M8-T5m's separate witness-listing test, a copy using the already
admitted `cases hpre` can reach that test without expanding this list.

The first full-census driver retained import environments and was terminated
at the memory cap; a second header pass over one combined table was stopped
for quadratic lookup; a grouped inline process then exited 137 after 10,980
files because import data is also retained process-wide. These are incomplete
attempts, not admission evidence. The final driver runs each of the same 16
import groups in a fresh process, and treats each emitted package independently.
No input count, CPU share, memory limit or time budget was raised.

Checkout `make proofs` and `scripts/exec-keywords.sh`: exit 0. The three-prover
snapshot's `lake build AchatesProof ProofRegression` and `make proofs`: exit 0,
model regeneration and audit ok, 12 statements and 12 witnesses. The final
listing over all 39 modules reports 24 verified and zero refused. Its main
scripts and the promise draft run unchanged in the snapshot.

```
(cd build/m8-t5l/snapshot/lean && lake build AchatesProof ProofRegression)
(cd build/m8-t5l/snapshot/lean && lake env lean --run ../scripts/check_statements.lean $(cut -f1 ../../snapshot.tsv))
ACHATES_CLI="$PWD/bin/achates" bash build/m8-t5l/snapshot/scripts/proofs.sh --root build/m8-t5l/snapshot
```

## Raw evidence

Raw output is not committed. The files below are regenerated by the commands
above. The single foreground gate counts over budget only; all 172 rows are
ok, 71 memoized. [Full gate record](m8-t5l-gate.md).

| File under `build/` | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5l-fixtures.log` | 190734 | `f33068965e82464342f4d7da20e7a442ac91b6c37784658af7c6fd51dddd3768` |
| `m8-t5l/emitter.log` | 1272112 | `64ad128b63028917c8363a6357a4d16c4fc45dd379c1476ca9d5c5d8a194ed8b` |
| `m8-t5l/census-kinds.log` | 9318 | `bc83de7b93a520a61aa3864d31081071a1bb47b2b9deae9f0b7546d269eccb5f` |
| `m8-t5l/census-scan.log` | 621 | `37afef94ef17b520674390d96554fd673aa76e66d028f34e60aa4e11d738d113` |
| `m8-t5l/snapshot-scan-final.log` | 212 | `d86c71dfe1454b46758d03be0754b165998e9ec3d8507009e447501b7cbca5d4` |
| `m8-t5l/snapshot-build-final.log` | 34832 | `312cfd6a907e42c4216246caeaf877c85d2ec39c40fc683ea5679d1eb124be66` |
| `m8-t5l/snapshot-statements-final.log` | 27030 | `19f9c41befa848cf9aa7ffb6116e389562fc1766688fbe51e881daaecf5a08b5` |
| `m8-t5l/snapshot-proofs-final.log` | 37832 | `b7964f6f13da529c4172ecdfd7d78f95a3406e7ded0e3c22a20858baeb75c8ac` |
| `m8-t5l/keywords.log` | 18 | `27230cf869181f778d43c19391f4afab78f0d7ab55a380fa1beba4fb021a93a7` |
| `m8-t5l-library.log` | 34093 | `4f371892ea9b1f9559d10849ec1b63b939a7e82b255e33bf5bab4ab672ec3e8e` |
| `m8-t5l/gate.log` | 1643946 | `ff465ad75ba24ef99ebf7a518575b8e028ce0806673751af7a626f60606cf034` |
