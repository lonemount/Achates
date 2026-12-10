// achates-fixture
// source: jvm-spec
// feature: NamesHygRootParams
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Parameters and locals called `_hyg` and `_root_`. Lean reads the last component `_hyg` as a name with macro scopes and
// `_root_` as the root namespace, so each gets a `_` appended (`_hyg_`, `_root__`) (`docs/naming.md`, "Names", rule 4). A local
// `_root_` would also hide `_root_.Java.idiv` as a field access, so the divisions are here. When `_hyg` and `_hyg_` are both
// variables of one method, the first is renamed past the second (`Variables`: "appended until it is free"). No branch, no call.
public final class NamesHygRootParams {
    static int hyg(int _hyg, int a) { return _hyg - 3 * a; }
    static int root(int _root_, int a) { return _root_ * 2 + a; }
    static int both(int _hyg, int _root_) { return _hyg - _root_; }
    static int hygPair(int _hyg, int _hyg_) { return _hyg * 5 + _hyg_; }
    static int rootPair(int _root_, int _root__) { return _root_ - _root__ * 2; }
    static int divRoot(int _root_, int d) { return _root_ / d; }
    static int remRoot(int a, int _root_) { return a % _root_; }
    static long divHyg(long _hyg, long d) { return _hyg / d; }
    static long locals(long a, long b) {
        long _hyg = a * 3L;
        long _root_ = b - _hyg;
        return _root_ ^ _hyg;
    }
}
