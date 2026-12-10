// achates-fixture
// source: ownership-rule
// feature: OwnTypeNonFinal
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:params-borrowed
// method: bump
// method: peek
// method: Meter#<init>(I)V
// method: Meter#add(I)V

package ownership;

// A mutable class that is not final and that no class of the fixture extends is a leaf class (docs/ownership.md section 3): its
// record has kind `class`, `super` `java.lang.Object`, and no record names it as a `super`. The checker treats it as it treats a
// final class, so `Meter` is an owned class (mutable scalar fields): a borrowed parameter that is written in place (`bump`), the
// `this` of its own instance method (`add`), and the object that its constructor builds (`<init>`). The methods list
// `closed_world` in their manifests, because each names a leaf class; the verdict is the same. The M4 plan had this entry as a
// reject, from before the leaf rule: the reject is `OwnTypeLeafExtended`, the same class with a subclass.
// The hook `gen` builds the class itself, as the promise says of a leaf class's inputs (docs/promise/assumptions.md section 5).
public final class OwnTypeNonFinal {
    static void bump(Meter m, int d) {
        m.count += d;
        m.total += d;
    }
    static long peek(Meter m) { return m.count + m.total; }
}

class Meter {
    int count;
    long total;

    Meter(int c) {
        this.count = c;
        this.total = 2L * c;
    }

    void add(int d) {
        count += d;
        total += d;
    }

    static Meter gen(int seed) { return new Meter(seed - 3); }
}
