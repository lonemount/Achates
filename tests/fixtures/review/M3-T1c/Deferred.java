// achates-fixture
// source: promoted:review-M3-T1c
// feature: Deferred
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: lenOfNew(I)I
// bound: n in -3..12
// method: callsLenOfNew(I)I
// bound: n in -3..12
// method: callsCaller(I)I
// bound: n in -3..12
// method: plain(I)I
// method: callsPlain(I)I
// method: i2bBody(I)I
// method: callsI2b(I)I
// method: ofChar(C)I
// method: retShort(I)S
// method: boolOk(Z)I
// method: retBool(I)Z
// method: callsBoolOk(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: longOnly(J)J
// method: nullLocal(I)I
// method: callsNullLocal(I)I
// method: arr(I)[I
// bound: n in -3..12
// method: v()V
// method: viaTwo(I)I
// method: callsViaTwo(I)I
// method: callsArr(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..12
// method: callsV(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: callsRetShort(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M3-T1c, item 5 of the request: the emitter's interim, decision "M3-T1c" item 3). Lifted methods that use a type or a construct of M3 and are not emitted until M3-T4b: an int signature with an array in the body (lenOfNew), and its callers up the calls (callsLenOfNew, callsCaller; viaTwo through callsViaTwo); i2b in the body (i2bBody) and its caller; a char parameter (ofChar), a short return (retShort), a null local (nullLocal, whose body is a null test); and what is emitted as before:
// plain, callsPlain, boolOk (a Z parameter, the ofBool copy), retBool (toBool), longOnly; until M4 callsBoolOk's boolean argument was UNSUPPORTED_INSN:invokestatic (L19, A1), and callsArr, callsV, callsRetShort were UNKNOWN_EXTERNAL (an array, V or a narrow type in the callee's descriptor); M4's L19 links all four (M4-T2a step 3: `x > 2` is in range of Z by 3.2.3), so their parts are ACCEPT from M4. tools/Judge compares the emitter's deferred set with this reading and checks that no emitted function calls one that is not written; expected/lean/<compiler>/Deferred.Funs.lean pins the text.
public class Deferred {
    public static int lenOfNew(int n) { return n < 0 ? 0 : new int[n].length; }
    public static int callsLenOfNew(int n) { return lenOfNew(n) + 1; }
    public static int callsCaller(int n) { return callsLenOfNew(n) * 2; }
    public static int plain(int x) { return x + 1; }
    public static int callsPlain(int x) { return plain(x) - 1; }
    public static int i2bBody(int x) { return (byte) x; }
    public static int callsI2b(int x) { return i2bBody(x) + i2bBody(x + 1); }
    public static int ofChar(char c) { return c + 1; }
    public static short retShort(int x) { return (short) (x * 3); }
    public static int boolOk(boolean b) { return b ? 1 : 0; }
    public static boolean retBool(int x) { return x > 0; }
    public static int callsBoolOk(int x) { return boolOk(x > 2) + 1; }
    public static long longOnly(long x) { return x * 2; }
    public static int nullLocal(int n) { int[] a = null; return a == null ? n : 0; }
    public static int callsNullLocal(int n) { return nullLocal(n) + 1; }
    public static int[] arr(int n) { return new int[n < 0 ? 0 : n]; }
    public static void v() { }
    public static int viaTwo(int n) { return callsNullLocal(n); }
    public static int callsViaTwo(int n) { return viaTwo(n); }
    public static int callsArr(int n) { return arr(n).length; }
    public static int callsV(int n) { v(); return n; }
    public static int callsRetShort(int n) { return retShort(n); }
}
