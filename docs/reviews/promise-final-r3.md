status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 3

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 6j), 2026-10-26, lane L1 (cores 8 and 10), nothing timed. Branch `M8-T5` at `ec78e6461`. `main` at `80972075a`. Prover branches: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e` (unchanged since round 2).

**Recommendation (the person decides):** do not approve v6 as amended yet. Round 2's five findings and round 1's F7 are resolved. On `main`, the command refuses each round-2 scenario by the rule the text names, and the check refuses each round-2 plant. Two new findings are open, and both are small:
- **F13.** The check's provenance listing refuses four `bv_decide` auxiliaries that M8-T3b's honest proofs make. The text says Lean records no range for such a declaration, and it does record one. M8-T3b's tree does not pass the gate.
- **F14.** Section 5 says that no tool requires a review for a change to `lean/AchatesProof/`. On `main` the tool requires one.

Neither finding changes what a statement of the suite says. F13 is the gate refusing a valid tree, and the text being wrong about why. F14 is the text understating a guard that now exists.

**Read.** `git diff 81d9db0a6 -- docs/promise/` and the change since round 2 (`git diff b46bbda45 -- docs/promise/`: `assumptions.md`, `same-behavior.md`, `proof-templates.md`). `docs/promise/proof-templates.md` whole, as amended. My rounds 1 and 2 (`docs/reviews/promise-final.md`, `docs/reviews/promise-final-r2.md`). Decision "M8-T5b", round 3, items 27 to 29. From `main` (`git show main:<path>`): `lean/AchatesProof/Templates.lean`, `scripts/check_statements.lean`, `scripts/check-proof-statements.sh` (header, deny lists), `scripts/audit-axioms.sh` (header), `scripts/exec-keywords.sh` (header), `ops/lib.sh` (`REVIEW_RE`), `CLAUDE.md` (trusted list), and `STATUS.md` (the M8-T5e and M8-T5f lines). Also `git diff main...M8-T3{a,b,c} -- lean/ProofRegression/`. I read the log only as `git log --format='%h %ad'`. I did not open any other file under `docs/reviews/`, `docs/notes/promise-final-summary.md`, or any other note.

**Disclosure.** The brief's first step greps `STATUS.md` for `M8-T7 second opinion, promise final round 3`. That printed the start of M8-T7's round-3 line: "F1–F3 open: the range-based listing rejects four genuine bv_decide auxiliaries of M8-T3b; loopInv has an…" (cut at 300 characters). F13 is on that first topic. I reproduced it myself by running the check on a snapshot (appendix), and I added the measurement of what Lean records. It is not independent of that line. The loopInv topic was cut off, and I did not try to reconstruct it. My own reading of `loopInv`'s witness path (below, "What held") found nothing.

**State of the branch (not a finding).** `M8-T5` still does not contain `main` (`git merge-base M8-T5 main` is `956e83291`). Step 6h's merge has not happened, and the prover branches have merged neither `main`'s M8-T5e/M8-T5f nor `M8-T5`'s round-3 text. `main`'s `docs/promise/` is still v5, whose templates doc is empty. For that reason the values step does not run on `main` (`check-proof-statements.sh`: "A doc with no template … the step is not run"). I read the mechanics on `main` and built a snapshot of `main`, the three prover branches' `lean/ProofRegression/` and `M8-T5`'s `proof-templates.md` (appendix).

**The property.** A theorem of the suite says exactly what its template's schema says, with each hole filled as section 2 allows. Where the text says that the command or the check refuses something, it is refused. Where the text says what holds the mechanics, it holds them. A valid tree passes. The other four files give one reason for each rule, and the reasons agree.

## 1. Earlier findings

| Finding | Resolved? | What resolves it |
|---|---|---|
| Round 1 F7 (null row "cannot be represented") | Yes | Through F12's repair (below). `grep` finds neither "cannot be represented" nor "is the model value `none`" anywhere in `docs/promise/`. |
| F8 (`$model` by its `partial_fixpoint` alias `…loop1.mutual`) | Yes | Section 2's `$model` row now has a provenance rule: no proper prefix of the model's name is a constant of a generated module (`generatedParent?`). P1 (R8): `model := _root_.tricky.AlgoBinSearch.search.loop1.mutual` is refused with "model prefix rule: proper prefix tricky.AlgoBinSearch.search.loop1 is a generated declaration". On the suite's nine model modules, the constants under no other generated constant are 54 definitions, each of type `… → JResult _` (P3), which is what the row's last sentence says. |
| F9 (`set_option achates.modelModules`) | Yes | The option is gone. The generated modules are `<root>.Models.*`, where `<root>` is the root of the statement's own module. P1: `set_option achates.modelModules …` gives "Unknown option". (B) `model := _root_.ProofRegression.GcdSubtract.euclid` gives "model module rule". (C) `fn := (_root_.tricky.RecursionGcd.gcd)` gives "fn module rule". Section 2 says the command reads no option. |
| F10 (a tagged statement whose name has an internal part, no witness) | Yes | The listing reads the tags first. P2 (end to end): `achates_theorem exnFree _never … (pre := … => False)` with no witness is listed as `statement …ReviewR3._never exnFree 6d59ed95…` and refused with "theorem ProofRegression.ReviewR3._never has no witness". The other side of the same rule is F13. |
| F11 (review path; the closing line left free) | Part 2 yes. Part 1 by the tool, but the text is stale (F14) | Part 2: the check now hashes the values the built library holds (`check_statements.lean --schemas`). P4: my round-2 plant T (the closing line of `exnFree`'s copy gets `.replace "∃ r," "∃ r, True ∨"`) is refused with "template exnFree: the schema that the built library holds has other bytes: SHA-256 79fee173…". The plant also breaks the library's own `TemplatesTest`, so the check's `lake build AchatesProof` fails first (exit 2). Part 1: `main`'s `REVIEW_RE` now lists `lean/AchatesProof/` and `lean/AchatesProof.lean`, and `CLAUDE.md` names both as trusted code. Section 5 still says the opposite (F14). |
| F12 (F7's wording mixed "the types hold `none`" with "equals a JVM `null`") | Yes | `assumptions.md` (both *Why* sentences) and `same-behavior.md` (the version line and section 2's `null` bullet) now keep the two apart. The types can hold `none` in a row, and the model computes with it (a read throws `NullPointerException`). Outside a `T?`, no model value *equals* a JVM `null`. My two round-2 scenarios now get one answer each. `first(new int[1][])`: no model value equals the input, so `nonnull` excludes it. `clear`: the outcomes disagree, so the checker must refuse it. |
| Round 2 O1 (coercion wording) | Yes | Section 2, *Typed*: "an elaboration that inserts a coercion anywhere in the term is refused". |
| Round 2 O2 (a `spec` that takes its value from another model) | Yes | Section 5, *Trivial and weak instances*, lists "a `spec` or `post` that takes its value from another model of the package". |
| Round 2 O3 (`gcdSubtract_eq_gcdEuclid`'s name) | Not the package's | Unchanged on `M8-T3a`. This is the prover's and the branch reviewer's to decide. |
| Round 2 O4 (`$witness*` "literals") | Yes | The row now adds "or a constant of the module whose value is one". |

## 2. New findings

### F13. The listing's provenance rule refuses `bv_decide`'s auxiliaries, which carry a declaration range

**About:** `proof-templates.md` section 1, *the command*: "Lean records a declaration range for every declaration a command of the file wrote and none for what it makes itself (`match_<n>`, `proof_<n>`, `_unsafe_rec`, `mutual`, `eq_def`, `injEq`, a `bv_decide` auxiliary), so an untagged declaration with no range is Lean's own and is left out, an untagged proposition with a range is refused for want of a template". Also section 5, "What it reads in the check: the listing's provenance rule". `main`'s `scripts/check_statements.lean` implements this rule, and its header says "Measured at round 2 on Lean v4.34.1: every declaration Lean made has no range".

**What is wrong.** When `bv_decide` closes a goal inside `achates_theorem`, it declares an axiom `<thm>._native.bv_decide.ax_<n>`. Its type is the certificate check, and `scripts/audit-axioms.sh` admits it by that name and type. Lean records a declaration range for that axiom: the range of the `bv_decide` call (P5: `popTricks_counts_set_bits._native.bv_decide.ax_9`, an axiom, range line 24, columns 2 to 11, inside its theorem's range, lines 17 to 24). The listing therefore treats it as an untagged proposition with a range, and the check refuses it as a statement without a template. The text names exactly this kind of declaration as one with no range.

**Scenario (P0, end to end).** The snapshot (`main` + the three prover branches' `lean/ProofRegression/` + `M8-T5`'s doc) builds. The values step passes, and the 12 statements and 12 witnesses are listed with the doc's fingerprints. `check-proof-statements.sh` then exits 1 with four refusals:
```
REFUSED, statement ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_11 has no achates_template attribute
REFUSED, statement ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_5 has no achates_template attribute
REFUSED, statement ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step._native.bv_decide.ax_11 has no achates_template attribute
REFUSED, statement ProofRegression.PopTricks.popTricks_counts_set_bits._native.bv_decide.ax_9 has no achates_template attribute
```
All three files are `M8-T3b`'s, and M8-T3b has no session planned at step 6i ("No refusal: no session"). So when step 6h merges `main` into `M8-T3b`, its gate is red, and nothing in the plan repairs it. M8-T5e's snapshot reported "no refusal" because it ran before M8-T5f's listing. M8-T5f's acceptance ran the check on the checkout, which has no prover branch.

**Repair.**
- **The builder** (`scripts/check_statements.lean`, M8-T5f's follow-up): judge an untagged declaration by its kind before its range. An axiom is the axiom audit's to judge. The audit admits only the three standard axioms and `bv_decide`'s certificates (by name *and* type), and `scripts/exec-keywords.sh` refuses the word `axiom` in `lean/ProofRegression/`. So the listing leaves an axiom out with a `# left out:` line, and the statement check still never admits a hand-written theorem. If the rule should stay narrower, leave out exactly the axioms that the audit's `bv_decide` rule admits. Add the snapshot's four names to the self-test.
- **M8-T5b**: section 1's sentence should say what was measured. Replace "none for what it makes itself (…, a `bv_decide` auxiliary)" with the rule the check applies (for example: "an axiom is left to the axiom audit; among the rest, Lean records a range for what a command wrote and none for what it makes itself").

