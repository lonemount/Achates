// achates-fixture
// source: ownership-rule
// feature: OwnStoreParamToField
// compilers: javac
// milestone: M1
// covers: rule:params-borrowed
// method: keep([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreDriver#run
// method: fill([II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership;

public final class OwnStore {
    int[] w = new int[4];
    void keep(int[] a) { this.w = a; }
    void fill(int[] a, int x) { a[0] = x; }
}

final class OwnStoreDriver {
    static void run() { OwnStore s = new OwnStore(); int[] a = new int[2]; s.keep(a); a[0] = 1; }
}
