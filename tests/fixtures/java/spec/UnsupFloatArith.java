// achates-fixture
// source: jvm-spec
// feature: UnsupFloatArith
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// `float` arithmetic: `fadd`, `fsub`, `fmul`, `fdiv`, `fneg` (JVMS 6.5). The first four methods take and return `float`; the
// last two take `int` and use `float` locals, so the instruction alone (`i2f`, `fmul`, `f2i`) is what the lifter refuses.
// Every reason is FLOAT (docs/ir-spec.md 7: a `float` type or a `float` instruction).
public final class UnsupFloatArith {
    static float add(float a, float b) { return a + b; }
    static float sub(float a, float b) { return a - b; }
    static float mul(float a, float b) { return a * b; }
    static float div(float a, float b) { return a / b; }
    static float neg(float a) { return -a; }
    static int mulViaLocals(int a, int b) { float x = a; float y = b; return (int) (x * y); }
    static int sumViaLocals(int a, int b) { float x = a; float y = b; return (int) (x + y); }
}
