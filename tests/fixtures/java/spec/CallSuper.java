// achates-fixture
// source: jvm-spec
// feature: CallSuper
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none
// covers: rule:type-classes
// method: callSub
// method: Sub#m()I
// method: Sub#<init>(I)V
// method: Base#m()I
// method: Base#<init>(I)V

package spec;

// `invokespecial` of a superclass method, `super.m()` (JVMS 6.5 `invokespecial`; docs/ir-spec.md L34, step 1: the method is
// `Base.m`, `dispatch: exact`), and `super(x)` in a constructor. M4 has no inheritance: a class whose `super` is not
// `java.lang.Object` or `java.lang.Record` is an open class, and so is a class that a record extends (docs/ownership.md section 3,
// `type-classes`). So `Sub#m` (its `this` is a `Sub`), `Base#m` (its `this` is a `Base`, which `Sub` extends), both constructors and
// `callSub` (a parameter of type `Sub`) are refused by the checker with `UNSUPPORTED_TYPE`, each for the descriptors of the open
// classes that it names. The lifter lifts all of them: both are object classes. A method that is refused for its own types is not also
// refused for the callee that it calls (docs/ownership.md section 8, "Callees"), so each has this one code.
public final class CallSuper {
    static int callSub(Sub s) { return s.m(); }
}

class Base {
    int x;

    Base(int x) { this.x = x; }

    int m() { return x + 1; }
}

final class Sub extends Base {
    Sub(int x) { super(x); }

    int m() { return super.m() * 2; }
}
