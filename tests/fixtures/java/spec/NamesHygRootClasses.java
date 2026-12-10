// achates-fixture
// source: jvm-spec
// feature: NamesHygRootClasses
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(I)I
// method: _hyg#f(II)I
// method: _root_#f(II)I
// method: _private#f(I)I

package spec;

// Classes called `_hyg` and `_root_` (`spec._hyg.f`, `spec._root_.f`). A class `_root_` would be a second root namespace for Lean
// and `_hyg` is the macro-scope marker, so each gets a `_` appended (`docs/naming.md`, "Names", rule 4). A class may start with
// `_` (rule 5 refuses only a method), so `_private` is quoted (rule 2). The two helpers divide, so their bodies name `Java.idiv`
// in a namespace that holds them. No branch, no call.
public final class NamesHygRootClasses {
    static int plain(int a) { return a + 1; }
}

final class _hyg {
    static int f(int a, int b) { return a / b; }
}

final class _root_ {
    static int f(int a, int b) { return a % b; }
}

final class _private {
    static int f(int a) { return a * 4; }
}
