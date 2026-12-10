// achates-fixture
// source: ownership-rule
// feature: OwnClinitWritesCounter
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership

// Twin of the Java file: `<clinit>` increments a `private var` of the facade class (`count++` inside the array literal), a static field
// that is not final, and L38.3 allows only D's own static final fields. The reader reads the table only.
private var count: Int = 0

private val T = intArrayOf(count++, 2)

fun read(i: Int): Int = T[i]