### F14. Section 5 says that no tool requires a review for `lean/AchatesProof/`; on `main` one does

**About:** `proof-templates.md` section 5, *The command's code*: "A change to it outside its schemas gets a reviewer round before it merges by a rule of `plan/M8-tasks.md` that no tool enforces yet: `ops/lib.sh`'s review paths lack `lean/AchatesProof/`, and the change is asked of the person (`STATUS.md`, "Needs a human"; decision "M8-T5b", round 2, item 22)".

**What is wrong.** Step 6k (the person's governance change) has been made on `main`. `ops/lib.sh` line 16 has `REVIEW_RE='^(…|lean/AchatesProof/|lean/AchatesProof\.lean$|…)'`, and `CLAUDE.md`'s trusted list names `lean/AchatesProof.lean` and `lean/AchatesProof`. So `ops/finish` now requires an approved review for any change to `Templates.lean`. A reader of the approved package would be told that the guard does not exist, and would be pointed to a "Needs a human" item that is done. The package is approved as text, so this sentence would stay false for as long as the package does.

**Scenario.** A builder-trusted branch changes one line of `Templates.lean`'s `checkReach`. By section 5, it merges without review unless someone applies a plan rule by hand. By `ops/finish` on `main` (`needs_review`: a changed path matches `REVIEW_RE`), it does not merge without an approved review. The two answers differ.

**Repair (M8-T5b).** Say what holds now: "a change to it gets a reviewer round before it merges (`ops/lib.sh`, `REVIEW_RE`, which names `lean/AchatesProof/`; `CLAUDE.md`, trusted code)". Keep "the gate's `proofs` step reruns on a change to the file and shows it to no one", since it is still true and is not the guard. Section 1's closing paragraph ("a reviewer round for a change to `Templates.lean` outside its schemas") can then cite the same rule.

## 3. The provers' statements against the amended templates

The schemas have not changed since round 2 (the four fingerprints are the same), and the prover branches have not changed either. Round 2's section 3 still holds statement by statement:
- `funCorrect`: `gcdEuclid_correct`, `gcd_correct`, `sum_correct`, `adler32_is_rfc1950_adler32`, `crc32Step_is_crc32_byte_step`, `popTricks_counts_set_bits`.
- `exnFree`: `crc32_returns_on_every_array`, `search_exnFree`, `dotPrefix_exnFree`.
- `loopInv`: `search_loopInv`, `triSum_loopInv`.
- `equivModel`: `gcdSubtract_eq_gcdEuclid`.

What is new is `main`'s command (M8-T5e: the `$model` provenance rule, generated modules taken from the module root, reach roots read from Lean's recursion records with matchers excepted). All twelve elaborate under it in the snapshot. Each is tagged with its doc fingerprint and has its witness in its own module, and the values step passes against `M8-T5`'s doc. `gcdSubtract_eq_gcdEuclid`'s `fn`, `euclid`, is a constant of the statement's own module, which the `$fn` module rule admits as the text says. **No prover-statement finding.** The one refusal on the provers' tree is F13, and it belongs to the check, not to any statement.

