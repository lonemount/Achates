// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafValue
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: next
// method: same
// method: mix
// method: put
// method: Tag#<init>(IJ)V
// method: Tag#weight()J
// method: Tag#shifted(I)Lownership/Tag;

package ownership;

// A class that is not final, that nothing extends and whose fields are all `final` and scalar is a leaf class that is a value
// class (docs/ownership.md section 3, rule 1): an object of it is a Lean value, in no footprint, and sharing it is harmless
// (docs/promise/same-behavior.md 3.1, item 4). `Tag` is a parameter (`next`, `same`, `mix`), a result (`next` builds one, `same`
// hands the parameter back as a value), the `this` of its instance methods and the object of its constructor. `put` stores one
// value into two different holders, which a value allows and an owned object does not (`ALIAS_STORE`). The holder `Slot` is final.
public final class OwnTypeLeafValue {
    static Tag next(Tag t) { return new Tag(t.kind + 1, t.id * 2L); }
    static Tag same(Tag t) { return t; }
    static long mix(Tag a, Tag b) { return a.kind * b.id + b.kind - a.id; }
    static void put(Slot w, Slot v, Tag p) {
        w.tag = p;
        v.tag = p;
    }
}

class Tag {
    final int kind;
    final long id;

    Tag(int kind, long id) {
        this.kind = kind;
        this.id = id;
    }

    long weight() { return kind + id; }
    Tag shifted(int d) { return new Tag(kind + d, id); }

    static Tag gen(int seed) { return new Tag(seed - 3, seed * 5L); }
}

final class Slot {
    Tag tag;
    int n;

    Slot(Tag tag, int n) {
        this.tag = tag;
        this.n = n;
    }

    static Slot gen(int seed) { return new Slot(Tag.gen(seed), seed); }
}
