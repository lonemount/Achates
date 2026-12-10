package review.rows;

/**
 * Round 4 of M5-T2c, by class (docs/reviews/M5-T2c.md, round 4; run.sh section 12). One caller for each row of step 1 of ir-spec
 * section 7 that the set's fixtures did not hold, each with a System.arraycopy of its two int[] parameters. By L12 and E2 3 (round 4)
 * a method that step 1 or step 2 refuses is not given the analysis, so the arraycopy does not link and 7.1 adds UNKNOWN_EXTERNAL at
 * it, beside the method's own reasons. Not a fixture: run.sh compiles these with javac and pins the records (expected/rows.txt).
 */
public class R1 {
    static int count;

    /** INVOKEDYNAMIC at the lambda's invokedynamic. */
    public static int indy(int[] a, int[] b, int n) { Runnable r = () -> { }; System.arraycopy(a, 0, b, 0, n); return n; }

    /** NULL_ELEMENTS at the anewarray. */
    public static int nullElems(int[] a, int[] b, int n) { int[][] m = new int[n][]; System.arraycopy(a, 0, b, 0, n); return m.length; }

    /** UNSUPPORTED_TYPE:Ljava/lang/String; (a parameter of a platform class; no at). */
    public static int strParam(String s, int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return n; }

    /** UNSUPPORTED_INSN:ldc (a String that L29 and L35 do not take). */
    public static int text(int[] a, int[] b, int n) { Object o = "x"; System.arraycopy(a, 0, b, 0, n); return n; }

    /** UNSUPPORTED_INSN:instanceof. */
    public static int inst(int[] a, int[] b, int n) { Object o = a; System.arraycopy(a, 0, b, 0, n); return o instanceof long[] ? 1 : n; }

    /** IDENTITY of step 1 (L37): a call whose resolved method is Object.hashCode. */
    public static int hash(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return a.hashCode(); }

    /** MUTABLE_STATIC at a putstatic outside clinit (L38). */
    public static int bump(int[] a, int[] b, int n) { count = n; System.arraycopy(a, 0, b, 0, n); return n; }

    /** MUTABLE_STATIC at the getstatic of a field that is not final (L38, D2's first stage). */
    public static int readCount(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return count; }

    /** INVOKEDYNAMIC (L39) at the call of a record's hashCode, which has an invokedynamic; a record is an object class (2.6). */
    public static int recHash(RRec r, int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return r.hashCode(); }

    /** CLINIT_SIDE_EFFECT at the getstatic of a constant whose initializer calls a method (L38, D3's grammar). */
    public static int sideEffect(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return RS.S[0]; }

    /**
     * STATIC_ARRAY_WRITE (L38's flow) at a store into an extracted table; its getstatic gives no reason. Since M5-T2-f1's J6 the flow is
     * a row of step 3, so this method, which steps 1 and 2 let through, has the analysis and its arraycopy links (E2 3): the one caller
     * of this class whose record holds no UNKNOWN_EXTERNAL (until J6 the row was step 1's and the call did not link).
     */
    public static int staticWrite(int[] a, int[] b, int n) { RC.T[0] = n; System.arraycopy(a, 0, b, 0, n); return n; }

    /** MONITOR, and not IDENTITY: the type rows of step 3 are not asked of a method that step 1 refuses (L37). */
    public static synchronized int syncSame(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return a == b ? 1 : n; }
}

record RRec(int x) { }

final class RS {
    static final int[] S = make();

    static int[] make() { return new int[] {1, 2}; }
}

final class RC {
    static final int[] T = {1, 2, 3};
}

/** The this of an instance method of a throwable class: UNSUPPORTED_TYPE:Lreview/rows/REx; (no at). */
class REx extends RuntimeException {
    public int copy(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return n; }
}
