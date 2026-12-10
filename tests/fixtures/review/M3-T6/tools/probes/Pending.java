// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Pending
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// covers: rule:params-borrowed
// method: put([I)V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: PendingDriver#run
// method: same([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PendingDriver#shared

package probe;

public final class Pending {
    static int[] c;
    static void put(int[] a) { c = a; }
    static boolean same(int[] a, int[] b) { return a == b; }
}
final class PendingDriver {
    static void run() { Pending.put(new int[1]); }
    static int shared(boolean shared) { int[] a = new int[1]; return Pending.same(a, shared ? a : a.clone()) ? 1 : 0; }
}
