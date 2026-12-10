// achates-fixture
// source: ownership-rule
// feature: OwnArgsSelf
// compilers: javac, ecj
// milestone: M4
// covers: rule:call-sites
// method: add
// verdict: ACCEPT
// evidence: diff+monitor
// method: twice
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSelfDriver#run
// method: doubleIt
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSelfDriver#run

package ownership;

// `x.add(x)` where `add` writes `this` and reads its argument: the receiver and the argument are one object, so the place that the
// callee writes through the first parameter (`this.w[*]`) is a place that it reaches through the second (`o.w[*]`): rule 3a of
// docs/ownership.md section 5.1 (section 6 `call-sites`; section 15: `callCopySame`). `add` by itself is accepted: two parameters
// are disjoint by assumption. `twice` passes `this` as the argument, `doubleIt` passes a parameter twice.
public final class OwnArgsSelf {
    int[] w;

    OwnArgsSelf() { this.w = new int[4]; }

    void add(OwnArgsSelf o, int i) { this.w[i] = this.w[i] + o.w[i]; }

    void twice(int i) { this.add(this, i); }

    static void doubleIt(OwnArgsSelf x, int i) { x.add(x, i); }
}

final class OwnArgsSelfDriver {
    static void run() {
        OwnArgsSelf x = new OwnArgsSelf();
        x.w[0] = 3;
        x.twice(0);
        if (x.w[0] != 6) { throw new IllegalStateException("twice"); }
        OwnArgsSelf.doubleIt(x, 0);
        if (x.w[0] != 12) { throw new IllegalStateException("doubleIt"); }
    }
}
