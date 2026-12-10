status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 2

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 6e), 2026-10-26, lane L1 (cores 8 and 10), nothing timed. Branch `M8-T5` at `a08d303ee`. `main` at `38b38fd0c`. Prover branches: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`.

**Recommendation (the person decides):** do not approve v6 as amended yet. Every finding of round 1 is resolved in the form I gave it, except F7, whose replacement sentences contradict each other (F12). The command on `main` now elaborates its copy of the schema's bytes. It refuses every scenario of round 1 (appendix, P2). The twelve statements of the three prover branches are their schemas with the holes filled. Five new findings are open, each with a scenario that builds and passes the gate's statement check and the axiom audit:
- **F8, F9 and F10** each break a sentence that says the command or the check refuses something: a loop function under another name, a function the prover wrote (through an option) and a hidden statement with no witness.
- **F11:** the text's guard for the command's own code is a plan rule that no tool enforces, and the bytes rule leaves room around the copies.
- **F12:** the F7 wording.

None of them changes the claim of `soundness.md`. Each one changes what a reader may take a theorem of the suite to say.

**Read.** `git diff 81d9db0a6 -- docs/promise/` (five files). `docs/promise/proof-templates.md` whole, as amended. My round 1, `docs/reviews/promise-final.md`. From `main` (`git show main:<path>`): `lean/AchatesProof/Templates.lean`, `scripts/check-proof-statements.sh` (header, deny lists), `scripts/check_statements.lean`, `scripts/proof-models.sh` (header), `scripts/proofs.sh` (axiom step), `ops/lib.sh` (`REVIEW_RE`), `ops/finish` (`needs_review`). Also `git diff main...M8-T3{a,b,c} -- lean/ProofRegression/`, `plan/M8-tasks.md` (Order 6, the rule for `Templates.lean`), and `docs/promise/same-behavior.md` section 2. The log was read only as `git log --format='%h %ad'`. Not opened: any other file under `docs/reviews/`, `docs/notes/promise-final-summary.md` or any other note.

**Disclosure.** The brief's first step greps `STATUS.md` for the line `M8-T7 second opinion, promise final round 2`. That line, and my grep for `M8-T5` lines, printed M8-T7's round-2 summary. It names four topics: "internal-looking theorem names bypass the statement/witness check", "witness reach/coercion rules omitted", "suite model prefix overrides admit handwritten models", and "the emitter accepts a method named `loop1`". I read nothing of that review beyond the line. F9 and F10 are on two of those topics. I reached both from reading `Templates.lean` and `check_statements.lean`, and probed each myself (appendix), but they are not independent of that line. F8, F11 and F12 are on none of them. I did not re-derive the `loop1` topic.

**State of the branch (not a finding).** `M8-T5` does not contain `main`: `git merge-base M8-T5 main` is `956e83291`, so the first half of step 6c (`git -C wt/M8-T5 merge --no-edit main`) did not happen. Each prover branch merged `main` and `M8-T5` on its own. The mechanics the package describes (the schema copies, the bytes rule, the module rule for witnesses) exist on `main` only. I read them there and built a snapshot of `main` with the three prover branches' `lean/ProofRegression/` (appendix).

**The property.** A theorem of the suite says exactly what its template's schema says, with each hole filled as section 2 allows. Where the text says that the command or the check refuses something, it is refused. What neither refuses is listed for a reader, who exists. The other four files give one reason for each rule, and the reasons agree with each other and with the rules.

## 1. Round 1's findings

| Round 1 | Resolved? | What resolves it, or what is left |
|---|---|---|
| F1 (the fingerprint ties the doc to a table, not to the expansion) | Yes, as filed | `achates_theorem` parses and elaborates its copy of the schema (`schemas`, `fillSchema`, `Parser.runParserCategory`), and the check compares each copy's bytes with the doc's block. My round-1 plant (a hand-written weaker quotation) has no place to go: changing one byte of a copy is refused (control C below). Section 5 now says the command's code is held by review. What holds that code is F11. |
| F2 (binder types, `$model`, arity not checked) | Yes, but for F8 and F9 | P2: a subtype binder, a `Fin 1` binder, an `abbrev` synonym, a function of the prover's own module and `gcdEuclid.loop0` are each refused, naming the rule. Two routes stay open: a loop function by its `partial_fixpoint` alias (F8), and the option `achates.modelModules` (F9). |
| F3 ("names"/"built from" undefined; `$pre`, `$post` free) | Yes | Section 2's reach rule defines the words, and the command applies it to every hole term (`checkReach`, a walk of types and values). P2: the round-1 helper `spec`, the `pre` that names the model and `Classical.choose` of a theorem about the model are each refused ("hole reach rule"). One more instance of the rule's own allowance is O2. |
| F4 (`loopInv` promises `fixpoint_induct`) | Yes | 3.2 says the statement is partial correctness with a return on the witness. It names the invariant as the natural route, requires none, and admits a model without a loop. Section 5 agrees. `triSum_loopInv`'s proof by induction is an instance as written. |
| F5 (scope of hole terms) | Yes | The closed rule. The command elaborates under `withLCtx {} {}`. P2: an `fn` naming a binder and a `spec` naming `hpre` are refused ("Unknown identifier"). `loopInv`'s `$post` takes `$args* r` (fingerprint `6bbb547a…`). Both `loopInv` statements were rewritten to it: `post := (searchPost)` and `post := (fun n r => …)`. |
| F6 (`equivModel`'s `fn` was a generated model) | Yes, but for F9 | `$fn` must be a constant of a module outside the model prefix and the six library roots (P2: `fn := (_root_.tricky.RecursionGcd.gcd)` is refused). `GcdSubtract.lean`'s `fn` is `euclid`, written by hand by well-founded recursion, calling no model. The theorem's name still says `gcdEuclid` (O3). |
| F7 (`assumptions.md`: a null row "cannot be represented") | No | The reason is now the ownership rules' tracking (`NULL_ELEMENTS`), as I asked. But the new sentences say that the model has a value for such an input, and `same-behavior.md`'s rule says that the input equals no model value: F12. |
| O1 (the witness is a named theorem, not an `example`) | Yes | Sections 1 and 4: "declares a theorem of a fresh name … an `example` would keep no attribute". |
| O2 (`pre := True` fails) | Yes | Section 2: "`fun _ … => True` … `True` alone … is refused". P2 a10: refused (type mismatch). |
| O3 (the quotation was plan text) | Yes | Section 1 is the binding's one statement, and it supersedes decision "M8-plan", item 6. |
| O4 (a witness in any module) | Yes | The check reads each declaration's module and refuses a witness outside its theorem's (the self-test's three module cases). |
| O5 (check 6's row claimed three sources) | Yes | `evidence-assumptions.md`, check 6's row: "at M8 every theorem of the suite is about a method of `tests/fixtures/java/tricky` … says nothing of those two sources". |

## 2. New findings

### F8. The `$model` rule admits a loop function under the name `partial_fixpoint` gives it

**About:** section 2, `$model`, "What fills it": "Never a loop, outline or join function of the method (`Class.method.loop<id>`, `.outline<id>`, `.join<n>`)". "What the command checks": "the constant's last name component is not of the forms `loop<digits>`, `outline<digits>`, `join<digits>` …". Section 2's lead: "The command checks every rule of this table and refuses a statement that breaks one, naming the hole; nothing in it is left to a reader."

**What is wrong.** For a loop function that `partial_fixpoint` defines, Lean declares `<loop>.mutual`, a safe definition, the fixpoint itself with the loop's fixed parameters first. The loop function is `fun a key lo hi «#P0» => …loop1.mutual a key «#P0» lo hi` (`#print`, appendix P1). It is declared in the model module, its type ends in `JResult R`, and its last component is `mutual`. `isAuxiliary` reads only the last component, so the model rule passes it. On `main`'s nine model modules, 30 loop functions have such an alias. The table's check column describes the code exactly, but the "never" of the fill column and "nothing in it is left to a reader" are false. Section 5's list of what readers catch does not mention it.

