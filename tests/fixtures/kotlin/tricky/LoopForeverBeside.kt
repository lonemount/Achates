// achates-fixture
// source: tricky-source
// feature: LoopForeverBeside
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-forever-beside
// method: answer()I
// method: sumSquares()I
// method: bigConstant()J

package tricky

// Twin of the Java file. Functions with no parameter, three that answer and two that never do, in one file. A function with no
// parameter is a constant to a functional language, so the model of one that loops forever must wait for its call, or the
// executable would not start (see the Java file). `spinEmpty` and `spinCount` are not selected: their outcome is `diverges`,
// which no run confirms (docs/promise/soundness.md section 3.4), and a timeout is never a pass.
fun answer(): Int = 42
fun sumSquares(): Int {
    var s = 0
    for (i in 1..10) s += i * i
    return s
}
fun bigConstant(): Long {
    val k = 1L shl 40
    return k + 7L
}
fun spinEmpty() {
    while (true) { }
}
fun spinCount(): Int {
    var i = 0
    while (true) {
        i += 3
    }
}
