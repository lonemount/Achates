import AchatesExec.Java.Prim

namespace Java

/-- A strict-implicit binder written right after the name, with no space: Lean reads `def plusB ⦃α : Type⦄ ...`. -/
def plusB⦃α : Type⦄ (a : JInt) (f : α → JInt) (x : α) : JInt := a - f x

/-- Names `plusB`. -/
def viaB (a : JInt) : JInt := plusB a id a

end Java
