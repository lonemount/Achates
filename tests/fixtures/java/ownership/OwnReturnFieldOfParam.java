// achates-fixture
// source: ownership-rule
// feature: OwnReturnFieldOfParam
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnFieldOfParamDriver#run
// covers: rule:params-borrowed
// method: wOf
// method: nestedW
// method: viaLocal

package ownership;

// `return o.w` for a parameter `o`: the result is a part of the argument's tree (docs/ownership.md section 11 example 10:
// `retFieldOfParam`). `nestedW` is two fields deep, and `viaLocal` goes through a local that is a reborrow of the field.
public final class OwnReturnFieldOfParam {
    static int[] wOf(Box o) { return o.w; }
    static int[] nestedW(Cell c) { return c.b.w; }
    static int[] viaLocal(Box o) {
        int[] t = o.w;
        return t;
    }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class Cell {
    Box b;
    Cell() { this.b = new Box(); }
}

final class OwnReturnFieldOfParamDriver {
    static void run() {
        Box o = new Box();
        int[] r = OwnReturnFieldOfParam.wOf(o);
        r[0] = 9;
        if (o.w[0] != 9) { throw new IllegalStateException("not shared"); }
        Cell c = new Cell();
        int[] s = OwnReturnFieldOfParam.nestedW(c);
        s[1] = 5;
        if (c.b.w[1] != 5) { throw new IllegalStateException("not shared"); }
        int[] t = OwnReturnFieldOfParam.viaLocal(o);
        t[2] = 3;
        if (o.w[2] != 3) { throw new IllegalStateException("not shared"); }
    }
}
