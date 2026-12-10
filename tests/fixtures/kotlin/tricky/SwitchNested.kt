// achates-fixture
// source: tricky-source
// feature: SwitchNested
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-nested
// method: nestedReturn
// bound: a in -1..3, b in -1..3
// method: nestedAssign
// bound: a in -1..3, b in -1..3
// method: denseInSparse
// bound: a in -3..3, b in -1..3

package tricky

// Twin of the Java file. A `when` inside a branch of another `when`; the code after the inner `when` runs. `denseInSparse` has
// a `lookupswitch` outside and a `tableswitch` inside. No fall-through in a `when`: `nestedAssign` writes out what the Java
// file reaches by falling from `case 0` into `case 1`.
fun nestedReturn(a: Int, b: Int): Int {
    when (a) {
        0 -> when (b) {
            0 -> return 1
            1 -> return 2
            else -> return 3
        }
        1 -> return 4
        else -> {}
    }
    return 5
}
fun nestedAssign(a: Int, b: Int): Int {
    var r = 0
    when (a) {
        1 -> {
            when (b) {
                1 -> r = 11
                2 -> r = 12
                else -> r = 10
            }
            r += 100
        }
        2 -> {
            when (b) {
                0 -> {
                    r = 20
                    r += 21
                }
                1 -> r += 21
            }
            r += 200
        }
        else -> r = -1
    }
    return r
}
fun denseInSparse(a: Int, b: Int): Int {
    var r = 0
    when (a shl 20) {
        1048576 -> {
            when (b) {
                0 -> r = 1
                1 -> r = 2
                2 -> r = 4
                3 -> r = 8
            }
        }
        -2097152 -> r = 77
        3145728 -> r = b
    }
    return r
}
