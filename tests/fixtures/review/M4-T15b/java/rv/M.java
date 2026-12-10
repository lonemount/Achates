package rv;

/** Static methods, one per monitor probe; tools/Probe15b.java says what each must give and why. */
public final class M {
    static Box KEEP;
    static Object ANY;
    static P KP;
    static Object[] SLOT = new Object[1];
    static Box INIT = new Box();

    static void shareArr(Box a, Box b) { a.arr = b.arr; }
    static void shareBox(Hold a, Hold b) { a.box = b.box; }
    static void shareCell(Hold a, Hold b) { a.c = b.c; }
    static void shareP(Hold a, Hold b) { a.p = b.p; }
    static void shareImm(Hold a, Hold b) { a.i = b.i; }
    static void shareR(Hold a, Hold b) { a.r = b.r; }
    static void twoPaths(Two t) { t.u = t.w; }
    static void cellTwice(Two t) { t.c2 = t.c1; }
    static void keep(Box b) { KEEP = b; }
    static void keepAny(Hold h) { ANY = h.c; }
    static void keepP(Hold h) { KP = h.p; }
    static void slot(Hold h) { SLOT[0] = h.box.arr; }
    static int[] leakArr(Box b) { return b.arr; }
    static Cell leakCell(Hold h) { return h.c; }
    static P leakP(Hold h) { return h.p; }
    static Box fromStatic() { return INIT; }
    static Box fresh(Box b) { Box n = new Box(); n.x = b.x; return n; }
    static void bump(Box b) { b.x = b.x + 1; }
    static void swapP(Hold h) { h.p = new P(h.p.x + 1); }
    static void sameP(Hold h) { h.p = new P(h.p.x); }
    static void swapQ(Hold h) { h.q = new Q(h.q.x + 1); }
    static void swapR(Hold h) { h.r = new R(h.r.a() + 1, h.r.b()); }
    static void sameR(Hold h) { h.r = new R(h.r.a(), h.r.b()); }
    static void cellWrite(Hold h) { h.c.v = h.c.v + 1; }
    static void arrWrite(Hold h) { h.box.arr[0] = h.box.arr[0] + 1; }
    static int sum(Hold h, Box b, int k) { return h.box.x + b.x + k; }
}
