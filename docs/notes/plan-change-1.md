# Plan change 1: PLAN.md for D2 = fuel

**Applied and reverted.** A person applied the five edits in `884de89`. After M3-D2spike, the person decided that loops stay
`partial_fixpoint`, with the runtime's operations sealed, and reverted the edits in `afefb50` (decision "D2 sealed",
2026-10-03). The note is kept as the text of the fuel bound: if fuel is ever taken (decision "D2 sealed", item 5), edit 2 is the
§13 that a person would apply. What PLAN could say about the sealed operations is proposed in `docs/notes/plan-change-2.md`.

**A proposal, not applied.** Architect, 2026-10-03, branch `plan-change-1`. The architect may not edit `PLAN.md` (`agents/paths.toml`), so a person applies these edits. Nothing else in the repository changes with this note.

**Source:** decision "D2 at scale" in `docs/decisions.md` (2026-10-03, M2-S3): loops and recursive methods take fuel, and `partial_fixpoint` stays an option of the emitter. The fuel form is specified in `docs/naming.md`, "Fuel (the fallback of D2)" and "Recursion and the order of definitions".

**Five edits:**
1. §4 D2, the decision;
2. §13, the claim, with the fuel bound;
3. §15, the `partial_fixpoint` risk row;
4. §16, question 1;
5. §4 D3, M8's proof support on the fuel form.

Each edit replaces whole lines. Every old text below occurs exactly once in `PLAN.md` at `6982cb2` (checked with `grep -cF`).

**Read this before edit 2.** The bound cannot stay in the divergence bullet alone. Take a run that returns after a loop of `m` reaches its head 2^40 + 1 times in one entry. Under fuel the model gives `div`. The divergence bullet can be qualified, but the first bullet ("`m` returns … if and only if … `ok`") would still promise `ok` for that run. Edit 2 therefore puts the bound on all three bullets with one defined term, and each bullet stays an "if and only if".

---

## Edit 1 — §4, D2

**Old:**

```markdown
- **D2 — Result monad and loops.** `inductive JResult (α) | ok (a : α) | throw (e : JExn) | div`. Loops are recursive definitions using `partial_fixpoint`, which needs the `Lean.Order` instances for `JResult` (`PartialOrder`, `CCPO`, `MonoBind`; names as of the pinned version) with `div` as bottom. The M0 spike must show this works with `#eval` and with an induction proof. **Fallback if it does not:** every loop function takes a `fuel : Nat` and returns `div` when it runs out, as older Aeneas backends did; record the choice. The post-state after a `throw` is unspecified in v0.1, which is sound because handlers are rejected.
```

**New:**

```markdown
- **D2 — Result monad and loops.** `inductive JResult (α) | ok (a : α) | throw (e : JExn) | div`. **Loops and recursive methods take fuel**, as older Aeneas backends did. Every function of a recursive block (a loop, or functions that call one another; `docs/naming.md`) takes `fuel : Nat` first and returns `div` when the fuel is 0. A call inside the block passes what is left; a call from outside it passes the constant 2^40. This was the named fallback, taken at M2 (decision "D2 at scale", 2026-10-03). M0's spike had shown the first choice working: `partial_fixpoint`, with the `Lean.Order` instances for `JResult` (`PartialOrder`, `CCPO`, `MonoBind`) and `div` as bottom, under `#eval` and an induction proof (decision D2). At M2's scale, Lean's kernel did not build every valid program in that form. A failed build is not a refusal: it has no reason code, and it stops the whole package. Fuel built every program measured, and it was no slower. `partial_fixpoint` stays an option of the emitter; decision "D2 at scale" names the two events that would bring it back. What fuel costs the promise is the fuel bound of §13; what it costs proofs is in D3. The post-state after a `throw` is unspecified in v0.1, which is sound because handlers are rejected.
```

**Reason.**
- §4 still describes `partial_fixpoint` as the form and fuel as a fallback "if it does not" work. M0 showed that it works on the spike. M2 took the fallback for another reason: the kernel does not build every program, and that is not something the emitter can predict (decision "D2 at scale", item 3).
- The new text gives the form as `docs/naming.md` specifies it (fuel per block, what is left inside, 2^40 from outside). It names both decisions, so the history stays readable. It points to the two places where the choice costs something: §13 and D3.
- Until M3's "Fuel by default" merges, `achates lean` still writes `partial_fixpoint` by default. For that one task, the text describes the decision rather than the code.

**Affects:**
- **M3-T9, `docs/promise/soundness.md`:** the draft describes loops and recursion as fuel-based and cites D2 for the bound (with edit 2).
- **M3, "Fuel by default"** (builder, then triage and the reviewer; `plan/M3.md`, "Carried from M2-S3"): this task makes the code match the new text.
- **M3-T4** (emitter, builder-trusted):
  - its goldens are written in the fuel form, as already planned;
  - `docs/naming.md`, "Recursion and the order of definitions", still calls `partial_fixpoint` the form of a block and fuel "the fallback". That file is the trusted builder's. The architect at M3-plan routes the wording change to M3-T4, next to its ten open points.
- **M3-T8** (generator): it decides whether to drop the small-constant rule, as already planned.
- **C1:** the deep generator run and the mutation analysis run in the fuel form (decision "D2 at scale", item 2). See edit 2 for a mutant candidate.
- **M9-T1:**
  - an Achates `div` now also stands for the fuel bound, and the relation to Aeneas's `Result` has to allow for that;
  - D2's note to re-run `Spikes/D2.lean` at Aeneas's toolchain now matters only for the option.

---

## Edit 2 — §13, the claim and the fuel bound

**Old** (the three bullets of **Claim**; the sentence before them stays):

```markdown
- `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
- `m` throws class `C` **if and only if** the Lean function returns `throw C` (post-state unspecified);
- `m` diverges **if and only if** the Lean function returns `div`.
```

