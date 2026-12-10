# Review fixtures for M8-T5n

Task M8-T5n (builder-trusted) changes three things in the library:
- `lean/AchatesProof/Scan.lean`: `nativeReductionNames`. `judge` refuses any identifier leaf with a name component in
  that set, and `Lean.Parser.Tactic.contradiction` is admitted.
- `lean/AchatesProof/ScanTest.lean`: the measurement of the set, plus the round-7 cases.
- `lean/AchatesProof/BuildConfig/`: byte copies of `lean/lakefile.toml`, `lean/lake-manifest.json` and
  `lean/lean-toolchain`.

The spec:
- `plan/M8-tasks.md` on branch `M8-T5`, M8-T5n;
- `docs/notes/m8-t5b-binding.md` at `df0c21553`: "The tree, the names and the configuration (round 7)" and Tests,
  item 13;
- `docs/promise/proof-templates.md`, sections 1 and 5.

The verdict is in `docs/reviews/M8-T5n.md`.

**The property.**
- The scan admits no identifier with any name component in `reduceBool`, `reduceNat`, `ofReduceBool` or `ofReduceNat`,
  at any depth.
- Those four are the measured set over every module a suite file can import.
- The library's own test measures that whole environment. A toolchain or library change that adds a constant whose
  type or value refers to `Lean.reduceBool` or `Lean.reduceNat` therefore fails the test module, whatever that
  constant's last component (round 2, F2).
- `lean/AchatesProof/BuildConfig/` holds exactly `lean/`'s three configuration files, byte for byte, as regular files.

`run.sh [<repo root>]` builds `AchatesProof` with lake. It then runs each module below with plain `lean`, and any message
fails. Then the collide step, then `BuildConfig/`. The run takes about 30 s wall: about 14 s in `Census.lean`'s one import
of every candidate module and about 14 s in the collide step's compile of `ScanTest.lean`.
`REVIEW_M8T5N_PLANT=<olean dir>` puts a planted `AchatesProof/` olean directory first. `REVIEW_M8T5N_MODULES` picks the
modules to run (default `Leaf Census`); when it is set, the collide step is skipped.

| File | What it holds |
|---|---|
| `lean/ReviewM8T5n/Leaf.lean` | The leaf rule at every depth. Each plant must be refused at the identifier's own line and column, with `list = nativeReductionNames` and `subject` the parsed name. Since M8-T5q (decision "M8-T5b", round 8, item 79), the whole line must also read `<file>:<line>:<col>: <identifier> in nativeReductionNames (the component <c>)`, where `<c>` is the first of the identifier's components among the four, written in the fixture. The hand-built trees get the same check with `:0:0`. The positions covered: a dot identifier, field access, `(x).f`, `|>.f`, a named argument, a structure-instance field, a binder, a match arm, `@`, `.{u}`, ``` `` ```, a numeric suffix, `?x` and an anonymous constructor in an `if`. Also a declared name, `where`, `let rec`, a namespace body, `namespace`/`section`/`end` names, `open (…)`/`hiding`, a `set_option` name, `achates_theorem`'s `model :=` and `achates_witness`. Also tactics nested under `first` and `▸`, `unfold`, `simp only`, `rw [….eq_def]`, `have` under two `open … in`, and `#eval`. Hand-built trees: the second alternative of `choice`, an identifier below a refused node below `choice`, a numeric component, macro scopes, and raw text `x` over the parsed name `Lean.reduceBool`. The controls are admitted: `reduceBoolX`, `xreduceNat`, `ofReduceNat'`, `reduceBool_lemma`, a string, a doc comment, and `«Lean.reduceBool»`, a single component. A `#check` shows Lean does not resolve that last one. |
| `lean/ReviewM8T5n/Census.lean` | (1) **Coverage (F1).** Each module of the package build (`AchatesProof`, `AchatesExec`) and of the toolchain (`Init`) whose import the scan admits must be in the import closure of `AchatesProof.ScanTest`. That closure is read from the headers of the imported modules. Failed in round 1 (F1): 30 of 713 were outside it, among them `AchatesProof.Array` and `AchatesProof.Compare`, which the prover heads import. Passes since round 2, which imports every module. (2) **The census itself, over all 713 at once**, must give exactly the four last components, and exactly the four whole names `Lean.reduceBool`, `Lean.reduceNat`, `Lean.ofReduceBool`, `Lean.ofReduceNat` (round 2). It passes: only `Lean.ofReduceBool` and `Lean.ofReduceNat` refer. |
| `run.sh` (collide step, F2) | `CommonSpecs.lean` plus `def ReviewM8T5n.Hide.reduceBool (b : Bool) : Bool := Lean.reduceBool b` and `def reviewM8T5nWrap (b : Bool) : Bool := ReviewM8T5n.Hide.reduceBool b`, compiled alone beside links to the package's other oleans. The product's `ScanTest.lean`, compiled fresh against it, must fail and name `ReviewM8T5n.Hide.reduceBool`. **Fails on `7b239a4c0`:** the referrer's last component is one of the four, so the test's last components do not change and it builds with exit 0, while the scan admits a suite file naming `reviewM8T5nWrap`. A `private def reduceBool` helper has the same last component. Passes since `454ca8000` (round 3), which pins the whole names too. |
| `run.sh` (shell part) | `BuildConfig/` must hold exactly `lake-manifest.json`, `lakefile.toml` and `lean-toolchain`. Each must be a regular file, not a link, equal to `lean/<name>` (`cmp`). |
| `tools/plants.sh <root> <fresh dir>` | The reviewer's plants. `run.sh` does not run them. The null edit to `Scan.lean` passes `Leaf.lean`, and each of five weakenings fails it: last component only, no descent below a refused node, one name dropped, substring match, raw text instead of the parsed name. Since M8-T5q these rows anchor on `judge`'s `find?` line, and a sixth row, the line before M8-T5q (`<identifier> outside nativeReductionNames`), must fail `Leaf.lean` too. Two plain library plants append `def reviewM8T5nNative (b : Bool) : Bool := Lean.reduceBool b` to a module, `AchatesProof.CommonSpecs` (inside the root's closure) and `AchatesProof.Array` (outside it). The product's `ScanTest.lean` compiled fresh must fail and name the constant. On round 1's branch the `Array` row built with exit 0 (F1); since round 2 both fail as they should. The collide row appends the collide step's two definitions to `AchatesProof.Array`: `ScanTest.lean` builds with exit 0 on `7b239a4c0` (F2). Round 3 added two rows. The private row appends `private def reduceBool` in `namespace AchatesProof` and a wrapper to `AchatesProof.Array`. The decls row appends six referrers of other declaration kinds to `AchatesProof.CommonSpecs`: an opaque body, a theorem's proof, a theorem's statement, a structure field's default, an unsafe def, and a constructor, which has a type and no value. Dropping `allowOpaque` from the test loses the opaque one, and dropping its type test loses the constructor. In every row the scan admits a suite file that imports the module and names the definition. Both `Census.lean` and `ScanTest.lean` must name each planted constant. Every row passes on `454ca8000`, and all 16 pass on `0df3808b6` (M8-T5q). About 165 s. |

Not judged here: the kernel's native-reduction primitives, which live in C++ and are not shipped with the toolchain.
They were read from Lean's `reduceNative?` (`Lean/Meta/WHNF.lean`) and from the strings in `libleanshared.so`; see the
verdict.
