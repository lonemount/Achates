// achates-fixture
// source: jvm-spec
// feature: NamesDropDivision
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A division whose quotient or remainder is never used. The JVM still divides, so a zero divisor throws
// (JVMS 6.5, `idiv`, `ldiv`, `irem`, `lrem`); the model must keep the step and its check (`docs/naming.md`, "The shape of a
// method": a division is a step of its own). Java cannot write `a / b;` as a statement, so the result goes to a local that is
// never read. The stack form (`idiv` then `pop`) is in `NamesDropDivisionPop.asm`. No branch, no call.
public final class NamesDropDivision {
    static int dropLocal(int a, int b) {
        int unused = a / b;
        return a;
    }
    static long dropLocalLong(long a, long b) {
        long unused = a / b;
        return a;
    }
    static int dropRem(int a, int b) {
        int unused = a % b;
        return b;
    }
    static long dropRemLong(long a, long b) {
        long unused = a % b;
        return b;
    }
    static int dropTwice(int a, int b, int c) {
        int x = a / b;
        int y = a % c;
        return a;
    }
    static int dropThenUse(int a, int b) {
        int x = a / b;
        return a / b;
    }
    static int dropByConstant(int a) {
        int x = a / 0;
        return a;
    }
    static int dropDivisionInExpression(int a, int b) {
        int x = (a / b) * 0;
        return a + x;
    }
}
