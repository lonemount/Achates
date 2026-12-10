// achates-fixture
// source: jvm-spec
// feature: UnsupMap
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: none
// method: sizeOf
// reason: UNSUPPORTED_TYPE:Ljava/util/Map;, UNKNOWN_EXTERNAL:java.util.Map#size()I
// method: putOne
// reason: UNSUPPORTED_TYPE:Ljava/util/Map;, UNKNOWN_EXTERNAL
// method: local
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL

package spec

// Twin of the Java file: `Map<Int, Int>` and `MutableMap<Int, Int>` are `java.util.Map` in the class file; `HashMap` is the JDK's
// `java.util.HashMap`.
fun sizeOf(m: Map<Int, Int>): Int = m.size

fun putOne(m: MutableMap<Int, Int>, k: Int, v: Int) {
    m.put(k, v)
}

fun local(x: Int): Int {
    val m = HashMap<Int, Int>()
    m.put(x, x)
    return m.size
}
