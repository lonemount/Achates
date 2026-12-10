// achates-fixture
// source: ownership-rule
// feature: OwnFreshReturn
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: fresh
// bound: n in -3..40
// method: freshLong
// bound: n in -3..40
// method: freshByte
// bound: n in -3..40
// method: freshConst

package ownership;

// A fresh array that is returned: `return new int[n]` has the path (A(s)), rooted at nothing a caller can see, so the result
// is a tree of its own (`returns: {"kind":"fresh"}`; docs/ownership.md section 11 example 3: `fresh`). A negative `n` is a
// NegativeArraySizeException on both sides; the bound keeps the allocation small.
public final class OwnFreshReturn {
    static int[] fresh(int n) { return new int[n]; }
    static long[] freshLong(int n) { return new long[n]; }
    static byte[] freshByte(int n) { return new byte[n]; }
    static int[] freshConst() { return new int[5]; }
}