## 4. What held

- **The values tie.** The check hashes `AchatesProof.Templates.schemas` as the built library holds it. A byte changed anywhere in the expression that makes a value is refused by name (P4). The four fingerprints of the doc equal the table, and the doc's recipe (section 6) prints them.
- **The `$model` rule.** It is read from provenance alone, as section 2 says. No option exists. A constant under a generated constant is refused, whatever its last component (P1).
- **The reach roots.** `modelReachRoots` takes `$model` plus the `declNameNonRec` of `PartialFixpoint.eqnInfoExt` / `WF.eqnInfoExt`, and nothing else. The name test excepts `Meta.isMatcherCore` and still walks into matchers. This is section 2's rule and item 27's. The fuel form's sibling functional is not a root, and section 5 and item 27 say so (the emitter does not write the fuel form).
- **`loopInv`'s witness.** `achates_witness` reads `pre` from the first conjunct and the inputs from the second conjunct's call (`∃ r, $model $witness* = ok r`). It compares them with its own inputs by `isDefEq` (so terms that are definitionally equal, not only syntactically the same, pass, which is harmless: `pre` and the call get the same values). It then decides `pre` on the round-tripped proposition before declaring anything.
- **The listing's tag rule** (F10's class): a tagged declaration is listed whatever its name, and its witness is required.
- **`assumptions.md` and `same-behavior.md`.** Their round-3 changes are wording of reasons only, as their version lines say. The rules do not change.

