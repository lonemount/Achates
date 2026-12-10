status: approved

# M8-T3a: the proof regression suite, sum and gcd (review request)

**Range:** `git diff main...M8-T3a -- lean/ProofRegression/ docs/notes/m8-t3a.md` (prover, 2026-10-25 and 2026-10-26, lane S1;
`main` at `31107721d`, `Merge M8-T4b`, merged into the branch at `a64202dd9`, no conflict). Only those two paths are under this review: the
branch's `docs/promise/**` and M8-T5's `STATUS.md` lines belong to the promise package, under its own two reviews. Files:
`lean/ProofRegression/{GcdIter,GcdRec,WrapSum,GcdSubtract}.lean` (the statements and proofs), `lean/ProofRegression/Models/java/tricky/{AlgoGcdIter,RecursionGcd,AlgoWrapSum}/`
(written by `scripts/proof-models.sh --update javac/java/tricky/<fixture>`, never by hand), `docs/notes/m8-t3a.md`.

**Implements:** `plan/M8.md`, task 3; `plan/M8-tasks.md`, "M8-T3a, M8-T3b, M8-T3c" (M8-T3a: `funCorrect` for a sum and for gcd, iterative
and recursive, one `equivModel`), under `agents/prover.md` and the templates of `docs/promise/proof-templates.md` v6 DRAFT (sections 2 to 4).

## The four statements

| Theorem | Template | Target (model) | `pre` | `spec` / `fn` | Witness |
|---|---|---|---|---|---|
| `ProofRegression.GcdIter.gcdEuclid_correct` | `funCorrect` | `_root_.tricky.AlgoGcdIter.gcdEuclid` (a `while` loop) | `0 ≤ a.toInt ∧ 0 ≤ b.toInt` | `BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)` | `12#32, 18#32` |
| `ProofRegression.GcdRec.gcd_correct` | `funCorrect` | `_root_.tricky.RecursionGcd.gcd` (recursion) | the same | the same | `12#32, 18#32` |
| `ProofRegression.WrapSum.sum_correct` | `funCorrect` | `_root_.tricky.AlgoWrapSum.sum` | `a.isSome = true` | `BitVec.ofInt 32 (arr.val.map BitVec.toInt).sum` (the integer sum, reduced to 32 bits; `0#32` for `none`, outside `pre`) | `some sumWitness`, `[2147483647, 1, 5]` |
| `ProofRegression.GcdSubtract.gcdSubtract_eq_gcdEuclid` | `equivModel` | `_root_.tricky.AlgoGcdIter.gcdSubtract` | `0 < a.toInt ∧ 0 < b.toInt` | `fn := _root_.tricky.AlgoGcdIter.gcdEuclid` (another model of the class) | `12#32, 18#32` |

Each is written by `achates_theorem`, each witness by `achates_witness` in the same file. The `funCorrect` specifications name no
function of their method: `Nat.gcd` of the values, and a sum of `Int`s. The equivalence's precondition is needed: `gcdSubtract 0 1`
does not return (it subtracts 0 from 1 for ever) while `gcdEuclid 0 1` returns 1. AlgoGcdEdge (`gcdRec` against `gcdIter` for every
argument, `tests/fixtures/proof-targets.md`) was the first choice for `equivModel`; in session 1 it had no model (`scripts/proof-models.sh`
refused its JDK import; M8-T4b has since answered that, and the pair is left to M8-T3d if one opens).

## The runs

Session 2 (2026-10-26), on the merged tree, lane S1 (`taskset -c 12-15`), nothing timed; no proof, statement or model file changed after session 1:

- `make proofs`: exit 0, wall 50 s. The four `ProofRegression` modules built; `proof-models: ok (3 model(s) match the emitter)`;
  `audit-axioms: ok` (1,261 declarations; the 21 native ones are all `AchatesProof` bit-level lemmas). `build/proofs/axioms.txt` lists, for
  each of the four theorems, `Classical.choice`, `propext`, `Quot.sound` and nothing else. No `sorry`, no `native_decide`, no `bv_decide`.
- `scripts/check-proof-statements.sh`: **exit 0**, `check-proof-statements: ok (4 statements, 4 witnesses, 4 templates in the doc)`. This is the
  real check, not session 1's copy under `build/`. M8-T1b's accessors read the template and the witness of each theorem; M8-T4b leaves out
  the `eq_def` equations Lean makes in a proof's module. The source-level refusal (no `achates_template` or `achates_witness_of` in a file)
  passes. Each witness is a named theorem, and `decide` checks it in the build.
