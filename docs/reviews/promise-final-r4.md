status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 4

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 6p), 2026-10-26, lane L1 (cores 8 and 10), nothing timed. Branch `M8-T5` at `94e96af80`. `main` at `122b00f3c`. Prover branches: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e` (unchanged since round 2). This round replaces the stopped first dispatch of round 4 (`e50c557b1`, nothing reviewed).

**Recommendation (the person decides):** do not approve v6 as amended yet. Round 3's two findings are resolved, and so are its three observations as far as they went. On a snapshot of `main` with the three prover branches, the check passes (twelve statements, twelve witnesses, the four `bv_decide` axioms left to the audit), and the audit passes. Three new findings are open:
- **F15.** The source refusal reads a `«…»`-quoted attribute name as blank. An elaborator registered as `@[«command_elab» …]` can tag a hand-written theorem of any type, and the check accepts it. The check never compares a statement's type with its schema, so the tag is the whole tie, and only the scan guards the tag. End to end: `gcd_weak (a b : JInt) : True`, tagged `funCorrect`, gives "ok (13 statements…)".
- **F16.** In the gate, `make proofs` builds `lean/ProofRegression/` before the check's source refusal runs. A refused file's code has already run by then, with the gate's permissions. The text says the refusal comes "before any build".
- **F17.** Two sentences describe the native axioms wrongly. Section 5 says `bv_decide` rests on `Lean.ofReduceBool`, while section 1 (correctly) says it rests on its certificate axioms. Section 1 also says `bv_decide`'s axiom is the only Lean-made declaration with a range, but `native_decide`'s axiom has one too. Neither changes a verdict of the check or the audit.

F15 and F16 are about the same promise: section 1's claim that only the command writes a statement, and that the check refuses everything else before any build. F15 breaks it outright. F16 makes its "before" false in the gate. Both topics were named in M8-T7's round-4 line before I read anything (disclosure below). My probes of both are my own.

**Read.** `git diff 81d9db0a6 -- docs/promise/` and the change since round 3 (`git diff 29e1207ca -- docs/promise/`, `proof-templates.md` only). `docs/promise/proof-templates.md` as amended. My rounds 1 to 3 (round 3 whole; rounds 1 and 2 through round 3's table). The `M8-T5b` round-4 entry and Order 6l to 6p of `plan/M8-tasks.md` on `M8-T5`. From `main` (`git show main:<path>`): `lean/AchatesProof/Templates.lean` (whole), `lean/AchatesProof/TemplatesTest.lean` (the round-4 diff and its instance list), `scripts/check_statements.lean` and `scripts/check-proof-statements.sh` (the change since round 3's `main`, `80972075a`, and the scanner, `scan_file`), `scripts/audit-axioms.sh` and `scripts/print_axioms.lean` (headers and rules), `scripts/exec-keywords.sh` (header and rule), `scripts/proofs.sh` (steps), `scripts/gate.sh` (the `proofs` step), and `ops/lib.sh` (`REVIEW_RE`). Also `docs/naming.md` (the module table, `Types`). I read the log only as `git log --format='%h %ad'`. I did not open any other file under `docs/reviews/`, `docs/notes/promise-final-summary.md`, or any other note. I did not open M8-T7's scratch files under `build/`.

**Disclosure.** The brief's first step greps `STATUS.md` for `M8-T7 second opinion, promise final round 4`. That printed the start of M8-T7's line (cut at 400 characters): "rejected … F1 the gate builds the suite before the promised source refusal; F2 a quoted `«command_elab»` attribute passes that refusal and runs an elaborator. Owners: builder follow-up to M8-T5h/M8-T4, M8-T5b for the package and routing…". My F16 and F15 are those two topics. I reproduced each one myself (P2, P3) and added what M8-T7's line does not say: the tag's setter is public and the check never reads a statement's type, so F15 ends in a statement of any type passing the check. They are not independent of that line. `ls build/` also showed M8-T7's scratch file names (`m8-t7-r4-quoted-build.log` and others). I did not open them.

**State of the branch (not a finding).** `M8-T5` does not contain `main` (`git merge-base --is-ancestor main M8-T5` fails), because step 6n's merge is not done. `main`'s `docs/promise/proof-templates.md` is still v5's. I read the mechanics on `main` and built a snapshot (appendix): `main`, plus the three prover branches' `lean/ProofRegression/`, plus `M8-T5`'s `proof-templates.md`.

**The property.** A theorem of the suite says exactly what its template's schema says, with each hole filled as section 2 allows. Where the text says that the command or the check refuses something, it is refused. Where the text says what holds the mechanics, it holds them. A valid tree passes.

## 1. Earlier findings

| Finding | Resolved? | What resolves it |
|---|---|---|
| F13 (the listing refuses `bv_decide`'s certificate axioms, which carry a range) | Yes | Section 1 now has the kind rule: "first its kind, then its provenance. An axiom is never a statement of the suite … so the listing leaves an axiom out with a line that says so". `main`'s `check_statements.lean` implements it (`.axiomInfo _ => axioms.push n`). P0: on the snapshot, `check-proof-statements.sh --root snap` exits 0 with "ok (12 statements, 12 witnesses, 4 templates in the doc)". The listing header is "11 modules, 262 declarations, 220 without a source range left out, 4 axioms left to the audit", followed by the four `# left out (axiom, the audit's):` lines of round 3's F13. P0b: the audit on the same snapshot gives "audit-axioms: ok", with the three M8-T3b theorems under "native", each with its `ax_<n>`. The self-test pins the four names, and pins that a theorem written under such a name is refused. |
| F14 (section 5 says no tool requires a review for `lean/AchatesProof/`) | Yes | Section 5: "`ops/finish` requires an approved review for a changed path of `ops/lib.sh`'s `REVIEW_RE`, which names `lean/AchatesProof/` and `lean/AchatesProof.lean`". `main`'s `ops/lib.sh` line 16 does name both. Section 1's closing paragraph cites the same rule. |
| Round 3 O1 (the template-name grammar) | Yes | Section 1 states `[A-Za-z][A-Za-z0-9_]*`, and section 6's recipe uses it. The check's `blocks` uses the same expression (line 77). The recipe, run from the repository root, prints the four fingerprints of the table. |
| Round 3 O2 (`$model` row: "exactly the functions of its methods") | Mostly | The row now names the methods' functions and, in `Types`, the classes' structures `C.«#T»`. It still omits the zero objects (O1 below). The type test refuses all three kinds, so nothing turns on this. |
| Round 3 O3 (the deny lists against Lean's means) | Measured, but see F15 | `main`'s lists gained `by_elab`, `postprocess_traces`, every `*_parser` and the measured attributes, each pinned in the self-test by name. What the measurement did not reach is the scanner's lexer, which blanks a quoted name before the lists are consulted (F15). |
| Rounds 1 and 2, F1 to F12 | Still resolved | Since round 3, `Templates.lean` changed only in `loopInv`'s schema copy and fingerprint, and in the binder-name rule (one placeholder table). `modelReachRoots`, `checkReach`, `elabClosed`, the `$model` and `$fn` rules, and the witness command are unchanged. The values tie holds on the snapshot (P0: "4 schemas and 4 fingerprints written", and the check passes). |

## 2. New findings

### F15. A quoted attribute name passes the source refusal, and an elaborator so registered tags a hand-written theorem of any type, which the check then accepts

**About:** section 1, *the command*: "the only way to write a statement of the suite is `achates_theorem <name> …`; a `theorem` written by hand in `lean/ProofRegression/` has no `achates_template` attribute, and the check refuses the file", and "the check refuses, before any build, a file that names the attributes or uses a command that could add a declaration without one (the only commands that do)". Also section 2, `$model`: "a file could change its own module name only by running code, which the check refuses before any build". And `check-proof-statements.sh`'s header: "an attribute that registers code (DENY_ATTRS, every builtin_* and every <category>_parser …)".

**What is wrong.** Three facts combine:
1. `scan_file`'s lexer replaces a `«…»` identifier with a single space before the attribute reader sees the line (`else if (substr(l, i, ll) == lq) { … code = code " " }`). So `@[«command_elab» Lean.Parser.Command.check]` reaches `flush()` as the element ` Lean.Parser.Command.check`. That name is not in `DENY_ATTRS`, so nothing is refused. Lean reads `«command_elab»` as the attribute `command_elab`.
2. The tag's setter is a public function of the library. `templateAttr` and `witnessAttr` are `initialize` declarations of `AchatesProof.Templates`, not private, and `ParametricAttribute.setParam` sets a tag on any declaration of the current module. `DENY_NAMES` matches only the two attribute names as text, and the setter's name is neither.
3. The check never compares a statement's type with its schema. The listing reads the tag (name, fingerprint) and the witness tag. The values step ties the doc's bytes to the command's table. Nothing ties a tagged declaration's type to the command's output. So the tag is the whole tie, and only the scan guards it.

**Scenario (P2, end to end).** The snapshot plus `lean/ProofRegression/ProbeQ.lean`:
```lean
import AchatesProof
import Lean
import ProofRegression.Models.java.tricky.RecursionGcd.Funs
namespace ProofRegression.ProbeQ
open Lean Elab Command
theorem gcd_weak (a b : JInt) : True := trivial
theorem gcd_weak_w : True := trivial
@[«command_elab» Lean.Parser.Command.check] def tagIt : CommandElab := fun _ => do
  let env ← getEnv
  let env ← ofExcept (AchatesProof.Templates.templateAttr.setParam env `ProofRegression.ProbeQ.gcd_weak
    ("funCorrect", "833ae01b89fa4d084862292f8d582fa5efb7e1be00e41272fe6dac8fc6d971de", `tricky.RecursionGcd.gcd))
  let env ← ofExcept (AchatesProof.Templates.witnessAttr.setParam env `ProofRegression.ProbeQ.gcd_weak_w
    `ProofRegression.ProbeQ.gcd_weak)
  setEnv env
#check 0
end ProofRegression.ProbeQ
```
`check-proof-statements.sh --root snap` exits 0 with "ok (13 statements, 13 witnesses, 4 templates in the doc)". The listing has `statement ProofRegression.ProbeQ.gcd_weak funCorrect 833ae01b…` and its witness, both in module `ProofRegression.ProbeQ`. The statement's type is `∀ (a b : JInt), True`. The file holds none of `exec-keywords.sh`'s words, and the theorem uses no axiom. So the suite would carry a `funCorrect` statement about `gcd` that says nothing. (Untagged, the same theorem would be an untagged proposition with a range, the case section 1 refuses; rounds 2 and 3 tested that rule, and I did not rerun it here.)

**Repair.**
- **The builder** (`scripts/check-proof-statements.sh`, a follow-up to M8-T5h): the attribute reader must judge a quoted name by its content. One way: the lexer passes `«…»`'s text through to the attribute reader. The other: the reader refuses any `«` inside an `@[…]` list. The self-test should add the quoted form of each `DENY_ATTRS` name, with and without `local` and `scoped`, plus `«term_parser»` for the suffix rule. Any other identifier the scan matches should get the same review.
- **The builder-trusted task** (`Templates.lean`, `check_statements.lean`; optional defence in depth, the person's call): make the tie rest on more than the scan. For example, the tag records the checked hole terms, and the listing rebuilds the schema's instance from them and compares it with the declaration's type.
- **M8-T5b** (section 1): say what guards the tag. The attribute's setter is a public function of the library, and only the source refusal keeps a file from calling it. The four ties therefore rest on the scan's completeness, and the reader should know that.

### F16. The gate builds `lean/ProofRegression/` before the source refusal, so a refused file's code runs in the gate

**About:** section 1: "the check refuses, before any build, a file that names the attributes or uses a command that could add a declaration without one". Section 2, `$model`: "a file could change its own module name only by running code, which the check refuses before any build". The check's message: "at the source level: nothing was built".

**What is wrong.** The check run alone scans first. The gate does not run it alone. Its `proofs` step is `make --no-print-directory proofs && bash scripts/check-proof-statements.sh` (`scripts/gate.sh` line 1326). `make proofs` is `scripts/proofs.sh`, and its first step is `env -C lean lake build AchatesProof ProofRegression` (line 25). So Lean elaborates every file of `lean/ProofRegression/`, and runs any code in it, before the scan reads the files. The refusal still comes, but afterwards. By then the code has run with the gate's permissions and can change what the gate runs next, including `scripts/check-proof-statements.sh`, which `bash` reads only after `make` returns.

**Scenario (P3).** The snapshot plus `lean/ProofRegression/ProbeRun.lean`:
```lean
import Lean
run_cmd (IO.FS.writeFile "../build/ran-before-the-scan" "suite code ran at build time\n" : IO Unit)
```
`bash scripts/proofs.sh`: the build elaborates the file, and `build/ran-before-the-scan` exists (29 bytes). On my snapshot, `proofs.sh` then stopped at `proof-models` because the snapshot has no goldens; the build had already run. `bash scripts/check-proof-statements.sh --root .` then exits 1 with "REFUSED, lean/ProofRegression/ProbeRun.lean:2: uses `run_cmd` …" and "REFUSED, 1 file(s) of lean/ProofRegression/ at the source level: nothing was built". The last clause is false in the gate's order. If the file's code wrote over `scripts/check-proof-statements.sh` instead of a marker, the gate's `&&` would then run the rewritten script.

**Repair.**
- **The builder** (`scripts/proofs.sh`, the `proofs` step of `scripts/gate.sh`, its step test at line 2652): run the scan before the first `lake build` that elaborates `lean/ProofRegression/`. For example, `check-proof-statements.sh` gets a scan-only mode and `proofs.sh` runs it first. Or `proofs.sh` builds `AchatesProof` alone until the scan has passed. The step test should pin the order.
- **M8-T5b**: once the order is repaired, sections 1 and 2's "before any build" holds in the gate as well. Until then it holds only for the check run alone, and the text should not say more than that.

### F17. Two sentences describe the native axioms wrongly

**About:** section 5, *Proof technique is not locked*: "The axiom audit … lists what each proof rests on: standard axioms only, `bv_decide`'s `Lean.ofReduceBool` listed separately (`soundness.md` 6.1)". Section 1 (round 4): "What Lean makes itself has no range, …, with one exception, the axiom `bv_decide` declares at the tactic's own place, which the kind rule leaves to the audit".

**What is wrong.**
- (a) On the pinned Lean, `bv_decide`'s proofs rest on its certificate axioms, `<theorem>._native.bv_decide.ax_<n>`, not on `Lean.ofReduceBool`. Section 1 says this correctly; section 5 contradicts it. P0b: the audit's "native" list for the snapshot gives M8-T3b's three theorems with their `ax_` axioms only, and no declaration of the snapshot uses `Lean.ofReduceBool` (0 lines of `axioms.txt`). A proof that does use it (P4: `of_decide_eq_true (Lean.ofReduceBool gcdCheck true rfl)` in an `achates_theorem funCorrect`) also depends on `Lean.trustCompiler`. The audit refuses that axiom: "REFUSED, ProofRegression.ProbeRb.gcd_12_18 uses the axiom Lean.trustCompiler". So no proof that passes the audit has `Lean.ofReduceBool` listed separately.
- (b) `native_decide` (and `decide +native`) also declares an axiom at the tactic call's own range. P5: `a3._native.native_decide.ax_1_1` is an axiom, and it has a range. The kind rule leaves it to the audit, and the audit refuses it because its name is not a `bv_decide` form. So the outcome is right, but "one exception" is not.

**Scenario.** A reader of section 5 who looks at the audit's "native" list for `adler32_is_rfc1950_adler32`, `crc32Step_is_crc32_byte_step` and `popTricks_counts_set_bits` finds certificate axioms where the text promised `Lean.ofReduceBool`. A prover who reads section 5 as allowing `Lean.ofReduceBool` writes a proof with it, and the audit refuses it for `Lean.trustCompiler`.

**Repair (M8-T5b).**
- Section 5: "standard axioms only, with `bv_decide`'s certificate axioms (`<theorem>._native.bv_decide.ax_<n>`, by name and type) listed separately. Every other axiom is refused, including `Lean.trustCompiler`, which `Lean.ofReduceBool` brings, and `native_decide`'s own axiom".
- Section 1: "with one class of exceptions, the axioms a tactic declares at its own place (`bv_decide`'s certificate, `native_decide`'s), which the kind rule leaves to the audit".

## 3. The provers' statements against the amended templates

The prover branches have not changed since round 2. The one schema that changed is `loopInv`, whose first conjunct now binds `(hpre : $pre $args*)`. Its two instances elaborate under `main`'s command, and their types are the new schema's (P1, `#check`):
- `search_loopInv : (∀ (a : JArrayRef JInt) (key : JInt), sortedPre a key → ∀ (r : JInt), tricky.AlgoBinSearch.search a key = JResult.ok r → searchPost a key r) ∧ ∃ r, tricky.AlgoBinSearch.search witnessA 3#32 = JResult.ok r`
- `triSum_loopInv : (∀ (n : JInt), True → ∀ (r : JInt), tricky.AlgoNestedLoops.triSum n = JResult.ok r → r = BitVec.ofNat 32 (pairSum n.toInt.toNat)) ∧ ∃ r, tricky.AlgoNestedLoops.triSum 4#32 = JResult.ok r`

The `hpre` binder prints as `→` because the body does not use it. Both proofs still introduce `a key hpre r hr` in that order, as Order 6o expected. So no session was needed. The other ten statements are as in rounds 2 and 3. All twelve are listed with the doc's fingerprints, and each has its witness in its own module (P0). **No prover-statement finding.**

## 4. What held, and what I tried that did not break it

- **The values tie.** Section 6's recipe, run on `M8-T5`'s doc, prints `loopInv 44fddaf6…` and the three unchanged values. These equal the table, `main`'s `fingerprints` and the built library's `fingerprints.tsv` (P0).
- **The zero-arity rule.** `TemplatesTest` (in `AchatesProof.*`, so built by `lake build AchatesProof`) builds each of the four schemas at zero parameters (`zeroExn`, `zeroCorrect`, `zeroEquiv`, `zeroInv`, with `#guard_msgs` on their types) and at two (`twoParams`, `checkedBinders`, `checkedInnerBinders`, `twoEquiv`), as section 5 says. With parameters, `pre := True` is refused by its type, `Prop` against `T → Prop`. At zero parameters the witness obligation is `decide` on `pre` itself.
- **Reserved binder names.** Every name the command refuses is a placeholder of the one table it substitutes from: `model`, `pre`, `spec`, `post`, `fn`, `proof`, and `T<i>`, `w<i>` for `i ≤ n`. The replacement after the parse matches exactly those names (`t.getId == n`). Two names are refused without ever being substituted, and both refusals are harmless. One is `achates.proof`: the parse discards the proof. The other is `achates.w<i>` in a template without a witness. A name outside the table, such as `achates.T3` for a two-parameter model, is neither refused nor substituted, so it is an ordinary binder. `achatesInput` passes, as the test pins.
- **The kind rule's other half.** `print_axioms.lean` audits every non-internal declaration by `collectAxioms`, so any axiom a statement uses reaches the audit, whatever its name. Tactic-made declarations without a range (P5): `decide +kernel`, `omega` and `grind` (`_proof_1_1`), and a `termination_by`/`decreasing_by` definition (`_proof_1`, `eq_def`, `_unsafe_rec`). The only Lean-made declarations with a range were the two tactic axioms (F17).
- **`native_decide`.** Its axiom is refused by the audit (P5 and the audit's rule), so it is not a way around the trusted base.

## 5. Observations (not findings)

- O1. The `$model` row (round 3's O2) now says that the constants under no other constant are "the functions of its methods and, in `Types`, the structures of its classes". `docs/naming.md` puts each class's zero object in `Types` as well. P6: in the library's own stand-ins, the constants under no other constant are 19 `JResult` definitions, `Cell.«#T»`, `Cell.«#zero»` and the test's `notModel`. The type test refuses the last three. Wording only: "the structures of its classes and their zero objects (`C.«#T»`, `C.«#zero»`)".
- O2. `set_option debug.skipKernelTC true` is not refused; the header says "`set_option` is no means". With it, `addDecl` does not run the kernel on the declarations that follow, so "kernel-checked as to its proofs" would rest on the elaborator alone. I found no proof term that the elaborator accepts and the kernel refuses, so I file no scenario. Refusing `debug.skipKernelTC` (or `debug.*`) costs the builder one word.
- O3. Section 1's "a command that could add a declaration without one (the only commands that do)" can be read too widely. `structure`, `inductive`, and any `def` or `theorem` also add declarations without a range (`injEq`, `eq_def`, `_proof_1`; P5), but only what Lean makes itself. The sentence means the commands that can add a declaration of the file's choosing. Saying so removes the ambiguity.

## Appendix: probes

All under `build/rvpf4/` (not committed). Snapshot `snap/`: `git archive main lean scripts docs Makefile ops/lib.sh`, then `git archive M8-T3{a,b,c} lean/ProofRegression`, `M8-T5`'s `docs/promise/proof-templates.md`, and `cp -a lean/.lake`. Each probe module was removed from `snap/` after its run.
- **P0**: `check-proof-statements.sh --root snap`: exit 0 in 31 s, "ok (12 statements, 12 witnesses, 4 templates in the doc)". The listing header and the four axiom lines are as in section 1. `build/proof-schemas/fingerprints.tsv` holds the four values of the table.
- **P0b**: `print_axioms.lean` over the 82 modules `proofs.sh` names ("1553 declarations"), then `audit-axioms.sh`: "audit-axioms: ok". Under "native": the library's `ax_1_5` theorems and M8-T3b's three, each with its `ax_<n>`. `grep -c ofReduceBool axioms.txt` gives 0.
- **P1**: `probes/Chk.lean`, `#check` of the two `loopInv` statements (section 3).
- **P2**: `ProofRegression/ProbeQ.lean` (F15), then the check: exit 0, 13 statements.
- **P3**: `ProofRegression/ProbeRun.lean` (F16): `proofs.sh`, then the marker file, then the check's refusal.
- **P4**: `ProofRegression/ProbeRb.lean` (F17 a): `lake build ProofRegression.ProbeRb`, then `print_axioms.lean ProofRegression.ProbeRb`: `Lean.ofReduceBool`, `Lean.trustCompiler`. The audit refuses the latter.
- **P5**: `probes/Rng.lean` (`lake env lean`): every declaration of the file by kind and range. `a3._native.native_decide.ax_1_1` is an axiom with a range. `a1`/`a4`/`a5`/`a6._proof_1_1`, `d1.eq_def`, `d1._proof_1`, `d2._proof_1` and `d1._unsafe_rec` have no range. `probes/Nd.lean`: `native_decide` and `decide +native` each declare an axiom of their own.
- **P6**: `roots-ap.lean` (round 3's `roots.lean` with the root `AchatesProof.Models`) over `AchatesProof.Models.Types` and `.Funs`: "JResult def: 19", plus `not-JResult` `Cell.«#T»`, `Cell.«#zero»` and `notModel`.
