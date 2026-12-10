// achates-fixture
// source: jvm-spec
// feature: CallBoolArg
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `invokestatic` of a method with a `boolean` parameter (JVMS 6.5; docs/ir-spec.md L19 (d), 3.2.3). The JVM does not narrow an
// argument on its way into a method, so the call is linked only where the IR shows the argument to be 0 or 1. Each caller here
// passes one of the forms of 3.2.3: the result of a call that returns `boolean` (`callPick`, rule 6; `viaCall`), a `boolean`
// parameter of the caller (`viaParam`, `viaNot`, `viaAnd`: the copy of a parameter, and `iand` of two such values, rule 3), a
// constant (`viaConst`, rule 1), a `boolean[]` element (`viaFlags`, rule 7) and a comparison, which javac and ECJ write as two arms
// that assign 1 and 0 to one variable (`viaCompare`, rule 5). `callPick` is the `REJECT UNSUPPORTED_INSN:invokestatic` part of
// `CallStatic` at M2, accepted now.
public final class CallBoolArg {
    static boolean isPos(int x) { return x > 0; }
    static boolean both(boolean f, boolean g) { return f && g; }
    static int pick(boolean c, int a, int b) { return c ? a : b; }
    static int callPick(int a, int b) { return pick(isPos(a), a, b); }
    static int viaParam(boolean f, int a, int b) { return pick(f, a, b); }
    static int viaNot(boolean f, int a, int b) { return pick(!f, a, b); }
    static int viaAnd(boolean f, boolean g, int a, int b) { return pick(f & g, a, b); }
    static int viaCompare(int a, int b) { return pick(a > b, a, b); }
    static int viaConst(int a, int b) { return pick(true, a, b) * 10 + pick(false, a, b); }
    static int viaFlags(boolean[] flags, int i, int a, int b) { return pick(flags[i], a, b); }
    static int viaCall(boolean f, boolean g, int a, int b) { return pick(both(f, g), a, b); }
}