**Scenario (P1 (A), and end to end in the snapshot).**
```lean
achates_theorem exnFree search_returns (a : JArrayRef JInt) (key : JInt) (p0 : JArrayRef JInt) (lo : JInt) (hi : JInt) where
  (pre := fun (_ : JArrayRef JInt) (_ : JInt) (_ : JArrayRef JInt) (lo hi : JInt) => lo = 1#32 ∧ hi = 0#32)
  (model := _root_.tricky.AlgoBinSearch.search.loop1.mutual) := by …   -- delta loop1, then loop1.eq_1
achates_witness exnFree search_returns none, 0#32, none, 1#32, 0#32
```
It is accepted. Its type is `∀ a key p0 lo hi, lo = 1#32 ∧ hi = 0#32 → ∃ r, tricky.AlgoBinSearch.search.loop1.mutual a key p0 lo hi = JResult.ok r`, and its axioms are the standard three. Put in `lean/ProofRegression/ReviewR2.lean`, the statement check reports `ok (15 statements, 15 witnesses, 4 templates in the doc)`, and `audit-axioms.sh` reports `ok`. The suite's list then shows an `exnFree` "about `search`" that is about its loop, from states with `lo > hi`. (The `_unsafe_rec` constants, 63 of them, also pass the rule, but they are opaque, so nothing can be proved of them.)

