# Review fixtures for M8-T5j

Task M8-T5j (`lean/AchatesProof/Templates.lean`, builder-trusted): the tag is data, `AchatesProof.Templates.verify`
recomputes a tagged statement or witness from its record, and both commands run it on their own output.
The spec is `M8-T5:docs/promise/proof-templates.md` at `32ad3a4be`, sections 1, 2 and 5, and decision "M8-T5b", round 5,
item 42. The design is `m8-t5b-binding.md`, steps 7 and 8, "The check" and test 11, as amended at round 5.
The verdict is in `docs/reviews/M8-T5j.md`.

**The property.** Whatever route a tag came by, a declaration carrying it passes `verify` only when two things hold.
First, every rule of section 2 that is a property of its recorded terms or of the environment holds:
- the model by provenance, judged from the statement's module and not from the checker's;
- the binders' count, names and exact types;
- each hole closed, typed and reaching no root;
- `fn`'s module, the template's holes, and the fingerprint.

Second, its type is, as the same expression, the schema at the recorded holes.
A witness passes when its target is such a statement, its inputs pass the same rules, and its type is `pre` at its inputs.
Each command runs `verify` on what it declared, so nothing a command writes passes the command and fails the check.

`run.sh [<repo root>]` builds `AchatesProof` with lake. It then compiles the modules below with plain `lean` into a
temporary directory, and any message fails. The run takes about 4 s wall and 3 CPU s. `REVIEW_M8T5J_PLANT=<olean dir>` puts a
planted `AchatesProof/Templates.olean` first.

| File | What it holds |
|---|---|
| `lean/ReviewM8T5j/Models/Funs.lean` | Stand-in models under `ReviewM8T5j.Models` (`g`, `h`, `k`, `k.loop0`, `k2`, `seven`). Not judged. |
| `lean/ReviewM8T5j/Cmd.lean` | Helpers. `#review_refused "<prefix>" in <cmd>` requires that the command fail with that message, then restores the state. `#review_no_capture <d> like <ref> in <cmd>` requires that the command is either refused or declares `<d>` alpha-equivalent to `<ref>`. Not judged. |
| `lean/ReviewM8T5j/Honest.lean` | Statements and witnesses written by the commands: four templates, zero to two parameters. The binder names are `Exists`, `Eq`, `And` and `JResult` (names the schemas' notation uses) and the keyword `«end»`. `#check` pins each type. |
| `lean/ReviewM8T5j/Planted.lean` | Tags set by the public setters on real theorems. Each record breaks one rule, and each type is an honest type with one constant or subterm changed: p1 type, p2 model prefix, p3 model module, p4 binder type (`BitVec 32`, JInt unfolded), p5 reach, p6/p7 fn module (a model, a library function), p8 holes, p9 fingerprint, p10 another root's `Models`; w1 input reach, w2 loopInv input, w3 witness type, w4 untagged target, w5 arity, w6 input type; b1 both tags. Nothing in it calls `verify`. |
| `lean/AchatesProof/ReviewM8T5jImport.lean` | `verify` on the imported records, from a module rooted at `AchatesProof`. The 7 honest statements and 7 witnesses pass, and each plant is refused by its rule (`#guard_msgs`). This module is compiled but never imported: its olean is written off the search path. |
| `lean/ReviewM8T5j/Command.lean` | The commands checking their own output. An `include`d section variable makes the witness theorem `False → pre w`, and the witness command's `verify` refuses it. The statement command is unaffected by section variables. A hygienic binder `r` (M8-T5i's O1) is refused or declared without capture. |
| `tools/plants.sh <root> <fresh dir>` | Not run by `run.sh` (about 75 s). It runs 14 plants of `Templates.lean`, each removing one rule, plus the null plant. Each of the 14 makes the set fail at its fixtures, and the null plant passes. |
| `tools/audit-internal-name.sh <snapshot> <fresh dir>` | Not run by `run.sh` (about 70 s). It reproduces observation O1 (outside this diff): a statement named `_nd` passes `make proofs` with a `native_decide` step, while the same proof named `nd` is refused by the audit. It exits 1 while O1 is open. |
