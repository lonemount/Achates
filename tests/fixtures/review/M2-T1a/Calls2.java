// achates-fixture
// source: promoted:review-M2-T1a
// feature: Calls2
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: g(I)I
// method: h(I)I
// method: lg(J)J
// method: isPos(I)Z
// method: two(II)I
// method: zp(Z)I
// method: argOrder(II)I
// method: argStore(I)I
// method: dropLong(J)I
// method: boolCallee(I)I
// method: inCondition(I)I
// bound: n in -5..300
// method: asSelector(I)I
// method: rec(I)I
// bound: n in -5..200
// method: parity(I)Z
// bound: n in -5..200
// method: coparity(I)Z
// bound: n in -5..200
// method: viaJdk(I)I
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaVia(I)I
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: useZ(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: zArgJdk(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: fl(I)I
// verdict: REJECT
// reason: FLOAT
// evidence: none
// method: callsFloat(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: cyc1(I)I
// milestone: M5
// verdict: ACCEPT
// bound: a in -5..200
// method: cyc2(I)I
// milestone: M5
// verdict: ACCEPT
// bound: a in -5..200
package review;

// Reviewer fixture (M2-T1a): static calls (docs/ir-spec.md L19, 7.1, section 5 item 5, question 1 of the review: a call's
// arguments evaluated in another order). argOrder: g runs before h, each with a temporary. argStore: the first argument
// reads x and the second assigns x; L3 stores the first (t1 := x) before the store. dropLong: a popped long result is the
// statement form (pop2). boolCallee: a Z-returning callee read as 0 or 1 under an if and in a ternary. inCondition: a
// call in a loop's test. asSelector: a call as the selector of a switch. rec, parity/coparity: direct and mutual recursion.
// Refusals (7.1): viaJdk calls Math.max (UNKNOWN_EXTERNAL until M5; from M5-T2c E2 of 7.2 links it), viaVia reaches it only through viaJdk;
// useZ calls zp(Z) (UNSUPPORTED_INSN:invokestatic, L19) while zp itself is lifted; zArgJdk calls Boolean.hashCode(Z) on
// the JDK, which gives both reasons at one instruction (UNKNOWN_EXTERNAL sorts first, section 7); fl is refused for FLOAT
// and callsFloat with it; cyc1 and cyc2 call each other and cyc2 calls Math.abs, so neither was in M* before M5 (both are from M5-T2c).
public class Calls2 {
    static int g(int x) { return x * 3 + 1; }
    static int h(int x) { return x - 2; }
    static long lg(long x) { return x * 5; }
    static boolean isPos(int x) { return x > 0; }
    static int two(int a, int b) { return a - b; }
    static int zp(boolean b) { return b ? 1 : 0; }
    public static int argOrder(int a, int b) { return two(g(a), h(b)); }
    public static int argStore(int x) { return two(x, x = g(x)) + x; }
    public static int dropLong(long x) { lg(x); return (int) x; }
    public static int boolCallee(int x) { if (isPos(x)) return 1; return isPos(-x) ? 2 : 3; }
    public static int inCondition(int n) { int i = 0; while (g(i) < n) i++; return i; }
    public static int asSelector(int x) {
        switch (g(x)) {
            case 1: return 1;
            case 4: return 4;
            default: return 0;
        }
    }
    public static int rec(int n) { return n <= 0 ? 0 : 1 + rec(n - 1); }
    public static boolean parity(int n) { return n <= 0 ? true : coparity(n - 1); }
    public static boolean coparity(int n) { return n <= 0 ? false : parity(n - 1); }
    public static int viaJdk(int a) { return Math.max(a, 1); }
    public static int viaVia(int a) { return viaJdk(a) + 1; }
    public static int useZ(int a) { return zp(a > 0); }
    public static int zArgJdk(int a) { return Boolean.hashCode(a > 0); }
    static int fl(int a) { return (int) (a * 1.5f); }
    public static int callsFloat(int a) { return fl(a) + 1; }
    public static int cyc1(int a) { return a <= 0 ? 0 : cyc2(a - 1); }
    public static int cyc2(int a) { return a <= 0 ? Math.abs(a) : cyc1(a - 1); }
}
