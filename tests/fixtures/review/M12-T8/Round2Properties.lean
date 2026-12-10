import AchatesProof
namespace Round2Properties
open Sem Sem.Ir
-- The added totality conjunct rules out F2 on every eligible entry.
example [Fn F] (doc : Doc) (id : String) (fn : F) (writes : List Nat)
    (words : List Word) (e : Entry) (ha : A doc id words e)
    (hc : ctorEntry doc id e) (ht : Heap.typed doc e.heap)
    (hp : argsTyped doc id e) (hn : Fn.apply fn doc id e = none) :
    ¬ tv doc id fn writes words := by
  intro h
  obtain ⟨r, hr⟩ := (h.2 e ha hc ht hp).2.1
  rw [hn] at hr
  contradiction
-- Missing even a True-reading word now fails before the entry quantifier.
def doc : Doc := {methods := [.lifted {
  id := "review.Words#value()I", ret := {ty := .I},
  body := [.ret (some (.const .I "0"))]}]}
def zero : JResult JInt := .ok 0
example : ¬ tv doc "review.Words#value()I" zero [] [] := by
  intro h
  have bad := h.1
  change false = true at bad
  contradiction
end Round2Properties
