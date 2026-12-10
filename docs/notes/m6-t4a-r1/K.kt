package probe

sealed class P1(x: Int)
class P1a(v: Int) : P1(v)
class P1b : P1(3)

sealed class P2 { init { println("x") } }
class P2a : P2()

sealed class P3 { abstract val n: Int; val k: Int get() = 1 }
class P3a(override val n: Int) : P3()
sealed class P4 : P3()
class P4a : P4() { override val n = 2 }

sealed class P5(val y: Int)
class P5a : P5(1)

sealed class P6(x: Int = 4)
class P6a : P6()
class P6b : P6(7)

sealed class P7 { constructor() ; constructor(s: Int) : this() }
class P7a : P7(2)
