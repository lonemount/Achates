// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: StaticOrder
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:statics
// method: two()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticOrderDriver#two
// method: three()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticOrderDriver#three

package probe;

// Two classes whose <clinit>s read each other: the state after initialisation depends on which is initialised first.
// 6.2: the primary class first (StaticOrder), then the others by binary name (probe.A, probe.B, probe.StaticOrderDriver).
// StaticOrder's <clinit> touches B first: B starts, touches A, A reads B.x (0) and sets A.y = 1, B sets B.x = A.y + 1 = 2.
// So the starting state is A.y = 1, B.x = 2. two() writes B.x = 2: no change under the format's order (a change if A were
// initialised first: A.y = 2, B.x = 1). three() writes B.x = 1: a change under the format's order (none if A were first).
public final class StaticOrder {
    static final int START = B.x;
    static void two() { B.x = 2; }
    static void three() { B.x = 1; }
}
final class A {
    static int y = B.x + 1;
}
final class B {
    static int x = A.y + 1;
}
final class StaticOrderDriver {
    static void two() { StaticOrder.two(); }
    static void three() { StaticOrder.three(); }
}
