package rb;

/**
 * Finding F3 (docs/reviews/M4-T15b.md, round 2): a method with only a scalar parameter, which touches no static, in a class that holds a large
 * static array of (empty) rows. Before every call, also without --heap-check, the new input check walks the static fields of the method's
 * class to see whether an input is reachable from one; with no array or object among the inputs there is nothing it could find. On main a
 * call without the monitor takes milliseconds (it reads no static); on the branch every such call times out at the default 2 s (D13).
 * Under the monitor, whose rule 2 must walk the statics, main times out as well at this size: that mode is not judged here.
 */
public final class Rows {
    static int[][] ROWS = new int[1 << 22][0];

    static int id(int x) { return x; }
}