**Repair.** Builder-trusted task for `Templates.lean`: refuse a `$model` with *any* component of the forms `loop<d>`, `outline<d>`, `join<d>`, or any internal part (`Name.isInternalDetail`: `mutual`, `_unsafe_rec`, `_unary`, `match_<n>` and the like), or accept only a constant whose parent is a class's name and whose last component is a method's, as `docs/naming.md`, "Names", gives it. M8-T5b changes the check column to the rule chosen.

### F9. A file of the suite sets `achates.modelModules`, and then `$model` is a function the prover wrote and `$fn` is a generated function

**About:** section 2, `$model`: "Never … a function the prover wrote", checked as "a constant declared in a *model module*: a module whose name is under the prefix the option `achates.modelModules` gives (default `ProofRegression.Models`, …; a consumer sets the option to where its own `achates lean` output lives)". `$fn`: "not a model function of any method", checked as "a module that is neither a model module (the prefix above) nor one of …". 3.4: "An equality of two generated functions is not an instance". Section 1: the check "refuses, before any build, a file that names the attributes or that could set one by other means".

**What is wrong.** The option is read from the command's scope (`achates.modelModules.get (← getOptions)`). `set_option` is not in the check's `DENY_COMMANDS`, and the option's name is not in `DENY_NAMES`. So a file of `lean/ProofRegression/` chooses the prefix that both rules read. The text gives the option to consumers. It does not say that the suite's files may not set it, and nothing refuses that.

**Scenarios (P1 (B), (C); both end to end: check `ok`, axiom audit `ok`).**
- (B) `set_option achates.modelModules "ProofRegression" in achates_theorem exnFree euclid_returns (a : JInt) (b : JInt) where (pre := fun (_ b : JInt) => b = 0#32) (model := _root_.ProofRegression.GcdSubtract.euclid) := …`. Here `$model` is the function that M8-T3a's prover wrote by hand: `∀ (a b : JInt), b = 0#32 → ∃ r, ProofRegression.GcdSubtract.euclid a b = JResult.ok r`.
- (C) `set_option achates.modelModules "ProofRegression.Models.java.tricky.AlgoGcdIter" in achates_theorem equivModel two_models (a : JInt) (b : JInt) where (pre := fun (_ b : JInt) => b = 0#32) (model := _root_.tricky.AlgoGcdIter.gcdEuclid) fn := (_root_.tricky.RecursionGcd.gcd) := …`. This is an equality of two generated functions, tagged `equivModel` with the doc's fingerprint.

