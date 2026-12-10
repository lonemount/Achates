// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: Paired
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:identity
// method: same([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#good
// method: sameL([I[I)J
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#equal
// method: sameA([I[I)[I
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#arrays
// method: sameE([I[I)[I
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#equalArrays
// method: sameZ([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#oneRun
// method: sameC([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#counter
// method: sameH([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#viaHelper
// method: write2([I[I)V
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#bytes
// method: same2([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairedDriver#caught

package probe;

public final class Paired {
    static boolean same(int[] a, int[] b) { return a == b; }
    static long sameL(int[] a, int[] b) { return a == b ? 1L : 0L; }
    static int[] sameA(int[] a, int[] b) { return new int[] {a == b ? 1 : 0}; }
    static int[] sameE(int[] a, int[] b) { return new int[] {7}; }
    static boolean sameZ(int[] a, int[] b) { return a == b; }
    static boolean sameC(int[] a, int[] b) { return a == b; }
    static boolean sameH(int[] a, int[] b) { return a == b; }
    static void write2(int[] a, int[] b) { a[0] = 5; b[0] = 6; }
    static boolean same2(int[] a, int[] b) { if (a == b) throw new IllegalStateException(); return false; }
}
final class PairedHelper {
    static boolean call(int[] a, int[] b) { return Paired.sameH(a, b); }
}
final class PairedDriver {
    static int calls;
    static int good(boolean shared) { int[] a = {1}; return Paired.same(a, shared ? a : a.clone()) ? 1 : 0; }      // 1 and 0: pass
    static long equal(boolean shared) { int[] a = {1}; Paired.sameL(a, shared ? a : a.clone()); return 3L; }        // equal: fail
    static int[] arrays(boolean shared) { int[] a = {1}; return Paired.sameA(a, shared ? a : a.clone()); }          // {1} and {0}: pass
    static int[] equalArrays(boolean shared) { int[] a = {1}; return Paired.sameE(a, shared ? a : a.clone()); }     // {7} twice, two arrays: fail
    static boolean oneRun(boolean shared) { int[] a = {1}; return shared && Paired.sameZ(a, a); }                    // no activation when copied: fail
    static boolean counter(boolean shared) { calls++; int[] a = {1}; Paired.sameC(a, shared ? a : a.clone()); return calls == 1; }  // fresh loaders: true twice, fail
    static boolean viaHelper(boolean shared) { int[] a = {1}; return PairedHelper.call(a, shared ? a : a.clone()); }  // through a helper: pass
    static byte[] bytes(boolean shared) { int[] a = {1}; int[] b = shared ? a : a.clone(); Paired.write2(a, b); return new byte[] {(byte) a[0], (byte) b[0]}; }  // {6,6} and {5,6}: pass
    static boolean caught(boolean shared) { int[] a = {1}; try { return Paired.same2(a, shared ? a : a.clone()); } catch (IllegalStateException e) { return true; } }  // true and false: pass
}
