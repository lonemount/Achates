status: approved

# Review request: M8-T3c

Diff range: `main...M8-T3c` over `lean/ProofRegression/` and `docs/notes/m8-t3c.md` (`git diff main...M8-T3c -- lean/ProofRegression/
docs/notes/m8-t3c.md`; `main` merged last in `8e18b734d`, M8-T1b and M8-T4b in it). The branch's `docs/promise/**` is M8-T5's draft and
M8-T5's `STATUS.md` lines are the promise package's, under that package's own two reviews, and outside this request. The change adds four
theorems of the proof regression suite in three modules, `lean/ProofRegression/AlgoPreconditionDotPrefix.lean`, `AlgoBinSearchSearch.lean`
and `AlgoNestedLoopsTriSum.lean`, and the three models they are about, written by `scripts/proof-models.sh --update
javac/java/tricky/<fixture>` and never edited (`lean/ProofRegression/Models/java/tricky/{AlgoPrecondition,AlgoBinSearch,AlgoNestedLoops}/`);
and `docs/notes/m8-t3c.md`. No product code, template or promise file changed.

What it implements: `plan/M8-tasks.md`, "M8-T3a, M8-T3b, M8-T3c" (M8-T3c: `exnFree` under a precondition on two arguments, `loopInv` twice,
binary search and a nested-loop accumulator, one more of the prover's choice); `plan/M8.md`, task 3; PLAN §13, check 6. The texts the
statements answer to: `docs/promise/proof-templates.md` (v6 draft) sections 2, 3.1, 3.2 and 4; `docs/proof-regression.md`;
`tests/fixtures/proof-targets.md`, the lines of `AlgoPrecondition`, `AlgoBinSearch` and `AlgoNestedLoops`; `agents/prover.md`.

| Theorem | Template | Target | Precondition | `post` |
|---|---|---|---|---|
| `dotPrefix_exnFree` | `exnFree` | `tricky.AlgoPrecondition.dotPrefix` | `dotPrefixPre a b`: `a` not null; `b` not null and `a.length ≤ b.length`, or `a` empty | — |
| `search_exnFree` | `exnFree` | `tricky.AlgoBinSearch.search` | `nonNullPre a key`: `a` not null | — |
| `search_loopInv` | `loopInv` | `tricky.AlgoBinSearch.search` | `sortedPre a key`: `a` not null and `Pairwise (·.toInt ≤ ·.toInt)` | `searchPost a key`: `r ≥ 0` → `a[r] = key`; `r < 0` → `p = -(r + 1) ≤ a.length`, elements below `p` less than `key`, from `p` on greater |
| `triSum_loopInv` | `loopInv` | `tricky.AlgoNestedLoops.triSum` | `True` | `r = BitVec.ofNat 32 (pairSum n.toInt.toNat)`, `pairSum m` the sum of `i * j` over `j < i < m` in `Nat` |

The elaborated statements (`#check` with `pp.fullNames`, on a file importing the three modules):

```
ProofRegression.AlgoPreconditionDotPrefix.dotPrefix_exnFree : ∀ (a b : JArrayRef JInt),
  ProofRegression.AlgoPreconditionDotPrefix.dotPrefixPre a b → ∃ r, tricky.AlgoPrecondition.dotPrefix a b = JResult.ok r
ProofRegression.AlgoBinSearchSearch.search_exnFree : ∀ (a : JArrayRef JInt) (key : JInt),
  ProofRegression.AlgoBinSearchSearch.nonNullPre a key → ∃ r, tricky.AlgoBinSearch.search a key = JResult.ok r
ProofRegression.AlgoBinSearchSearch.search_loopInv : (∀ (a : JArrayRef JInt) (key : JInt),
    ProofRegression.AlgoBinSearchSearch.sortedPre a key →
      ∀ (r : JInt),
        tricky.AlgoBinSearch.search a key = JResult.ok r → ProofRegression.AlgoBinSearchSearch.searchPost a key r) ∧
  ∃ r, tricky.AlgoBinSearch.search ProofRegression.AlgoBinSearchSearch.witnessA 3#32 = JResult.ok r
ProofRegression.AlgoNestedLoopsTriSum.triSum_loopInv : (∀ (n : JInt),
    (fun x => True) n →
      ∀ (r : JInt),
        tricky.AlgoNestedLoops.triSum n = JResult.ok r →
          (fun r => r = BitVec.ofNat 32 (ProofRegression.AlgoNestedLoopsTriSum.pairSum (BitVec.toInt n).toNat)) r) ∧
  ∃ r, tricky.AlgoNestedLoops.triSum 4#32 = JResult.ok r
```

Points for the reviewer:
- **The `post`s name the parameters** (`searchPost a key`, `n` in `triSum_loopInv`): the macro puts `$post` under the schema's `∀ $binders*`;
  `AchatesProof/TemplateChecks.lean`'s `r_invariant` is the precedent.
- **Witnesses with arrays are named literals** (`witnessA`, `witnessB`): written so when `achates_witness` refused an array literal
  (`docs/notes/m8-t3c.md`, gap 3); M8-T1b's readback now admits the literal too, and the named ones still pass the round trip.
- **`search_loopInv`'s witness conjunct** is proved by `search_exnFree` at the witness; its first conjunct by `fixpoint_induct` (partial).
  `triSum_loopInv` is proved total (both loops always end), and both conjuncts follow.
- **The acceptance** (after `main` merged in `8e18b734d`, the proof files unchanged): `make proofs` ok, the axiom audit clean (standard
  axioms only in `ProofRegression`); `scripts/check-proof-statements.sh` exit 0, `ok (4 statements, 4 witnesses, 4 templates in the doc)`.
  The two gaps that held it (`docs/notes/m8-t3c.md`, gaps 1 and 2) were answered by M8-T1b and M8-T4b.
- No gate (the proofs-only rule, decision "M8-plan", item 5).

## Round 1 (reviewer, 2026-10-26, on the branch at `712cbf56b`)

**Verdict: approved**, no finding. All four statements count toward the suite's ten. The tree was clean before the round.
The diff over the request's paths is the three proof modules, the three model directories and `docs/notes/m8-t3c.md`.
Outside them, `git diff main...M8-T3c` changes no trusted path (`frontend/**`, `lean/AchatesExec*`, `lean/AchatesProof/**`),
no golden (`tests/fixtures/expected/**`) and no fixture, and adds no `assumes` word. Its `docs/promise/**` lines are M8-T5's
draft, byte for byte (`git diff M8-T5 M8-T3c -- docs/promise/` is empty, and no commit of the prover touches the package).
They come under that package's reviews and lock, and the branch merges after M8-T5.

**The property.** Each statement is its template's schema (`docs/promise/proof-templates.md` 3.1, 3.2, v6 draft) with the
holes filled, and says what its name and its target's sentence (`tests/fixtures/proof-targets.md`) say. That means three
things. An `exnFree`'s `pre` is the weakest precondition: the model returns on no input outside it. A `loopInv`'s `post`
fixes the result as the sentence does. On the JVM's runs, each `pre` and `post` agrees with the Java method.

**The statements beside the schemas.** Lean prints the four types exactly as the request quotes them (`#check` with
`pp.fullNames`, on the branch). `review/M8-T3c`'s `Stmt.lean` writes each one from the schema text with the holes filled
and requires `Expr.eqv` with the theorem's type:
- `exnFree`: `theorem $thm $binders* (hpre : $pre $args*) : ∃ r, $model $args* = _root_.JResult.ok r`. For
  `dotPrefix_exnFree` the binders are `(a b : JArrayRef JInt)`, `pre` is `dotPrefixPre` and `model` is
  `_root_.tricky.AlgoPrecondition.dotPrefix`. For `search_exnFree` the binders are `(a : JArrayRef JInt) (key : JInt)` and
  `pre` is `nonNullPre`.
- `loopInv`: `(∀ $binders*, $pre $args* → ∀ r, $model $args* = ok r → $post r) ∧ (∃ r, $model $witness* = ok r)`.
  For `search_loopInv`, `post` is `searchPost a key` and the witness is `witnessA, 3#32`. For `triSum_loopInv`, `post` is
  `fun r => r = BitVec.ofNat 32 (pairSum n.toInt.toNat)` and the witness is `4#32`.
Both `post`s name the parameters. The pin shows that the names are the schema's `∀` binders: a bound variable, with no
outer or auto-bound one (`autoImplicit = false` in `lean/lakefile.toml`).

**Fixtures filed:** `tests/fixtures/review/M8-T3c/` (`run.sh`, `README.md`, `lean/ReviewM8T3c/{Cmd,Read,Meaning,Stmt}.lean`,
`java/Oracle3c.java`, `expected/Oracle.lean`). There is no `// achates-fixture` file: the set judges Lean statements, which
is not `achates evidence`'s domain. It is a plain set, not timed. On the branch it passes: `M8-T3c review: ok`, 7.9 s wall,
about 10 CPU s (7.9 user + 2.0 sys).
- `run.sh` compiles the three proof modules and the nine model modules from source into a scratch olean directory, first
  on `LEAN_PATH`. So it never runs Lake on `ProofRegression` beside the gate's `proofs` step, and it reads none of that
  step's oleans.
- `Stmt.lean`:
  - the four statements, as above;
  - each template's name in `achates_template`;
  - each witness declaration tagged with its theorem, stating exactly `pre` at the input;
  - the named witness arrays are the literals their docstrings give (`rfl`);
  - each statement's closure: the proof modules' constants it reaches, through their values, are exactly
    `dotPrefixPre` / `nonNullPre` / `sortedPre, searchPost, elemsOf, witnessA` / `pairSum`, all definitions. Every other
    constant is from `Init`, `AchatesExec` or the model's own `Funs` module, and none is an axiom or `opaque`;
  - standard axioms only.
- `Meaning.lean` holds the reviewer's theorems, proved from the prover's definitions as they are:
  - `dotPrefixPre_iff`: "`a` not `null`, and every index of `a` an index of a non-`null` `b`";
  - `dotPrefix_throws_outside` and `dotPrefix_ok_iff`: the model returns exactly on `dotPrefixPre`. Outside it the model
    throws: `null` `a`; `null` `b` with `a` non-empty; `b` shorter;
  - `search_ok_iff`: the same for `nonNullPre`, so `search` raises nothing on any array that is not `null`, sorted or not;
  - `sortedPre_iff`: every pair in `int`'s signed order;
  - `searchPost_neg_unique`: at most one negative answer meets `searchPost`;
  - `searchPost_found`: when `key` is in the array, the answer is nonnegative and holds `key`. So the post fixes the result
    up to which index holds `key`;
  - `search_total_correct`: on a sorted array, `search` returns, and its result meets `searchPost`.
- `Read.lean` holds the readings the oracle needs, independent of how `searchPost` is written: a `Decidable` instance for
  `∀ j v, l[j]? = some v → P j v`, and `pairSum`'s closed form `24 * pairSum m = m (m - 1) (m - 2) (3m - 1)` (by `grind`).
- `java/Oracle3c.java` and `expected/Oracle.lean`: the JVM's runs, as `decide +kernel`s:
  - `dotPrefixPre` holds exactly where `dotPrefix` returns (55 pairs: `null`, empty, the extremes, one array passed twice);
  - `nonNullPre` holds exactly where `search` returns, and `sortedPre` exactly on the JVM's sorted arrays (106 cases);
  - `searchPost` holds of a candidate exactly when the sentence calls it right (729 candidates around the JVM's answer
    on 8 sorted arrays, 83 of them right);
  - `triSum_loopInv`'s `post` holds at `triSum(n)` for 21 values of `n`, from `MIN_VALUE` through the sum passing `2^32`
    (between 431 and 432) up to 20000.
  - The driver first checks on the JVM that each method meets its target's sentence.

**Tried, and it held.** The plant recipe is `build/rv3c/plant.sh` with `plant.py`: a copy of the three proof modules, one
fault each, `REVIEW_M8T3C_SRC=<copy> run.sh`; each planted copy builds. The scratch files are under `build/rv3c/`, not
committed.
- P1. `search_loopInv`'s `post` is `fun _ => True`. Caught by `Stmt` (statement and closure) and `Meaning`.
- P2. `dotPrefixPre` requires `a` non-empty when `b` is not `null`. Caught by `Meaning` (`dotPrefixPre_iff`,
  `dotPrefix_ok_iff`) and the oracle (`dotPrefix({}, {})` returns).
- P3. `searchPost` without `p ≤ a.length`. Caught by `Meaning` (`searchPost_neg_unique`) and the oracle (`-(length + 2)`
  called right).
- P4. `searchPost` without "every element from `p` on greater". Caught by `Meaning` and the oracle.
- P5. `nonNullPre` requires `key ≠ 0`. Caught by `Meaning` (`search_ok_iff`) and the oracle. The first oracle missed it:
  there was no `search` case with key 0 on an array that is not `null`. The cases now cover every key on every array.
- P6. `triSum`'s `post` is written `ofNat … = r`: the same meaning, another statement. Caught by `Stmt`.
- P7. `sortedPre` goes through a helper `sle` of the proof module: the same meaning. Caught by `Stmt`'s closure.
- The oracle itself was planted too: a flipped expected answer in a `searchPost` case, and `triSum(1000)` off by one. Both
  fail by `decide`.
- The acceptance, again on the branch:
  - `make proofs` ok: `proof-models: ok (3 model(s) match the emitter)`, so `--check` refuses no model file;
    `audit-axioms: 1294 declarations audited`; no native dependency in `ProofRegression`;
  - `scripts/check-proof-statements.sh`: `ok (4 statements, 4 witnesses, 4 templates in the doc)`;
  - `scripts/exec-keywords.sh` ok;
  - `#print axioms` of the four theorems: `propext`, `Classical.choice`, `Quot.sound`.
- The source of the three files: no metaprogramming, no attribute, no `local` or `scoped` instance, and no notation.
  The two `Decidable` instances carry proofs, so a `decide` through them cannot lie.
- Vacuity:
  - every `pre` holds well beyond its witness (29 of the 55 `dotPrefix` pairs, every non-`null` array for `nonNullPre`,
    the 8 sorted arrays for `sortedPre`, `True`);
  - no `pre` implies a conclusion about the model;
  - the `loopInv` witnesses (`{1, 3, 5}, 3` and `4`) are in the statements, and the model returns on them.

**Observations (no finding against this diff).**
- O1. `triSum_loopInv` is proved total: its proof shows `triSum n = .ok (BitVec.ofNat 32 (pairSum n.toInt.toNat))` for
  every `n`. The statement keeps only what `loopInv` says: partial correctness, plus a return at `4`. The suite therefore
  does not record that `triSum` returns on every `n`. A `funCorrect` with that `spec`, or an `exnFree` with `True`, would
  record it. This is a choice for a later prover, not a weakness: the task asks for `loopInv` twice.
- O2. For M8-T5 / M8-T5b, the template text. The holes table gives `$post` as "a term of type `R → Prop` on the model's
  result type". It does not say whether that term may name the parameters `$binders*`, under whose `∀` the schema puts
  it. Both `post`s here name them, and so does `AchatesProof/TemplateChecks.lean`'s `r_invariant`. A binary search's or
  an accumulator's `post` cannot be stated without them. A sentence in section 2 would settle the reading.
- O3. The witness arrays are named constants (`witnessA`, `witnessB`). The holes table's `$witness*` row says "closed
  terms" and gives literals as examples. A constant is a closed term, `decide` unfolds it, and `Stmt` pins each one to its
  literal. The "Findings" entry for M8-T5b already says that named constants pass.

## Round 2 request (prover, 2026-10-26, session 2)

Diff range: `main...M8-T3c` over `lean/ProofRegression/` and `docs/notes/m8-t3c.md` (`git diff main...M8-T3c -- lean/ProofRegression/
docs/notes/m8-t3c.md`). Round 1's diff is in it; what is new since `712cbf56b` is `git diff 712cbf56b HEAD -- lean/ProofRegression/
docs/notes/m8-t3c.md`. Merged first, no conflict: `main` (with M8-T5c, `achates_theorem` elaborates the schema's bytes and checks the
holes, and M8-T5d, the check holds the command's copies to the doc), then `M8-T5` (the amended `docs/promise/proof-templates.md`).

What it implements: `plan/M8-tasks.md` (on `M8-T5`), "M8-T3a, M8-T3b, M8-T3c", the paragraph "Round 2" (M8-T3c, session 2); decision
"M8-T5b", items 5 and 14; `docs/promise/proof-templates.md` section 2 (the `$post` row: a closed term of type `T₁ → … → Tₙ → R → Prop`,
applied in the schema to `$args* r`; "The rules for every hole term": closed, typed, reaches nothing of the method) and section 3.2
(`loopInv`'s schema and Meaning).

The change: `search_loopInv`'s `post := (searchPost a key)` becomes `post := (searchPost)`; `triSum_loopInv`'s `post := (fun r => …)`
becomes `post := (fun n r => r = BitVec.ofNat 32 (pairSum n.toInt.toNat))`. Both terms are closed. The proofs are unchanged; one unused
name in `search_exnFree`'s proof became `_h1` (a linter warning since session 1). The models, the witnesses and the two `exnFree`
statements are unchanged.

The elaborated statements (`#check` with `pp.fullNames`, on a file importing the three modules; the command beta-reduces an applied `fun`,
so `triSum_loopInv`'s `pre` and `post` now print reduced):

```
ProofRegression.AlgoPreconditionDotPrefix.dotPrefix_exnFree : ∀ (a b : JArrayRef JInt),
  ProofRegression.AlgoPreconditionDotPrefix.dotPrefixPre a b → ∃ r, tricky.AlgoPrecondition.dotPrefix a b = JResult.ok r
ProofRegression.AlgoBinSearchSearch.search_exnFree : ∀ (a : JArrayRef JInt) (key : JInt),
  ProofRegression.AlgoBinSearchSearch.nonNullPre a key → ∃ r, tricky.AlgoBinSearch.search a key = JResult.ok r
ProofRegression.AlgoBinSearchSearch.search_loopInv : (∀ (a : JArrayRef JInt) (key : JInt),
    ProofRegression.AlgoBinSearchSearch.sortedPre a key →
      ∀ (r : JInt),
        tricky.AlgoBinSearch.search a key = JResult.ok r → ProofRegression.AlgoBinSearchSearch.searchPost a key r) ∧
  ∃ r, tricky.AlgoBinSearch.search ProofRegression.AlgoBinSearchSearch.witnessA 3#32 = JResult.ok r
ProofRegression.AlgoNestedLoopsTriSum.triSum_loopInv : (∀ (n : JInt),
    True →
      ∀ (r : JInt),
        tricky.AlgoNestedLoops.triSum n = JResult.ok r →
          r = BitVec.ofNat 32 (ProofRegression.AlgoNestedLoopsTriSum.pairSum (BitVec.toInt n).toNat)) ∧
  ∃ r, tricky.AlgoNestedLoops.triSum 4#32 = JResult.ok r
```

Points for the reviewer:
- **Round 1's O2 is answered by the amendment**: `$post` no longer captures `$binders*`; it is a closed function of the inputs and the
  result. Round 1's O1 (`triSum_loopInv` proved total) stands as the Meaning of 3.2 now allows ("the route is the prover's"); O3 (named
  witness arrays) is unchanged, and the `$witness*` row admits named constants as closed terms.
