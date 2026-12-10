package rb;

/**
 * Finding F4 (docs/reviews/M4-T15b.md, round 3): F3 with one array parameter. The method reads no static; its class holds a large static
 * array of (empty) rows. Before every call, also without --heap-check, the input check walks the static fields of the method's class
 * whenever an input is tracked; the only input here is an int[] the worker decodes afresh from its line (docs/promise/assumptions.md
 * section 5), which no fixture code has seen, so no static can reach it, and docs/fixture-format.md 9.1 asks the static check of hook
 * inputs only. On main a call without the monitor takes milliseconds (it reads no static); with the round-3 repair, which skips the walk
 * only when no input is tracked, every such call times out at the default 2 s (D13). Under the monitor, whose rule 2 must walk the statics,
 * main times out as well at this size: that mode is not judged here.
 */
public final class RowsArg {
    static int[][] ROWS = new int[1 << 22][0];

    static int len(int[] a) { return a.length; }
}
