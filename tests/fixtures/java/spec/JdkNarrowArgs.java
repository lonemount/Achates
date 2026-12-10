// achates-fixture
// source: jvm-spec
// feature: JdkNarrowArgs
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A call of a listed JDK row that has a `boolean`, `byte`, `short` or `char` parameter passes an `int`, which the JVM does not
// narrow on its way in (JVMS 6.5 `invokestatic`), so the model is right only where the IR shows the argument in range of the
// parameter's type (docs/ir-spec.md 7.2 E2 item 2, L19 (d), 3.2.3). The listed rows with such a parameter are the whole-array
// `Arrays.fill` rows `([BB)V`, `([SS)V`, `([CC)V` and `([ZZ)V`. Each caller passes a form that 3.2.3 accepts: a parameter of the type
// (`fillBParam` ...: rule 2, the copy of the parameter), a cast (`fillBCast`, `fillSCast`, `fillCCast`, `fillCPlusOne`: `i2b`, `i2s`, `i2c`,
// rule 2), a constant (`fillBConst`, rule 1), an element of an array of the type (`fillBFromArray`, rule 7), the result of a call
// that returns the type (`fillBFromCall`, rule 6), a `byte` where a `short` is wanted (`fillSFromByte`), a local that is only ever
// assigned such values (`fillBLocal`), a conditional over two parameters (`fillBTernary`), and, for `boolean`, a comparison, a
// negation and a conjunction (`fillZCompare`, `fillZNot`, `fillZAnd`: the compilers write them as a branch that leaves 0 or 1
// in a stack variable, whose only assignments are constants in range of `Z`, rules 1 and 5). The raw `int` forms that source
// cannot write are in `JdkNarrowArgsRaw.asm`.
public final class JdkNarrowArgs {
    static byte inc(byte b) { return (byte) (b + 1); }

    static void fillBParam(byte[] a, byte v) { java.util.Arrays.fill(a, v); }
    static void fillBCast(byte[] a, int x) { java.util.Arrays.fill(a, (byte) x); }
    static void fillBConst(byte[] a) { java.util.Arrays.fill(a, (byte) -5); }
    static void fillBFromArray(byte[] a, byte[] src, int i) { java.util.Arrays.fill(a, src[i]); }
    static void fillBFromCall(byte[] a, byte v) { java.util.Arrays.fill(a, inc(v)); }
    static void fillBLocal(byte[] a, int x) {
        byte t = (byte) (x * 3);
        java.util.Arrays.fill(a, t);
    }
    static void fillBTernary(byte[] a, boolean f, byte x, byte y) { java.util.Arrays.fill(a, f ? x : y); }
    static void fillSParam(short[] a, short v) { java.util.Arrays.fill(a, v); }
    static void fillSCast(short[] a, int x) { java.util.Arrays.fill(a, (short) x); }
    static void fillSFromByte(short[] a, byte b) { java.util.Arrays.fill(a, b); }
    static void fillCParam(char[] a, char c) { java.util.Arrays.fill(a, c); }
    static void fillCCast(char[] a, int x) { java.util.Arrays.fill(a, (char) x); }
    static void fillCPlusOne(char[] a, char c) { java.util.Arrays.fill(a, (char) (c + 1)); }
    static void fillZParam(boolean[] a, boolean v) { java.util.Arrays.fill(a, v); }
    static void fillZCompare(boolean[] a, int x, int y) { java.util.Arrays.fill(a, x < y); }
    static void fillZNot(boolean[] a, boolean v) { java.util.Arrays.fill(a, !v); }
    static void fillZAnd(boolean[] a, boolean p, boolean q) { java.util.Arrays.fill(a, p && q); }
}
