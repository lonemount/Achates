// achates-fixture
// source: jvm-spec
// feature: SwitchDefaultOnly
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file. A `when` with only `else` is not a switch for kotlinc: it writes the branch and no `lookupswitch`
// (javac keeps one with no pairs, so the Java file waits for the comparison and switch work and this one does not). Whether
// kotlinc still evaluates the subject (`divSelector`: `a / b` for a zero `b`) is what the file records. Layout: a branch
// alone on its line would leave a `nop` (`tests/fixtures/CATALOG.md`, "Notes on the M2-F2 files"), so each `when` is on one
// line.
fun onlyDefault(x: Int): Int = when (x) { else -> 7 }
fun defaultBreak(x: Int): Int {
    var r = x
    when (x) { else -> r = r + 1 }
    return r * 2
}
fun divSelector(a: Int, b: Int): Int = when (a / b) { else -> 1 }
fun selectorSideEffect(x: Int): Int {
    var i = x
    when (i++) { else -> i += 10 }
    return i
}
