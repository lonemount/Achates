// achates-fixture
// source: jvm-spec
// feature: CallStatic
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: twice(I)I
// method: callInt(I)I
// method: addInts(II)I
// method: callNested(II)I
// method: cube(J)J
// method: callLong(J)J
// method: mix(IJI)J
// method: callMix(IJ)J
// method: callMixConst(J)J
// method: narrow(J)I
// method: callNarrow(II)I
// method: isPos(I)Z
// method: callBool(II)Z
// method: pick(ZII)I
// method: callPick(II)I

//
//
//
package spec;

// invokestatic with int, long and mixed descriptors. `mix` has a long between two ints, so the slots after the long are 3 and
// 4; `callMix` passes an int, a long and an expression. `callPick` passes a boolean result as an argument: `pick` has a `boolean` parameter, and ir-spec L19 (d) and 3.2.3 (rule 6) accept
// the call from M4, because the value is the result of `isPos`, a callee that returns `Z`, so it is in range of `Z`; `callPick` is an ACCEPT like the rest. Each caller does
// work after the call (`+ 1`, `- 1L`), so the result is read from the stack, not just returned.
public final class CallStatic {
    static int twice(int x) { return x + x; }
    static int callInt(int x) { return twice(x) + 1; }
    static int addInts(int a, int b) { return a + b; }
    static int callNested(int a, int b) { return addInts(twice(a), b); }
    static long cube(long x) { return x * x * x; }
    static long callLong(long x) { return cube(x) - 1L; }
    static long mix(int a, long b, int c) { return a * 1000000L + b - c; }
    static long callMix(int a, long b) { return mix(a, b, a + 1); }
    static long callMixConst(long b) { return mix(3, b, -4); }
    static int narrow(long x) { return (int) (x >> 3); }
    static int callNarrow(int a, int b) { return narrow(((long) a << 16) + b); }
    static boolean isPos(int x) { return x > 0; }
    static boolean callBool(int a, int b) { return isPos(a - b); }
    static int pick(boolean c, int a, int b) { return c ? a : b; }
    static int callPick(int a, int b) { return pick(isPos(a), a, b); }
}
