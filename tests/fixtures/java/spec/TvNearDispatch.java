// achates-fixture
// source: jvm-spec
// feature: TvNearDispatch
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: corner:tv-near-miss, rule:dispatch
// method: viaOne
// method: viaTwo

package spec;

// Near-miss (M12-F1): a call whose target the analysed classes do not close. `viaOne` calls through a base class that one analysed
// subclass overrides, `viaTwo` through one that two override: the selections give two (three) methods, UNRESOLVED_DISPATCH
// (docs/ownership.md section 3.9). The semantics' `cha` dispatch is for a call with one target, and these have none.
public final class TvNearDispatch {
    static int viaOne(One o) { return o.f(); }
    static int viaTwo(Base b) { return b.f(); }
}

class One {
    int f() { return 1; }
}

final class OneSub extends One {
    int f() { return 2; }
}

abstract class Base {
    abstract int f();
}

final class Left extends Base {
    int f() { return 10; }
}

final class Right extends Base {
    int f() { return 20; }
}
