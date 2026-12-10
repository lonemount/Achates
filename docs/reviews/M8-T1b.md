status: approved

## Builder request, round 2 (2026-10-25)

Diff range: `main...M8-T1b` (base `2d9e1ed08`); round 2 repair:
`2e8bcf930..M8-T1b`.

F1 repaired: the generated witness attribute uses `mkCIdent thm` to retain
the declaration whose precondition was checked, preventing a namespace's
shadowing theorem or ordinary definition from capturing the target.
Implements the M8-T5 draft's sections 1 and 4 and M8-T1 item 4's witness
binding. Statement schemas, fingerprints and checks are unchanged.

Every unchanged review/M8-T1b fixture passes. The real statement checker
accepts the existing six-statement witness module and refuses the vacuous
shadow for having no witness. `make proofs` and `make t0` pass. One
foreground gate: all 169 rows ok (65 memoized), 145 reviewer sets, no cap
or wall-limit stop; accepted over budget only (wall 1694.9 s, judged CPU
3302.6 s against a 1200.0 s share). The container is restricted to cores
`8,10`; lane T's cores are unavailable. No rerun. API inspection, complete
table and raw-log checksum: `docs/notes/m8-t1b-round2.md`.

O1 retains the owners named in round 1 (M8-T4/M8-T5b).

## Builder request, round 1 (2026-10-25)

Diff range: `main...M8-T1b` (base `2d9e1ed08`; implementation `5adbd3590`).

Implements `plan/M8-tasks.md`, M8-T1 item 4 and M8-T1b's specific
statement-check brief; PLAN §4 D7, §8 and §12 M8 proof support;
the M8-T5 draft of `docs/promise/proof-templates.md`, sections 1–4
(binding, witness terms and obligation); `docs/notes/m8-t4.md`,
“What M8-T1 must provide”.

The statement checker could not read the template attributes, witness
attributes disappeared with anonymous examples, and inline array proofs
did not survive syntax readback. This change adds the public accessors,
resolves witness targets fully, writes fresh named witness theorems and
prints explicit arguments/proofs before the checked readback. It checks
`decide` before declaring a witness to avoid failed declarations persisting
through Lean's error recovery. The kernel equality comparison remains;
the four theorem expansions and fingerprint constants are unchanged.

Validation: `lake build AchatesProof`, all 130 operation specs, shapes,
registry checks and the 281-theorem audit pass; imported metadata tests
check 13 statements and 15 witness theorems. New small cases cover all four
schemas, inline integer/byte arrays, named constants, multiple witnesses,
namespace/name collisions and rejection of altered printer output. The
real statement checker accepts the new module against M8-T5's draft:
6 statements, 8 witnesses, all four templates. `make proofs`, the promise
check and `make t0` pass.

One foreground lane-T gate accepted under the repository's over-budget
rule: all 168 check rows ok (71 memoized), 144 reviewer sets, every step
finished, no cap or wall-limit stop. Wall 1406.9 s; judged CPU 5036.0 s
against a 2400.0 s share. No rerun. Complete table and raw evidence
size/checksum: `docs/notes/m8-t1b.md`. M8-T5b's representation wording
hand-off is in that note and STATUS; no promise-package file changed.

## Round 1 (reviewer, 2026-10-25, on the branch at `7f31bc153`)

**Verdict: rejected**, finding F1 below (builder-trusted). The tree was clean before the round; no promise-package file, golden or `assumes` word changed.

**The property.** The witness that `achates_witness <name> <theorem> <input>` writes carries the theorem the command named, the one whose precondition `decide` checked at `<input>`. `AchatesProof.witnessOf?` reports exactly that theorem, and `AchatesProof.templateOf?` reports exactly the `achates_template` tag. Through them, `scripts/check_statements.lean` and `scripts/check-proof-statements.sh` give a statement a witness only when its own precondition was checked (the M8-T5 draft, sections 1 and 4; `docs/notes/m8-t4.md`, "What M8-T1 must provide": "`achates_witness_of <theorem>` must store the resolved full name ... the check compares it with the statement's full name").

