// Reviewer probe for M6-T2c, round 1: calls of a program class whose static methods have the rows' names and descriptors (E2: the
// exact owner; never a row) beside calls of the rows. No fixture marker; see J2c.java.
package review2c;

/** Calls of the lookalike owner beside the real rows (helper program for review/M6-T2c, no fixture marker). */
public final class Look {
    public static int look(int a, int b) { return review2c.look.Integer.divideUnsigned(a, b) + java.lang.Integer.divideUnsigned(a, b == 0 ? 1 : b); }
    public static int lookCmp(int a, int b) { return review2c.look.Integer.compareUnsigned(a, b); }
    public static long lookWide(int a) { return review2c.look.Integer.toUnsignedLong(a) + java.lang.Integer.toUnsignedLong(a); }
}
