// achates-fixture
// source: jvm-spec
// feature: ThrowAppExn
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// An application exception class whose constructors only call the superclass's constructor is a modeled exception class when
// its superclass chain, through such classes, reaches a predefined one (docs/ir-spec.md 2.6, L35): `AppExn` extends
// `RuntimeException`; `Leaf` extends `Base`, which extends `IllegalStateException`, so a chain of two analysed classes; `Plain`
// has only javac's own default constructor. The model throws the application's class by its name, and a superclass is not the class
// (docs/promise/same-behavior.md 2). `Base` has subclasses and `AppExn` has none, which does not matter: an exception is no object
// class, and it is no type of any method here.
public final class ThrowAppExn {
    static int one(int x) { throw new AppExn(); }
    static int withMessage(int x) { throw new AppExn("message"); }
    static int chain(int x) { throw new Leaf(); }
    static int base(int x) { throw new Base("base"); }
    static int plain(int x) { throw new Plain(); }
    static int conditional(int x) {
        if (x < 0) throw new AppExn("negative");
        if (x == 0) throw new Leaf("zero");
        return x;
    }
    static int viaHelper(int x) { return one(x) + 1; }
}

final class AppExn extends RuntimeException {
    AppExn() { super(); }
    AppExn(String message) { super(message); }
}

class Base extends IllegalStateException {
    Base() { super(); }
    Base(String message) { super(message); }
}

final class Leaf extends Base {
    Leaf() { super(); }
    Leaf(String message) { super(message); }
}

final class Plain extends RuntimeException {
}
