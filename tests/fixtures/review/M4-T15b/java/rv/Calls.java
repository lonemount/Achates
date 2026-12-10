package rv;

/** The callees of the check (5) probes (tools/Probe15b.java, mode overlap) and the objects they get. */
final class Calls {
    static Box box(int x) { Box b = new Box(); b.x = x; return b; }
    static Cell cell(int v) { Cell c = new Cell(); c.v = v; return c; }
    static P p(int x) { return new P(x); }
    static int[] arrOf(Box b) { return b.arr; }
    static Two twoSharingCell() { Two t = new Two(); t.c2 = t.c1; return t; }
    static int[][] matrix() { return new int[][] {{1, 2}, {3, 4}}; }

    static void writeFirst(Box a, Box b) { a.x = a.x + 1; }
    static int readBoth(Box a, Box b) { return a.x + b.x; }
    static void outer(Box a, Box b) { inner(a); }
    static void inner(Box a) { a.x = a.x + 1; }
    static void writeArr(Box b, int[] w) { w[0] = w[0] + 1; }
    static void writeBoxX(Box b, int[] w) { b.x = b.x + 1; }
    static void writeCell(Cell a, Cell b) { a.v = a.v + 1; }
    static int readP(P a, P b) { return a.x + b.x; }
    static void restore(Box a, Box b) { a.x = a.x + 1; a.x = a.x - 1; }
    static void reclone(Box a, Box b) { a.arr = a.arr.clone(); }
    static void writeThrow(Box a, Box b) { a.x = a.x + 1; throw new IllegalStateException(); }
    static void writeC1(Two t) { t.c1.v = t.c1.v + 1; }
    static void writeRow0(int[][] m, int[] r) { m[0][0] = m[0][0] + 1; }
    static void writeRow1(int[][] m, int[] r) { m[1][0] = m[1][0] + 1; }
}