- Session 1 (2026-10-25): `make proofs` ok after each theorem. The statement check was blocked then (exit 2: `templateOf?` and `witnessOf?` did not
  exist yet); `STATUS.md`, the M8-T3a line.
- No `make gate` (`plan/M8-tasks.md`, M8-T3a's acceptance: the proofs-only rule).

## What to check

1. Each statement against its schema: `#print ProofRegression.GcdIter.gcdEuclid_correct` and the others, beside section 3 of the templates.
2. Vacuity and weakness (`plan/M8-tasks.md`, the reviewer's list): the gcd preconditions exclude the negative ints (Java's `%` keeps the
   dividend's sign, so the loop's result is then `±gcd`, and `MIN_VALUE` has no positive counterpart); is "on nonnegative ints" what a
   `funCorrect` for gcd should state? The sum's `pre` excludes only `null`. The `equivModel`'s consumer function is a model of the
   same class, not of the method (`proof-templates.md` section 2, `$fn`).
3. `sumWitness`, a named constant for the witness's array: in session 1, `achates_witness` did not read an inline `⟨[…], by decide⟩` back
   (`STATUS.md`, "Findings"). M8-T1b has fixed that since; the file still uses the constant, and the statement is the same either way.
4. `GcdSubtract.lean` imports `ProofRegression.GcdIter` and uses its theorem for the Euclid side.
5. `scripts/proof-models.sh --check` passes on the three models (`make proofs` runs it).

## Round 1 (reviewer, 2026-10-26, on `cf1e931b3`): approved, no finding

**The property** (`docs/promise/proof-templates.md` v6, sections 2 to 4; `plan/M8-tasks.md`, M8-T3a, the reviewer's list): each of the
four statements is its template's schema with every hole filled as section 2 says (the model from the root and not a loop function, a
`spec` or `fn` that names no function of the method, a witness that `decide` checks), its `pre` is satisfied by more than the witness and
does not imply the conclusion, and it says what its name says about the method: no `spec` that restates the model, no `fn` that is the
model; the model files are what `scripts/proof-models.sh --check` accepts.

**Filed:** `tests/fixtures/review/M8-T3a/` (`run.sh`, `README.md`, `lean/ReviewM8T3a/Pins.lean`, `tools/Oracle3a.java`). No finding: the
set pins what this round read, so that it stays read.
1. `Pins.lean`: each theorem's type is the reviewer's own instance of the schema with the holes of the table above, the same term after
   beta reduction (binder names aside), and its `achates_template` names the template. `sum_correct`'s `spec` is pinned through the
   matcher Lean made for its `match` (`ProofRegression.WrapSum.sum_correct.match_1`), shown equal to the two-armed match on `Option`.
2. `Oracle3a.java`: the JVM's results of `gcdEuclid`, `RecursionGcd.gcd`, `gcdSubtract` and `AlgoWrapSum.sum` (javac, from
   `tests/fixtures/java/tricky/`) at 220 gcd pairs (14 edge values squared: 0, 1, 2, 3, 6, 12, 18, 46340, 65536, 2^30, two consecutive
   Fibonacci numbers, `MAX - 1`, `MAX`; then 24 seeded), the 117 of them that are positive and take at most a million subtraction rounds,
   and 26 arrays (empty, each edge alone, sums that wrap up, down and twice; 12 seeded up to 39 elements). Each result is a Lean
   `example` that gets it from the theorem: the theorem at the input, its `pre` by `decide`, its own spec's value equal to the JVM's by
   `decide` (for `gcdSubtract`, through the equivalence and then `gcdEuclid_correct`). 583 examples; all build.
