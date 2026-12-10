// Reviewer probe for M6-T2c, round 2 (docs/reviews/M6-T2c.md, "Round 2"). No fixture marker: run.sh compiles it with javac and ECJ,
// lifts every method with `achates extract --closure`, checks it, pins each verdict (expected/round2.txt) and judges the manifest's
// externals by docs/ownership.md 5.2, which counts the rows "called by it or by its transitive lifted callees, reachable or not";
// --deep runs every model against the JVM. Each null arm below follows a dereference of the same array, so it runs in no execution:
// the checker judges a statement in its unreachable state by nothing (ownership section 4), and the row stays in externals.
package review2c;

/** J rows in arms that no execution reaches (helper program for review/M6-T2c, no fixture marker). */
public final class Dead2c {
    // a row in the dead arm only
    public static int deadArm(int[] a, int p, int q) {
        int n = a.length;
        if (a == null) return Integer.divideUnsigned(p, q);
        return n;
    }

    // a lifted callee called in the dead arm only: its row reaches externals through it
    public static long deadCallee(int[] a, long p, long q) {
        int n = a.length;
        if (a == null) return helperL(p, q);
        return n;
    }

    static long helperL(long p, long q) { return Long.remainderUnsigned(p, q); }

    // a row in the live arm, another after a store in the dead one
    public static int bothArms(int[] a, int p, int q) {
        a[0] = p;
        if (a != null) return Integer.compareUnsigned(p, q);
        return Integer.remainderUnsigned(a[0], q);
    }

    // rows nested in the dead arm
    public static int deadNested(int[] a, int p, int q) {
        int n = a.length;
        if (a == null) {
            if (p > q) return Integer.divideUnsigned(p, q);
            return (int) Integer.toUnsignedLong(q);
        }
        return n;
    }

    // a row in the dead arm and another in the live code after it
    public static int deadThenLive(int[] a, long p, long q) {
        int n = a.length;
        if (a == null) return Long.compareUnsigned(p, q);
        return (int) Long.divideUnsigned(p, q) + n;
    }
}
