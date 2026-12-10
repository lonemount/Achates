# Plan change 2: PLAN.md for sealed runtime operations (D2, D3, D7, §8, §15, §16)

**A proposal, not applied.** Architect, 2026-10-03, branch `M3-D2`. The architect may not edit `PLAN.md` (`agents/paths.toml`), so a
person applies these edits, or some of them, or none. Nothing in the plan waits on them. M3 goes on under decision "D2 sealed"
either way.

**Source:** decision "D2 sealed" in `docs/decisions.md`. The person decided on 2026-10-02 that loops and recursion stay
`partial_fixpoint`, with the runtime's operations sealed so that the kernel cannot unfold them. M3-D2spike is merged (`4423aed`),
and plan-change-1 is reverted in `PLAN.md` (`afefb50`).

**Why there is a proposal at all.** After `afefb50`, PLAN reads as it did at M0. That text is right about the form of loops. It
does not say three things that are now part of how Achates works:
- every runtime operation is sealed;
- proofs open an operation through an equation, not by unfolding it;
- `AchatesExec` now holds one theorem per operation, the `@[csimp]` theorem that the compiler reads.

Each of the three is a rule that later milestones must follow:
- M4's objects, M5's JDK models and M8's lemmas follow the first two;
- every trusted builder reads D7 for the third.

Today the rules are written only in `docs/naming.md` ("Sealed definitions") and in the decision. A builder who reads PLAN alone
would write a plain `def` (the build then fails, so that is caught) or a lemma in `AchatesExec` (D7 forbids that, but the
`csimp` theorems already sit there).

**Six edits:**
1. §4 D2: the operations are sealed;
2. §4 D3: proofs rewrite with the equations;
3. §4 D7: the `csimp` theorems in `AchatesExec`;
4. §8: one sentence;
5. §15: the `partial_fixpoint` risk row;
6. §16: question 1.

**Not edited: §13.**
- The claim is about the Lean function. `Java.f = Java.f.real` is a theorem with no assumption beyond the definition's own (review
  round 1, question 2), so sealing changes no clause.
- The trusted base already names `AchatesExec` and the Lean kernel. The compiler's `csimp` substitution affects only compiled
  runs, which are evidence, not the claim, and PLAN §3 item 4 already allows `@[csimp]` with a proof.

Each edit replaces one whole line. Every old text below occurs exactly once in `PLAN.md` at `afefb50` (checked with `grep -cF`).

---

## Edit 1 — §4, D2

**Old:**

