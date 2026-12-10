package rb;

/**
 * Finding F2 (docs/reviews/M4-T15b.md, round 2): a method that touches no static, in a class that holds two large static reference arrays
 * whose elements are all null. The harness walks the static fields of the method's class before each call (the input check) and, under the
 * monitor, before and after it; an element that is null, or of a class outside every footprint, is no footprint object and leads nowhere
 * (docs/testing.md 2.2; docs/promise/assumptions.md section 1). On main each call takes milliseconds, with or without the monitor; with the
 * round-2 repair, which treats only primitive arrays as leaves, every call times out at the default 2 s (D13), with or without --heap-check,
 * because each walk still makes a cell and a path for every element of a reference array.
 */
public final class BigRefs {
    static String[] NAMES = new String[1 << 22];
    static Object[] SLOTS = new Object[1 << 22];

    static int id(int x) { return x; }
}
