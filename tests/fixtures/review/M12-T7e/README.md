# M12-T7e review set: the words audit over the manifest

Round 1 of `docs/reviews/M12-T7e.md` (the findings F1 to F4 and their repairs are there).

**The property.** The words audit compares the `assumes` of every ACCEPTED entry of the manifest that the route hands
`scripts/tv-check.sh` (in `make proofs` each model's golden manifest, in the deep tier's worker the fixture's), uncovered
entries included, with `Sem.expectedWords` on the package's `Ir.doc`, the document whose term the validation check held.
`Ir.entries` is no input; an ACCEPTED entry whose method the document lacks is refused; nothing that the package holds
(a table, an attribute, code of its own) decides what the audit reads or whether it runs. The header of `scripts/lake.sh`
names the starts of `lean` that are no call of the script as the code has them.

## Files

| File | What it is |
|---|---|
| `run.sh [--deep] [<root>]` | the driver; the gate runs it without `--deep`. `CASES="words worker proofs" run.sh --deep` selects groups of the deep part. |
| `inputs/WordsAudit.java` | the subject: `first(int[])` owes `nonnull(p0)`, `unshared(p0)` and the three global words, `zero()` the global words alone. No fixture marker: it is the source of the IR below, judged by nothing here. (With the marker and a header, `achates evidence` judged its two methods on the branch: 2 pass.) |
| `inputs/words.ir.json` | the IR of that file (`javac`, then `achates extract` with both entries); the deep part's `source` case derives it again and compares. |
| `tools/plants.py` | the plants: a package part (the emitter's side) and a manifest part (the checker's side); its header lists them. |
| `tools/emitter.sh` | a stand-in for `bin/achates` as a wrong emitter whose checker wrote the manifest: the real command, generation with the checker's own manifest, then the package part. |
| `tools/lake.sh`, `tools/validation.sh` | the worker's `TV_LAKE` and `TV_VALIDATION` seams: the first answers the once-per-run library replay and logs the listing's arguments, the second logs its arguments and becomes `scripts/tv-check.sh`. |

No file here carries the fixture marker; no `reads` file.

## Cases

A case is one real package (written by `achates lean`, changed by `tools/plants.py`, built by `scripts/lake.sh`) and one
manifest, run through the route's two steps after the validation check (the listing with `--manifest Ir.doc <manifest>
<IR>`, then `--decide`), or through the whole worker, or through `make proofs`.

| Group | Case | Package, manifest | Wanted | Branch `7566814c5` | With the repair |
|---|---|---|---|---|---|
| gate | `compiled` (F1) | `Ir.doc` compiled as another document by `implemented_by`; `first`'s row without the words about `p0` | not accepted | **FAIL** (accepted, 2 entries audited) | pass |
| gate | `initialize` (F2) | the `Tv` module's `initialize` block writes the listing; the same manifest | not accepted | **FAIL** (accepted, 0 entries audited) | pass |
| gate | `unnamed` (F3) | a listing with no `--manifest` for the package's document | not accepted | **FAIL** (accepted, 0 entries audited) | pass |
| gate | `header` (F4) | `scripts/lake.sh`'s header and `docs/proof-regression.md`'s row against the code's starts of `lean` | the four starts named, by name; nothing said of them that does not hold | **FAIL** (four lines) | text repair |
| words | `honest`, `honest-uncovered` | the honest pair; `first` with no theorem | accepted, 2 entries | pass | pass |
| words | `form`, `form-empty` | the second opinion's form: `first` uncovered, `Ir.entries` honest, the manifest's words fewer, or none | refused, both word lists named | pass | pass |
| words | `covered`, `swap`, `twice`, `more`, `short` | the manifest's words fewer for a covered method, in another order, one twice, one more, the last gone | refused, both word lists named | pass | pass |
| words | `other` | the manifest's words name a parameter `q` | not accepted | pass (the parser's refusal) | pass |
| words | `table-empty`, `table-lies-honest` | `Ir.entries` empty, or with fewer words; the honest manifest | accepted, 2 entries | pass | pass |
| words | `table-empty-drop`, `table-partial`, `table-lies` | `Ir.entries` empty, without the row, or repeating the manifest's fewer words | refused, both word lists named | pass | pass |
| words | `lacks`, `lacks-empty` | `Ir.doc` without `first`; the honest manifest, or no word | refused by name (alone, with no word) | pass | pass |
| words | `method-compiled`, `doc-init` (F1) | the method record compiled as another; `Ir.doc` given another document by `init` | not accepted | **FAIL**, **FAIL** | pass |
| words | `compiled-honest` | the honest manifest, `Ir.doc` compiled as another document | not accepted | pass | pass |
| words | `source` | `inputs/words.ir.json` against `inputs/WordsAudit.java` (`javac`, `achates extract`) | equal | pass | pass |
| worker | `w-honest`, `w-same` | the honest unit; the listing's `--manifest` arguments against the validation check's | exit 0, row `1 2 2 0 0`; the same manifest and IR, `Ir.doc` | pass | pass |
| worker | `w-form` | the second opinion's form through the worker | stops at `manifest words or statement audit` | pass | pass |
| worker | `w-compiled`, `w-method`, `w-init` (F1), `w-initialize` (F2) | as above, through the worker; the validation check says `2 accepted, 1 validated, 1 uncovered` | exit 1, no stored pass | **FAIL** ×4 (exit 0, a stored pass) | pass |
| worker | `w-elsewhere` | the method record compiled as another in a module `Extra` | stops at `validation check` (`library.declaration`) | pass | pass |
| worker | `w-real` | the golden `javac/java/tricky/ObjectMethodCalls`: the manifest row of its uncovered `countOwn(I)I` loses `no_oom` | stops at `manifest words or statement audit` | pass | pass |
| proofs | `proofs-words` | a scratch checkout: `AlgoAdler`'s `adler32([B)I` loses its theorem, its golden manifest row the words about its parameter | `make proofs` exit 1 at step 9 after step 6 said `1 uncovered`, the document and method named | pass | not run |
| proofs | `proofs-compiled` (F1) | the same golden, the model's `Ir.doc` compiled as another document | `make proofs` exit 1 | pass: the source scan of step 3 refuses the attribute in a model's `Ir` module | not run |
| proofs | `proofs-initialize` (F2) | the same golden, the model's `Tv` module ends in the `initialize` block | `make proofs` exit 1 | **FAIL** (`proofs: ok`, `0 statements, 0 witnesses … 0 ACCEPTED manifest entries audited`) | see the review |

"With the repair" is the same `run.sh` with a scratch copy of the checkout as `<root>` whose `scripts/check_statements.lean`
has the review's patch (its section "The repair of F1 to F3") applied.

**C2-T1p (2026-11-19): the `header` case's list in the deep tier's copy.** The case lists the files of the code trees
that start the running binary (`IO.appPath`). It asked `git grep -l`, which reads the tracked files only; the deep tier
runs every set once more in a copy of the checkout without the paths its key leaves out (`scripts/gate.sh`,
`review_scratch` and `scratch_make`), and that copy is a repository with nothing added, so the list was empty there and
the case failed (C2-T1j's Red 1, in C2's run record). The list is now `git grep --untracked -l` with the same pathspec:
the tracked files and the untracked ones that no ignore rule names, which is the gate's own rule of a tree's files
(`tree_files`, and what `scratch_make` copies: `git ls-files -co --exclude-standard`). In the checkout it reads every
file it read before, and an untracked one besides; in the copy it reads the same files. The pathspec leaves out `docs`,
`plan`, the review sets and `*.md`, which covers every path the set's key leaves out but `agents/`, whose two `.toml`
the list reads: `run.sh` names `agents/`, so the key and the copy keep it. Nothing else of the case changed: the
expected four files, the pathspec and every other line are as they were. Checked by hand in a copy made by
`scratch_make` with the set's left-out paths: the set before this change exit 1 with the empty list, the set exit 0, and
with one more untracked `.lean` under `scripts/` that reads `IO.appPath` exit 1 with five files listed.

## Measures (alone on cores 16 to 19, 2026-11-13)

- The gate's part: 28 s of wall, 32 CPU seconds (three listings at about 9 CPU seconds, two package builds, the
  setup's two CLI calls); under the set cap of 60.
- `CASES=words run.sh --deep`: 220 s. `CASES=worker`: 240 s (eight worker runs). `CASES=proofs`: about 40 minutes
  (`proofs-words` and `proofs-initialize` each run the kernel replay of step 5a, about 14 CPU minutes on one core;
  `proofs-compiled` stops at step 3).

## C2-T1n (reviewer, 2026-11-27): a plant's preparation lines

Since C2-T1n the emitter writes preparation lines (`achates_tv_<name> …`) above the theorems, for the tables and the document
it emitted; a method's entry line reads its row of `Ir.entries`. The parts of `tools/plants.py` took a theorem away and
changed a table or the document under those lines, the package did not build, and seven cases of `--deep` (`table-empty`,
`table-empty-drop`, `table-partial`, `table-lies`, `table-lies-honest`, `lacks`, `lacks-empty`) failed before the lister ran: an
old expectation of the plants, not a fault of the branch.
- A part that takes a method's theorem away also takes away the preparation lines that name the method (its id as a string,
  or in the name of a leaf of its own): a method without a theorem has none.
- `table-empty` leaves no theorem, so no preparation line (as the emitter writes a package with no covered method).
  `doc-lacks` now takes every theorem away too: the method list's lines are for the list the tool wrote.
The audit's verdicts are over the manifest's rows, theorem or not, and none changed.
