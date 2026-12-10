// achates-fixture
// source: jvm-spec
// feature: NamesFourWordClasses
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(I)I
// method: unsafe#f(I)I
// method: Sorry#f(II)I
// method: axiom#f(I)I
// method: implemented_by#f(II)I
// method: UnsafeBox#f(I)I

package spec;

// Classes whose names hold the four words: `spec.unsafe.f` is `spec.un_safe.f`, `spec.Sorry.f` is `spec.So_rry.f`
// (`docs/naming.md`, "Names", rule 1, applied to each component of the class). The classes are package-private helpers of the
// file and have their own parts. No branch, no call.
public final class NamesFourWordClasses {
    static int plain(int a) { return a + 1; }
}

final class unsafe {
    static int f(int a) { return a * 2; }
}

final class Sorry {
    static int f(int a, int b) { return a / b; }
}

final class axiom {
    static int f(int a) { return a - 8; }
}

final class implemented_by {
    static int f(int a, int b) { return a % b; }
}

final class UnsafeBox {
    static int f(int a) { return a ^ 1; }
}
