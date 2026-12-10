status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "M8-T5 (with M8-T2a)", the reviewer's part), 2026-10-26, lane L1, nothing timed. Branch `M8-T5` at `e74f0de0d`; `main` at `31107721d`.

**Recommendation (the person decides):** do not approve v6 as drafted. Seven findings are open, all in text or in what the text says the mechanics do. F1 to F5 are about `proof-templates.md`. F6 is a prover's instance that the text admits under one reading and not under the other. F7 is a stale sentence in `assumptions.md` that the reconciliation missed. None of them changes the claim of `soundness.md`. Each one changes what a reader of a theorem of the suite may take it to say. All four macro expansions are their schemas and nothing weaker (section 3). The weak points are what the text says holds the statements to the schemas (F1, F2) and the hole rules that nothing enforces (F2, F3, F5).

**Read.** `git diff 81d9db0a6 -- docs/promise/` (five files, +165 −9); `docs/promise/proof-templates.md` whole; the touched sections of the other four; `git show main:lean/AchatesProof/Templates.lean`; `git show main:scripts/check-proof-statements.sh` (header and `decide`); `git diff main...M8-T3{a,b,c} -- lean/ProofRegression/` (the statements and their `pre`/`post` definitions); `docs/naming.md` on `main` (the sections the templates cite, "Arrays (M3)"); `frontend/own/.../OwnChecker.java` on `main` (`assumes`); PLAN §9.1 and §11.7; decision "M8-plan", item 6. The log was read only as `git log --format='%h %ad'`. Not opened: any file under `docs/reviews/`, `docs/notes/promise-final-summary.md` or any other note. One disclosure: the brief's first step, finding the line `M8-T7 second opinion, promise final` in `STATUS.md`, printed that line, and it names the second opinion's five finding topics in one word each. I read nothing of that review beyond that line. The findings below come from the probes in the appendix.

**The property.** A theorem of the suite says exactly what its template's schema says, with each hole filled as section 2 of `proof-templates.md` allows. A reader of the package can tell from the text what holds a statement to that meaning. The other four files describe what `main` emits (M4 to M7), as their version lines say.

## 1. Findings

### F1. The fingerprint does not bind the macro's expansion, and the text says it does

**About:** `proof-templates.md` section 1, the second tie: "the check recomputes each fingerprint from this file … and refuses a macro built from another text, so a template cannot change without the macro changing, and the macro cannot change without this file changing, which is a promise change". Also "a macro that expands to something weaker than its template is the one hole left" (section 1, and decision "M8-plan", item 6).

**What is wrong.** On `main`, `Templates.lean` holds the four fingerprints as a constant table (`fingerprints`, lines 13–17). Each expansion is a quotation written by hand (lines 80–112). Nothing builds the macro from the doc's text. The attribute stores the table's string, and `check-proof-statements.sh` compares that string with the doc's block (`decide`, `fp[i] != tfp[tm[i]]`). So the fingerprint ties the doc to the table, not to the expansion. The expansion can change without the doc, the table or the lock changing. No check of PLAN §9.1 tests it either: check 6 asks the kernel whether the elaborated statement is proved, not whether it is its schema; checks 5 and 7 do not read `Templates.lean`. After the lock, a trusted commit to `Templates.lean` can weaken a template with no promise change and no person.