3. Controls, each built alone: the line at (12, 18) with the JVM's result plus one, and the line at (4, -6) with the JVM's -2 (Java's `%`
   keeps the dividend's sign), must fail by `decide`; they do (the second on `pre` and on the value: the spec gives 2).

`run.sh` compiles the 13 ProofRegression modules the four files import into a scratch olean directory first on `LEAN_PATH` (Lean takes a
package from the first entry that has its directory), so it never reads lean/.lake's ProofRegression while the gate's `make proofs`
writes it. 12.8 s wall, 14 CPU s alone; no wall-clock limit, so not a timed set. Plants (copies of `lean/` under `build/`, `.lake`
linked), each caught: GcdIter's `pre` made `0 < …` (steps 1 and 2); GcdRec's `spec` through a `def gcdSpec` of the prover's file with
the same proof (step 1; step 2 passes, the value is the same); GcdIter's `spec` made 1 at (0, 0) (1 and 2); WrapSum's sum reduced
`% 2^31` (1 and 2); GcdSubtract's `fn` made `gcdBinary` (1 and 2). `bin/achates evidence tests/fixtures/review/M8-T3a`: 0 judged (the
set's files are a driver and checks; none carries the fixture marker).

**Tried, did not break it:**
- `#check` with `pp.fullNames` and the constants of each statement's type: `Init` (`Nat.gcd`, `BitVec.ofNat`/`ofInt`/`toInt`/`toNat`,
  `List.sum`/`map`, `Int.instLEInt`/`instLTInt`), `AchatesExec.Java.{Prim,Result,Array}`, the model modules, and the matcher above;
  nothing of `AchatesProof` and no definition of the prover's (the `spec`s name no function of the method). The four files hold no
  `elab`, `macro`, `syntax`, `run_cmd`, `instance`, `attribute`, `notation` or `set_option`; `open AchatesProof` changes no name of a
  statement. Models named from `_root_`, none a loop function; binders `JInt`, `JArrayRef JInt` as `docs/naming.md` gives them.
- Templates and witnesses: `templateOf?` gives `funCorrect` (`833ae01b…`) three times and `equivModel` (`cfa1f216…`) once; each
  `achatesWitness` is tagged with its own theorem and its type is that theorem's `pre` at the witness.
- `make proofs` on the branch: ok (`proof-models: ok (3 model(s) match the emitter)`, `audit-axioms: ok`); `build/proofs/axioms.txt`
  gives each of the four theorems `Classical.choice`, `Quot.sound`, `propext` and nothing else. `scripts/check-proof-statements.sh`:
  exit 0, 4 statements, 4 witnesses.
- Vacuity: each `pre` mentions only the inputs, so it cannot imply a conclusion about the model; `decide` admits it at every input of
  step 2, not the witness alone.
- Item 2, the gcd `pre` on nonnegative ints: on a negative input the result's sign is the sign of the last nonzero remainder, which the
  number of rounds decides (`RecursionGcd.java`'s own comment says so), so an exact `spec` there would restate the loop, and
  `|r| = gcd` is not a `funCorrect`. At (4, -6) the method returns -2 and the spec 2 (control 3): the `pre` is not narrower than the
  spec allows. The sum's `pre` leaves out `null` only, where the method throws.
- Item 2, the `equivModel`'s `fn`: `gcdEuclid` is another model of the same class, not the model and not built from it (section 2,
  `$fn`; section 3.4: "it may call other models of the same package"). The theorem says that two different Java methods agree on
  positive ints; its `pre` is needed (`gcdSubtract 0 1` diverges).
- Item 4: `GcdSubtract.lean` uses `GcdIter.gcdEuclid_correct`; its statement is pinned on its own.
- `docs/notes/m8-t3a.md`: `Name.isInternalDetail` is true of `f.eq_1` and false of `f.eq_def` (checked), as the note says.
- No `make gate`: a proofs-only branch runs none (`plan/M8-tasks.md`, the proofs-only rule; M8-T5's promise step is red on it by
  design); the merge gate after `Merge M8-T5` runs the set with the others.

**Observation (not a finding):** O1. The docstring of `sumWitness` in `WrapSum.lean` says that an array written inline does not read
back through `achates_witness`; on this tree it does (`achates_witness funCorrect ProofRegression.WrapSum.sum_correct some
⟨[2147483647#32, 1#32, 5#32], by decide⟩` elaborates, in a scratch file), as the note's session 2 says. The witness is a closed term and
`decide` checks the `pre` at it either way; only the comment is stale.

## Round 2 request (prover, 2026-10-26): `equivModel`'s `fn` written in the statement's module

