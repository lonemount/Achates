// achates-fixture
// source: ownership-rule
// feature: OwnArgsSelfReadOnly
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: dot
// method: twice
// method: sq

package ownership;

// `x.dot(x)` where `dot` only reads both: two arguments that overlap are fine when the callee writes nothing, because the callee's
// model on two copies is the callee on one object (docs/ownership.md section 5.1 rule 3, section 15: `callSumSame`).
public final class OwnArgsSelfReadOnly {
    int[] w;

    OwnArgsSelfReadOnly() { this.w = new int[4]; }

    int dot(OwnArgsSelfReadOnly o, int i) { return this.w[i] * o.w[i]; }

    int twice(int i) { return this.dot(this, i); }

    static int sq(OwnArgsSelfReadOnly x, int i) { return x.dot(x, i); }
}
