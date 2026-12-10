import Lean
import AchatesExec.Java.Prim

namespace Java

def plusE (a b : JInt) : JInt := a + b

syntax "dbl2! " term : term

def anchorE (a : JInt) : JInt := a

elab_rules : term
  | `(dbl2! $a) => do Lean.Elab.Term.elabTerm (← `(Java.plusE $a $a)) none

/-- Reaches `plusE` through the elaborator only. -/
def twiceE (a : JInt) : JInt := dbl2! a

end Java
