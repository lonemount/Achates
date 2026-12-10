# C2-T2c — the patches of the validation check's catalog entries

The review: `docs/reviews/C2-T2c.md`. The patches: `mutation/patches/tvcheck/<id>.patch`, one for each `lean-patch` entry of
`mutation/catalog.toml` (component `tvcheck`, C2-F1), each a change of `lean/AchatesProof/TvCheck/`.

**The property** (`plan/C2-tasks.md`, "C2-T2c", items 1 and 3; `docs/mutation.md`, "The `tvcheck` component"). Each patch plants
exactly its entry's `bug`, no more and no weaker: the validation check built with it accepts what the entry says the planted check
accepts and refuses what it says it refuses, and answers as the unplanted check on everything else. A patch that plants nothing a
package can show is recorded `survived` by every run, a survivor no suite can catch (`plan/C2-tasks.md`, "C2-T2d": every entry
caught at deep).

**How it is judged.** `run.sh [<repo root>]` is the gate's part (python3 and git, under a second): `tools/tvpatches.py`, the entries
and the patches one to one, each patch's shape, a strict apply, and the changed lines against the pins
(`expected/changed-lines.sha256`, `expected/patches.tsv`): a patch whose changed lines are not the ones the review read fails until
it is read again and re-pinned. `run.sh --deep [<repo root>]` runs the witnesses: 28 packages (`tools/witness.py`: the package that
`bin/achates lean` writes for `inputs/plant.ir.json`, one method that returns 0, with one edit each; a manifest or an IR file beside
it where the witness changes those; and the golden `javac/java/spec/TvNearAliasPair`, unedited), each through the unplanted check
and through the check built with each patch, in a scratch root whose `lean/` is a copy (the checkout's is never patched).
`expected/verdicts.tsv` has the unplanted check's verdict of every witness and, for each entry, the witnesses whose verdict its
plant must move; every other witness must keep the control's verdict (`tools/verdicts.py`).

No file here carries the fixture marker: the judged inputs are packages made at run time under `build/`. No timed assertion.

The deep part runs the check one witness at a time: one run holds up to 5.9 GB under the plant of `tvcheck-replay-trusts-olean`
(measured), and three at a time were ended by a 16 GB container's memory limit in round 1 (the verdict then reads `stage2.run`, a
stage that ended without its own refusal). It is 20 x 28 runs of the check and 19 builds of it: over an hour.

## The witnesses

| Witness | What it is | The unplanted check |
|---|---|---|
| `honest` | the package as `achates lean` writes it | validated |
| `gold` | the golden `TvNearAliasPair`: two ACCEPTED methods, `writes` `[a]` and `[a, b]`, eight words each | 2 validated |
| `m-writes` | the manifest says `writes = ["x"]`; the theorem states none | `statement.term [5]` |
| `m-less`, `m-more`, `m-swap` | the manifest's `assumes` without its last word; with `closed_world` after it; its first two words in the other order | `statement.term [6]` |
| `m-digest` | the manifest's `ir_sha256` is another digest | `manifest.digest` |
| `ir-bytes` | the IR file with one more line end: the same document, another digest | `manifest.digest` |
| `p-sha` | the package's `Ir.sha256` is another digest; its `Ir.doc` is the file's | `ir.term Ir.sha256` |
| `p-doc` | the package's `Ir.doc` and function return 1; the IR file returns 0 | `ir.term Ir.«#method0»` |
| `t-alias` | `<fn>.tv`'s type is a reducible name of the package's (`abbrev rv.Stmt`) for the statement | `statement.term []` |
| `t-swap` | `<fn>.tv` is about another function | `statement.term [4]` |
| `i-funs`, `i-alias` | a `Sem.Abs` instance of a type of the package's in `Funs`; the same under a reducible name of the class | `instance.module` |
| `i-high` | `Tv` declares `instance (priority := high) : Sem.Abs JInt` (the library's class and type, the library's value); `<fn>.tv`'s statement is elaborated after it, so the package's instance stands in its interpretation; proved honestly | `instance.module` |
| `i-other` | `Funs` declares the same for `Sem.Abs JLong`, which the function does not use | `instance.module` |
| `i-name` | a module of the package's declares a `Sem.Abs JInt` instance under a library constant's name (`Sem.tv`) | `kernel Sem.tv` (declared twice) |
| `a-sorry` | a false theorem by `sorry` | `axioms.standard sorryAx` |
| `a-bv`, `a-native` | a compiled `bv_decide`, a `native_decide`, inside an honest proof | `axioms.standard`, the certificate axiom of each |
| `a-lemma` | a false theorem from a lemma of `Tv` that rests on an axiom of the package's | `axioms.standard rv.cheat` |
| `a-direct` | a false theorem whose own value names that axiom | `axioms.standard rv.cheat` |
| `t-extra` | a second `Sem.tv` theorem in `Tv`, about a function of no manifest entry, from an axiom | `theorem.extra` |
| `t-twin` | a second `Sem.tv` theorem in `Tv` with the method's own statement, under another name | `theorem.extra` |
| `t-missing` | no theorem and no record | `theorem.missing` |
| `t-uncovered` | no theorem, and the emitter's record of an uncovered construct | 0 validated, 1 uncovered |
| `k-tv` | `<fn>.tv` itself added without the kernel's check (`debug.skipKernelTC`, a proof that is no proof) | `kernel rv.Plant.value.tv` |
| `k-dep` | a theorem `rv.cheat : False` of `Funs` added so, and `<fn>.tv` proved from it | `kernel rv.cheat` |

