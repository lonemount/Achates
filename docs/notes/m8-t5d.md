# M8-T5d — the check holds the command's schema copies to the doc, and the witness to its module (builder, 2026-10-26)

The task: `plan/M8-tasks.md` on branch `M8-T5`, "M8-T5d"; the design is `docs/notes/m8-t5b-binding.md` on that branch, "The check (M8-T5d)". Code:
`scripts/check-proof-statements.sh` (`copies`, `decide`, the self-test) and `scripts/check_statements.lean` (`moduleOf`, the `module` lines). Nothing in
`lean/AchatesProof/Templates.lean` is touched: `schemas` already has the marker form (M8-T5c).

## What the check does now

1. **Copies, before any build.** After the doc's blocks are listed (`build/proof-templates.tsv`) and before the source-level refusal and the Lake build, `copies`
   reads `<root>/lean/AchatesProof/Templates.lean` as text. For each template of the doc one `awk` pass finds the opening marker (a line that is exactly
   `  ("<name>", (r"`, compared as a whole string, not as a pattern), counts them, and finds the first later line that begins with a quote. Refused, each by name and
   with the file's lines: `has no copy` (count 0), `has two copies` (count 2 or more, the first two lines named), `is unterminated` (one opening, no later quote
   line), `has other bytes` (the `sha256sum` of the lines between, each with its newline, differs from the doc's fingerprint; an empty copy is the SHA-256 of no
   bytes and is refused the same way, `(empty)`). The refusal prints both hashes. Both this and the source-level scan run in one pass, so one run names every
   refusal; either one stops the run before the build. A doc with no template needs no file; with a template an unreadable file is exit 2 (like an unreadable doc).
2. **The module of a witness.** `check_statements.lean` prints `module<TAB><declaration><TAB><module>` after each `statement` and each `witness` line
   (`env.getModuleIdxFor?`, then `env.header.moduleNames`; the main module's name for a declaration of the module being elaborated, which cannot occur in a listing
   of imported modules). `decide` refuses a witness whose module differs from the module of the theorem it names:
   `witness <decl> <thm> in <module>, theorem in <module>` (and adds why). A listing with a statement or a witness that has no `module` line is malformed (exit 2).
3. **Tests.** `--self-test` (about 5 s, no Lake): the good copies; a changed byte in either copy (the line range and the doc's fingerprint are in the message);
   both refused copies named in one run; a missing copy; two copies, though both good; an unterminated copy; an empty copy; a marker with other indentation or a
   trailing space (not a marker, so no copy); a closing marker with text after the quote still closes; a refused copy is refused before the listing is read; a doc
   with templates and no file (exit 2); a doc with no template and no file (passes); a copy refused and a source-refused file in one run; a refused copy reaches
   no Lake step; a witness in its theorem's module, in another module, in a module whose name extends the theorem's, one of two witnesses in the wrong module (only
   that one named), a witness or statement with no `module` line (exit 2). Each of the two new rules was removed in turn from the script and the self-test then
   failed (16 and 3 cases), so the cases decide. The real files: `scripts/check-proof-statements.sh --root build/m8-t5d-plant --doc <M8-T5's doc>` on a copy of
   `Templates.lean` exits 0, and exits 1 naming `exnFree` with one byte of its copy changed (the acceptance plant; the four SHA-256 of the copies equal the four
   fingerprints of `M8-T5:docs/promise/proof-templates.md`).

## A deviation from the design's wording, and why

The design says the module is "one more column of the `statement` and `witness` lines". It is a line of its own instead. `tests/fixtures/review/M8-T1b/run.sh`
(the reviewer's set `review/M8-T1b`, run by the gate) matches those two lines whole: `grep -qx "statement<TAB>…<TAB>funCorrect<TAB>[0-9a-f]*"` and
`^witness<TAB>[^<TAB>]*<TAB>ReviewM8T1b\.rv1b_t$`. A sixth column makes both fail, and a builder may not edit a fixture. The information and the rule are the
same; only the carrier differs, and no check is looser. If the reviewer's fixture is changed to accept a column, the two can be merged in one commit
(`check_statements.lean` and `decide`).

## The plant (`scripts/proofs-plant.sh`)

- Its stand-in `scripts/proofs-plant/Templates.lean` now holds a marker-form copy of the plant's one schema (`exnFree`), so the plant's doc has its copy. New
  faults on the plant (all through the real lister and Lake, 29 steps in all): a changed byte in the copy and a missing copy, each refused with no Lake step; the
  copy restored; a witness in another module (`ProofRegression.PlantOther`) than its theorem (`ProofRegression.Plant`), refused with the message above.
- It had been failing since M8-T5c: the plant copies `lean/AchatesProof/` and removes the modules that need the real macros; `AchatesProof.TemplatesTest` and its
  `TemplatesTest/Models/` (M8-T5c) need `achates.modelModules` and the real `achates_theorem`, so `make proofs` in the plant failed to build them (9 of its
  steps). They are left out of the plant's copy now. The plant is not a gate step; it ran once here: exit 0, 3 m 51 s, CPU 3 m 43 s user, on lane S1.

## Not done, on purpose

- The `fingerprints` table of `Templates.lean` is not read by the check: a statement's tag carries the table's value (the attribute checks it), and `decide` holds
  a tag to the doc's fingerprint, so a table value that differs from the doc is refused as soon as a statement of that template exists.
- The marker form is read as text. A marker inside a Lean comment would count as a copy; the copies a reviewer reads are the file itself. A stronger check would
  have `check_statements.lean` print `AchatesProof.Templates.schemas` (an imported definition, run by the interpreter) and compare its strings with the doc's
  bytes, after the build; the task asks for the text check before the build, which is what is built.
