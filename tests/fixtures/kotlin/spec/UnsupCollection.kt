// achates-fixture
// source: jvm-spec
// feature: UnsupCollection
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: none
// method: sizeOfList
// reason: UNSUPPORTED_TYPE:Ljava/util/List;, UNKNOWN_EXTERNAL:java.util.List#size()I
// method: sizeOfArrayList
// reason: UNSUPPORTED_TYPE:Ljava/util/ArrayList;, UNKNOWN_EXTERNAL:java.util.ArrayList#size()I
// method: ignoreList
// reason: UNSUPPORTED_TYPE:Ljava/util/List;
// method: noList
// reason: UNSUPPORTED_TYPE:Ljava/util/List;

package spec

// Twin of the Java file: `List<Int>` and `ArrayList<Int>` are the JDK's `java.util.List` and `java.util.ArrayList` in the class
// file, so a parameter or a result of one is `UNSUPPORTED_TYPE` and a call of one of its methods has no model.
fun sizeOfList(l: List<Int>): Int = l.size

fun sizeOfArrayList(l: ArrayList<Int>): Int = l.size

fun ignoreList(l: List<Int>, x: Int): Int = x

fun noList(x: Int): List<Int>? = null
