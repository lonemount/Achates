# Review set M8-T3a: the statements of the gcd and sum theorems

Reviewer set for M8-T3a (the M8 task list, "M8-T3a, M8-T3b, M8-T3c"): `lean/ProofRegression/{GcdIter,GcdRec,WrapSum,GcdSubtract}.lean`.
The verdict and its rounds are in the review file of the same name, in the reviews directory under `docs`.

## The property

`docs/promise/proof-templates.md` v6, sections 2 to 5: each statement of the suite is its template's schema with every hole filled as
section 2 says, its `pre` is satisfied by more than the witness, and it says what its name says about the method (section 5; the
reviewer's list of M8-T3a: no `spec` that restates the model, no `fn` that is a model or renames one: 3.4, the consumer's function
does its own work). For the four statements of M8-T3a (round 2: `equivModel`'s `fn` is `euclid`, a function of the statement's module):

| Theorem | Template | Model | `pre` | `spec` / `fn` |
|---|---|---|---|---|
| `ProofRegression.GcdIter.gcdEuclid_correct` | `funCorrect` | `tricky.AlgoGcdIter.gcdEuclid` | `0 ≤ a.toInt ∧ 0 ≤ b.toInt` | `BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)` |
| `ProofRegression.GcdRec.gcd_correct` | `funCorrect` | `tricky.RecursionGcd.gcd` | the same | the same |
| `ProofRegression.WrapSum.sum_correct` | `funCorrect` | `tricky.AlgoWrapSum.sum` | `a.isSome = true` | `BitVec.ofInt 32 (arr.val.map BitVec.toInt).sum` (`0#32` for `none`) |
| `ProofRegression.GcdSubtract.gcdSubtract_eq_gcdEuclid` | `equivModel` | `tricky.AlgoGcdIter.gcdSubtract` | `0 < a.toInt ∧ 0 < b.toInt` | `fn := ProofRegression.GcdSubtract.euclid` (`if b = 0#32 then .ok a else euclid b (a % b)`) |

The set checks two things of each: the statement is that term (a later change is a change the review has not read), and at every
input it tries inside `pre`, the theorem gives the JVM's result for the Java method, so the statement is about what the method does
and not only about what the model does. Of `euclid` it checks three more: its defining equation is the one above, nothing it is built
from is a model's constant or another suite file's, and (the reviewer's own proof) it is `Nat.gcd` of the values for every input; so,
with `gcdEuclid_correct`, the two Java methods the theorem's name names agree on positive ints.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry: compiles the ProofRegression modules the four files import into a scratch olean directory (first on `LEAN_PATH`, so lean/.lake's ProofRegression is never read while the gate's `make proofs` writes it), then steps 0 to 3; about 10 CPU s |
| `lean/ReviewM8T3a/Euclid.lean` | step 0, compiled as a module for steps 2 and 3: `ReviewM8T3a.euclid_gcd`, `euclid a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))` for every `a b`, by `euclid`'s functional induction (the prover's own fact is a `have` inside the proof); `gcdEuclid_eq_gcdSubtract`, the theorem's name as a corollary of the theorem, `gcdEuclid_correct` and `euclid_gcd` |
| `lean/ReviewM8T3a/Pins.lean` | step 1: `#rv3a_pin <theorem> template <name> : <statement>`, the reviewer's instance of the schema; the theorem's type must be the same term after beta reduction and with each `match` auxiliary replaced by its definition (the sum's `spec` is elaborated as a closed term before the theorem exists, so its auxiliary is a private constant of the prover's module, compared by what it is), and its `achates_template` must name the template. `#rv3a_eqn euclid : …`: Lean's equation for `euclid` is the reviewer's. `#rv3a_own euclid`: the walk of everything `euclid` is built from finds no constant of a `ProofRegression` module but `euclid`'s own auxiliaries, none named under `tricky`, and only the three standard axioms |
| `tools/Oracle3a.java` | step 2: runs `gcdEuclid`, `RecursionGcd.gcd`, `gcdSubtract` and `AlgoWrapSum.sum` (compiled by javac from `tests/fixtures/java/tricky/`) on 220 gcd pairs (14 edge values squared, 24 seeded) and 26 arrays (14 edge, 12 seeded), and prints one Lean example per result: the theorem at the input, its `pre` by `decide`, then its own spec's value equal to the JVM's by `decide` (for `gcdSubtract`, through the equivalence and `euclid_gcd`; pairs that take over a million subtraction rounds are left out). 583 examples, all must build. `control`: three lines that must not build (step 3) |

## Controls

Step 3 builds, each alone, the oracle's line at (12, 18) with the JVM's result plus one, its line at (4, -6), where Java's `%`
keeps the dividend's sign and `gcdEuclid` returns -2, and its `gcdSubtract` line at (12, 18) with the JVM's result plus one: the first
and third must fail on the value, the second on `pre` (and on the value: the spec gives 2). So step 2 can fail on each route, and the
gcd's `pre` is not wider than its spec is right.

## What the set caught when planted (copies of `lean/` under `build/`)

Round 1 (2026-10-26, the proofs `sorry` where the plant made them false; the command accepted that then):

| Plant | Step that failed |
|---|---|
| GcdIter's `pre` made `0 < a.toInt ∧ 0 < b.toInt` (proof `sorry`) | 1, and 2 at every pair with a 0 |
| GcdRec's `spec` through a `def gcdSpec` of the prover's file (same proof) | 1 (2 passes: the value is the same) |
| GcdIter's `spec` made 1 at (0, 0) (proofs `sorry`) | 1, and 2 at (0, 0) |
| WrapSum's sum reduced `% 2^31` before `BitVec.ofInt` (proof `sorry`) | 1, and 2 at every negative or wrapping sum |
| GcdSubtract's `fn` made `gcdBinary` (proof `sorry`) | 1 and 2 |

Round 2 (2026-10-26). The command now refuses a proof that uses `sorry` (its closed rule checks the proof term too), so a planted
statement reaches the set only with a real proof: each plant below is a true statement the command accepts, with its proof adjusted.

| Plant | Steps that failed |
|---|---|
| `euclid` an alias of the model: `def euclid a b := tricky.AlgoGcdIter.gcdEuclid a b` (proof through `gcdEuclid_correct`; the module rule admits it, 3.4 leaves it to the reviewer) | 0 (no functional induction), 1 (`#rv3a_eqn`, `#rv3a_own`: built from `tricky.AlgoGcdIter.gcdEuclid`) |
| `euclid` calls the model at its base case: `if b = 0#32 then tricky.AlgoGcdIter.gcdEuclid a b else …` | 0, 1 (`#rv3a_eqn`, `#rv3a_own`) |
| `euclid` the spec in disguise: `.ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))`, no Euclid | 0, 1 (`#rv3a_eqn`) |
| `GcdSubtract`'s `pre` narrowed to `1 < a.toInt ∧ 0 < b.toInt` | 0 (the name's corollary no longer follows), 1 |
| `WrapSum`'s `spec` gives `1#32` for `none` (outside `pre`; the proof is unchanged) | 1 (the unfolded matcher differs) |
| `WrapSum`'s `match` arms in the other order, same meaning | none: the pin compares what the `match` is, as intended |
