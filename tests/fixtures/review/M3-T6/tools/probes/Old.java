// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Old
// compilers: javac
// milestone: M2
// verdict: REJECT
// evidence: none
// covers: rule:params-borrowed
// method: half(D)D
// reason: FLOAT
// method: full(D)D
// reason: FLOAT:D, FLOAT:dload, FLOAT:dreturn
// method: tryCatch(II)I
// reason: EXCEPTION_HANDLER, MONITOR
// method: tryCatch2(II)I
// reason: EXCEPTION_HANDLER, UNKNOWN_EXTERNAL:java.lang.Integer#sum(II)I
// method: syncInt(I)I
// reason: MONITOR

package probe;

// Right.java as a fixture of an earlier milestone (M2): a missing result fails for it (12.1). Every part agrees with the manifest by the rules of docs/fixture-format.md 3.2: a bare code against several details (half), every
// detail listed (full), two bare codes (tryCatch: the handler and the monitor), one bare and one with its detail (tryCatch2: the handler
// and a call of the JDK), a code with no detail (syncInt). Since M3-T1c the lifter translates astore, so a try/catch alone is EXCEPTION_HANDLER
// and nothing else (M3-T4b review: tryCatch is synchronized, tryCatch2 calls Integer.sum, unlisted in E1; Math.abs until M5-T2c's E2 linked it). javac only.
public final class Old {
    static double half(double a) { return a; }
    static double full(double a) { return a; }
    static synchronized int tryCatch(int a, int b) { try { return a / b; } catch (ArithmeticException e) { return 0; } }
    static int tryCatch2(int a, int b) { try { return Integer.sum(a, a) / b; } catch (ArithmeticException e) { return 0; } }
    static synchronized int syncInt(int a) { return a; }
}
