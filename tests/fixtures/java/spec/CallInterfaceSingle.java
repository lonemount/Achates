// achates-fixture
// source: jvm-spec
// feature: CallInterfaceSingle
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: sizeOf
// method: sumSizes
// method: viaNew
// method: bumpIt
// method: Impl#<init>(I)V
// method: Impl#size()I
// method: Impl#bump(I)V
// method: ignoreIface
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Sized;
// evidence: none
// covers: rule:type-classes

package spec;

// `invokeinterface` (JVMS 6.5) of an interface that exactly one analysed class implements: the selection over the classes that
// implement `Sized`, directly or not, gives `Impl`'s method, so the call is `dispatch: cha` and the manifest lists `closed_world`
// (docs/ir-spec.md L34, step 2; docs/ownership.md section 6, `dispatch`). The receiver is held in a local of the interface's type,
// but the analysis of the lifter keeps the class that the value was made with (L31, "No subtyping"), so the call's receiver is an
// `Impl`, a final class. `sumSizes` makes two such calls, `viaNew` builds the object itself, `bumpIt` calls a writer. The
// interface is no type of the model (an interface is an open class, section 3): `ignoreIface` takes one as a parameter and is
// refused by the checker for it, which is the line between a call through an interface and an interface as a type.
public final class CallInterfaceSingle {
    static int sizeOf(Impl b) {
        Sized s = b;
        return s.size();
    }
    static int sumSizes(Impl a, Impl b) {
        Sized x = a;
        Sized y = b;
        return x.size() + y.size();
    }
    static int viaNew(int n) {
        Sized s = new Impl(n);
        return s.size();
    }
    static int bumpIt(Impl b, int d) {
        Sized s = b;
        s.bump(d);
        return b.size();
    }
    static int ignoreIface(Sized s, int x) { return x + 1; }
}

interface Sized {
    int size();

    void bump(int d);
}

final class Impl implements Sized {
    int n;

    Impl(int n) { this.n = n; }

    public int size() { return n; }

    public void bump(int d) { n += d; }

    static Impl gen(int seed) { return new Impl(seed * 2 - 1); }
}
