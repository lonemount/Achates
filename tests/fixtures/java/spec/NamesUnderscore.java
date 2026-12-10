// achates-fixture
// source: jvm-spec
// feature: NamesUnderscore
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: trailing(I)I
// method: trailing_(II)I
// method: a__b(I)I
// method: params(III)I
// method: locals(JJ)J
// method: _C#f(I)I
// method: __#f(II)I
// method: _1#f(I)I

package spec;

// Underscores in names. A component that starts with `_` is quoted (`docs/naming.md`, "Names", rule 2): a parameter or local
// `_a`, `__`, `_1`, and a class `_C`, `__`, `_1` (a class or a package may start with `_`, a parameter or local may). A method
// whose name starts with `_` is refused as a whole by the emitter (rule 5) and is not written here. Names that end in or hold
// `_` are plain identifiers: `trailing_`, `a__b`. No branch, no call.
public final class NamesUnderscore {
    static int trailing(int a) { return a + 1; }
    static int trailing_(int a, int b) { return a - b; }
    static int a__b(int a) { return a * 6; }
    static int params(int _a, int __, int _1) { return _a - 2 * __ + 3 * _1; }
    static long locals(long a, long b) {
        long _x = a * 3L;
        long __y = b - _x;
        return __y ^ _x;
    }
}

final class _C {
    static int f(int a) { return a ^ 0x33; }
}

final class __ {
    static int f(int a, int b) { return a / b; }
}

final class _1 {
    static int f(int a) { return -a; }
}
