// achates-fixture
// source: ownership-rule
// feature: OwnDispatchCha
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none
// covers: rule:dispatch, rule:type-classes
// method: run
// method: viaParam
// method: Base#get()I

package ownership;

// A class that is not final, with one subclass that does not override `get`: class-hierarchy analysis finds one target for
// `invokevirtual Base.get` (the selections of `Base` and `Sub` both give `Base.get`, docs/ir-spec.md L34, step 2), so the lifter
// writes `dispatch: cha` and no `UNRESOLVED_DISPATCH`. The checker still refuses the methods, since the classes are no type of
// the model: `Base` is not final, and `Sub` has another superclass than `Object` (docs/ownership.md section 3, rule 3 of the type
// classes: an open class). A parameter, a local and the `this` of `get` have those types, so each of the three methods is
// `UNSUPPORTED_TYPE`. The one accepted `cha` call is a call through an interface that one final class implements
// (`OwnDispatchInterfaceOne`). A call that is refused for its own types reports no `UNKNOWN_EXTERNAL` beside them.
public final class OwnDispatchCha {
    static int run(int x) {
        Base b = new Sub(x);
        return b.get();
    }
    static int viaParam(Base b) { return b.get() + 1; }
}

class Base {
    int v;
    Base(int v) { this.v = v; }
    int get() { return v; }
}

final class Sub extends Base {
    Sub(int v) { super(v); }
}
