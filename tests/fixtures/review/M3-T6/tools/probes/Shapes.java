// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Shapes
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: Shapes#drive
// covers: rule:params-borrowed
// method: f([[I)V
// method: f([[II)V
// method: sync([[I)V
// method: thrower([[I)V
// method: hidden([[I)V
// method: noop()V
// method: len(Ljava/lang/String;[[I)I
// method: flag([[I)Z
// method: real([[I)D
// method: Shapes$Inner#f([[I)V

package probe;

public final class Shapes {
    static void f(int[][] m) { m[0] = m[1]; }
    static void f(int[][] m, int i) { m[i] = m[1]; }
    static synchronized void sync(int[][] m) { m[0] = m[1]; }
    static void thrower(int[][] m) throws Exception { m[0] = m[1]; if (m.length == 0) throw new Exception(); }
    private static void hidden(int[][] m) { m[0] = m[1]; }
    static void callHidden(int[][] m) { hidden(m); }
    static void noop() { }
    static int len(String s, int[][] m) { m[0] = m[1]; return s.length(); }
    static boolean flag(int[][] m) { m[0] = m[1]; return m.length > 1; }
    static double real(int[][] m) { m[0] = m[1]; return 0.5; }
    static final class Inner { static void f(int[][] m) { m[0] = m[1]; } }
    static void drive() throws Exception {
        f(new int[2][1]); f(new int[2][1], 0); sync(new int[2][1]); thrower(new int[2][1]); callHidden(new int[2][1]); noop();
        if (len("abc", new int[2][1]) != 3) throw new AssertionError();
        if (!flag(new int[2][1])) throw new AssertionError();
        if (real(new int[2][1]) != 0.5) throw new AssertionError();
        Inner.f(new int[2][1]);
    }
}
