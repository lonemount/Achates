// achates-fixture
// source: jvm-spec
// feature: CtorInstanceInit
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Init#<init>(I)V
// method: Init#<init>()V
// method: Init#<init>(J)V
// method: probe
// method: probeDefault
// method: probeLong

package spec;

// Field initialisers and an instance initialiser block run, in the order of the text, after `super()` and before the body of
// every constructor that does not start with `this(...)`: javac and ECJ copy them into each such constructor. Here that is
// `Init(int)` and `Init()`, and `Init(long)` chains to `Init(int)`, so its initialisers run once, in the callee. The block
// reads a field that an initialiser wrote (`a`), writes an element of an array field that an initialiser made (`w`; the field
// is assigned before the block reads it), and changes `a` after `b` read it.
public final class CtorInstanceInit {
    static int probe(int d) {
        Init i = new Init(d);
        return i.a * 1000 + i.b * 100 + i.d + i.w[1] + (int) (i.c >> 40);
    }
    static int probeDefault() {
        Init i = new Init();
        return i.a * 1000 + i.b * 100 + i.d + i.w[1] + (int) (i.c >> 40);
    }
    static int probeLong(long d) { Init i = new Init(d); return i.d + i.a; }
}

final class Init {
    int a = 5;
    int b = a + 1;
    int[] w = new int[3];
    long c = 1L << 40;
    {
        a = a * 3;
        w[1] = a;
    }
    int d;
    Init(int d) { this.d = d + a + b; }
    Init() { this.d = a - b; }
    Init(long d) { this((int) d); }
}
