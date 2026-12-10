package review.rows;

/**
 * Round 4 of M5-T2c, by class: callers that steps 1 and 2 let through and that step 3's type rows or step 4 (7.1) then refuse. Each
 * has step 3's analysis, so E2 3 reads it (round 4: "A caller that a type row of step 3, the structurer or 7.1 refuses has step 3's
 * analysis, and this item reads it"): the arraycopy of two int[] links, and the record is the method's own reason alone. The
 * structurer's case is R3Raw.asm (javac writes no irreducible loop).
 */
public class R3 {
    /** IDENTITY, a type row of step 3 (L37). */
    public static int same(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return a == b ? 1 : n; }

    /** UNKNOWN_EXTERNAL of an unlisted platform call (7.1, step 4). */
    public static int unknownThenCopy(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return Integer.sum(n, 1); }

    /** UNRESOLVED_DISPATCH (L34, step 4): two classes of the run implement the interface. */
    public static int dispatch(RShape s, int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return s.area(); }
}

interface RShape {
    int area();
}

final class RSq implements RShape {
    public int area() { return 1; }
}

final class RCi implements RShape {
    public int area() { return 2; }
}
