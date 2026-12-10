// achates-fixture
// source: pitfall
// feature: PitEvalOrderOperands
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:eval-order, pitfall:bounds-checks

package pitfall;

// Operands are evaluated left to right and an array write in one operand is seen by the operands to its right (JLS 15.7.1,
// 15.26.1). `readThenWrite` is `a[0] + (a[0] = 5)`: the left a[0] is read before the write, so the sum is the old value plus 5;
// `writeThenRead` is the mirror, and gives 10. `postIncElem` and `preIncElem` read an element that an increment has just
// changed (`a[i]++ + a[i]`). `bothSides` and `storeInOperand` write one array from the operand of another expression that reads
// both. `productWrite` is `a[0] * (a[0] = 4)`: the first factor is the old element. `divisorWrite` writes in the divisor, so the
// array is changed before the division throws ArithmeticException for x = 1 (the array after a throw is not compared, only the
// exception class). `condWrite` writes in the test of a conditional and reads the element in the branch. `aliasWrite` writes
// through a second local that names the same array, and reads through the parameter.
public final class PitEvalOrderOperands {
    static int readThenWrite(int[] a) { return a[0] + (a[0] = 5); }
    static int writeThenRead(int[] a) { return (a[0] = 5) + a[0]; }
    static int postIncElem(int[] a, int i) { return a[i]++ + a[i]; }
    static int preIncElem(int[] a, int i) { return ++a[i] + a[i]; }
    static int bothSides(int[] a, int[] b) { return (a[0] = 1) + (b[0] = a[0] + 1) + a[0] + b[0]; }
    static int storeInOperand(int[] a, int[] b, int i) { return (b[i] = a[i] + 1) * 2 + b[i]; }
    static int productWrite(int[] a) { return a[0] * (a[0] = 4); }
    static int divisorWrite(int[] a, int x) { return x / (a[0] = x - 1); }
    static int condWrite(int[] a, int x) { return (a[0] = x) > 0 ? a[0] : -a[0]; }
    static int aliasWrite(int[] a) { int[] t = a; return a[0] * 10 + (t[0] = 3) + a[0]; }
    static long longOperand(long[] a, long x) { return a[0] + (a[0] = x) * a[0]; }
    static int byteOperand(byte[] a, int x) { return a[0] + (a[0] = (byte) x); }
}
