// achates-fixture
// source: jvm-spec
// feature: NamesDollar
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plus$one(I)I
// method: a$b$c(II)I
// method: $start(I)I
// method: end$(J)J
// method: params(II)I
// method: NamesDollar$Inner#f(I)I
// method: NamesDollar$Inner$Deeper#f(II)I
// method: Box$1#f(I)I

package spec;

// `$` in names. A component with a `$` is quoted (`docs/naming.md`, "Names", rule 2: `p.Outer$In#f(I)I` is `p.«Outer$In».f`).
// A nested class is `spec.NamesDollar$Inner` in the class file, and `Deeper` inside it is `NamesDollar$Inner$Deeper`. `Box$1`
// is a plain top-level class whose name looks like an anonymous class. Method and parameter names hold `$` too. No branch, no call.
public final class NamesDollar {
    static int plus$one(int a) { return a + 1; }
    static int a$b$c(int a, int b) { return a - b; }
    static int $start(int a) { return a * 3; }
    static long end$(long a) { return a ^ 0x0FFL; }
    static int params(int x$1, int $y) { return x$1 - 2 * $y; }

    static final class Inner {
        static int f(int a) { return a << 2; }

        static final class Deeper {
            static int f(int a, int b) { return a % b; }
        }
    }
}

final class Box$1 {
    static int f(int a) { return a >> 1; }
}
