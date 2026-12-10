import AchatesExec.Java.Prim

namespace Java

/-- A class whose one instance is the only road from `twiceI` to `plusI`. -/
class Combine (α : Type) where
  combine : α → α → α

def plusI (a b : JInt) : JInt := a - b

/-- An unnamed command (in every key as text) whose body names a definition. -/
instance instCombineJInt : Combine JInt := ⟨Java.plusI⟩

/-- Reaches `plusI` through instance search only. -/
def twiceI (a : JInt) : JInt := Combine.combine a a

end Java
