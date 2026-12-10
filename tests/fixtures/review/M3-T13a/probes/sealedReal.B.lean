import AchatesExec.Java.Prim

namespace Java

/-- `sealed def` declares `plusS.real`, `plusS.holder` and `plusS.csimp` beside `plusS` (`AchatesExec/Java/Sealed.lean`). -/
sealed def plusS (a b : JInt) : JInt := a - b

/-- Names the macro-made `plusS.real`, whose last component is no definition's. -/
def viaReal (a b : JInt) : JInt := Java.plusS.real a b

end Java
