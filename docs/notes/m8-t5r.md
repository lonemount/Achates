# M8-T5r — the audit's heading, the walk's name refusal

Task M8-T5r (builder, 2026-10-27, lane T cores 0,2,4,6; branch `M8-T5r` from `2b9a07bde`, `Merge M8-T5p`): decision "M8-T5b", round 9, items 90, 91 and 94
(the reviewer's O2 and F21's leftover of round 8); the entry is `plan/M8-tasks.md` on branch `M8-T5`, "M8-T5r". Two changes of the builder's scripts, nothing of
`lean/AchatesProof/` (no reviewer round by `REVIEW_RE`). The runs below are `docs/notes/m8-t5r/acceptance.sh` (rebuilt under `build/m8-t5r/`; the log is 3,844
bytes, sha256 `63382fa1b70f5e68…`, not committed: the lines that decide are here).

## 1. The audit's heading (item 91)

`scripts/audit-axioms.sh` line 69 prints `native (bv_decide's certificate axioms, by name and type), %d declarations:`; its self-test (line 124) expects the same;
`scripts/gate.sh` 2565's check label says `lists the bv_decide certificate axioms (by name and by certificate type, M8-T4c) apart`. The audit's rule is untouched
(the header comment of the script, the exit codes and the self-test's other expectations are as they were): the three standard axioms admitted, `<theorem>._native.bv_decide.ax_<n>`
and `…ax_<n>_<n>` under the heading by name and type together, every other axiom refused.

What the rule still does, for the architect and the reviewers: it admits and lists `Lean.ofReduceBool` under the same heading when a declaration depends on it
(self-test lines 119 and 130; `docs/proof-regression.md` line 157 describes this). The new heading is the decision's words and names what the suite's output holds:
on the three-prover snapshot the section lists 48 declarations and **none** holds `Lean.ofReduceBool` (`grep -c Lean.ofReduceBool` over the section: 0; the 48 are the
theorems that use a certificate axiom and the axioms' own `…_native.bv_decide.ax_1_5` entries). A future proof that used `native_decide` would still pass the audit
under a heading that does not name it, as before; that is a limit of the rule, not of the heading, and not changed here (the decision says "nothing of the audit's rule
changes").

## 2. The name refusal in the walk (item 90)

`scripts/proof-suite.sh`: `_lean_module_path <path>` (the rule of the old `lean_modules`, judged in the C locale: each component of the path without `lean/` and `.lean`
is ASCII letters, digits and underscores, its first character not a digit, and the stem is not empty) is called by `_lean_walk` for a regular file whose name ends
in `.lean`, in the same `if` chain as the newline and kind refusals (after the newline, so a name holding both is the newline's refusal, as before). A refusal is one
line on stderr and status 1, from `lean_files` and so from `suite_files`, `suite_modules`, `suite_data` and `lean_modules` alike:

    proof-suite: lean/ProofRegression/Foo-Bar.lean is no module name: a component is ASCII letters, digits and underscores, first not a digit; Lake would build it under a «…» name

`lean_modules` keeps its mapping and refuses nothing of its own (its `bad` flag and the partial list on a bad name are gone). Not refused, as before: a directory
whose name is no module name that holds no `.lean` file, and a regular file that is no `.lean` file whatever its name (data). The header's comment states the walk's
clauses as `docs/promise/proof-templates.md` section 1 does (a directory is walked; a `.lean` file is a module or a refusal; other regular files are data; a newline
is a refusal; any other kind is a refusal; each refusal is in the walk itself). `docs/proof-regression.md` says the same in the table row for the script, the
definition paragraph and the walk paragraph.

The self-test: the three old `lean_modules`-only cases (`foo-bar`, `A.B`, `9lives`, which printed their line and kept the partial list) are replaced by `refused_all`
cases over the four functions, each with "prints no partial list": `Foo-Bar.lean`, `1A.lean`, `Δ.lean`, `É.lean`, `A.B.lean`, `.lean`, `sp ace.lean`,
`bad-dir/Ok.lean`, `9dir/Ok.lean`, `Sub/9.lean`, `Models/java/x/Gcd/Bad-Name.lean`; the same for `lean/AchatesProof/Foo-Bar.lean` by `lean_modules` and `lean_files`
(and the suite's walk left alone); the root file is a module; non-`.lean` files with odd names are data, and a bad directory name with no `.lean` file is admitted;
two refusals, the first by path (a bad name against a link, both orders); a `.lean` name with a newline is the newline's refusal; `Ñ.lean` under the caller's
`LC_ALL=C.utf8` and `en_US.utf8`. Mutation check: with the `elif … _lean_module_path` line deleted the self-test fails 98 checks (all the new cases); restored, ok.

## 3. The snapshot

`docs/notes/m8-t5m/snapshot.sh` (this checkout's `lean/`, `scripts/`, `Makefile`; the doc of `M8-T5`; the `lean/ProofRegression/` files of `M8-T3a` `9d034924e`,
`M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`):

    snapshot: make proofs                                exit 0    19.2 s
    == 0. … == 8.  (nine steps)          scan_sources: 39 files admitted
    audit-axioms: 2894 declarations audited, 1753 use standard axioms (propext, Classical.choice, Quot.sound)
    native (bv_decide's certificate axioms, by name and type), 48 declarations:
    audit-axioms: ok
    check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)
    proofs: ok

The reviewer's round-8 probe (O2): a copy of the snapshot with `lean/ProofRegression/Foo-Bar.lean` (`import AchatesProof`), `scripts/proof-models.sh --check` run alone:

    main's walk (2b9a07bde's scripts/proof-suite.sh)    exit 0    proof-models: ok (9 model(s) match the emitter)
    this walk                                           exit 2    proof-suite: lean/ProofRegression/Foo-Bar.lean is no module name: … «…» name
                                                                  proof-models: the suite of … is refused by scripts/proof-suite.sh (its line above): no model was checked
    this walk, make proofs                              exit 2    (make's status for the script's exit 1)  proofs: FAIL: the suite is refused by scripts/proof-suite.sh … nothing was run; no step line
    this walk, 1A.lean, Δ.lean, A.B.lean                exit 2    each with the walk's line

The entry says "exit 1" for the models check: the walk (`suite_files`) exits 1, and `scripts/proof-models.sh` turns it into its own exit 2, as `docs/proof-regression.md`
already said of `--check` and `--named` (every reader stops on the walk's status, each with its own code). `main` exits 0.

## 4. The proof step's key moves

Both scripts are in `PROOFS_PATHS` (`scripts/gate.sh`), so part 3 of `proofs_tree` hashes their bytes: `scripts/proof-suite.sh` sha256 `6b964b55570cf8f5…` on `main`,
`bd353937c4a7a4a7…` now; `scripts/audit-axioms.sh` `7388acd03c54cc50…` on `main`, `365235027004a462…` now. The gate's `proofs` step therefore runs (it is not memoized
from `main`'s pass).

## 5. No review set reads the heading or the refusal's line

    git grep -n -e "is no module name" -e "ofReduceBool and the" -e "bv_decide auxiliaries" -e "certificate axioms" -- tests/fixtures/review mutation     (exit 1: no match)

The review sets that run the product's proof scripts, against this checkout: `M8-T1b`, `M8-T5e`, `M8-T5j`, `M8-T5q` exit 0 (6.2, 5.6, 3.6, 2.7 s).

## 6. Self-tests (acceptance)

`scripts/proof-suite.sh --self-test` ok (2 s), `scripts/audit-axioms.sh --self-test` ok (1 s), `scripts/check-proof-statements.sh --self-test` ok (39 s),
`scripts/gate.sh --self-test` ok (164 s).

## 7. Each prover branch's tree under the new walk

`git archive <branch> lean/ProofRegression lean/ProofRegression.lean` into a scratch root, then `suite_files` and `suite_modules` of this checkout's `scripts/proof-suite.sh`:
`M8-T3a` `9d034924e` 14 files, exit 0; `M8-T3b` `132a3b71e` 14 files, exit 0; `M8-T3c` `c8f261e6e` 13 files, exit 0 (each branch holds its own root file, so 14 + 14 + 13 − 2 = 39, the
snapshot's count). No name is refused on any of the three heads; no session 9 of a prover branch is called for ("Order", 9c: expected none).