## What each plant moves

Measured in round 1 (every patch through every witness; `expected/verdicts.tsv`). "Accepted" is exit 0 with every ACCEPTED entry
validated. A witness not named for an entry keeps the control's verdict under its plant.

| Entry | Witnesses its plant moves | Read against the `bug` |
|---|---|---|
| `tvcheck-assumes-drop-last-word` | `m-more` accepted; `honest`, `gold` refused `statement.term [6]` | the built `<words>` is one word short: a theorem about one fewer word passes, the honest one does not |
| `tvcheck-assumes-add-word` | `m-less` accepted; `honest`, `gold` refused `[6]` | `no_oom` once more at the end |
| `tvcheck-assumes-swap-first-two` | `m-swap` accepted; `honest`, `gold` refused `[6]` | the first two words in the other order |
| `tvcheck-writes-drop-first` | `m-writes` accepted; `gold` refused `[5]` (`honest`, which writes nothing, stays) | the built `<writes>` misses its first position |
| `tvcheck-id-other-method` | `gold` refused `[2]` at its second method (`honest`, one method, stays) | `<id>` is the first ACCEPTED method's |
| `tvcheck-digest-not-compared` | `m-digest`, `ir-bytes`, `p-sha` accepted (`p-doc` stays refused: the document is still compared) | neither the manifest's `ir_sha256` nor the package's `Ir.sha256` is compared with the file's digest |
| `tvcheck-doc-from-package` | `p-doc` accepted; `p-sha` accepted too | the package's `Ir` module is not compared with the writer's terms (the whole module: observation O1 of the review) |
| `tvcheck-type-defeq-not-equal` | `t-alias` accepted (`t-swap` and the four manifest witnesses stay refused) | a type that unfolds to the statement passes; another statement does not |
| `tvcheck-theorem-name-only` | `t-swap`, `t-alias`, `m-writes`, `m-less`, `m-more`, `m-swap` accepted (the axiom witnesses and `t-missing` stay refused) | the type under the method's name is not compared at all |
| `tvcheck-instance-funs-admitted` | `i-funs`, `i-alias`, `i-other` accepted (`i-high`, whose instance is in `Tv`, stays refused) | an interpretation instance in `Funs` is not refused |
| `tvcheck-instance-library-replaced` | **the entry asks:** `i-high`, `i-other` accepted (`i-funs`, an instance of a type the library has none for, stays refused). **The patch of round 1 moves nothing** (finding F1); `repair/tvcheck-instance-library-replaced.patch` moves exactly these two | a package instance of the library's class and type is taken as the library's, stands in the interpretation and is admitted |
| `tvcheck-replay-skips-dependency` | `k-dep` accepted (`k-tv` stays refused: `Tv` is still replayed) | the declarations of the other modules are not handed to the kernel |
| `tvcheck-replay-trusts-olean` | `k-tv`, `k-dep` accepted | none is |
| `tvcheck-axiom-sorryax-admitted` | `a-sorry` accepted | `sorryAx` beside the three |
| `tvcheck-axiom-bvdecide-admitted` | `a-bv` accepted (`a-native` stays refused) | `bv_decide`'s certificate axioms only |
| `tvcheck-axioms-direct-only` | `a-lemma` accepted (`a-direct`, `a-sorry`, `a-bv`, whose theorem names the axiom itself, stay refused) | the axioms of the declarations the theorem rests on are not read |
| `tvcheck-two-theorems-one-method` | `t-extra`, `t-twin` accepted | a second `Sem.tv` theorem of `Tv` is not refused |
| `tvcheck-missing-theorem-validated` | `t-missing` accepted, 1 validated (`t-uncovered` stays 0 validated, 1 uncovered) | an entry with no theorem and no record counts as validated |
| `tvcheck-refusal-exit-zero` | every refused witness (25): the same rule on the same line, exit 0 | a refusal in the `--package` mode ends with exit 0 |

The three `assumes` plants also turn the later rule of eleven refused witnesses into `statement.term [6]` (the statement is compared
before the document and the axioms are read), which the file pins too.

## Files

`run.sh`; `reads` (the gate part's); `tools/tvpatches.py` (the gate part's judge; `--pin` prints a patch's pin lines);
`tools/witness.py` (writes the witnesses; judges nothing); `tools/verdicts.py` (a run's verdict line, and the judge of the deep part);
`inputs/plant.ir.json` (one method, `return 0`: review/M12-T7b's input); `expected/changed-lines.sha256`, `expected/patches.tsv`,
`expected/verdicts.tsv`; `repair/tvcheck-instance-library-replaced.patch` (finding F1's repair, word for word: the file that
`mutation/patches/tvcheck/tvcheck-instance-library-replaced.patch` becomes; its pins are the ones filed).
