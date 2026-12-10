// achates-fixture
// source: jvm-spec
// feature: CallNarrowArgs
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: fromConv
// method: fromParam
// method: fromArray
// method: fromCall
// method: fromWiden
// method: fromConst
// method: fromLocals
// method: fromTernary
// method: fromField
// method: setAll
// method: make
// method: Cell#<init>(BSC)V
// method: Cell#set(BSC)V
// method: Cell#sum()I

package spec;

// A call whose callee has a `byte`, `short` or `char` parameter is linked only where the IR shows the argument to be in range of
// the parameter's type (docs/ir-spec.md L19 (d), 3.2.3; the JVM does not narrow an argument, A1). Each caller passes one of the
// forms: a conversion (`fromConv`: `i2b`, `i2s`, `i2c`), a parameter of the caller (`fromParam`), an array element
// (`fromArray`), the result of a call that returns the type (`fromCall`), a `byte` where a `short` is wanted (`fromWiden`: the
// compilers write an `i2s`, and a `byte` is in range of `short` anyway), constants (`fromConst`), locals that are only ever assigned such values (`fromLocals`), a
// conditional over two parameters (`fromTernary`) and a field of an object (`fromField`). `setAll` and `make` pass conversions to
// an instance method and to a constructor of `Cell`, whose parameters have the three narrow types.
public final class CallNarrowArgs {
    static byte inc(byte b) { return (byte) (b + 1); }
    static int sumB(byte a, byte b) { return a + b; }
    static int sumS(short a, short b) { return a * b; }
    static int useC(char c) { return c; }

    static int fromConv(int x) { return sumB((byte) x, (byte) (x >> 3)) + sumS((short) x, (short) (x >> 9)) + useC((char) x); }
    static int fromParam(byte a, byte b, short s, char c) { return sumB(a, b) + sumS(s, s) + useC(c); }
    static int fromArray(byte[] bs, short[] ss, char[] cs, int i) { return sumB(bs[i], bs[i + 1]) + sumS(ss[i], ss[i + 1]) + useC(cs[i]); }
    static int fromCall(byte a) { return sumB(inc(a), a); }
    static int fromWiden(byte a, byte b) { return sumS(a, b); }
    static int fromConst() { return sumB((byte) 100, (byte) -100) + sumS((short) 30000, (short) -2) + useC('x'); }
    static int fromLocals(int x) {
        byte t = (byte) x;
        short u = (short) (t * 3);
        char k = (char) (x + u);
        return sumB(t, t) + sumS(u, t) + useC(k);
    }
    static int fromTernary(boolean f, byte a, byte b) { return sumB(f ? a : b, a); }
    static int fromField(Cell c) { return sumB(c.b, c.b) + sumS(c.s, c.b) + useC(c.c); }
    static void setAll(Cell c, int x) { c.set((byte) x, (short) x, (char) x); }
    static int make(int x) { return new Cell((byte) x, (short) (x * 300), (char) (x * 7000)).sum(); }
}

final class Cell {
    byte b;
    short s;
    char c;

    Cell(byte b, short s, char c) {
        this.b = b;
        this.s = s;
        this.c = c;
    }

    void set(byte b, short s, char c) {
        this.b = b;
        this.s = s;
        this.c = c;
    }

    int sum() { return b + s + c; }

    static Cell gen(int seed) { return new Cell((byte) seed, (short) (seed * 300), (char) (seed * 7000)); }
}
