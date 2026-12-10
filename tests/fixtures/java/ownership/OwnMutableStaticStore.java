// achates-fixture
// source: ownership-rule
// feature: OwnMutableStaticStore
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: OwnMutableStaticStoreDriver#run
// covers: rule:statics
// method: store
// method: storeBox

package ownership;

// `cache = a` stores a parameter into a static field: a `putstatic` outside `<clinit>`, `MUTABLE_STATIC` (docs/ir-spec.md L38). The
// method has no body in the IR, so the checker does not look at it and `ALIAS_STORE` is not reported beside the code (docs/ownership.md
// section 6 `statics`: "a method that has a `putstatic` has no body for it"). The witness stores a different array, and a
// different object, than the static held.
public final class OwnMutableStaticStore {
    static int[] cache = new int[2];
    static Box saved = new Box();

    static void store(int[] a) { cache = a; }

    static void storeBox(Box b) { saved = b; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class OwnMutableStaticStoreDriver {
    static void run() {
        OwnMutableStaticStore.store(new int[] { 1, 2, 3 });
        Box b = new Box();
        b.x = 9;
        OwnMutableStaticStore.storeBox(b);
    }
}
