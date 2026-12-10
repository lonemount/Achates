// achates-fixture
// source: ownership-rule
// feature: OwnClinitCallsUnmodeled
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership

// Twin of the Java file's first class: `<clinit>` calls `Integer.reverse`, a JDK method that no model lists, and a call is outside
// L38.3's closed list. The Java file's second class (a table made by a static method of its own class) has no twin here: a Kotlin file
// has one facade class, and an `object` would be refused for its `new` and not for the call.
private val T = intArrayOf(Integer.reverse(1), 2)

fun read(x: Int): Int = T[0] + x