**Scenario (probe P1).** A copy of `main`'s `Templates.lean` with one line changed, funCorrect's expansion `` `(($modelCall = _root_.JResult.ok ($spec $args*)) ∨ True) ``. Then:
```
def p.A.f (x : JInt) : JResult JInt := .div          -- diverges on every input
achates_theorem funCorrect f_is_seven (x : JInt) where
  (pre := fun _ => True) (model := _root_.p.A.f) spec := (fun _ => 7#32) := Or.inr trivial
achates_witness funCorrect f_is_seven 5#32
```
It elaborates with no error. `templateOf?` gives `(funCorrect, 833ae01b…71de)`, the doc's fingerprint, so `check-proof-statements.sh` passes it. `#check` shows `∀ (x : JInt), True → p.A.f x = JResult.ok ((fun x => 7#32) x) ∨ True`.

**Repair (M8-T5b).** Either make the tie real, or say what it is. To make it real, M8-T5b opens the task for one of these: the check, or the macro, elaborates the doc's schema block with the statement's holes and compares the result with the theorem's type, up to `Expr` equality after instantiation (the reviewer sets `tests/fixtures/review/M8-T3a`, `-T3b` and `-T3c` already do this per statement, by hand, against schema instances), or `Templates.lean`'s bytes are hashed under the lock beside the doc (a governance change; "Needs a human"). To say what it is: the second tie reads "the fingerprint ties this file's blocks to the constant table of `Templates.lean`; the expansion is held to the schema by review: the promise reviewer at each approval, and the reviewer of every later change to `Templates.lean`", and section 5 names who reviews such a change.

### F2. The macro enforces none of section 2's typing rules, and section 1 says the expansion is the only hole

**About:** section 2, `$binders*`: "with `T` the parameter's Lean type exactly as `docs/naming.md` … gives it". `$model`: "Never a loop, outline or join function of the method …, never a function the prover wrote". Section 1: "three things hold each statement to its template" and "the one hole left". Section 3.4: "so the statement holds the consumer's function to the function `achates lean` wrote and to nothing else". Section 5 lists what the branch reviewer reads ("a `post` that is `True`, a `pre` that admits one input only, a `spec` equal to a constant …"), and none of the cases below is in that list.

**What is wrong.** The macro takes the binders' types as written, and Lean inserts a coercion where the model's parameter type differs. It checks `$model` only for the prefix `_root_` (line 59). `check-proof-statements.sh` reads only the attribute and the witness. So a statement whose `pre` reads `True` can be about a subset of inputs, or about a function that is not the generated model. The witness does not exclude this: it is elaborated at the binder's type. For `equivModel`, which section 3.4 calls "the template consumers use", there is no statement check and no reviewer outside the suite, so the macro is all that holds a consumer's statement.

**Scenarios (probe P2, `main`'s macros):**
- (a) `def q.B.g (x : JInt) : JResult JInt := if x = 0#32 then .ok 0#32 else .div`, then
  `achates_theorem exnFree g_returns_everywhere (x : {v : JInt // v = 0#32}) where (pre := fun _ => True) (model := _root_.q.B.g)`, with the witness `⟨0#32, rfl⟩`. Accepted, proved. Its type is `∀ (x : { v // v = 0#32 }), True → ∃ r, q.B.g x.val = JResult.ok r`. A reader of `pre := True` takes it as "`g` returns on every `int`", but `g` diverges on every `int` but 0.
- (f) The same with `(n : Fin 1)` elaborates to `∀ (n : Fin 1), True → ∃ r, q.B.g ↑↑n = JResult.ok r` (Fin to Nat to `BitVec` coercions).
- (c) `def mine (x : JInt) : JResult JInt := .ok x` in the prover's namespace, then `achates_theorem exnFree mine_returns … (model := _root_.R2.mine)`. Accepted. A loop function such as `_root_.tricky.AlgoGcdIter.gcdEuclid.loop0` passes the same check, which reads only the prefix (line 59).

**Repair (M8-T5b).** Section 1 drops "the one hole left" and lists what the mechanics leave to readers: binder types, the model hole, and F3's hole rules. Section 5 adds them to what the branch reviewer reads. Better, M8-T5b opens a builder-trusted task for `Templates.lean`: elaborate `$model`'s type, require each binder's type to be definitionally equal to the parameter's at its position and the binder count to be the arity, and require the constant to come from a model module (one under `ProofRegression.Models`, or one whose declaration carries the emitter's header comment, whichever M8-T1 can read). For consumers, section 3.4 should say what the macro does and does not check.

### F3. "Names" and "built from" are undefined, and `$pre` and `$post` have no such rule at all

**About:** section 2, `$spec`: "it does not name `$model` or any function of the method"; `$fn`: "It is not `$model` and does not name `$model` or any function of the method"; 3.3 "it is not the model, and it is not built from the model"; 3.4 "The consumer's function is not the model and is not built from it … it may call other models of the same package". `$pre` and `$post` have no restriction.

**What is wrong.** "Names" can be read as "the hole's text contains the name", or as "the hole's term, through every definition it unfolds to, refers to the constant". Nothing defines "built from". A text copy of the generated code under another name meets the first reading and arguably fails the second. A `pre` that names the model is not ruled out by any sentence, and the witness does not exclude it. The plan lists "a `pre` that implies the conclusion" for the branch reviewer, but the promise text does not.

**Scenarios (probes P2(b) and P4):**
- `def helper (x : JInt) : JInt := match _root_.q.B.h x with | .ok v => v | _ => 0#32`, then `achates_theorem funCorrect h_correct … (model := _root_.q.B.h) spec := (helper)`. Accepted. The hole's text does not name the model, but the statement is `h x = .ok (helper x)`, which is `exnFree` again.
- `achates_theorem exnFree e2 (x : JInt) where (pre := fun x => x = 0#32 ∨ okB (_root_.s.D.g x) = true) (model := _root_.s.D.g)`, with `okB` "is `.ok`", and the witness `0#32`. Accepted. Its `pre` is "0, or an input on which the model returns", so the statement says only that the model returns on 0.
- `spec := (fun a => Classical.choose (someExnFreeTheorem a hpre))` is admitted by the letter of section 2: it names a theorem, not a function, and `hpre` is in scope (F5).

**Repair (M8-T5b).** Define "names" as "refers, in the hole's term or in any definition of the prover's file that the term unfolds to, to `$model`, a function of the method, or a theorem whose statement does". Apply the rule to `$pre` and `$post` too, or say why not. Add "a `pre` that implies the conclusion or names the model" and "a `spec` or `fn` that copies the model's code" to section 5's list. A mechanical half is available: the check can list the constants that each hole's elaborated term reaches, transitively, and refuse the model's and its functions' (M8-T4, opened by M8-T5b).

### F4. `loopInv` promises an invariant and `fixpoint_induct`. The schema requires neither, and an instance uses neither

**About:** 3.2, "**Meaning.** A property of the loop's state that holds at entry under `pre`, is kept by one iteration, and gives `post` at exit … the proof is by `fixpoint_induct` on the loop's `partial_fixpoint` definition …, with the invariant as the motive on the loop's state", against section 5, "**Proof technique is not locked.**"

**What is wrong.** The schema is partial correctness plus return on the witness. It does not mention a loop. A method with no loop is an instance, and so is a proof with no invariant. The two sentences contradict each other: 3.2 says how the proof goes, and 5 says the proof's technique is the prover's. A reader of the suite's list who sees "`loopInv` twice" (M8-T3c's acceptance) reads that two loop invariants were proved by `fixpoint_induct`, the D2 route that check 6 is meant to keep proof-friendly.

**Scenarios:**
- `triSum_loopInv` (M8-T3c, `AlgoNestedLoopsTriSum.lean`) is proved by `induction k` on what each loop has left, with no `fixpoint_induct` in the file (its doc comment says so: "so the proof is by induction on what each loop has left"). Only `search_loopInv` uses `search.loop1.fixpoint_induct`.
- Probe P2(d): `achates_theorem loopInv g_loop … (model := _root_.q.B.g)`, a model with no loop, proved by `simp`. Accepted.

**Repair (M8-T5b).** Either the Meaning says what the statement is ("partial correctness at the method's exit, and return on the witness; a loop invariant is the intended proof, not a condition") and section 5 keeps the technique unlocked, or the technique is locked for `loopInv`: the axiom audit or the statement check lists the constants each proof uses and requires `<model>.loop<n>.fixpoint_induct` for some loop of `$model`, and `$model` must have a loop function. If it is locked, M8-T3c's `triSum_loopInv` is no longer an instance (prover's task M8-T3c, or M8-T3d for the count).

### F5. The scope of the hole terms is not stated. Both `loopInv` instances depend on capture

**About:** section 2, `$post`: "a term of type `R → Prop` on the model's result type"; `$pre`: "a term of type `T₁ → … → Tₙ → Prop` …, applied in the schema to `$args*`"; `$spec`: "a Lean function of type `T₁ → … → Tₙ → R`"; `$fn`: "of exactly the model's type".

**What is wrong.** The macro elaborates each hole's term inside the theorem's binders. The binder names are the prover's own identifiers, and `hpre` is made with `mkIdent` (not hygienic). So a hole's term can name the parameters and, after `(hpre : …)`, the precondition's proof. The text gives each hole a closed type and does not say that. Under the reading that a hole's term is closed, `$post : R → Prop` can say nothing about the inputs, and `loopInv` could only state an input-free property of the result. Under the reading that capture is allowed, `$spec`, `$fn` and `$post` are open terms over the binders and `hpre`, and F3's third scenario is admitted.

**Scenarios:**
- `search_loopInv` (M8-T3c): `post := (searchPost a key)`, where `a` and `key` are the statement's binders.
- `triSum_loopInv` (M8-T3c): `post := (fun r => r = BitVec.ofNat 32 (pairSum n.toInt.toNat))`, where `n` is the binder.
- Probe P2(e): `fn := (fun y => if y = x then _root_.JResult.ok 1#32 else .div)` names the binder `x`. Accepted.
Under the first reading neither `loopInv` statement is an instance. Under the second, section 2's types are not what the macro checks.

**Repair (M8-T5b).** State the scope: "the terms of `$pre`, `$spec`, `$post` and `$fn` are elaborated in the scope of `$binders*` (and, but for `$pre`, of `hpre`), and may name the parameters". Either forbid `hpre` in them (the macro can make `hpre` hygienic), or say what naming it means. Or change `loopInv`'s `$post` to `T₁ → … → Tₙ → R → Prop`, applied to `$args* r`. That is a schema change, so the fingerprint changes and M8-T3c's two statements are rewritten.

### F6. `equivModel`: the "consumer's function" in the suite is another generated model

**About:** 3.4, "a function the consumer wrote, of the model's type, equals the model …; The consumer's function is not the model and is not built from it (section 2, `$fn`); it may call other models of the same package", against section 2's `$fn`, which only forbids `$model` and the method's functions.

**Scenario.** `gcdSubtract_eq_gcdEuclid` (M8-T3a, `GcdSubtract.lean`): `(model := _root_.tricky.AlgoGcdIter.gcdSubtract) fn := (_root_.tricky.AlgoGcdIter.gcdEuclid)`. Its header says "the consumer's function is `tricky.AlgoGcdIter#gcdEuclid(II)I`, another model of the same class". No consumer wrote `fn`: `achates lean` wrote it. By section 2's letter this is an instance. By 3.4's Meaning ("a function the consumer wrote") it is not. It is the suite's only `equivModel`, so the template "consumers use" has no instance in which a Lean function written by hand is held to a model.

**Repair.** M8-T5b decides. Either 3.4 admits "another model of the package, or a function built from them", and says the suite's instance is of that kind, or `$fn` must contain at least one definition of the consumer's own. In the second case, M8-T3a rewrites the instance, with `fn` a gcd written in Lean (`Nat.gcd` lifted to `JResult`, say), and the proof's route through `gcdEuclid_correct` stays.

### F7. `assumptions.md` says a null row cannot be represented. On `main` the model represents it

**About:** `assumptions.md`, `nonnull(p)`, "*Why the word reaches past p.* The model has no `null` for a type that is not nullable. An `int[][]` is a `JArray (JArray JInt)`, so a null row cannot be represented", and "*Why part 2 holds for a `nullable` p too.* … a state that the model cannot represent … there is no model value to apply the function to". Also `same-behavior.md` section 2, the `null` bullet: "The model has no `null` for such a type (`assumptions.md`, `nonnull(p)`)". The v6 version line says the file is "reconciled with what M4 to M7 emit".

**What is wrong.** `docs/naming.md` on `main`, "Arrays (M3)": `[[I` is `JArrayRef (JArrayRef JInt)`, and `JArrayRef α := Option (JArray α)`. "A `[[I` has rows of type `JArrayRef JInt`: a `null` row is representable and a read of it gives `none`, so a program that never makes one and a program that tests for one are both modeled exactly (the checker's `NULL_ELEMENTS` is about what the ownership rules can track …, and not about what the model can say)." Every array parameter of the suite's statements is a `JArrayRef` (an `Option`), as section 2 of `proof-templates.md` lists it.

**Scenario.** The text's own example, `fun first(a: Array<IntArray>?): Int = if (a == null) -1 else a[0][0]`, called with `new int[1][]`. The model takes `some ⟨[none], _⟩` and returns `.throw` of `NullPointerException`, as the JVM does. "There is no model value to apply the function to" is false. The rule (part 2) still holds and the claim does not change. The reason given for it is not the reason, and a reader who relies on it would think a null row is outside what any model can state.

**Repair (M8-T5b).** Replace the two "Why" bullets with `naming.md`'s reason: part 2 is what the ownership rules (`NULL_ELEMENTS`) can track, and the model could represent a null row. Change `same-behavior.md`'s "The model has no `null` for such a type" to "the model's `none` stands for no JVM value outside a `T?`", or delete it. This is a wording change of a reason, not of the claim, so it needs a line in the summary.

## 2. What held

- **Each macro's expansion is its schema, nothing weaker** (probe P4, `main`'s macros, honest holes). `#check` gives:
  `e1 : ∀ (x : JInt), x = 0#32 → ∃ r, s.D.g x = JResult.ok r` (exnFree);
  `f1 : ∀ (x : JInt), x = 0#32 → s.D.g x = JResult.ok ((fun x => 0#32) x)` (funCorrect);
  `q1 : ∀ (x : JInt), x = 0#32 → (fun x => JResult.ok 0#32) x = s.D.g x` (equivModel);
  `l1 : (∀ (x : JInt), (fun x => x = 0#32) x → ∀ (r : JInt), s.D.g x = JResult.ok r → (fun r => r = 0#32) r) ∧ ∃ r, s.D.g 0#32 = JResult.ok r` (loopInv).
  Each is the schema with the holes filled. The result binder `r` is hygienic, and a parameter named `hpre` is refused. `loopInv` requires the witness's arity, and `achates_witness` checks its inputs against the statement's second conjunct (`isDefEq`). The witness reads `pre` from the theorem's own type, so it cannot be the witness of another `pre`.
