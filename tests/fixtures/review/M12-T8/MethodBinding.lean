import AchatesProof
namespace MethodBinding
open Sem Sem.Ir
def doc : Doc := { methods := [.lifted {
  id := "review.Binding#value()I", ret := {ty := .I},
  body := [.ret (some (.const .I "0"))] }] }
def correct (_ : Unit) : JResult JInt := .ok 0
def wrong (_ : Unit) : JResult JInt := .ok 1
theorem wrong.tv : Sem.tv doc "review.Binding#value()I" correct []
    [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
#print axioms wrong.tv
#eval wrong ()
#eval Sem.run doc "review.Binding#value()I" []
end MethodBinding
