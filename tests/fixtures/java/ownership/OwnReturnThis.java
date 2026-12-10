// achates-fixture
// source: ownership-rule
// feature: OwnReturnThis
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnThisDriver#run
// covers: rule:params-borrowed
// method: self
// method: add

package ownership;

// `return this` returns the receiver, a parameter itself: the result is the argument (docs/ownership.md section 6
// `params-borrowed`, section 11 example 10: `self`). `add` is the fluent form: it writes a field and returns `this`.
public final class OwnReturnThis {
    int x;

    OwnReturnThis self() { return this; }

    OwnReturnThis add(int v) {
        this.x = this.x + v;
        return this;
    }
}

final class OwnReturnThisDriver {
    static void run() {
        OwnReturnThis o = new OwnReturnThis();
        OwnReturnThis r = o.self();
        r.x = 4;
        if (o.x != 4) { throw new IllegalStateException("not shared"); }
        OwnReturnThis s = o.add(3);
        if (s != o || o.x != 7) { throw new IllegalStateException("not shared"); }
    }
}