## 5. Observations (not findings)

- O1. Section 6's recipe matches template names as `[A-Za-z]+`. The check's `blocks` accepts `[A-Za-z][A-Za-z0-9_]*`, refuses any fence line that mentions `template=` in another form, and `check_statements.lean` accepts the same grammar. Section 1 gives `<name>` no grammar. Today the four names agree, but a block named `exnFree_v2` would be counted by the check and missed by the doc's own recipe. If section 1 states the grammar (the check's), the recipe can use it too. This is M8-T5b's to decide.
- O2. Section 2's `$model` row says "the constants of a generated module under no other constant are exactly the functions of its methods". In a package with fields, a class's structure `C.«#T»` is also under no other constant. The row's type test (`… → JResult R`) refuses it, so the rule holds, but the sentence says "exactly" of a wider set. On the suite's models the set is 54 `JResult` definitions (P3).
- O3. Section 2 (`$model`, "a file could change its own module name only by running code, which the check refuses before any build") and section 1 ("a command that could set one by other means") rest on `check-proof-statements.sh`'s `DENY_COMMANDS`/`DENY_ATTRS`, which list commands and attributes. I did not finish examining whether that list covers every way a file can run code at elaboration time, and I filed no scenario for it. The builder should check the deny lists against Lean's term-level and option-level means as well, and the branch reviewer still reads every file (the header says so).

## Appendix: probes

All under `build/rvpf3/` (not committed). Snapshot `snap/`: `git archive main lean scripts docs Makefile`, then `git archive M8-T3{a,b,c} lean/ProofRegression`, `M8-T5`'s `docs/promise/proof-templates.md`, and `cp -a lean/.lake`. `check-proof-statements.sh --root snap`: 32 s on cores 8 and 10.
- **P0**: the check on `snap/`. Exit 1, the four refusals of F13. Listing header: "11 modules, 262 declarations, 220 without a source range left out". Values step: "4 schemas and 4 fingerprints written".
- **P1**: `probes/ProofRegression/ProbeR3a.lean`, run from `snap/lean` with `lake env lean -R ../../probes …` (module `ProofRegression.ProbeR3a`): R8, R9b and R9c with their messages as in section 1.
- **P2**: `snapA/` = `snap/` + `lean/ProofRegression/ReviewR3.lean` (`_never`, no witness). The check refuses it for want of a witness, along with the four F13 lines.
- **P3**: `roots.lean` (`lake env lean --run`, the nine model modules): the constants under no other generated constant are "JResult def: 54", with nothing else.
- **P4**: `snapB/` with line 61 of `Templates.lean` planted. `lake build AchatesProof.Templates`, `check_statements.lean --schemas ../../schemasB`, then `check-proof-statements.sh --schemas ../schemasB --listing ../snap/build/proof-statements.txt`: exit 1, "template exnFree: … other bytes: SHA-256 79fee1733dda…". The full `lake build AchatesProof` fails on the plant (`TemplatesTest`).
- **P5**: `aux.lean` (`lake env lean --run`): `…popTricks_counts_set_bits._native.bv_decide.ax_9` is an axiom with range (24:2)–(24:11); `…crc32Step_is_crc32_byte_step._native.bv_decide.ax_11` is an axiom with range (34:2)–(34:11); `popTricks_counts_set_bits` is a theorem with range (17:0)–(24:11).
