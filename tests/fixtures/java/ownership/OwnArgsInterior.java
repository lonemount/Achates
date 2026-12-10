// achates-fixture
// source: ownership-rule
// feature: OwnArgsInterior
// compilers: javac, ecj
// milestone: M4
// covers: rule:call-sites
// method: writeX
// verdict: ACCEPT
// evidence: diff+monitor
// method: writeBoth
// verdict: ACCEPT
// evidence: diff+monitor
// method: interiorOk
// verdict: ACCEPT
// evidence: diff+monitor
// method: both
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsInteriorDriver#run
// method: interiorBoth
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsInteriorDriver#run

package ownership;

// `fill(this, this.w)`: an object and a part of it in one call. The paths `(P(0))` and `(P(0), .w)` overlap. When the callee writes
// the field `x` of the first and only reads the array `a` (`writeX`), the places are different and the call is accepted
// (`interiorOk`: docs/ownership.md section 11 example 15, `interiorWriteX`). When it writes both (`writeBoth`) the write-back of
// the whole object could put a stale array over the written one, and rule 3b refuses the call (`both`, `interiorBoth`).
public final class OwnArgsInterior {
    int x;
    int[] w;

    OwnArgsInterior() { this.w = new int[4]; }

    static void writeX(OwnArgsInterior b, int[] a) {
        b.x = 1;
        int v = a[0];
    }

    static void writeBoth(OwnArgsInterior b, int[] a) {
        b.x = 1;
        a[0] = 2;
    }

    static void interiorOk(OwnArgsInterior b) { writeX(b, b.w); }

    void both() { writeBoth(this, this.w); }

    static void interiorBoth(OwnArgsInterior b) { writeBoth(b, b.w); }
}

final class OwnArgsInteriorDriver {
    static void run() {
        OwnArgsInterior o = new OwnArgsInterior();
        o.both();
        if (o.x != 1 || o.w[0] != 2) { throw new IllegalStateException("both"); }
        OwnArgsInterior p = new OwnArgsInterior();
        OwnArgsInterior.interiorBoth(p);
        if (p.x != 1 || p.w[0] != 2) { throw new IllegalStateException("interiorBoth"); }
    }
}
