// achates-fixture
// source: ownership-rule
// feature: OwnStoreParamIntoNested
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreParamIntoNestedDriver#run
// covers: rule:params-borrowed

package ownership;

// `m[0] = a` puts the argument of `a` into a slot of `m`: afterwards `m[0]` and `a` are one object. A write through `a` shows
// through `m[0]` on the JVM and not in the value model (docs/ownership.md section 6, section 11 example 2).
public final class OwnStoreParamIntoNested {
    static void storeParam(int[][] m, int[] a) { m[0] = a; }
}

final class OwnStoreParamIntoNestedDriver {
    static void run() {
        int[][] m = new int[2][3];
        int[] a = new int[3];
        OwnStoreParamIntoNested.storeParam(m, a);
        a[0] = 7;
        if (m[0][0] != 7) { throw new IllegalStateException("not shared"); }
    }
}
