// achates-fixture
// source: jvm-spec
// feature: UnsupThread
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// evidence: none
// method: spawn
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL:java.lang.Thread#<init>()V, UNKNOWN_EXTERNAL:java.lang.Thread#start()V
// method: startGiven
// reason: UNSUPPORTED_TYPE:Ljava/lang/Thread;, UNKNOWN_EXTERNAL:java.lang.Thread#start()V

package spec

// Twin of the Java file: `Thread()` is `new` of a platform class that is not a predefined exception class (`UNSUPPORTED_INSN:new`),
// its constructor and `start()` have no model, and a `Thread` parameter is no object class (`UNSUPPORTED_TYPE`).
fun spawn(x: Int): Int {
    Thread().start()
    return x
}

fun startGiven(t: Thread): Int {
    t.start()
    return 0
}
