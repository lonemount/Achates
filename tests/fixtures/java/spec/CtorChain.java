// achates-fixture
// source: jvm-spec
// feature: CtorChain
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Chain#<init>(III)V
// method: Chain#<init>(II)V
// method: Chain#<init>(I)V
// method: Chain#<init>()V
// method: sumOf
// method: viaDefault
// method: viaTwo
// method: total

package spec;

// `this(...)` constructor chaining: `invokespecial` of the own class's `<init>` with the receiver `this` (docs/ir-spec.md
// L33). Each constructor chains to the next with more parameters and computes the missing argument from its own; the
// last one writes the three fields. `Chain` is a value class (final, three final fields). A `this(...)` is a call that
// may keep the receiver, so no field is written after it (docs/ownership.md section 4, rule 5): none is.
public final class CtorChain {
    static int sumOf(int a) { Chain c = new Chain(a); return c.a + c.b + c.c; }
    static int viaDefault() { Chain c = new Chain(); return c.a * 100 + c.b * 10 + c.c; }
    static int viaTwo(int a, int b) { Chain c = new Chain(a, b); return c.c; }
    static int total(Chain c) { return c.a + c.b + c.c; }
}

final class Chain {
    final int a;
    final int b;
    final int c;
    Chain(int a, int b, int c) { this.a = a; this.b = b; this.c = c; }
    Chain(int a, int b) { this(a, b, a + b); }
    Chain(int a) { this(a, a * 2); }
    Chain() { this(7); }
    static Chain gen(int seed) { return new Chain(seed, seed - 5, seed * 3); }
}
