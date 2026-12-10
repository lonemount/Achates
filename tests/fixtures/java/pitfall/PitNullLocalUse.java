// achates-fixture
// source: pitfall
// feature: PitNullLocalUse
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params, pitfall:bounds-checks
// method: loadNull
// method: lengthNull
// method: storeNull
// method: divideFirst
// method: copyThenUse
// method: renulled
// method: writeThenNull
// method: fromParamThenNull
// method: afterLoop
// bound: n in -5..2000
// method: loadNullLong
// method: loadNullByte

package pitfall;

// A local array that holds `null` is used: indexed, measured or stored through. Every use throws NullPointerException (JVMS 6.5:
// iaload, iastore, arraylength), the null test coming before the bounds test and after the operands have been evaluated, so
// `divideFirst` throws ArithmeticException for a divisor of 0 and NullPointerException otherwise. Where the local's value is
// *certain* on every path the checker can use it (docs/ownership.md section 4: binding `Null`); the use ends the run, and the model
// throws too. `copyThenUse` copies the null into `u` and gives `t` a new array: `u` stays null. `writeThenNull` changes the
// parameter before the throw (the array after a throw is not compared). `renulled` throws although `t` was an array a statement
// earlier. A reference parameter is never null here (the assumption `nonnull`); only these locals are.
public final class PitNullLocalUse {
    static int loadNull() { int[] t = null; return t[0]; }
    static int lengthNull() { int[] t = null; return t.length; }
    static void storeNull(int i) { int[] t = null; t[i] = 1; }
    static int divideFirst(int d) { int[] t = null; return 100 / d + t[0]; }
    static int copyThenUse(int n) { int[] t = null; int[] u = t; t = new int[2]; return t.length + u.length + n; }
    static int renulled(int n) { int[] t = new int[2]; t[0] = n; t = null; return t.length; }
    static int writeThenNull(int[] a) { a[0] = 5; int[] t = null; return t.length; }
    static int fromParamThenNull(int[] a) { int[] t = a; t = null; return a.length + t.length; }
    static int afterLoop(int n) {
        int[] t = null;
        int s = 0;
        for (int i = 0; i < n; i++) { s += i; }
        return s + t[0];
    }
    static long loadNullLong(int i) { long[] t = null; return t[i]; }
    static int loadNullByte() { byte[] t = null; return t[0]; }
}
