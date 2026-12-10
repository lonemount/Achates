// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: StaticEnum
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:statics
// method: bump()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticEnumDriver#run

package probe;

// F2: a file with an enum. Color's constants and $VALUES are statics of a class of the fixture, and the constants are objects of a
// class of the fixture: 6.2 snapshots them by field. bump() changes n during its activation, so the evidence passes.
public final class StaticEnum {
    static int n;
    static void bump() { n++; }
}
enum Color { RED, GREEN }
final class StaticEnumDriver {
    static void run() { StaticEnum.bump(); }
}