**New** (the three bullets, then a new paragraph before **Trusted:**):

```markdown
- `m` returns normally within the fuel bound, with result `r` and updated written parameters, **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
- `m` throws class `C` within the fuel bound **if and only if** the Lean function returns `throw C` (post-state unspecified);
- `m` diverges or exceeds the fuel bound **if and only if** the Lean function returns `div`.

**The fuel bound (D2).** Loops and recursion are written with fuel. A *recursive block* of the model is a loop, or a group of methods and loops that call one another (`docs/naming.md`). Each call into a block from outside it gets 2^40 steps there. A step is one call of one of the block's functions: for a loop, one each time the run reaches the loop's head. A run of `m` *exceeds the fuel bound* when one call into a block leads to a chain of more than 2^40 steps in it: one entry into a loop that reaches its head more than 2^40 times, or a recursion more than 2^40 calls deep. Each call into a block gets its own 2^40, so the bound holds for each entry, not for the whole run of `m`. A run that diverges exceeds it.
- *What holds with no bound* (on a state that satisfies `A`): the model never returns `ok` or `throw` where the JVM does not. Its `ok` and its `throw` are always the JVM's outcome, and a run of `m` that diverges always gives `div`.
- *What is not promised:* the result or the exception of a run that finishes but exceeds the bound. The model gives `div` there, and that `div` does not mean that `m` diverges.
- *Why no test can see the difference:* every runner stops a call after D13's 2 s. To make 2^40 steps in 2 s, a step would have to take less than 2 picoseconds, far less than one processor cycle. At the measured 388 ns a step of a fuel loop (M2-T3b), a model run makes about five million steps before it is stopped, and 2^40 steps take about five days. So the model times out long before any entry reaches the bound, as it would without fuel. Below the bound, fuel and `partial_fixpoint` compute the same outcome. Conformance, differential, evidence and deep runs therefore give the same rows in either form. The value 2^40 is held by the golden Lean text and its review; the difference itself shows only in a proof (D3).
```

**Reason.**
1. **Why all three bullets change.** With fuel, the model gives `div` for a run that finishes but exceeds the bound. That breaks one direction of each bullet as written:
   - the divergence bullet's "`div` only if `m` diverges";
   - the "`m` returns ⇒ `ok`" direction of the first bullet;
   - the "`m` throws ⇒ `throw`" direction of the second.

   With "within the fuel bound" on the first two and "or exceeds the fuel bound" on the third, the JVM's outcomes split into three cases, matching the model's three: returns within the bound, throws within the bound, diverges or exceeds. Each bullet stays an "if and only if". The other direction of each bullet holds with no bound, and the "What holds with no bound" point says so: `ok` and `throw` of the model are always the JVM's.
2. **Why a run that diverges exceeds the bound**, so that "diverges ⇒ `div`" holds with no bound:
   - a function's body has no loop of its own (loops are functions), so every activation makes finitely many calls;
   - an endless run is therefore an endless chain of nested calls;
   - outside a block the call graph has no cycle, so from some point on the chain stays inside one entry into one block;
   - that entry runs out of fuel.
3. **Why "per entry" and "a chain".** `docs/naming.md`, "Fuel":
   - a call inside the block passes what is left, so two calls made one after the other inside the same function get the same remainder. Fuel therefore bounds the depth of a chain, not the number of calls;
   - a call from outside the block passes the constant again, so an inner loop entered a million times gets 2^40 at each entry.

   "Each time the run reaches the loop's head" counts what the model counts: one call of the loop's function at entry and one at each repeat. In the fuel form, join points stay local, so they add no steps.
