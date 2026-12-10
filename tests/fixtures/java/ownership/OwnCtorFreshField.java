// achates-fixture
// source: ownership-rule
// feature: OwnCtorFreshField
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:field-nonnull
// method: <init>(I)V
// bound: n in -3..40
// method: <init>(II)V
// bound: n in -3..40
// method: <init>(IZ)V
// method: <init>(Lownership/Box;)V

package ownership;

// A constructor that allocates its own array: `this.w = new int[n]` is a fresh array moved into the field of the object that is
// being built, and the field is assigned before the return (docs/ownership.md section 4 "Definite assignment", section 11 example
// 14). `(IZ)V` is a `this(...)` call: the callee is accepted by the same rule, so every field is assigned afterwards. The last
// constructor copies a parameter's array into a fresh one, element by element, which shares nothing with the caller.
public final class OwnCtorFreshField {
    int x;
    int[] w;

    OwnCtorFreshField(int n) { this.w = new int[n]; }

    OwnCtorFreshField(int x, int n) {
        this.x = x;
        this.w = new int[n];
    }

    OwnCtorFreshField(int x, boolean f) { this(x, 1); }

    OwnCtorFreshField(Box b) {
        this.x = b.x;
        this.w = new int[b.w.length];
        for (int i = 0; i < b.w.length; i++) { this.w[i] = b.w[i]; }
    }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}
