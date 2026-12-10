// achates-fixture
// source: jvm-spec
// feature: UnsupReflection
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// evidence: none
// method: byName
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.Class#forName(Ljava/lang/String;)Ljava/lang/Class;
// method: literalName
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL:java.lang.Class#forName(Ljava/lang/String;)Ljava/lang/Class;
// method: classNameOf
// reason: UNKNOWN_EXTERNAL:java.lang.Object#getClass()Ljava/lang/Class;, UNKNOWN_EXTERNAL:java.lang.Class#getName()Ljava/lang/String;

package spec

// Twin of the Java file: `Class.forName(String)` has no model (not a row of docs/ir-spec.md 7.2); the name is a `String` parameter
// (`UNSUPPORTED_TYPE`) or an `ldc` constant (`UNSUPPORTED_INSN:ldc`). `classNameOf` asks an array for `javaClass.name`, which kotlinc
// writes as `Object.getClass()` and `Class.getName()` (L34 step 3, as in the Java file).
fun byName(name: String): Int {
    Class.forName(name)
    return 1
}

fun literalName(x: Int): Int {
    Class.forName("java.lang.String")
    return x
}

fun classNameOf(a: IntArray): Int {
    a.javaClass.name
    return a.size
}