4. **A note on recursion that is not part of the claim.** `A` assumes no StackOverflowError. A JVM stack 2^40 frames deep needs at least 16 TiB at 16 bytes a frame, so in practice only a loop can reach the bound. The text does not rely on this.
5. **The numbers.**
   - 2 s / 2^40 = 1.82 ps.
   - At 388 ns a step (M2-T3b, fuel): 2 s is 5.15 million steps, under 2^23.
   - 2^40 steps take 4.9 days at 388 ns, 4.7 days at D2's 370 ns and 5.2 days at `partial_fixpoint`'s 410 ns. That is about 213,000 times what one test call can run.
   - Decisions "M2-T3b" (item 6) and "D2 at scale" (item 4) say "about eleven days". That would be 864 ns a step. The conclusion does not change (see "Found while writing this").
6. **Why the forms agree on every row.**
   - Below the bound, the fuel form computes what `partial_fixpoint` computes.
   - In neither form does a run return `div` within D13's timeout for a loop that does not end. The compiled `partial_fixpoint` loop is a jump and runs on (decision D2, "Compiled code"); the fuel form needs 2^40 steps first. Either way the row is a timeout. D13's "both diverge" rule is unchanged.
   - The constant is in every package's `Funs` (`«#fuel» : Nat := 1099511627776`, `docs/naming.md`). Lowering it changes every golden that has a block, so the golden step catches it. A run catches it only if the new value is below about five million.

**Affects:**
- **M3-T9, `docs/promise/soundness.md`** (first):
  - it states the claim in these words: the three bullets, the definition of the bound, and the three points;
  - `plan/M3.md`, "For task 9", item "`div` under fuel", says the other clauses "hold as written". That is true only from the model to the JVM. The draft follows edit 2 (see "Found while writing this").
- **M3-T9, `docs/promise/same-behavior.md`:** a model `div` means "diverges or exceeds the fuel bound". The comparison rules (timeout never matches; "both diverge" recorded) do not change.
- **M3's reviewer** (`docs/reviews/promise-v1.md`) **and M3-T10** (`docs/reviews/promise-v1-second.md`): both judge the bound and the wording.
- **M3, human touchpoint:** the person accepts or refuses the bound with v1. If they refuse it, decision "D2 at scale", item 6 applies: D2 goes back to `partial_fixpoint`, and edits 1 to 5 are undone by a new plan change.
- **M8-T2, `docs/promise/proof-templates.md`:** a template that says the model returns carries the bound, through the measure or as a hypothesis (edit 5). These are:
  - functional correctness;
  - exception freedom in the `Spec` form, which also says the call terminates;
  - the equivalence-to-model template.
- **M8-T5 and M8-T7:** the final `soundness.md` keeps the bound for what M4–M7 emit, and the second opinion judges it in the diff.
- **M9-T2:** the simulation theorem uses M8's equivalence-to-model template, so it inherits the bound.
- **C2, step 6, `docs/release-0.1.md`:** the claim as approved, with the bound among the known limits.
- **C1, mutation analysis:** a candidate entry for the catalog is a lowered `«#fuel»`. The test writer is given the construct, not a verdict.
- **M12 (if scheduled):** the per-method proofs that a model equals the IR semantics hold up to the bound, and their statement has to say so.

---

## Edit 3 — §15, the `partial_fixpoint` risk row

**Old:**

```markdown
| `partial_fixpoint` does not fit `JResult` | The D2 spike decides in M0; fuel-based recursion is the recorded fallback |
```

**New:**

```markdown
| Loops and recursion take fuel (D2), so `div` also stands for a run over the fuel bound; `partial_fixpoint`, the alternative, does not build every valid program (M2) | §13 states the bound, and no run under D13's timeout comes within a factor of 200,000 of it; total-correctness proofs carry it in their measure (D3). `partial_fixpoint` stays an option of the emitter. If the person does not accept §13's bound with promise v1, or a pinned Lean builds M2-T3b's failing programs, D2 returns to it and its build failures become a known limit (decision "D2 at scale", item 6) |
```

**Reason.**
- The old risk was answered at M0: `partial_fixpoint` fits `JResult`.
- The risks that are left come from the choice made at M2:
  - fuel weakens the promise by the bound;
  - the alternative fails to build some programs.
- The row records both, with the way back the decision names.

**Affects:**
- **M3, human touchpoint:** the way back is written in PLAN, next to what the person reads.
- No task changes.

