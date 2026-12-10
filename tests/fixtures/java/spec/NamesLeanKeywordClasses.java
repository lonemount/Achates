// achates-fixture
// source: jvm-spec
// feature: NamesLeanKeywordClasses
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(I)I
// method: end#f(I)I
// method: fun#f(I)I
// method: def#f(II)I
// method: Type#f(J)J
// method: Prop#f(II)I
// method: namespace#f(I)I
// method: section#f(II)I

package spec;

// Classes that are words of Lean: the class `spec.end` with the method `f` is `spec.«end».f` (`docs/naming.md`, "Names", rule 2,
// applied to each component of the class). Java allows a package-private top-level class of any name in the file, so the
// package stays `spec`. Selected by their own parts, since the implicit entry reaches the primary class only.
public final class NamesLeanKeywordClasses {
    static int plain(int a) { return a + 1; }
}

final class end {
    static int f(int a) { return a * 3; }
}

final class fun {
    static int f(int a) { return a - 4; }
}

final class def {
    static int f(int a, int b) { return a / b; }
}

final class Type {
    static long f(long a) { return a ^ 0x0FL; }
}

final class Prop {
    static int f(int a, int b) { return a % b; }
}

final class namespace {
    static int f(int a) { return -a; }
}

final class section {
    static int f(int a, int b) { return a - b - 1; }
}
