package fold

sealed class Sh
class Pt(val v: Int) : Sh()
class Pr(val l: Int, val r: Int) : Sh()
class Em : Sh()

fun armLocal(k: Int): Int { if (k > 0) { val a: Sh = Pt(k); if (a is Pt) return a.v }; if (k < 0) { val b: Sh = Pr(k, -k); if (b is Pr) return b.l + b.r }; return 0 }
fun oneLocal(k: Int): Int { val a: Sh = Pt(k); if (a is Pt) return a.v; return 0 }
fun oneLocalNarrow(k: Int): Int { val a: Sh = Pt(k); if (a is Pt) { val p: Pt = a; return p.v }; return 0 }