---

## Edit 4 — §16, question 1

**Old:**

```markdown
1. Do `BitVec`-based operations with `partial_fixpoint` loops give acceptable proof ergonomics? (D1–D3; revisit at M8.)
```

**New:**

```markdown
1. Do `BitVec`-based operations with fuel-based loops (D2) give acceptable proof ergonomics, the fuel bound included? (D1–D3 answered it in part for `partial_fixpoint` loops at M0; M8 answers it on the fuel form.)
```

**Reason.**
- M8 answers the question about the models it will prove, and those are fuel-based.
- The partial answers in decisions D2 and D3 were given on `partial_fixpoint`. They stay as M0's record: `fixpoint_induct`, an admissibility chain of three lines, and `eq_1`.

**Affects:**
- **M8, "Done when":** "Open questions 1 and 2 answered" now means answered on the fuel form.
- **M8-T1 and M8-T3** provide the evidence.

---

## Edit 5 — §4, D3: M8's proof support on the fuel form

PLAN has no section on M8's scope other than the row in §12, which names no form. D3 is the place where PLAN says what the proof support does, so the scope goes there.

**Old:**

```markdown
- **D3 — Stepping tactic.** Achates has its own `jstep`/`jstep*`, modeled on Aeneas's `step`: spec lemmas are registered in an attribute database and the tactic steps through monadic binds. It lives in `AchatesProof`.
```

**New:**

```markdown
- **D3 — Stepping tactic.** Achates has its own `jstep`/`jstep*`, modeled on Aeneas's `step`: spec lemmas are registered in an attribute database and the tactic steps through monadic binds. It lives in `AchatesProof`. **It works on the fuel form of D2** (M8). The spec of a loop or a recursive method is proved by induction on the fuel, through the function's equations at `0` (`div`) and at `fuel + 1`. A partial-correctness or exception-class spec holds for every fuel, and its `div` case is trivial. A spec that says the model returns (total correctness) also needs the run to fit in the fuel that callers pass: the block's measure at entry must be below 2^40. A measure that is an `int` or an array index meets this by itself (D1, D4). Any other measure (a `long` counter, a recursion on a `long`) takes it as a precondition. M0's spikes proved these shapes on `partial_fixpoint` (decisions D2 and D3); M8 proves them again on fuel.
```

**Reason.**
1. **What decision "D2 at scale" (item 5) says about proofs:**
   - a statement that the model returns needs the run to fit in 2^40 steps of each block it enters;
   - partial-correctness and exception-class statements go by induction on the fuel;
   - M8 redoes D2's proof shapes on the fuel form.

   The new text writes this down in PLAN, so that M8-plan and the M8 templates start from it.
2. **Why the `int` and array cases are free.**
   - A measure that is an `int` takes at most 2^32 values. An array index is below 2^31 − 1 (D4). Either way, the chain of an entry is at most 2^32 + 1 steps, well below 2^40.
   - So the common loops need no extra hypothesis. Only a measure in `long` or a measure that is not bounded needs one.
3. **What it does not decide.** These are M8-T1's design and stay out of PLAN:
   - whether a loop's registered spec is stated at the constant `«#fuel»` or for every fuel above a bound, with the bound left as a side goal;
   - `jstep` or `mvcgen` (plan/M8.md, "Carried from M0 and M1-plan").

**Affects:**
- **M8-T1, `AchatesProof`:**
  - spec rules for a fuel function: the equation at `0` and at `fuel + 1`, and induction on the fuel. These replace D3's item 2, which used the `partial_fixpoint` equation `eq_1`;
  - how a call with `«#fuel»` is matched;
  - in the fuel form, join points stay local inside a block (`docs/naming.md`, "Fuel"). So the `__do_jp` zeta-delta in plan/M8.md, "What `jstep` must learn", also has to work inside loop bodies;
  - the first model in `docs/notes/emitter-m2.md`, "For M8", has its join points as functions of the block. That is the `partial_fixpoint` form; its fuel form has the join local.
- **M8-T2:** the loop-invariant and functional-correctness templates come in a partial and a total form, and the total one carries the bound.
- **M8-T3:** the ten theorems are about fuel models. The test writer's list of targets can name a loop counted by a `long`, the construct that needs the precondition, as a target.
- **M8-T6:** the counterexample helper runs the model and the JVM under D13's timeout, so it cannot find an input past the bound. A goal that is stuck only on the bound is not a model bug, and the helper's output should say which case it is.
- **M9-T2:** stepping in lockstep against Aeneas's loops goes through the fuel equations.
- **plan/M8.md:** "Carried from M0 and M1-plan" has no item for the fuel form yet. The architect at M8-plan adds one, from this edit.

