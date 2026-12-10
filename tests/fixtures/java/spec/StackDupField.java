// achates-fixture
// source: jvm-spec
// feature: StackDupField
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `dup_x1` (an int, a byte or a reference-sized value goes under the object): `r = (o.f = v)`, a chained store, and a
// post- or pre-increment of a field used as a value. `dup2_x1` is the same for a long value. `dup` on the object for a
// compound assignment (`o.f += x`): the receiver is copied before `getfield`. The lifter keeps the stack as pending
// expressions (L2), and the object is a local, so no statement is repeated. All of it is straight-line code.
public final class StackDupField {
    static int chainInt(Cell c, int v) { int r = (c.i = v); return r + c.i; }
    static long chainLong(Cell c, long v) { long r = (c.l = v); return r ^ c.l; }
    static int chainReturn(Cell c, int v) { return c.i = v; }
    static long chainReturnLong(Cell c, long v) { return c.l = v; }
    static byte chainByte(Cell c, int v) { byte r = (c.b = (byte) v); return r; }
    static int chainTwo(Cell c, int v) { c.i = c.j = v; return c.i + c.j; }
    static long chainTwoLong(Cell c, long v) { c.l = c.m = v; return c.l - c.m; }
    static int postInc(Cell c) { return c.i++; }
    static int preInc(Cell c) { return ++c.i; }
    static int postDec(Cell c) { return c.i--; }
    static long postIncLong(Cell c) { return c.l++; }
    static long preDecLong(Cell c) { return --c.l; }
    static int compoundValue(Cell c, int x) { return c.i += x; }
    static long compoundValueLong(Cell c, long x) { return c.l += x; }
    static void compound(Cell c, int x) { c.i += x; c.j -= x; c.i ^= c.j; }
    static void compoundLong(Cell c, long x) { c.l += x; c.m <<= 3; c.l |= c.m; }
}

final class Cell {
    int i;
    int j;
    long l;
    long m;
    byte b;
}