**Repair.** The builder (the check, M8-T5d's follow-up): refuse the token `achates.modelModules` in every file the source scan reads, as it refuses the attribute names. Or the builder-trusted task: the command ignores the option in a module under `ProofRegression`. M8-T5b: section 2 says the option is the consumer's and that the suite's files may not set it, and 3.4 says that a consumer who sets it is the one who answers for "not a model function".

### F10. A statement whose name has an internal part carries the tag, has no witness, and the check never sees it

**About:** section 1: the check requires "for every statement of `lean/ProofRegression/`, that it carries the tag … and that a witness naming it is declared in its module". Also "a `theorem` written by hand in `lean/ProofRegression/` has no `achates_template` attribute, and the check refuses the file". Section 4: "a statement without a witness in its module … is refused by `scripts/check-proof-statements.sh`".

**What is wrong.** `check_statements.lean` lists only the declarations for which `isElaboratorName (userName n)` is false. That excludes any name with a part that starts with `_`, a `match_<n>`, `proof_<n>` or `omega_<n>` part, or an internal or numeric prefix. It does so before it reads the attribute. So a declaration that carries `achates_template` and has such a name is not listed. No witness is required of it, and a hand-written theorem with such a name is not refused.

**Scenario (end to end).**
```lean
achates_theorem exnFree _never (a : JArrayRef JInt) (key : JInt) where
  (pre := fun (_ : JArrayRef JInt) (_ : JInt) => False) (model := _root_.tricky.AlgoBinSearch.search) := hpre.elim
```
There is no `achates_witness`. `templateOf?` gives `("exnFree", "6d59ed95…")`. Its type is `∀ a key, False → ∃ r, search a key = JResult.ok r`. The module's listing (13 declarations counted, 7 of them names Lean realized) has three statements and three witnesses, and not this one. The check reports `ok`. A reader who enumerates the suite by its attribute finds an `exnFree` with an unsatisfiable `pre`, which is exactly what section 4 says the witness excludes.

**Repair.** The builder: `check_statements.lean` lists every declaration that carries either attribute, whatever its name, and refuses a proposition with an internal-detail name that is not one the elaborator made for a listed declaration (its prefix is a listed declaration of the same module). The builder-trusted task may also refuse a `$thm` with an internal part. M8-T5b needs no text change if the check is repaired; otherwise section 1 names the exception.

### F11. What holds the command's code is a rule of M8's plan that no tool enforces, and the bytes rule leaves the lines around each copy free

**About:** section 5, *The command's code*: "a change to it outside the copies of the schemas gets a reviewer round before it merges (`plan/M8-tasks.md`, the rule for `Templates.lean`), and the gate's `proofs` step keys on the file, so no such change passes unseen". Section 1: "no code outside the schema's bytes contributes to it except the hole terms and the one substitution rule"; "the bytes: … a change to either, by one byte, fails the check until both change".

**What is wrong.**
1. The review rule is one sentence of `plan/M8-tasks.md` (the line on trusted changes, "Added at M8-T5b"), a milestone's plan that is archived when M8 closes. `ops/finish` asks for a review only when a changed path matches `REVIEW_RE` or the task has a review file (`needs_review`). On `main`, `REVIEW_RE` lists `frontend/(ir|lift|structure|own|emit|kotlin)/`, `lean/AchatesExec`, `tests/fixtures/expected/`, `lean/ProofRegression/` and `bridges/aeneas/`, and not `lean/AchatesProof/`. `CLAUDE.md`'s list of trusted code does not name `lean/AchatesProof` either. Keying the `proofs` step on the file reruns the step: it does not show the change to anyone.
2. The check finds a copy by its markers. The closing marker is "the first later line that begins with a quote", and the check hashes only the lines between the markers. The closing line holds the Lean code that turns the raw string into the schema (`").drop 1 |>.toString),`). The check does not pin it.

**Scenario (plant T, appendix).** In `Templates.lean`, change only line 64, the closing line of `exnFree`'s copy, to `").drop 1 |>.toString.replace "∃ r," "∃ r, True ∨"),`. The check, run with this file and the snapshot's listing, reports `ok (12 statements, 12 witnesses, 4 templates in the doc)`. Control C, the same text change made inside the copy (line 63), is refused: "its copy … has other bytes". With the planted command, `achates_theorem exnFree search_returns_everywhere (a : JArrayRef JInt) (key : JInt) where (pre := fun _ _ => True) (model := _root_.tricky.AlgoBinSearch.search) := ⟨0#32, Or.inl trivial⟩` elaborates, with its witness. Its type is `∀ a key, True → ∃ r, True ∨ tricky.AlgoBinSearch.search a key = JResult.ok r`, tagged `("exnFree", "6d59ed95…")`. A builder-trusted branch that changes only that line passes the check, needs no review under `ops/finish`, and changes no promise file. The three `exnFree` proofs of the suite would have to change with it, but a branch that changes `Templates.lean` may change them too, and a later statement is written against the planted meaning.

**Repair.** The person (governance, "Needs a human"): add `lean/AchatesProof/Templates.lean` (or `lean/AchatesProof/`) to `REVIEW_RE` in `ops/lib.sh`, so that the rule outlives M8's plan. The builder (the check): compare the *values*, not the source. A Lean step prints `AchatesProof.Templates.schemas` (`lake env lean --run`), and each value must hash to the doc's fingerprint. At the least, require each closing line to be exactly `").drop 1 |>.toString),` (the last `…toString)]`). M8-T5b: section 5 cites the tool rule in place of the plan sentence, and drops "so no such change passes unseen" unless the tool rule exists.

### F12. F7's repair: the new reasons say the model has a value for an input that `same-behavior.md`'s rule says equals no model value

**About:** `assumptions.md`, `nonnull(p)`, *Why the word reaches past p*: "a `null` row is the model value `none`". *Why part 2 holds for a `nullable` p too*: "the model has a value for that argument (`some ⟨[none], _⟩`), and the word excludes the input all the same". `same-behavior.md`, its version line: "since a `null` row of a `JArrayRef (JArrayRef JInt)` is the model value `none`". Against `same-behavior.md` section 2, the `null` bullet: "Outside a `T?`, a JVM `null` equals no model value", and the new reason sentence: "The model's `none` stands for a JVM `null` only where the type is a `T?`; elsewhere no model value stands for one". A row is never a `T?` in v0.1 ("*Array elements are never `nullable` in v0.1*").

**What is wrong.** Two senses of "is the model value" are mixed. The model's types can hold `none` in a row, and the model computes with it: a read gives `.throw` of `NullPointerException`. By section 2's rule, though, a JVM `null` row equals no model value. A reader who asks whether the JVM argument `new int[1][]` and the model value `some ⟨[none], _⟩` are equal gets "yes" from `assumptions.md` and from `same-behavior.md`'s version line, and "no" from `same-behavior.md`'s rule and its own reason sentence. The rule decides, so the claim does not change. But the reason given for `nonnull(p)`, part 2, is now stated in terms the equality relation denies.

**Scenario.** `assumptions.md`'s own example, `fun first(a: Array<IntArray>?): Int = if (a == null) -1 else a[0][0]`, called with `new int[1][]`. Is the input in the model's domain? By `assumptions.md`, the model has a value for it. By `same-behavior.md` section 2, no model value equals it. Also `static void clear(int[][] a) { a[0] = null; }` (`same-behavior.md`'s example): the model writes `none` into row 0. If "a `null` row is the model value `none`", the two outcomes agree, and the checker need not refuse `clear`. By the rule they disagree, and it must refuse it.

**Repair (M8-T5b).** In both files, keep the two senses apart: "the model's types can hold `none` in a row and the model computes with it (a read of it throws `NullPointerException`), but outside a `T?` no model value *equals* a JVM `null` (`same-behavior.md` section 2), so such an input has no model counterpart, and the word puts its absence on the caller". In `same-behavior.md`'s version line, replace "is the model value `none`" with "can be held by the model's types as `none`". This is a wording change of reasons only, so it needs a line in the summary.

## 3. The provers' statements against the amended templates

`#check` on the snapshot (appendix, `Stmts.lean`), each against its schema with the holes filled:
- **funCorrect** (`$model $args* = .ok ($spec $args*)` under `hpre`):
  - `gcdEuclid_correct` and `gcd_correct` (`0 ≤ a.toInt ∧ 0 ≤ b.toInt`; `BitVec.ofNat 32 (Nat.gcd …)`);
  - `sum_correct` (`a.isSome`; a `match` with the wrapped `Int` sum);
  - `adler32_is_rfc1950_adler32` (a fold mod 65521);
  - `crc32Step_is_crc32_byte_step` and `popTricks_counts_set_bits` (`pre` `True`; folds over `List.range`).
- **exnFree**: `crc32_returns_on_every_array` (`d.isSome`), `search_exnFree` (`nonNullPre a key`) and `dotPrefix_exnFree` (`dotPrefixPre a b`, a `match` on the two lengths).
- **loopInv**, with `$post $args* r` and the witness in the second conjunct:
  - `search_loopInv` (`sortedPre`, `searchPost a key r`, witness `witnessA, 3#32`);
  - `triSum_loopInv` (`True`, `r = BitVec.ofNat 32 (pairSum n.toInt.toNat)`, witness `4#32`).
- **equivModel**: `gcdSubtract_eq_gcdEuclid` (`euclid a b = gcdSubtract a b` under `0 < a.toInt ∧ 0 < b.toInt`).

Each is written by `achates_theorem` with binders of the model's exact types, a `$model` from `ProofRegression.Models` named from the root, and a witness in its module. The snapshot builds (103 jobs), and the check reports `ok (12 statements, 12 witnesses, 4 templates in the doc)`. No `pre`, `spec` or `post` reaches its model (the command checks this). I found no `pre` that implies its conclusion, and no `post` true of every value. **No prover-statement finding.**

## 4. What held

- **The bytes tie** for the lines between the markers (control C, refused), and the four fingerprints of the doc's command equal `Templates.lean`'s table.
- **The substitution.** `fillSchema` splits the schema only, and hole terms enter as already-elaborated `Expr`s (`exprToSyntax`), so a hole cannot add text to the schema. Binder texts are re-elaborated with the earlier binders in scope. A binder named like a type (`(JInt : JInt) (y : JInt)`) makes the second elaboration ill-typed, so it is refused, not reread (P5: "type expected"). Binder names `r`, `hpre` and `achates…` are refused.
- **The reach walk** follows types and the values of definitions, theorems and opaques, and the constructors of inductives, over the non-exported environment, from every hole term, the witness terms included.
- **The witness.** `pre` is read from the theorem's type, the delaboration round trip is checked by `Kernel.isDefEq`, `decide` runs before anything is declared, and the witness must be in its theorem's module.
- **The other four files' amendments** (check 6's row; the launch frame, unchanged since round 1) read as the summary lines say. The "satisfies A" rules do not change.

## 5. Observations (not findings)

- O1. Section 2, *Typed*: "a term that needs a coercion to reach it is refused". The command refuses *any* coercion in a hole's text. P4: `pre := fun (x : JInt) => (x.toNat : Int) = 0`, already of type `JInt → Prop`, is refused ("coercions are not allowed"). This is stricter than the text, not weaker, but a prover reading the text will be surprised.
- O2. The reach rule allows other models, so a `spec` may take its value from a model that the method calls. P3: `achates_theorem funCorrect gcdAbs_correct … (model := _root_.tricky.RecursionGcd.gcdAbs) spec := (viaGcd)`, with `viaGcd a b := match tricky.RecursionGcd.gcd a b with | .ok v => v | _ => 0#32`, is accepted. Under a wide `pre`, such a statement says only that `gcd` returns and that `gcdAbs` returns what `gcd` does: an `exnFree` of the callee under a `funCorrect` name. 3.3's "a Lean function a reader can read on its own" suggests otherwise. Section 5's list of what the branch reviewer reads could add "a `spec` or `post` that takes its value from another model". This is M8-T5b's to decide.
- O3. `gcdSubtract_eq_gcdEuclid` names the generated `gcdEuclid`, and its `fn` is the consumer's `euclid`. The header says so. The name could follow (`gcdSubtract_eq_euclid`). This is the prover's (M8-T3a) and the branch reviewer's to decide.
- O4. Section 2, `$witness*`: "(literals: …)". The command accepts any closed term, and the suite uses named constants (`sumWitness`, `witnessA`). `decide` unfolds them. I read the parenthesis as examples.

## Appendix: probes

All under `build/rvpf2/` (not committed).
- **Snapshot.** `git archive main lean scripts docs/promise Makefile` into `snap/`. Then `git archive M8-T3{a,b,c} lean/ProofRegression` over it, M8-T5's `proof-templates.md`, and this worktree's `lean/.lake` (`AchatesExec` is the same on both). Then `taskset -c 8,10 lake build AchatesProof ProofRegression` (26 s wall, 103 jobs) and `bash scripts/check-proof-statements.sh --root snap`.
- **Checksums.** `Templates.lean` (main) sha256 `fcde3efb…`; `check-proof-statements.sh` `751d6f00…`; `check_statements.lean` `e87eab35…`.
- **Probes.** `probes/P1.lean` (F8 (A), F9 (B), (C)), `P2.lean` (the round-1 scenarios and the others in section 1; each refusal is quoted there) and `P3.lean` (O2) run as `lake env lean <file>` from `snap/lean`. `P4.lean` is O1, and `P5.lean` the binder named `JInt`.
- **End to end.** `snapE/` is the snapshot plus `lean/ProofRegression/ReviewR2.lean` (P1's three statements and F10's `_never`, sha256 `0755eec5…`). `lake build ProofRegression`: exit 0. The check: `ok (15 statements, 15 witnesses, …)`. `print_axioms.lean` and `audit-axioms.sh`: `ok`, with `R2P1*` on the standard three.
- **Plant T** (F11). `plantT/src/AchatesProof/Templates.lean`, sha256 `de2684c5…`, differs from `main`'s at line 64 only. The check was run with `--root plantT/root --listing listing.txt`, where `listing.txt` is the snapshot's `check_statements.lean` output: `ok`. Control C (`plantC/`, line 63 changed) is refused. The planted olean is built by `lake env lean -R ../../plantT/src -o ../../plantT/olean/AchatesProof/Templates.olean …`. `probes/PT.lean` then runs with `LEAN_PATH="<plantT/olean>:$(lake env printenv LEAN_PATH)" lean …` (`lake env` puts its own path first, so `LEAN_PATH=… lake env lean` reads the unplanted olean).