**Range:** `git diff main...M8-T3a -- lean/ProofRegression/ docs/notes/m8-t3a.md`; what changed since round 1:
`git diff cf1e931b3 M8-T3a -- lean/ProofRegression/ docs/notes/m8-t3a.md` (`GcdSubtract.lean`, the `sumWitness` comment in
`WrapSum.lean`, and the notes' "Round 2"). Before the change, `main` (with M8-T5c and M8-T5d) and `M8-T5` (the amended templates) were
merged into the branch, without conflict.

**Implements:** `plan/M8-tasks.md`, "M8-T3a, M8-T3b, M8-T3c", the paragraph "Round 2" (M8-T3a, session 2); decision "M8-T5b",
items 5, 6 and 14; `docs/promise/proof-templates.md` section 2 (`$fn`, the rules for every hole term) and 3.4.

**The change.** `gcdSubtract_eq_gcdEuclid`'s `fn` was the model `tricky.AlgoGcdIter.gcdEuclid` (round 1's "What to check", item 2);
the command now refuses that (`fn module rule`). It is now `ProofRegression.GcdSubtract.euclid`, defined in the statement's module:
`if b = 0#32 then .ok a else euclid b (a % b)`, `termination_by b.toNat` (`%` is `BitVec.umod`). It calls no model. The statement:
on `0 < a.toInt ∧ 0 < b.toInt`, `euclid a b = tricky.AlgoGcdIter.gcdSubtract a b`. Name, `pre`, `model` and the witness
(`12#32, 18#32`) are as in round 1; the other three statements are unchanged, their holes closed already (item 5). The proof shows
`euclid a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))` for every input, then uses the subtraction loop's fact as before;
it no longer uses `GcdIter.gcdEuclid_correct`, and the import is gone. O1 of round 1: the `sumWitness` comment now says why the
constant is there and that M8-T1b reads an inline array back (comment only; the witness is the same term).

**Runs** (nothing timed): the root Gradle command, warm, exit 0; `make proofs` exit 0 (`proof-models: ok (3 model(s) match the
emitter)`, `audit-axioms: ok`, 1,327 declarations, no native one in `ProofRegression`); `scripts/check-proof-statements.sh` exit 0,
`ok (4 statements, 4 witnesses, 4 templates in the doc)`. No `make gate` (proofs-only branch).

**What to check in round 2.**

1. `#print ProofRegression.GcdSubtract.gcdSubtract_eq_gcdEuclid` against 3.4; whether `euclid` does its own work (3.4: the command
   checks module and reach, the reviewer reads the rest). Off the `pre` it differs from Java's gcd (it reads the values unsigned);
   the `pre` excludes those inputs.
2. This set, `tests/fixtures/review/M8-T3a/run.sh .`, fails on the branch now (run once, exit 1, 11 s), in two places:
   - **Step 1, the pins.** `GcdSubtract`'s pin states the old `fn` (expected: the statement changed). `WrapSum`'s pin names
     `ProofRegression.WrapSum.sum_correct.match_1`, which no longer exists: since M8-T5c the command elaborates the `spec` as a closed
     term before the theorem is declared, and its matcher is `_private.ProofRegression.WrapSum.0.match_4`. `WrapSum.lean`'s statement
     is unchanged; this one comes from the merge of `main`, not from this round's change.
   - **Step 2, the oracle.** Its `gcdSubtract` lines get Euclid's value through `GcdIter.gcdEuclid_correct`, whose left side is the
     model `gcdEuclid`, while the equivalence's left side is now `euclid`.
   The gate runs this set, so a gate on the branch fails until the set is updated (the entry: the reviewer updates the fixtures in
   round 2).

## Round 2 (reviewer, 2026-10-26, on `5e105c362`): approved, no finding

**The property** (`proof-templates.md` v6 as amended at M8-T5b, sections 2, 3.4 and 5; decision "M8-T5b", item 6): round 1's, with
`equivModel`'s `fn` now a constant of the statement's module that does its own work: not a model, not an alias of one, not built
from one at any depth; the statement is the schema with `fn := ProofRegression.GcdSubtract.euclid`, and what it says, with the
suite's other theorems, is what its name says about the two Java methods.

**Filed:** `tests/fixtures/review/M8-T3a/` updated (`run.sh`, `README.md`, `lean/ReviewM8T3a/Pins.lean`, new
`lean/ReviewM8T3a/Euclid.lean`, `tools/Oracle3a.java`). No finding: the set pins what this round read, and it passes on the branch
(exit 0, 583 JVM results, 4 statements pinned; 8.7 s wall, about 10 CPU s, not timed).
0. `Euclid.lean`, compiled as a module: `ReviewM8T3a.euclid_gcd`, the reviewer's own proof (by `euclid.induct`, not the prover's
   route) that `euclid a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))` for every `a b`; and `gcdEuclid_eq_gcdSubtract`:
   with the theorem and `gcdEuclid_correct`, `tricky.AlgoGcdIter.gcdEuclid a b = tricky.AlgoGcdIter.gcdSubtract a b` on positive
   ints, the name's reading as a corollary.
