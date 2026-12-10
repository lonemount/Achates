package review.rows;

/**
 * Round 4 of M5-T2c, by class: the rows of step 1 that the lifter decides with L12's scratch loader (L31's `new` and L32's field
 * owner, "a class that cannot be loaded or linked"). run.sh deletes RBase.class after javac, so RSub, an object class by 2.6 (its
 * names can be written), cannot be loaded. Both methods are refused at step 1 and not analysed: the arraycopy does not link.
 */
public class RL {
    /** UNSUPPORTED_INSN:new; the constructor call has no model (7.1); the arraycopy does not link. */
    public static int newUnlinked(int[] a, int[] b, int n) { RSub s = new RSub(); System.arraycopy(a, 0, b, 0, n); return n; }

    /** UNSUPPORTED_INSN:getfield; the arraycopy does not link. */
    public static int getUnlinked(RSub s, int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return s.x; }
}

class RBase { }

class RSub extends RBase {
    int x;
}