---

## Affected tasks, in order

| # | Milestone, task | File or step | Edits | What it does with them |
|---|---|---|---|---|
| 1 | M3-T9 | `docs/promise/soundness.md` | 2, 1 | States the claim with the fuel bound, in edit 2's words |
| 2 | M3-T9 | `docs/promise/same-behavior.md` | 2 | A model `div` means "diverges or exceeds the fuel bound" |
| 3 | M3 reviewer; M3-T10 | `docs/reviews/promise-v1.md`, `promise-v1-second.md` | 2 | Judge the bound and its wording |
| 4 | M3 human touchpoint | `make approve-promise` | 2, 3 | Accept the bound, or send D2 back to `partial_fixpoint` |
| 5 | M3 "Fuel by default" | `achates lean`, goldens, `Reemit2` | 1 | Makes the code match D2's new text |
| 6 | M3-T4 | `docs/naming.md`, emitter goldens | 1 | Fuel is the form and `partial_fixpoint` the option, in the trusted spec |
| 7 | M3-T8 | generator | 1 | The small-constant rule, as already planned |
| 8 | C1 | deep run, mutation | 1, 2 | Runs in the fuel form; a lowered `«#fuel»` as a mutant candidate |
| 9 | M8-T1 | `AchatesProof`, `jstep` | 5, 4 | Specs and stepping over fuel functions |
| 10 | M8-T2 | `docs/promise/proof-templates.md` | 5, 2 | Partial and total forms; the total one carries the bound |
| 11 | M8-T3 | `ProofRegression/` | 5, 4 | Theorems about fuel models; the evidence for question 1 |
| 12 | M8-T5, M8-T7 | final promise, second opinion | 2 | The bound stays in the final package |
| 13 | M8-T6 | counterexample helper | 2, 5 | Tells a goal stuck on the bound from a model bug |
| 14 | M8 "Done when" | `docs/decisions.md` | 4 | Question 1 answered on the fuel form |
| 15 | M9-T1, M9-T2 | bridge | 1, 2, 5 | `div` relation; lockstep through the fuel equations |
| 16 | C2 step 6 | `docs/release-0.1.md` | 2 | The bound among the known limits |
| 17 | M12 (if scheduled) | IR semantics proofs | 2 | The equality holds up to the bound |

---

## Seen in PLAN.md and left as it is

These lines mention `partial_fixpoint` or D2 but are outside the five edits:
- **§1, "Required reading"** (`partial_fixpoint`): the option stays, and the reading belongs to M0.
- **§2, the Lean row** ("has `partial_fixpoint` (v4.17 or later)"): the pin was chosen at M0, and the option needs it.
- **§4, opening line** ("D0–D3 are settled in M0 by short spikes"): D2 was settled in M0 and revised at M2, and edit 1 says so in D2's own text.
- **§6.3, the example** ends with `partial_fixpoint`. Under fuel the loop takes `(fuel : Nat)` first and matches on it. The example now shows the option's form. Not proposed here; it is a candidate for a later plan change, after "Fuel by default" fixes the exact text.
- **§11.8** ("D2 fuel, D4 `Array`"): still a correct example of a named fallback.
- **§4 D13** ("A JVM timeout paired with a model `div` … both diverge"): the rule is unchanged (edit 2, reason 6).
- **§17:** history.

## Found while writing this, not changed here

- **"About eleven days"** in decision "M2-T3b" (item 6) and decision "D2 at scale" (item 4) should be "about five days": 2^40 steps at 370 to 410 ns is 4.7 to 5.2 days. The conclusion is the same. Correcting it is an architect commit to `docs/decisions.md`.
- **"The other clauses hold as written"**, in decision "D2 at scale" (item 4: "keep their direction") and in `plan/M3.md`, "For task 9", holds only from the model to the JVM (edit 2, reason 1). M3-T9 should draft from edit 2. Correcting the plan's sentence is an architect commit, at M3-plan at the latest.
- **`STATUS.md` was not updated:** the request for this note was to change nothing else. The edits wait for a person. If they should be listed under "Needs a human", that is one line for the next architect session.

## How to apply

- **Who:** a person, in one commit on a branch: `M<n>: plan: D2 = fuel in PLAN.md (plan-change-1)` with `Role: human`.
- **Edits 1, 3, 4 and 5** can go in now.
- **Edit 2** belongs in the same commit, so that M3-T9 drafts `soundness.md` from it. The binding text is still the `soundness.md` that the person approves with v1, after both reviews (PLAN §11.7). If the bound is refused there, a new plan change undoes these edits.
