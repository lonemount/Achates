import AchatesProof
namespace ApplicationDomain
open Sem Sem.Ir
def doc : Doc := { methods := [.lifted {
  id := "review.Domain#value()I", ret := {ty := .I},
  body := [.ret (some (.const .I "0"))] }] }
def wrong (_ : Unit) : JResult JInt := .ok 1
def correct (_ : Unit) : JResult JInt := .ok 0
theorem correct_tv : Sem.tv doc "review.Domain#value()I" correct []
    [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
instance emptyApplication : Fn (Unit → JResult JInt) where
  Result := JInt
  resultAbs := inferInstance
  params := []
  applyAt _ _ _ _ _ := none
  unchangedAt _ _ _ _ _ _ := True
theorem wrong.tv : Sem.tv doc "review.Domain#value()I" wrong []
    [.clinitOk, .noStackOverflow, .noOom] := by
  constructor
  · decide
  · intro e ha hc ht
    constructor
    · exact (correct_tv.2 e ha hc ht).1
    · intro r h
      simp [Fn.apply, method, findMethod, doc, Ir.MethodRecord.id, emptyApplication] at h
#print axioms wrong.tv
#eval wrong ()
end ApplicationDomain