```markdown
- **D2 — Result monad and loops.** `inductive JResult (α) | ok (a : α) | throw (e : JExn) | div`. Loops are recursive definitions using `partial_fixpoint`, which needs the `Lean.Order` instances for `JResult` (`PartialOrder`, `CCPO`, `MonoBind`; names as of the pinned version) with `div` as bottom. The M0 spike must show this works with `#eval` and with an induction proof. **Fallback if it does not:** every loop function takes a `fuel : Nat` and returns `div` when it runs out, as older Aeneas backends did; record the choice. The post-state after a `throw` is unspecified in v0.1, which is sound because handlers are rejected.
```

**New:**

```markdown
- **D2 — Result monad and loops.** `inductive JResult (α) | ok (a : α) | throw (e : JExn) | div`. Loops are recursive definitions using `partial_fixpoint`, which needs the `Lean.Order` instances for `JResult` (`PartialOrder`, `CCPO`, `MonoBind`; names as of the pinned version) with `div` as bottom. The M0 spike must show this works with `#eval` and with an induction proof. **Every runtime operation is sealed** (`sealed def`, `docs/naming.md`): the kernel cannot unfold it, because checking a `partial_fixpoint` definition makes the kernel reduce the first step of each bind, and an operation it can open costs time and memory without bound (M2: an operation of a variable and a large or negative constant). Compiled code runs the definition through a `@[csimp]` theorem, and proofs rewrite with its equation (D3). `AchatesProof` checks that each operation is sealed (decision "D2 sealed"). **Fallback if it does not:** every loop function takes a `fuel : Nat` and returns `div` when it runs out, as older Aeneas backends did; record the choice. The emitter keeps this form as an option, and taking it adds a fuel bound to §13 (decision "D2 sealed", item 5). The post-state after a `throw` is unspecified in v0.1, which is sound because handlers are rejected.
```

**Reason.**
- The sealing is what makes the first choice work at scale. Without it, M2 measured 7 of 12 documents built, and the person's
  decision rests on it. A reader of D2 should learn that the runtime's operations are not plain definitions.
- Two sentences go with the fallback. Fuel is not deleted, and taking it changes §13: that is the cost decision "D2 at scale"
  found, and it is why the event of decision "D2 sealed" item 5 goes to the person.

**Affects:**
- M3-T2 (arrays), M4 task 1 (objects), M5 task 2 (JDK models): each operation is a `sealed def`. The plan files already say so
  ("D2 sealed", "Carried from M3-D2").
- M9-T1: Aeneas's `Result` against `JResult`. The holders are opaque, so a relation proved there goes through `Java.f_def`.

---

## Edit 2 — §4, D3

**Old:**

```markdown
- **D3 — Stepping tactic.** Achates has its own `jstep`/`jstep*`, modeled on Aeneas's `step`: spec lemmas are registered in an attribute database and the tactic steps through monadic binds. It lives in `AchatesProof`.
```

**New:**

```markdown
- **D3 — Stepping tactic.** Achates has its own `jstep`/`jstep*`, modeled on Aeneas's `step`: spec lemmas are registered in an attribute database and the tactic steps through monadic binds. It lives in `AchatesProof`. A runtime operation is sealed (D2), so a proof never unfolds it: the spec lemma of each operation is proved once from its equation `Java.f_def` (in `AchatesProof`), and `bv_decide` runs after `simp only` with the equations of the operations in the goal.
```

**Reason.**
- `decide`, `rfl`, `unfold Java.f` and `simp [Java.f]` stop at the holder, and `bv_decide` sees `Java.f a b` as an unknown value
  (`docs/notes/d2-spike.md`, "What `bv_decide` needs").
- Without the sentence, the first prover of M8 meets the failure before reading why. The spike's 67 proof edits are all of this
  kind.

**Affects:** M8 task 1 (spec lemmas, `jstep`, the `bv_decide` integration, a simp set of the equations). `plan/M8.md` already says
so ("Carried from M3-D2").

---

## Edit 3 — §4, D7

**Old:**

```markdown
- **D7 — Proofs off the executable path.** `AchatesExec` holds definitions only; `AchatesProof` holds lemmas and tactics. Generated `Funs`, `Bridge` and `Main` import only `AchatesExec` and contain no theorems and no expensive `decide`/`simp` obligations.
```

**New:**

```markdown
- **D7 — Proofs off the executable path.** `AchatesExec` holds definitions, and no lemma a proof would use: besides what Lean derives for its types and instances, its one kind of theorem is the `@[csimp]` theorem of each sealed operation (D2), which the compiler reads where a model is compiled and which is the holder's own equation. `AchatesProof` holds lemmas, the operations' equations and tactics. Generated `Funs`, `Bridge` and `Main` import only `AchatesExec` and contain no theorems and no expensive `decide`/`simp` obligations.
```

**Reason.**
- M3-D2spike asked whether one `@[csimp]` theorem per operation is inside "definitions only". Its reviewer read it as inside the
  letter of D7 as the project has practised it, and asked the person to decide whether the sentence should say so
  (`docs/reviews/M3-D2spike.md`, question 4). Before sealing, `AchatesExec` already held theorems: the ones Lean makes for
  inductive types, abstracted proofs, and two `Prop`-valued instances.
- The `csimp` theorems cannot move to `AchatesProof`. The compiler must see them where a model is compiled, and generated code
  imports `AchatesExec` only.
- The new text says what "definitions only" has meant in practice and names the one deliberate exception.
- The reviewer's set (`tests/fixtures/review/M3-D2spike/tools/Library.lean`) already pins this rule: every theorem of the library
  is a `csimp` theorem of the exact form, or one that Lean makes.

**If the person prefers the old sentence:** nothing changes in the code. The exception then lives in `docs/naming.md` and in
decision "D2 sealed" only.

---

## Edit 4 — §8, first paragraph

**Old:**

```markdown
Definitions live in `AchatesExec` and are written over `BitVec`. Lemmas live in `AchatesProof`. The definitions must match the JVMS exactly; their trust comes from conformance testing (§9).
```

**New:**

```markdown
Definitions live in `AchatesExec` and are written over `BitVec`; each operation is a `sealed def` (D2). Lemmas live in `AchatesProof`. The definitions must match the JVMS exactly; their trust comes from conformance testing (§9).
```

**Reason.** §8 is where a builder of M3's arrays and M4's objects looks for how a runtime operation is written. One clause sends
them to D2.

---

## Edit 5 — §15, the `partial_fixpoint` row

**Old:**

```markdown
| `partial_fixpoint` does not fit `JResult` | The D2 spike decides in M0; fuel-based recursion is the recorded fallback |
```

**New:**

```markdown
| Lean's kernel does not build a valid `partial_fixpoint` model (M2: it reduced the runtime's operations one unit at a time) | The runtime's operations are sealed and `AchatesProof` checks it (D2); the reviewer's sets pin the shapes that failed; a build failure of generated code fails the gate, and one that sealing does not explain is a finding that goes to the person; fuel stays an emitter option, the recorded fallback (decision "D2 sealed") |
```

**Reason.**
- The old risk ("does not fit `JResult`") was settled at M0.
- The risk that turned up at M2 is a different one: a failed build carries no reason code, and the emitter cannot predict it
  (decision "D2 at scale", item 3).
- Sealing removes the mechanism found. The row says what catches a new one, and that the fallback is still there.

---

## Edit 6 — §16, question 1

**Old:**

```markdown
1. Do `BitVec`-based operations with `partial_fixpoint` loops give acceptable proof ergonomics? (D1–D3; revisit at M8.)
```

**New:**

```markdown
1. Do `BitVec`-based operations with `partial_fixpoint` loops give acceptable proof ergonomics, with the operations sealed so that proofs rewrite with their equations? (D1–D3; revisit at M8.)
```

**Reason.** M0 answered the question on transparent operations. M8 answers it on the form that ships. M0's `fixpoint_induct`
proofs rebuild on the sealed runtime unchanged, but proofs about emitted models were not tried (`docs/notes/d2-spike.md`, "What
this does not show").

---

## What else changes if all six are applied

Nothing outside `PLAN.md`:
- the plan files already carry the rules;
- `docs/naming.md` specifies the form;
- the decision records the evidence.

A note of the change could go in PLAN's revision list at the end, as for earlier revisions; the person decides whether that is
worth a line.