**What was read.** The request; `plan/M8-tasks.md`, M8-T1 item 4 and M8-T1b; the draft `docs/promise/proof-templates.md` at `3daffc9d9`, sections 1 to 4 and 6; `docs/notes/m8-t4.md`, "What M8-T1 must provide"; `docs/notes/m8-t1b.md`; the consumer (`scripts/check_statements.lean`, `scripts/check-proof-statements.sh`); `git diff main...M8-T1b -- lean/` (`Templates.lean`, `TemplateWitnessChecks.lean`, `TemplateImportChecks.lean`, `ProofSupportAudit.lean`, the README). In the pinned Lean v4.34.1: `Lean/ResolveName.lean` (`resolveUsingNamespace`, `preprocessSyntaxAndResolve`, `resolveGlobalConstNoOverload`) and `Lean/Elab/Util.lean` (`mkUnusedBaseName`).

**Finding.**
- **F1 (builder-trusted): a witness is tagged with a theorem other than the one `decide` checked, so a vacuous statement passes the statement check.** `elabWitness` resolves the target (`realizeGlobalConstNoOverloadWithInfo stx[2]`, giving `thm`) and checks `thm`'s precondition. It then writes `@[achates_witness_of $(mkIdent thm)]`, a plain identifier that holds the full name. The attribute's `getParam`, new in this diff, resolves that identifier again with `resolveGlobalConstNoOverload` in the current scope. There, `resolveUsingNamespace` tries `<current namespace> ++ thm` before the root's `thm`. Inside `namespace ReviewM8T1b`, `achates_witness funCorrect _root_.rv1b_t 7#32` checks root `rv1b_t`'s precondition (`a = 7#32`) and tags the witness as `ReviewM8T1b.rv1b_t`'s. That theorem's precondition is `False`, and its `funCorrect` claim (the model returns `0#32` on every input) is false of its model. The real lister prints `witness ReviewM8T1b.achatesWitness ReviewM8T1b.rv1b_t`, and `check-proof-statements.sh --doc <the draft>` answers `ok (2 statements, 2 witnesses, 4 templates in the doc)`. Section 4's "what the witness excludes" is exactly this statement. The target can have any template: the attribute only asks that it has one. The same cause refuses a correct witness when the namespace's name is an ordinary declaration: `achates_witness exnFree _root_.rv1b_d 3#32` inside `namespace ReviewM8T1b.D`, which has a `def rv1b_d`, fails with `witness target has no Achates template: ReviewM8T1b.D.rv1b_d`. The request's namespace case (`OtherNamespace`, through `open`) passes only because no `<namespace> ++ <full name>` exists there. *Fixtures:* review/M8-T1b, F1 (a) (three lines: `CheckShadow`, the lister's witness line, the count of `rv1b_t`'s witnesses) and F1 (b) (`ShadowDef.lean` does not build). *Repair (planted):* write the attribute with a pre-resolved identifier, `@[achates_witness_of $(mkCIdent thm)]`. `preprocessSyntaxAndResolve` returns a `.decl` pre-resolution as is. A `_root_`-prefixed identifier would also work. With `mkCIdent` in a scratch copy of `Templates.lean` (`build/rv1b/plant/`, not committed), review/M8-T1b passes every check. The lister then gives `ReviewM8T1b.rv1b_t` no witness, so the check refuses it, and `TemplateWitnessChecks`, `TemplateChecks` and `TemplateImportChecks` still build and pass against the plant.

