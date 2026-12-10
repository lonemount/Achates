# Review fixtures: M8-T3c

Four theorems of the proof regression suite, branch `M8-T3c` (round 1 on `712cbf56b`, round 2 on `2b08a6441`), about the models of three fixtures of
`tests/fixtures/java/tricky/`: `dotPrefix_exnFree` (`exnFree`, `AlgoPrecondition.dotPrefix`), `search_exnFree` (`exnFree`,
`AlgoBinSearch.search`), `search_loopInv` (`loopInv`, the same method) and `triSum_loopInv` (`loopInv`,
`AlgoNestedLoops.triSum`), in `lean/ProofRegression/{AlgoPreconditionDotPrefix,AlgoBinSearchSearch,AlgoNestedLoopsTriSum}.lean`.
The templates are the draft of `docs/promise/proof-templates.md` (sections 2, 3.1, 3.2, 4; v6 as amended at M8-T5b:
`loopInv`'s `$post` is a closed term of type `T₁ → … → Tₙ → R → Prop`, applied in the schema to `$args* r`); the target
sentences are `tests/fixtures/proof-targets.md`'s lines for the three fixtures.

**Property.** Each statement is its template's schema with the holes filled, and nothing else. It says what its name and its
target's sentence say: an `exnFree`'s `pre` leaves out no input on which the model returns (it is the weakest precondition), a
`loopInv`'s `post` fixes the result as the sentence does (a binary search's index holding `key` or its insertion point; the
wrapped pair sum), and on the JVM's runs of the Java methods each `pre` and `post` agrees with what the method does.

`run.sh [<repo root>]` builds `AchatesProof` (a no-op after the gate's Lake step), compiles the three proof modules and the nine
model modules they import from source into a scratch olean directory first on `LEAN_PATH` (plain `lean`, so the set runs no
Lake build of `ProofRegression` beside the gate's `proofs` step and reads none of its oleans), then the modules below; any
message from a reviewer module fails it. It compiles the three fixtures with `javac`, runs `java/Oracle3c.java`, requires its
output to be `expected/Oracle.lean` byte for byte, and compiles that. About 8 s wall and 10 CPU s; no wall-clock limit (not a
timed set). `REVIEW_M8T3C_SRC=<dir>` reads the three proof modules from `<dir>` (a planted copy).

| File | What it checks |
|---|---|
| `lean/ReviewM8T3c/Cmd.lean` | the commands: `#review_stmt` (the theorem's type is the beta-reduct of the reviewer's term up to bound names, `Expr.eqv`, with the template's name in `achates_template`; the command puts each checked hole term into the schema as an assigned metavariable, and instantiating it reduces an applied hole), `#review_witness` (a witness tagged with the theorem states exactly `pre` at the reviewer's input, reduced the same way), `#review_closure` (the proof modules' constants a statement reaches, through their values, are exactly the reviewer's list, each a definition; every other constant is from `Init`, `AchatesExec` or the model's module, none an axiom or `opaque`), `#review_axioms` (standard axioms only) |
| `lean/ReviewM8T3c/Stmt.lean` | the four statements against the reviewer's instances of the schemas, written from the template text with each hole applied as the schema applies it (`$pre $args*`, `$post $args* r`), a `fun` hole ascribed the type section 2 gives it; the four witnesses; the named witness arrays are the literals their docstrings give; the four closures; the four theorems' axioms |
| `lean/ReviewM8T3c/Meaning.lean` | the reviewer's theorems: `dotPrefixPre` is "`a` not `null`, and every index of `a` an index of a non-`null` `b`" (`dotPrefixPre_iff`); outside it the model throws (`dotPrefix_throws_outside`), so `dotPrefix_ok_iff`: the model returns exactly on `dotPrefixPre`; `search_ok_iff`, the same for `nonNullPre`; `sortedPre` is every pair in `int`'s signed order (`sortedPre_iff`); `searchPost` admits at most one negative answer, and none when `key` is in the array (`searchPost_neg_unique`, `searchPost_found`); `search_total_correct` from the two `search` theorems |
| `lean/ReviewM8T3c/Read.lean` | what the oracle module needs and nothing that depends on how `searchPost` is written: a `Decidable` instance for `∀ j v, l[j]? = some v → P j v`, so `decide` judges `searchPost` by its own connectives; `pairSum`'s closed form, `24 * pairSum m = m (m - 1) (m - 2) (3m - 1)` (`pairSum_closed`, by `grind`), the reviewer's reading of the sum of `i * j` over `j < i < m` |
| `java/Oracle3c.java` | a driver (no fixture marker): the JVM's runs of `dotPrefix` (55 pairs of arrays, `null`, empty, `MIN_VALUE`/`MAX_VALUE` elements, one array passed twice), `search` (8 sorted arrays with negatives, duplicates and both extremes, 6 unsorted ones and `null`, every element as a key and its neighbours, `MIN_VALUE`, `MAX_VALUE`, 0) and `triSum` (21 values of `n`: `MIN_VALUE` and negatives, the sum past 2^31 at 430 and past 2^32 at 432, up to 20000); it first checks on the JVM that each method meets the target's sentence, then writes the Lean module |
| `expected/Oracle.lean` | the driver's output: `dotPrefixPre` holds exactly where the JVM's `dotPrefix` returns; `nonNullPre` exactly where `search` returns, `sortedPre` exactly on the JVM's sorted arrays; on each sorted array and key, `searchPost` holds of a candidate answer exactly when the sentence calls it right (729 candidates: the JVM's answer `r`, `r - 1`, `r + 1`, `-r - 1`, 0, -1, the length, `-(length + 1)`, `-(length + 2)`, `MIN_VALUE`, `MAX_VALUE`; 83 right); `triSum_loopInv`'s `post`, `fun n r => …` at the type section 2 gives, holds at `n` and the JVM's `triSum(n)`. Each by `decide +kernel` |

**What it caught, planted in a copy of the proof modules (each copy builds; the set fails).** Round 1 (on `712cbf56b`); round 2
re-planted P1 to P7 on the closed `post`s (P1 `fun _ _ _ => True`, P6 `fun n r => ofNat … = r`), each caught by the same files.
P1 `search_loopInv`'s `post` weakened to `fun _ => True`: Stmt, Meaning. P2 `dotPrefixPre` requiring `a` non-empty when `b` is not `null`: Meaning
(`dotPrefixPre_iff`, `dotPrefix_ok_iff`), the oracle (`dotPrefix({}, {})` returns). P3 `searchPost` without `p ≤ a.length`:
Meaning (`searchPost_neg_unique`), the oracle (`-(length + 2)` called right). P4 `searchPost` without "every element from `p`
greater": Meaning, the oracle. P5 `nonNullPre` requiring `key ≠ 0`: Meaning (`search_ok_iff`), the oracle. P6 `triSum`'s `post`
written `ofNat … = r` (same meaning, another statement): Stmt. P7 `sortedPre` through a helper `sle` of the proof module: Stmt
(`#review_closure`). Round 2: P8 `search_loopInv`'s `post` closed but blind to its inputs, `fun _ _ r => ∃ a key, searchPost
a key r` (proved from the original): Stmt, Meaning. P9 `triSum_loopInv`'s `post` blind to `n`, `fun _ r => ∃ m : JInt, r =
BitVec.ofNat 32 (pairSum m.toInt.toNat)`: Stmt. Round 1's form `post := (searchPost a key)` does not build (the command:
`hole closed/typed rule: Unknown identifier a`). Control: the eta-expanded `fun a key r => searchPost a key r` is the same
statement, and the set passes on it.

No finding: on the branch every check passes (rounds 1 and 2).
