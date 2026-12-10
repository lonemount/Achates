# Review fixtures for M8-T5q

Task M8-T5q (builder-trusted) changes the refusal line of the scan's fourth list in `lean/AchatesProof/Scan.lean`.
`Refusal` keeps the first matched name component. An identifier refused by `nativeReductionNames` now reads
`<file>:<line>:<col>: <identifier> in nativeReductionNames (the component <c>)`. `lean/AchatesProof/ScanTest.lean`
pins five such lines.

The spec:
- `plan/M8-tasks.md` on branch `M8-T5`, M8-T5q;
- decision "M8-T5b", round 8, item 79 (`docs/decisions.md` on branch `M8-T5`);
- `docs/promise/proof-templates.md` section 1 at `90f742679`.

The verdict is in `docs/reviews/M8-T5q.md`.

**The property.**
- An identifier refused by the deny list reads `<file>:<line>:<col>: <identifier> in nativeReductionNames (the
  component <c>)`. `<identifier>` is the parsed name as Lean prints it. `<c>` is the first whole component of that
  name, left to right, that is one of the four.
- Every other refusal keeps `<subject> outside <list>`: the three allow-lists, and also the parser/scope and
  import-closure lines.
- Which identifiers are refused, and where, does not change.

`run.sh [<repo root>]` builds `AchatesProof` with lake, runs `Line.lean` with plain `lean` (any message fails), then
runs the scan step. It takes about 3 s.
`REVIEW_M8T5Q_PLANT=<olean dir>` puts a planted `AchatesProof/` olean directory first and skips the scan step.

| File | What it holds |
|---|---|
| `lean/ReviewM8T5q/Line.lean` | Whole lines, compared as strings, from the library's `scanSource`, `judge` and `importClosure`. Nothing is elaborated. The four components are written in the fixture, not read from the library. (1) **One file holding every relation**, with exact expected lines: several of the four in one name, where the first one is reported wherever it stands (`reduceNat.ofReduceBool`, `Lean.ofReduceNat.reduceBool.reduceNat`); one at the end (`x.y.reduceBool`); a component Lean escapes (`Lean.«reduce Bool».reduceBool`, `ofReduceNat.«x y»`); quoted `Lean.«reduceBool»`; a column after letters of two bytes; `#eval` (the kind is refused `outside`, the identifier `in`); `set_option reduceBool` (the same identifier refused by two lists, one line each); `maxHeartbeats` (`outside admittedOptions`); `open … in`; a declared name; `achates_witness`. The controls are `Lean.«reduceBool.x»` (one component) and `reduceBoolX.xreduceNat.ofReduceNat'`. (2) **Every name of one to three components** (700 names). Plain spellings use the four plus `Lean`, `x` and `_root_` (`_root_` only as a prefix); quoted spellings use the four plus `Lean`, `«x y»` and `«reduceBool.x»`. A name with any of the four gives exactly the rule's line, built from its components; every other name gives no line. (3) **Hand-built trees**: numeric components, macro scopes (the four in the name, and in the scope's module), and a `choice` alternative below a refused node, with `:0:0` lines. (4) **The import closure**, read from memory: `Lean outside admittedImportRoots`, `Std.reduceBool outside admittedImportRoots`, the missing-import line and the cycle line, all with the old form. (5) **A scope error and a parse error**: each line ends in ` outside Lean parser/scope`, and the identifier after them still gets the deny-list line. |
| `run.sh` (scan step) | The product's own route. `scripts/check-proof-statements.sh --scan` runs on a suite of three files written to a scratch directory: `Native.lean` (deny-list, kind and option refusals, including `_root_.Lean.«reduceNat»` after letters of two bytes), `Root.lean` (`import Lean`) and `Ok.lean` (admitted). It must exit 1 with nothing on standard output. Its standard error, sorted, must equal `expected/scan.txt`, the count line included. |
| `expected/scan.txt` | The ten lines of the scan step, sorted with `LC_ALL=C`. |
| `tools/plants.sh <root> <fresh dir>` | The reviewer's plants; `run.sh` does not run them. Each row copies `Scan.lean`, makes one edit, and compiles the copy alone beside links to the package's other oleans. The null edit passes `Line.lean`, and each of these nine fails it: the old line; the last match instead of the first; the whole name as the component; `in` for the allow-lists; `repr` of the component; no component; the raw spelling as the subject; the name unescaped; `ofReduceNat` dropped from the membership test. About 16 s. |
| `tools/differential.sh <root> <base rev> <fresh dir>` | The reviewer's differential; `run.sh` does not run it. It compiles the base's `Scan.lean` the same way and scans one corpus with both libraries. The corpus is every source in review/M8-T5n's `Leaf.lean`, the product's `ScanTest.lean` (`refusedNative`) and this set's `Line.lean`, plus the 700 names: 745 sources. The checkout's lines, with the new form rewritten to the old one, must equal the base's byte for byte. Against `36586939d`: 697 deny-list lines and 30 other lines, all equal. Against `HEAD` it reports WRONG, as it should. About 2 s. |

`reads`: `lean`, and the scan route's three scripts: `scripts/check-proof-statements.sh`, `scripts/proof-suite.sh`
and `scripts/scan_sources.lean`. If that route comes to run Lake through another script (M8-T5p's `scripts/lake.sh`),
the declaration must name that script too. `--prove-reads` would then fail in its copy, which lacks it.
