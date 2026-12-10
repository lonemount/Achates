// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: StaticBodies
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:statics
// method: body()V
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: StaticBodiesDriver#body
// method: hash()I
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: StaticBodiesDriver#hash
// method: trace()I
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: StaticBodiesDriver#trace
// method: detail()V
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: StaticBodiesDriver#detail

package probe;

// Round 2, after F2: the snapshot reads the fields that classes of the fixture declare, down the superclass chain while the class is
// one of the fixture's, and never a JDK class's private state. body: Op.PLUS is an object of Op$1 (a class body; javac and ECJ), below
// Op, below java.lang.Enum: its own field k changes (pass). detail: a field of the fixture's own exception class (pass). hash and trace
// write no field of the fixture: Enum.hashCode fills the JDK's cache Enum.hash, Throwable.getStackTrace fills Throwable.stackTrace;
// a JDK cache is no write of the method (fail).
public final class StaticBodies {
    static final Fault FAULT = new Fault();
    static void body() { Op.PLUS.bump(); }
    static int hash() { return Op.MINUS.hashCode() & 1; }
    static int trace() { return FAULT.getStackTrace().length & 1; }
    static void detail() { FAULT.code++; }
}
enum Op {
    PLUS { int k; @Override void bump() { k++; } },
    MINUS { @Override void bump() { } };
    abstract void bump();
}
final class Fault extends RuntimeException {
    private static final long serialVersionUID = 1L;
    int code;
}
final class StaticBodiesDriver {
    static void body() { StaticBodies.body(); }
    static void hash() { StaticBodies.hash(); }
    static void trace() { StaticBodies.trace(); }
    static void detail() { StaticBodies.detail(); }
}