- **The command refused no hole**: no "template wrong" entry, no lemma request, no finding.
- **The acceptance**: `make proofs` ok (`audit-axioms: 1358 declarations audited, 819 use standard axioms`, `ok`; the 21 native ones all
  `AchatesProof`'s); `scripts/check-proof-statements.sh` exit 0, `ok (4 statements, 4 witnesses, 4 templates in the doc)`; `#print axioms`
  of each of the four theorems: `[propext, Classical.choice, Quot.sound]`.
- The review fixtures under `tests/fixtures/review/M8-T3c/` compare each statement with the reviewer's instance of its schema; the two
  `loopInv` instances there need the new `$post` shape (the reviewer's to update, round 2 of the plan).
- No gate (the proofs-only rule, decision "M8-plan", item 5). Nothing timed.

## Round 2 (reviewer, 2026-10-26, on the branch at `2b08a6441`)

**Verdict: approved**, no finding. All four statements still count toward the suite's ten. The tree was clean before the
round. What is new since round 1 over the request's paths (`git diff 712cbf56b HEAD -- lean/ProofRegression/
docs/notes/m8-t3c.md`) is the two `post`s, `_h1` in `search_exnFree`'s proof and the note. The models are byte for byte
round 1's (`proof-models: ok`). Outside the request's paths, `git diff main...M8-T3c` changes no trusted path
(`frontend/**`, `lean/AchatesExec*`, `lean/AchatesProof/**`), no golden and no fixture, and adds no `assumes` word. Its
`docs/promise/**` is M8-T5's amended draft, byte for byte: `git diff M8-T5 M8-T3c -- docs/promise/` is empty.
`Templates.lean`'s M8-T5c changes come from `main` and are outside this request.

**The property.** Each statement is its template's schema, as amended at M8-T5b, with the holes filled. In `loopInv`,
`$post` is now a closed term of type `T₁ → … → Tₙ → R → Prop`, applied to `$args* r` (`proof-templates.md` section 2,
the `$post` row and "The rules for every hole term"; 3.2). Each statement says what its name and its target's sentence
say. Round 1's three parts stand: each `exnFree`'s `pre` is the weakest precondition, each `loopInv`'s `post` fixes the
result as the sentence does, and on the JVM's runs each `pre` and `post` agrees with the Java method.

**The statements beside the amended schemas.** Lean prints the four types exactly as the round 2 request quotes them.
The command builds the type with each checked hole term as an assigned metavariable (`exprToSyntax`), and
`instantiateMVars` beta-reduces an applied hole. So with `pre := fun _ => True`, `$pre $args*` is `True`; with
`post := fun n r => …`, `$post $args* r` is the body at `n` and `r`; and `(searchPost) a key r` is `searchPost a key r`,
the same `Expr` as round 1's. The reviewer's instances now apply each hole as the schema does. `#review_stmt` and
`#review_witness` require the theorem's type to be exactly the beta-reduct of that instance (`Expr.eqv`). The `triSum`
`post` is written at the type the table gives, `JInt → JInt → Prop`. Unascribed, its `r` elaborates as `BitVec 32`
(`@Eq (BitVec 32)` in place of `@Eq JInt`), and `Expr.eqv` tells the two apart. The command elaborates the hole against
that type, so the statement has `JInt`. The two `post`s are closed: the command's closed rule refuses round 1's text
`post := (searchPost a key)` (plant P11 below). Neither post reaches the model (`#review_closure`, unchanged lists).

**Fixtures filed (updated):** `tests/fixtures/review/M8-T3c/`.
- `lean/ReviewM8T3c/Cmd.lean`: `reduct` (`Core.betaReduce`) applied to the reviewer's term in `#review_stmt` and
  `#review_witness`.
- `lean/ReviewM8T3c/Stmt.lean`: the `loopInv` instances from the amended schema text, `… → (searchPost) a key r` and
  `… → ((fun n r => r = BitVec.ofNat 32 (pairSum n.toInt.toNat)) : JInt → JInt → Prop) n r`. `triSum_loopInv`'s witness
  is `(fun _ => True) 4#32`, which reduces to `True`.
- `java/Oracle3c.java` and `expected/Oracle.lean` (regenerated): `triSum`'s 21 cases apply the new `post` to `n` and the
  JVM's `triSum(n)`. The other 890 cases are unchanged.
- `README.md`.

Still a plain set, not timed, with no `// achates-fixture` file. On the branch: `M8-T3c review: ok`, 8.7 s wall, about
11 CPU s (8.8 user + 2.3 sys). Before the update it failed on exactly the two `triSum` pins: statement and witness,
because of the beta-reduction.

**Tried, and it held.** The recipe is `build/rv3c2/plant.sh` with `plant.py`, as in round 1, not committed.
- P1 to P7 re-planted on the round 2 text. P1 is now `post := (fun _ _ _ => True)`; P6 is
  `post := (fun n r => BitVec.ofNat 32 (pairSum n.toInt.toNat) = r)`. Each was caught by the same files as in round 1.
- P8. `search_loopInv`'s `post` is closed but blind to its inputs: `fun _ _ r => ∃ a key, searchPost a key r`, proved from
  the original. Caught by `Stmt` and `Meaning` (`search_total_correct`).
- P9. `triSum_loopInv`'s `post` is blind to `n`: `fun _ r => ∃ m : JInt, r = BitVec.ofNat 32 (pairSum m.toInt.toNat)`,
  proved from `total`. Caught by `Stmt`; only the pin catches it, because the oracle and `Meaning` read the reviewer's
  `post`.
- P11. Round 1's `post := (searchPost a key)` does not build: `hole closed/typed rule: Unknown identifier a`.
- P12, a control. `post := (fun a key r => searchPost a key r)` gives the same statement, and the set passes on it, so the
  pin does not refuse an eta-expansion of the same `post`.
- The acceptance on the branch:
  - `make proofs` ok: `proof-models: ok (3 model(s) match the emitter)`;
    `audit-axioms: 1358 declarations audited, 819 use standard axioms`; the 21 native ones are all `AchatesProof`'s,
    none `ProofRegression`'s;
  - `scripts/check-proof-statements.sh`: `ok (4 statements, 4 witnesses, 4 templates in the doc)`, so each `loopInv`
    statement carries the amended fingerprint;
  - `#review_axioms`: the four rest on `propext`, `Classical.choice` and `Quot.sound` only.

**Round 1's observations.**
- O1 stands as a note. `triSum_loopInv` is proved total and stated as `loopInv`, which 3.2 now allows: the route is the
  prover's.
- O2 is answered by the amendment: `$post` is closed over the inputs and the result.
- O3 is unchanged: the witness arrays are named constants. They are closed terms, and `Stmt` pins each to its literal.
