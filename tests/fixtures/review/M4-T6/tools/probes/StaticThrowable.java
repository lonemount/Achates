// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: StaticThrowable
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:statics
// method: bump()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticThrowableDriver#run

package probe;

// F2: an object of an exception class of the fixture in a static (a class of the fixture, snapshotted by field, 6.2). bump() changes n.
public final class StaticThrowable {
    static int n;
    static final Oops OOPS = new Oops();
    static void bump() { n++; }
}
final class Oops extends RuntimeException { }
final class StaticThrowableDriver {
    static void run() { StaticThrowable.bump(); }
}
