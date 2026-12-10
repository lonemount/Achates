// achates-fixture
// source: tricky-source
// feature: ArrIndexIncrement
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:index-increment, tricky:eval-order, pitfall:bounds-checks

package tricky;

// An increment inside an index expression runs where the index is evaluated, and later operands see the new value. In
// `a[i++] = a[i]` the store goes to the old index and the right side reads the next element (`shiftOnce`; `shiftAll` repeats it
// and moves every element one place down). In `a[--i] = a[i]` both sides use the decremented index, so the statement stores
// an element on itself (`preSelf`: nothing changes). `a[i++] = i` and `a[--i] = i` store the counter's value after the
// increment (`fillIncreasing` gives 1, 2, 3, …; `fillDecreasing` gives 0, 1, 2, …). `st[sp++] = v` and `st[--sp]` are push and
// pop of an array stack. In `a[i++] += a[i]` the compound reads the old element, the right side the next one. A bad index throws
// ArrayIndexOutOfBoundsException, `shiftOnce` also at i = length - 1 (the right side reads past the end).
public final class ArrIndexIncrement {
    static int shiftOnce(int[] a, int i) { a[i++] = a[i]; return i; }
    static int shiftAll(int[] a) { int i = 0; while (i + 1 < a.length) { a[i++] = a[i]; } return i; }
    static int preSelf(int[] a, int i) { a[--i] = a[i]; return i; }
    static void fillIncreasing(int[] a) { int i = 0; while (i < a.length) { a[i++] = i; } }
    static void fillDecreasing(int[] a) { int i = a.length; while (i > 0) { a[--i] = i; } }
    static int push(int[] st, int sp, int v) { st[sp++] = v; return sp; }
    static int pop(int[] st, int sp) { return st[--sp]; }
    static void compoundPost(int[] a, int i) { a[i++] += a[i]; }
    static int chainStore(int[] a, int i) { a[i++] = a[i++] = 7; return i; }
    static int pairProduct(byte[] a, int i) { return a[i++] * a[i++] + i; }
    static int sumEveryOther(int[] a) { int s = 0; int i = 0; while (i < a.length) { s += a[i++]; i++; } return s; }
    static long widenInc(long[] a, int i) { return a[i++] + a[i]; }
}
