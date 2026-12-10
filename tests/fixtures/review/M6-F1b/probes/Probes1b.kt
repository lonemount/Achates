package tricky

// F1's repair (docs/naming.md, "Objects, calls and exceptions (M4)", "Calls" case 2, and "The numbers of the temporaries"):
// a used narrow result of a JDK row is bound once to a fresh `bN`, then converted into its local. Each function puts the
// fresh name next to something it must not take: a variable already spelled `b1` or `b2`, a document call with a `Boolean`
// result (the same counter), a loop (numbered where it stands), two calls in one expression, a dropped result.

fun isPos(x: Int): Boolean = x > 0

fun clashParam(b1: Int, x: Byte): Int {
    val u = x.toUByte()
    return u.toInt() + b1
}

fun clashLocal(x: Int): Int {
    val b1 = x * 2
    val u = x.toUByte()
    return b1 + u.toInt()
}

fun clashTwo(b1: Int, b2: Int, x: Int): Int = x.toUShort().toInt() + b1 - b2

fun mixZ(x: Int): Int {
    val p = isPos(x)
    val u = x.toUByte()
    return if (p) u.toInt() else 0
}

fun loopThenAfter(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s += i.toUByte().toInt()
        i++
    }
    return s + n.toUShort().toInt()
}

fun twoInOne(x: Int, y: Int): Int = x.toUByte().toInt() + y.toUShort().toInt()

fun dropped(x: Int): Int {
    x.toUByte()
    return x
}
