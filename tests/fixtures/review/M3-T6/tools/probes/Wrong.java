// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Wrong
// compilers: javac
// milestone: M3
// verdict: REJECT
// evidence: none
// covers: rule:params-borrowed
// method: plain(II)I
// reason: FLOAT
// method: wrongCode(II)I
// reason: FLOAT
// method: partial(II)I
// reason: EXCEPTION_HANDLER
// method: missing(D)D
// reason: FLOAT:D, FLOAT:dload
// method: invented(D)D
// reason: FLOAT:D, FLOAT:dload, FLOAT:dreturn, FLOAT:dadd
// method: detailOnBare(II)I
// reason: EXCEPTION_HANDLER:x
// method: wrongDetail(II)I
// reason: EXCEPTION_HANDLER, UNKNOWN_EXTERNAL:java.lang.Math#max(II)I

package probe;

// Every part contradicts the manifest in one way (docs/fixture-format.md 3.2): REJECT where the checker accepts (plain), a code the
// manifest does not have (wrongCode), a manifest code the header leaves out (partial), a detail left out (missing), a detail the
// manifest does not have (invented), a detail on a code the manifest has bare (detailOnBare), the wrong detail (wrongDetail).
// achates evidence must report each, write no result for the fixture and exit 1. Since M3-T1c the lifter translates `astore`, so a
// try/catch alone gives EXCEPTION_HANDLER and nothing else: partial is also synchronized (MONITOR is the code the header leaves out)
// and wrongDetail calls Integer.sum (UNKNOWN_EXTERNAL:java.lang.Integer#sum(II)I is the detail the header gets wrong; it called Math.abs, which E2 links from M5-T2c).
public final class Wrong {
    static int plain(int a, int b) { return a + b; }
    static int wrongCode(int a, int b) { try { return a / b; } catch (ArithmeticException e) { return 0; } }
    static synchronized int partial(int a, int b) { try { return a / b; } catch (ArithmeticException e) { return 0; } }
    static double missing(double a) { return a; }
    static double invented(double a) { return a; }
    static int detailOnBare(int a, int b) { try { return a / b; } catch (ArithmeticException e) { return 0; } }
    static int wrongDetail(int a, int b) { try { return Integer.sum(a, a) / b; } catch (ArithmeticException e) { return 0; } }
}