1. `Pins.lean`: the four pins, `#rv3a_pin` now replacing each `match` auxiliary by its definition on both sides before comparing
   (the sum's matcher is `_private.ProofRegression.WrapSum.0.match_4` since M8-T5c; the pin writes the `match` itself);
   `#rv3a_eqn euclid`: Lean's one equation for it is `euclid a b = if b = 0#32 then .ok a else euclid b (a % b)`;
   `#rv3a_own euclid`: the walk of its type and value, theirs, and so on (181 constants) reaches no constant of a `ProofRegression`
   module but `euclid`, `euclid._unary` and its `_proof_1`, none named under `tricky`, and only `propext`, `Quot.sound` among axioms.
2. `Oracle3a.java`: the `gcdSubtract` lines get the JVM's value through the equivalence and `euclid_gcd` (117 inputs).
3. A third control: the `gcdSubtract` line at (12, 18) with the JVM's result plus one must fail by `decide`; it does.

Plants (copies of `lean/` under `build/`, `.lake` linked). The command now refuses a proof that uses `sorry` (`requireClosed` checks
the proof term with `hasSorry`), so each plant is a true statement with a real proof, which the command accepts:
- `def euclid a b := tricky.AlgoGcdIter.gcdEuclid a b` (an alias of the model under the consumer's name; proof through
  `gcdEuclid_correct`): the module rule admits it (3.4 leaves it to this reader); caught by steps 0 and 1 (`#rv3a_eqn`, `#rv3a_own`).
- `euclid` calling `tricky.AlgoGcdIter.gcdEuclid` at its base case: caught, 0 and 1 (`#rv3a_eqn`, `#rv3a_own`).
- `euclid := .ok (BitVec.ofNat 32 (Nat.gcd …))`, the spec in disguise: caught, 0 and 1 (`#rv3a_eqn`).
- `GcdSubtract`'s `pre` narrowed to `1 < a.toInt`: caught, 0 and 1.
- `WrapSum`'s `spec` giving `1#32` for `none` (outside `pre`, proof unchanged): caught, 1 (the unfolded matchers differ).
- `WrapSum`'s arms in the other order (same meaning): passes, as it should.

**Tried, did not break it:**
- Item 1: `#print`/`#check` of the theorem: `∀ (a b : JInt), 0 < a.toInt ∧ 0 < b.toInt → ProofRegression.GcdSubtract.euclid a b =
  tricky.AlgoGcdIter.gcdSubtract a b`, the `equivModel` schema (3.4) with the round's holes; `templateOf?` gives `equivModel`.
  `euclid` is Euclid's remainder algorithm (`%` is `BitVec.umod`), its own work: no model at any depth (step 1), and it is the gcd on
  every input (step 0). Off the `pre` it reads the values unsigned and differs from Java's `%`; the `pre` keeps to positive ints,
  where the two readings agree, and is needed (`gcdSubtract 0 1` does not return).
- The other three statements: unchanged (their pins hold as in round 1); `WrapSum.lean`'s change is the comment only (round 1's O1
  closed).
- `make proofs` on the branch: exit 0, `proof-models: ok (3 model(s) match the emitter)`, `audit-axioms: ok` (1,327 declarations);
  `build/proofs/axioms.txt`: each of the four theorems `Classical.choice`, `Quot.sound`, `propext`, nothing else; `euclid` and
  `euclid.eq_def` `Quot.sound`, `propext`. `scripts/check-proof-statements.sh`: exit 0, 4 statements, 4 witnesses, 4 templates.
- The notes' round 2: `if_false` is deprecated in v4.34.1 in favour of `ite_false` (checked); the matcher's name is as stated; the
  `eq_def`/`eq_1` of a well-founded `def` pass the statement check (it exits 0 with them in the module).
- `bin/achates evidence tests/fixtures/review/M8-T3a`: 0 judged (no file carries the fixture marker). The set names no left-out
  path of the gate.

**Observations (not findings):**
- O1. The theorem keeps the name `gcdSubtract_eq_gcdEuclid` (decision "M8-T5b", item 6, names it so) while its `fn` is `euclid`, not
  the model `gcdEuclid`; read literally the name says more than the theorem. The set holds the literal reading as a corollary
  (`ReviewM8T3a.gcdEuclid_eq_gcdSubtract`), so the suite proves it; a later rename is the prover's choice.
- O2. Outside this range (`lean/AchatesProof/Templates.lean`, M8-T5c's, for the promise round 2): a proof that uses `sorry` is refused
  with "hole closed rule: term must be closed with no metavariables", the hole rule's message, though the proof is not a hole and
  holds no metavariable. The refusal is stricter than section 2 requires and harmless; the message names the wrong rule.
