import Tv

/-! M12-T7a review, F1's evidence on the planted package (run.sh prints these lines; it judges none of them).
`Ir.doc` is the document the lifter wrote for `src/real`: `a.Abs` is `abstract` and has no record below it. -/
open Sem

/-- The entry that stands for `get(new D(5, 7))`: an object of the subclass `a.D`, which has no record. -/
def eD : Entry :=
  { args := [.ref (some 0)]
    heap := { next := 1, objs := [(0, .obj "a.D" [(("a.Abs", "x"), .int 5#32), (("a.D", "y"), .int 7#32)])] } }

/-- An object whose dynamic class is the abstract class itself: no JVM execution has one (JVMS 6.5 new, InstantiationError). -/
def eAbs : Entry :=
  { args := [.ref (some 0)]
    heap := { next := 1, objs := [(0, .obj "a.Abs" [(("a.Abs", "x"), .int 5#32)])] } }

def id' : String := "a.M#get(La/Abs;)I"

#eval IO.println s!"evidence: theorem a.M.get.tv builds for kind {(findClass Ir.doc "a.Abs").map (·.kind)}"
#eval IO.println s!"evidence: subclass object a.D: accepts = {accepts Ir.doc eD.heap (.cls "a.Abs") (.ref (some 0))}, Fn.apply has a value = {(Fn.apply a.M.get Ir.doc id' eD).isSome}, run = {repr (run Ir.doc id' eD.args eD.heap eD.statics)}"
#eval IO.println s!"evidence: object tagged a.Abs: accepts = {accepts Ir.doc eAbs.heap (.cls "a.Abs") (.ref (some 0))}, Fn.apply has a value = {(Fn.apply a.M.get Ir.doc id' eAbs).isSome}, run = {repr (run Ir.doc id' eAbs.args eAbs.heap eAbs.statics)}"

#print axioms a.M.get.tv