**Fixtures filed.**
- `tests/fixtures/review/M8-T1b/` (new; `run.sh`, `README.md`, `lean/ReviewM8T1b/{Shadow,ShadowDef,CheckShadow,CheckShadowDef}.lean`). `run.sh` builds `AchatesProof`, compiles the two modules to oleans in a scratch directory, reads their witnesses through `witnessOf?`, and runs the real `scripts/check_statements.lean` on `ReviewM8T1b.Shadow`. `Shadow.lean` also holds a control: a witness of the namespace's own theorem is refused by `decide` (`#guard_msgs`). On the branch, alone: `FAILED`, F1 (a) three lines and F1 (b) one; 4.9 s wall, 3.4 user + 1.4 sys CPU s. The set has no wall-clock limit, so it needs no `TIMED_REVIEW_SETS` entry. It follows M2-T3a's Lean pattern; I ran it directly and did not run `make gate` (the builder's gate for round 2 runs it).

**Tried, and it held.**
- The four fingerprint constants equal the draft's blocks (recomputed with section 6's command at `3daffc9d9`); the diff changes no `achates_template`, `fingerprints` or `achates_theorem` line.
- Completeness of the explicit round trip (`pp.explicit`, `pp.proofs`, `pp.fullNames`). All of these build: a nested `JArrayRef (JArrayRef JInt)` with an inner `none`; `JArrayRef Bool` under a `match` precondition; three parameters `0xFFFFFFFFFFFFFFFF#64, 65#16, true`; `none`; `∀ x, a = some x → x.val.length ≤ 4 ∧ x.val.all …` with a negative literal.
- A false precondition at the input (the namespace's own `rv1b_t` at `7#32`) is refused before anything is declared (the control above).
- A section `variable` that shadows a constant the printed precondition names: the declaration's re-elaboration refuses it with an error ("Expected type must not contain free variables"), so nothing changes silently.
- Hand-written theorems named `proof_helper` and `eq_claim` are still listed as statements: `isInternalDetail` does not hide them from the check.

**Observations (no finding against this diff).**
- O1 (for M8-T4 and the promise-final review). Hand-written tags pass the statement check: `@[achates_template "funCorrect" "833ae01b…"] theorem byHand : True := trivial` and `@[achates_witness_of byHand] theorem w : True := trivial` give `check-proof-statements: ok (1 statements, 1 witnesses, 4 templates in the doc)` against the draft. The draft's section 1 says "a theorem written by hand in `lean/ProofRegression/` has no `achates_template` attribute, and the check refuses the file", and section 4 says a witness that `decide` does not close is refused; neither holds against a hand-written tag. Both attributes and their syntax predate this diff (M8-T1). `exec-keywords.sh` forbids five words only, and `run_cmd`, `attribute [...]` and `initialize` are allowed in `lean/ProofRegression/`, so any attribute can be set by metaprogramming and `Templates.lean` cannot close this alone. Possible owners: a source-level refusal in M8-T4's check, or the section 1 and 4 wording (M8-T5b). Until then the reviewer of each prover's branch reads every file.

## Round 2 (reviewer, 2026-10-25, on the branch at `32efa34d0`)

**Verdict: approved**, no finding. The tree was clean before the round. The repair (`2e8bcf930..32efa34d0`) changes one line of `lean/AchatesProof/Templates.lean`: the generated attribute is `@[achates_witness_of $(mkCIdent thm)]` (was `mkIdent`). It also adds `STATUS.md` and `docs/notes/m8-t1b-round2.md`. No fixture, golden, promise-package file or `assumes` word changed.

**The property** (as in round 1). The witness that `achates_witness <name> <theorem> <input>` writes carries the theorem the command named: the one whose precondition `decide` checked at `<input>`. `witnessOf?`, the lister and `check-proof-statements.sh` report exactly that theorem.

**Fixtures filed.** None new. `tests/fixtures/review/M8-T1b/` (round 1, unchanged) passes on the branch: `M8-T1b review: ok`, 5.6 s wall, 3.8 user + 1.7 sys CPU s. The builder's round-2 gate ran it with the other 144 reviewer sets, all ok.

**Tried, and it held** (scratch under `build/rv2b/`, not committed).
- The repair against the pinned API. `mkCIdent` writes `[.decl thm []]`, and `preprocessSyntaxAndResolve` returns that without a namespace lookup. Round 1 showed it on a plant; this round, on the branch.
- An `export` alias as the target (`achates_witness funCorrect RV2b.Q.rt 5#32`, where `RV2b.Q` exports `RV2b.R.rt`): tagged `RV2b.R.rt`, the declaration whose type was read.
- An explicit target inside a namespace that has a theorem of the same last name, with both namespaces open (`open RV2b.S RV2b.T`, then inside `namespace RV2b.T`, `achates_witness funCorrect RV2b.S.st 4#32`, where `RV2b.T.st` has precondition `False`): tagged `RV2b.S.st`. `RV2b.T.st` gets no witness.
- A theorem and its witness written by a user macro (hygienic name `ht._@…`). The witness is tagged with the hygienic name, and the lister does not list the theorem (O3), so the check refuses the witness ("names …, which is no statement"). The result is a refusal, not a pass.
- The builder's modules. `TemplateImportChecks`, `TemplateWitnessChecks` and `TemplateChecks` build. The real lister on `TemplateWitnessChecks`, judged by `check-proof-statements.sh --doc <the draft at 3daffc9d9, the same bytes as M8-T5's>`: `ok (6 statements, 8 witnesses, 4 templates in the doc)`.

**Observations (no finding against this diff).**
- O2 (O1's class, for the same owners, M8-T4 and M8-T5b). User elaborators in the same file can steer `achates_witness` itself, with no hand-written tag. The setup: `def RV2c.Q (a : JInt) : Prop := a = 0#32 ∧ a = 1#32` (never true), with a `Decidable` instance, and a `funCorrect` statement `rv2c` with `pre := fun a => RV2c.Q a`. Three pieces of metaprogramming: (1) an `elab_rules : tactic | `(tactic| decide)` that admits the goal when `getDeclName?` is `none` and falls through otherwise (the command's check runs outside any declaration: traced `declName none`); (2) a `@[delab app.RV2c.Q]` that prints `rv2cQ! x`; (3) an `elab_rules : term` for `rv2cQ!` that returns `RV2c.Q x` outside a declaration and `True` inside one. Then `achates_witness funCorrect rv2c 7#32` builds. The readback matches (outside a declaration), the check's `decide` is admitted and its term discarded, and the declared witness is `achatesWitness : True := of_decide_eq_true …`, with no axioms. Results: the lister prints `witness achatesWitness rv2c`; `check-proof-statements.sh --doc <draft>` gives `ok (1 statements, 1 witnesses, 4 templates in the doc)`; `print_axioms.lean` with `audit-axioms.sh` gives ok; `exec-keywords.sh` (the file under a scratch root's `lean/ProofRegression/`) gives ok. So if M8-T4 adds a source-level refusal for O1, it must cover user syntax and its elaboration (`syntax`, `macro`, `macro_rules`, `elab`, `elab_rules`, `@[delab]`, unexpanders) in `lean/ProofRegression/`, not just the two attribute names. `Templates.lean` could stop trusting user-extensible syntax: declare the witness by `addDecl` from `pre` with an `of_decide_eq_true` term, kernel-checked, with no readback and no tactic. But the same capability can set `witnessAttr` directly (O1), so that hardening alone does not change the end-to-end property. I did not file this as a fixture: it needs the in-file metaprogramming that O1 already showed defeats the check without the command.
- O3 (for M8-T4, not this diff). `scripts/check_statements.lean` skips every name that `Name.isInternalDetail` calls internal: a component starting with `_`, a hygienic macro name, `proof_<n>`, `eq_<n>`, `match_<n>`. `scripts/print_axioms.lean` (`isAudited`) does the same, read from its source. `achates_theorem funCorrect _rv2b_vac (a : JInt) where (pre := fun _ => False) …` builds and is not listed, so the check never asks for its witness. A hidden declaration that a listed statement uses is still in that statement's axiom closure, so the audit still sees its axioms there. The gap is in what the check counts as a statement.
