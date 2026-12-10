// achates-fixture
// source: promoted:review-M1-T1a
// feature: Bools
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): the boolean boundary of L7. A store to a Z parameter's slot targets
// its int copy; an unused Z parameter is still copied; a Z return with no parameter goes through
// toBool. `expected/Bools.ir.json` is the IR of sections 6 and 7 for javac's bytecode.
public class Bools {
    public static boolean flip(boolean p) { p ^= true; return p; }
    public static boolean mix(boolean p, boolean q) { boolean r = p ^ q; r |= p; return r & q; }
    public static int unused(boolean p, int a) { return a; }
    public static boolean constTrue() { return true; }
}
