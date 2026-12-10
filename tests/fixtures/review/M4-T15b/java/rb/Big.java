package rb;

/**
 * Finding F1 (docs/reviews/M4-T15b.md): a method that touches no static, in a class that holds a large static primitive array. The harness
 * walks the static fields of the method's class before each call (the input check) and, under the monitor, before and after it; the elements
 * of a primitive array are values, never followed (docs/testing.md 2.2). On main each call takes milliseconds; on the branch every call
 * of id times out at the default 2 s (D13), with or without --heap-check, because each walk makes a cell and a path for every element.
 */
public final class Big {
    static int[] TABLE = new int[1 << 22];

    static int id(int x) { return x; }
}
