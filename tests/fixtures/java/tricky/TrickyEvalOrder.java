// achates-fixture
// source: tricky-source
// feature: TrickyEvalOrder
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:eval-order, pitfall:bounds-checks

package tricky;

// Java evaluates operands strictly left to right (JLS 15.7), and the left operand's side effects are visible to the right one.
// `a[i] = i = 2` takes the index `i` *before* the right side assigns 2 to it (JLS 15.26.1), so the element at the old index
// changes; `a[i] = a[i = 1] + i` loads a[1] and adds 1, and stores at the old index. For `x += e` the old value of x is read
// before `e` runs (JLS 15.26.2): `i += i++ + ++i` and `a[i] += (a[i] = 3)` use the value from before the side effect.
// `xorChain` is the one-line xor swap `a[i] ^= a[j] ^= a[i] ^= a[j]`, which leaves a[i] at 0 and a[j] at the old a[i]: the
// leftmost a[i] is read first. Every index is a parameter, so a bad index throws ArrayIndexOutOfBoundsException (after the
// right side has run; the array after a throw is not compared).
public final class TrickyEvalOrder {
    static int assignIndex(int[] a, int i) { a[i] = i = 2; return i; }
    static int indexThenRhs(int[] a, int i) { a[i] = a[i = 1] + i; return i; }
    static int postPost(int i) { return i++ - i++; }
    static int prePost(int i) { return ++i * 10 + i++; }
    static int plusAssignOrder(int i) { i += i++ + ++i; return i; }
    static int assignInOperand(int i) { return i + (i = 3) + i; }
    static int assignThenUse(int i) { return (i = 3) + i; }
    static int selfAssign(int i) { i = i++; return i; }
    static int chain(int a, int b) { int c; c = a = b = a + 1; return a * 100 + b * 10 + c; }
    static int compoundArray(int[] a, int i) { a[i] += (a[i] = 3); return a[i]; }
    static int compoundIndexInc(int[] a, int i) { a[i++] += 10; return i; }
    static long longOrder(long x) { return x++ + x; }
    static void xorChain(int[] a, int i, int j) { a[i] ^= a[j] ^= a[i] ^= a[j]; }
}
