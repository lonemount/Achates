import ReviewM8T3c.Cmd
import ProofRegression.AlgoPreconditionDotPrefix
import ProofRegression.AlgoBinSearchSearch
import ProofRegression.AlgoNestedLoopsTriSum

/-!
Reviewer's statement pins for M8-T3c. Each `#review_stmt` elaborates the reviewer's own instance of the schema of
`docs/promise/proof-templates.md` (3.1 `exnFree`, 3.2 `loopInv` as amended at M8-T5b: `$post $args* r`), written from the
schema text with the holes filled and applied, and requires the theorem's type to be that term's beta-reduct (the command
reduces an applied hole term) up to bound-variable names (`Expr.eqv`), with the template's name in the theorem's
`achates_template` attribute. `#review_witness` requires a witness declaration tagged with the theorem whose
type is exactly the theorem's `pre` at the reviewer's input. `#review_closure` lists the constants a statement reaches
through the definitions of the three proof modules, and requires exactly the reviewer's list, each a definition (no
`opaque`, no axiom), and every other constant reached from `Init`, `AchatesExec` or the model's module.
-/

set_option linter.unusedVariables false

open ProofRegression

-- 3.1 exnFree: `theorem $thm $binders* (hpre : $pre $args*) : ∃ r, $model $args* = _root_.JResult.ok r`.
#review_stmt AlgoPreconditionDotPrefix.dotPrefix_exnFree "exnFree" :
  ∀ (a : JArrayRef JInt) (b : JArrayRef JInt) (hpre : AlgoPreconditionDotPrefix.dotPrefixPre a b),
    ∃ r, _root_.tricky.AlgoPrecondition.dotPrefix a b = _root_.JResult.ok r
#review_stmt AlgoBinSearchSearch.search_exnFree "exnFree" :
  ∀ (a : JArrayRef JInt) (key : JInt) (hpre : AlgoBinSearchSearch.nonNullPre a key),
    ∃ r, _root_.tricky.AlgoBinSearch.search a key = _root_.JResult.ok r

-- 3.2 loopInv: `(∀ $binders*, $pre $args* → ∀ r, $model $args* = _root_.JResult.ok r → $post $args* r) ∧
--               (∃ r, $model $witness* = _root_.JResult.ok r)`, `$post` closed, of type `T₁ → … → Tₙ → R → Prop`
-- (section 2: the command elaborates a hole term against that type, so `r` of a `fun` is `JInt`, not `BitVec 32`).
#review_stmt AlgoBinSearchSearch.search_loopInv "loopInv" :
  (∀ (a : JArrayRef JInt) (key : JInt), AlgoBinSearchSearch.sortedPre a key →
      ∀ r, _root_.tricky.AlgoBinSearch.search a key = _root_.JResult.ok r → (AlgoBinSearchSearch.searchPost) a key r) ∧
    (∃ r, _root_.tricky.AlgoBinSearch.search AlgoBinSearchSearch.witnessA 3#32 = _root_.JResult.ok r)
#review_stmt AlgoNestedLoopsTriSum.triSum_loopInv "loopInv" :
  (∀ (n : JInt), (fun _ => True) n →
      ∀ r, _root_.tricky.AlgoNestedLoops.triSum n = _root_.JResult.ok r →
        ((fun n r => r = BitVec.ofNat 32 (AlgoNestedLoopsTriSum.pairSum n.toInt.toNat)) : JInt → JInt → Prop) n r) ∧
    (∃ r, _root_.tricky.AlgoNestedLoops.triSum 4#32 = _root_.JResult.ok r)

-- 4: a theorem of a fresh name whose type is `$pre $witness*`, by `decide`, tagged with the theorem.
#review_witness AlgoPreconditionDotPrefix.dotPrefix_exnFree :
  AlgoPreconditionDotPrefix.dotPrefixPre AlgoPreconditionDotPrefix.witnessA AlgoPreconditionDotPrefix.witnessB
#review_witness AlgoBinSearchSearch.search_exnFree : AlgoBinSearchSearch.nonNullPre AlgoBinSearchSearch.witnessA 3#32
#review_witness AlgoBinSearchSearch.search_loopInv : AlgoBinSearchSearch.sortedPre AlgoBinSearchSearch.witnessA 3#32
#review_witness AlgoNestedLoopsTriSum.triSum_loopInv : (fun _ => True) 4#32

-- The named witnesses are the literals their docstrings give.
example : AlgoPreconditionDotPrefix.witnessA = some ⟨[1#32, 2#32], by decide⟩ := rfl
example : AlgoPreconditionDotPrefix.witnessB = some ⟨[3#32, 4#32, 5#32], by decide⟩ := rfl
example : AlgoBinSearchSearch.witnessA = some ⟨[1#32, 3#32, 5#32], by decide⟩ := rfl

-- What each statement reaches through the proof modules' definitions.
#review_closure AlgoPreconditionDotPrefix.dotPrefix_exnFree own AlgoPreconditionDotPrefix.dotPrefixPre
  models "ProofRegression.Models.java.tricky.AlgoPrecondition.Funs"
#review_closure AlgoBinSearchSearch.search_exnFree own AlgoBinSearchSearch.nonNullPre
  models "ProofRegression.Models.java.tricky.AlgoBinSearch.Funs"
#review_closure AlgoBinSearchSearch.search_loopInv own AlgoBinSearchSearch.sortedPre AlgoBinSearchSearch.searchPost
  AlgoBinSearchSearch.elemsOf AlgoBinSearchSearch.witnessA
  models "ProofRegression.Models.java.tricky.AlgoBinSearch.Funs"
#review_closure AlgoNestedLoopsTriSum.triSum_loopInv own AlgoNestedLoopsTriSum.pairSum
  models "ProofRegression.Models.java.tricky.AlgoNestedLoops.Funs"

-- The four theorems rest on the standard axioms only.
#review_axioms AlgoPreconditionDotPrefix.dotPrefix_exnFree AlgoBinSearchSearch.search_exnFree AlgoBinSearchSearch.search_loopInv
  AlgoNestedLoopsTriSum.triSum_loopInv
