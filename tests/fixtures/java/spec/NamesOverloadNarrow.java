// achates-fixture
// source: jvm-spec
// feature: NamesOverloadNarrow
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Overloads that differ in a narrow type: `f(B)I`, `f(S)I`, `f(C)I`, `f(I)I`, `f(J)I` and `f(Z)I`, and `pack(B)B`, `pack(S)S` and
// `pack(C)C`, whose returns differ too, and `g(BI)I` beside `g(IB)I`. The suffix of `docs/naming.md`, "Names", "Overloads", spells
// every parameter and the return by their descriptors (`f_B_I`, `f_Z_I`, `pack_C_C`, `g_BI_I`), so each of the six `f` gets a
// name of its own and the callers reach the one they name. Each overload answers differently on the same small values, so an
// entry or a call that reached the wrong one would show. `callAll`, `callPack` and `callG` call them with an argument of each type;
// the narrow ones come from conversions, which the call links (docs/ir-spec.md L19 (d), 3.2.3).
public final class NamesOverloadNarrow {
    static int f(byte a) { return a + 1; }
    static int f(short a) { return a + 2; }
    static int f(char a) { return a + 3; }
    static int f(int a) { return a + 4; }
    static int f(long a) { return (int) a + 5; }
    static int f(boolean a) { return a ? 6 : 7; }
    static byte pack(byte a) { return (byte) (a + 1); }
    static short pack(short a) { return (short) (a + 1); }
    static char pack(char a) { return (char) (a + 1); }
    static int g(byte a, int b) { return a * b; }
    static int g(int a, byte b) { return a - b; }
    static int callAll(int x) {
        return f((byte) x) + f((short) x) + f((char) x) + f(x) + f((long) x) + f(x > 0);
    }
    static int callPack(byte a, short b, char c) { return pack(a) + pack(b) + pack(c); }
    static int callG(int x) { return g((byte) x, x) + g(x, (byte) x); }
}
