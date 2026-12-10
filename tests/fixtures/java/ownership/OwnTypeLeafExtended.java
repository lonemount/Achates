// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafExtended
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Ctr;
// evidence: none
// covers: rule:type-classes
// method: useCtr
// method: setCtr
// method: Ctr#<init>(I)V
// method: Ctr#next()I

package ownership;

// The class of `OwnTypeNonFinal` and `OwnDispatchLeaf` with a subclass in the same fixture, which no part names. Rule 4 of the
// class set (docs/ir-spec.md 2.6) gives the document a record for `Named` whenever `Ctr` is read, so a record names `Ctr` as
// its `super`: `Ctr` is no leaf class, and it is not final, so it is an open class (docs/ownership.md section 3, rule 3). Every
// method whose types name `Ctr` is `UNSUPPORTED_TYPE:Lownership/Ctr;`, the parameter, the `this` of an instance method and the
// object of a constructor alike. The methods call nothing, so no `UNKNOWN_EXTERNAL` comes with the code. The refusal does not
// depend on which methods the fixture selects: `Named` is on the class path of the run, and the class set reads every class
// there (docs/promise/assumptions.md section 1, "Analysed classes"). The subclass has a field of its own and another superclass
// than `Object`, so it is open too, and no part names it.
public final class OwnTypeLeafExtended {
    static int useCtr(Ctr c) { return c.n; }
    static void setCtr(Ctr c, int v) { c.n = v; }
}

class Ctr {
    int n;

    Ctr(int n) { this.n = n; }

    int next() {
        n = n + 1;
        return n;
    }
}

final class Named extends Ctr {
    final int tag;

    Named(int n, int tag) {
        super(n);
        this.tag = tag;
    }
}
