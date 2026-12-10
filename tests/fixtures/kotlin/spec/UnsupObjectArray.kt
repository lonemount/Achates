// achates-fixture
// source: jvm-spec
// feature: UnsupObjectArray
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none

package spec

// Twin of the Java file: arrayOfNulls<T>(n) is anewarray, an array of null references.
fun lenObjects(n: Int): Int = arrayOfNulls<Any>(n).size
fun lenStrings(n: Int): Int = arrayOfNulls<String>(n).size
fun lenObjectsConst(): Int = arrayOfNulls<Any>(3).size
