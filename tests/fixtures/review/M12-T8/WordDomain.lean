import AchatesProof
namespace WordDomain
open Sem Sem.Ir
-- Removing the three always-listed run words leaves this proposition unchanged.
-- An initializer failure or resource failure is consequently invisible to Tv.
theorem removeRunWords {F : Type} [Fn F] (doc : Doc) (id : String)
    (fn : F) (writes : List Nat) :
    Sem.tv doc id fn writes [.clinitOk, .noStackOverflow, .noOom] ↔
    Sem.tv doc id fn writes [] := by
  simp only [Sem.tv, sigOk]
  cases method doc id <;>
    simp [sigOkMethod, wordOk, A, Sem.read]
#print axioms removeRunWords
end WordDomain