- **Fingerprints.** The doc's command gives the four values of its table, and they equal `main`'s `fingerprints` constants.
- **The twelve statements against their templates** (M8-T3a `df63d38f6`, M8-T3b `eda71232f`, M8-T3c `4ece99e9b`). Each is written by its template's macro, with binders of the model's types, `$model` the method's generated function from the root, and a witness: `gcdEuclid_correct`, `gcd_correct`, `sum_correct`, `adler32_is_rfc1950_adler32`, `crc32Step_is_crc32_byte_step`, `popTricks_counts_set_bits` (funCorrect; each `spec` is a fold or `Nat.gcd`, independent of the model); `crc32_returns_on_every_array`, `search_exnFree`, `dotPrefix_exnFree` (exnFree; each `pre` is the target's condition: non-null, or `dotPrefixPre`'s lengths); `search_loopInv`, `triSum_loopInv` (loopInv; open only on F4 and F5); `gcdSubtract_eq_gcdEuclid` (equivModel; F6). I found no `pre` satisfied by the witness alone, and none that implies its conclusion.
- **The nine words.** `OwnChecker.assumes` on `main` writes `nonnull`/`unshared` for every reference parameter (not a constructor's receiver), `disjoint` per pair, `in_range` for `Z`/`B`/`S`/`C` (`Prim.isNarrow`), then `clinit_ok`, `extracted_constants` (static reads), `closed_world`, `no_stack_overflow`, `no_oom`. That is the version line's list.
- **The launch frame** (`evidence-assumptions.md` section 5, *The launch*). On the pinned JDK (21.0.12.1+1), `--add-exports=java.base/jdk.internal.misc=ALL-UNNAMED` through `_JAVA_OPTIONS`, a route the text does not name, also appears in `getInputArguments()` (and exports the package), as through `JDK_JAVA_OPTIONS`. So the only source that the input arguments do not show stays the main jar's manifest, as the text says. The frame is stated as an unchecked condition and deferred (row 10). That is honest, not a finding.
- **Check 6's row** names the gate's `proofs` step. `scripts/gate.sh` on `main` runs `make proofs && scripts/check-proof-statements.sh`, and its memo key includes `docs/promise/proof-templates.md`.

## 3. Observations (not findings)

- O1. The binding text (section 1 and section 4) says the witness "expands to `example : <pre> <input> := by decide`". `main`'s `achates_witness` declares a named `theorem achatesWitness<n>`, because an `example` keeps no attribute, after a delaboration round trip that the kernel checks. That is not weaker, but a reader who looks for an `example` finds none.
- O2. Section 2, `$pre`: "`True` is allowed". Written literally for a method with parameters, `(pre := True)` fails ("Function expected", probe P3). It must be `fun _ … => True`.
- O3. Section 1 says the binding is "stated once here and in decision "M8-plan", item 6, which this file quotes". The block quote is `plan/M8-tasks.md`'s M8-T5 item 1, byte for byte. Item 6's own wording differs (same meaning).
- O4. Section 4, "Every statement's file declares one input": the check accepts a witness in any module of the suite, not only in the statement's file.
- O5. `evidence-assumptions.md`, check 6's row: "theorems … about generated Lean functions of fixture, generated and corpus methods". All twelve are about `tests/fixtures/java/tricky` methods, so the row describes what the suite may hold, not what it holds.

## Appendix: probes

Under `build/rvpf/` (not committed). From `lean/`: `lake env lean -R ../build/rvpf/src -o ../build/rvpf/olean/AchatesProof/Templates.olean ../build/rvpf/src/AchatesProof/Templates.lean`, where the source is `git show main:lean/AchatesProof/Templates.lean` (sha256 `0cf41aa3…a2d3`). The weakened copy in `build/rvpf/weak/` differs only in line 88 (F1). Each probe runs as `LEAN_PATH=<olean dir> lake env lean ../build/rvpf/P<n>.lean` against this worktree's `AchatesExec`. P1Weak (F1), P2Holes (F2 (a), (c), (f); F3 helper spec; F4 loop-free `loopInv`; F5 `fn` naming a binder), P3TrueLit (O2), P4Shapes (section 2 and F3's model-naming `pre`). The JVM probe is `build/rvpf/jvm/Probe.java` (prints `getInputArguments()` and `Module.isExported`).
