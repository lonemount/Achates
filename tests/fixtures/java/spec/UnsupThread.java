// achates-fixture
// source: jvm-spec
// feature: UnsupThread
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// evidence: none
// method: spawn
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL:java.lang.Thread#<init>()V, UNKNOWN_EXTERNAL:java.lang.Thread#start()V
// method: startGiven
// reason: UNSUPPORTED_TYPE:Ljava/lang/Thread;, UNKNOWN_EXTERNAL:java.lang.Thread#start()V

package spec;

// Threads are outside the supported subset (PLAN section 3.2). `spawn` makes a `Thread` and starts it: `new Thread` is a platform
// class that is not one of the predefined exception classes (`UNSUPPORTED_INSN:new`, L31), and its constructor and `start()` are
// platform callees that are no row of docs/ir-spec.md 7.2 (`UNKNOWN_EXTERNAL`, each with its id; the constructor's id keeps `<init>`
// and its `V`). `startGiven` starts a thread it is given: the parameter's class is no object class (`UNSUPPORTED_TYPE`) and `start()`
// has no model. Nothing is run on the JVM: the evidence is `none`.
public final class UnsupThread {
    static int spawn(int x) {
        new Thread().start();
        return x;
    }

    static int startGiven(Thread t) {
        t.start();
        return 0;
    }
}
