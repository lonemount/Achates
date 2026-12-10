// achates-fixture
// source: ownership-rule
// feature: OwnIdentity
// compilers: javac
// milestone: M1
// covers: rule:identity
// verdict: REJECT
// reason: IDENTITY, MUTABLE_STATIC
// evidence: shared-vs-copied, static-write
// witness: shared-vs-copied=Identity#shared, static-write=Identity#touch

package ownership;

public final class Identity {
    static int count;
    static boolean same(int[] a, int[] b) { count++; return a == b; }
    static int shared(boolean shared) { int[] a = new int[1]; int[] b = shared ? a : a.clone(); return same(a, b) ? 1 : 0; }
    static void touch() { count++; }
}
