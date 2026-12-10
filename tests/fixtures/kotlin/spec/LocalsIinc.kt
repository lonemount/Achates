// achates-fixture
// source: jvm-spec
// feature: LocalsIinc
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: iinc with deltas 1, -1, 127, -128, and a repeated `i += k`; on a parameter copy and on a local; as a
// statement and inside an expression (post- and pre-increment, which differ in the value they give). A Kotlin parameter cannot
// be assigned, so each function works on a `var` copy `x`.
fun inc1(p: Int): Int { var x = p; x++; return x }
fun dec1(p: Int): Int { var x = p; x--; return x }
fun inc127(p: Int): Int { var x = p; x += 127; return x }
fun decM128(p: Int): Int { var x = p; x -= 128; return x }
fun addM128(p: Int): Int { var x = p; x += -128; return x }
fun sub127(p: Int): Int { var x = p; x -= 127; return x }
fun repeated(p: Int): Int { var x = p; x += 5; x += 5; x += 5; x += 5; return x }
fun upAndDown(p: Int): Int { var x = p; x += 100; x -= 100; x++; x--; return x }
fun onLocal(x: Int): Int {
    var y = x
    y += 3
    y -= 4
    y++
    return y * 2 + x
}
fun postValue(p: Int): Int { var x = p; return x++ }
fun preValue(p: Int): Int { var x = p; return ++x }
fun postThenRead(p: Int): Int { var x = p; val a = x++; return a * 1000 + x }
fun preThenRead(p: Int): Int { var x = p; val a = ++x; return a * 1000 + x }
fun postPre(p: Int): Int {
    var x = p
    val a = x++
    val b = ++x
    return a * 100 + b
}
fun twoCounters(p: Int, q: Int): Int {
    var x = p
    var y = q
    x += 1
    y -= 1
    x += y
    y += x
    return x xor y
}
fun incWithLong(p: Long, q: Int): Long {
    var a = p
    var i = q
    i++
    a += i.toLong()
    i += 2
    return a + i.toLong()
}
