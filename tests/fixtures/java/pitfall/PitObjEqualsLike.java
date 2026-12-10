// achates-fixture
// source: pitfall
// feature: PitObjEqualsLike
// compilers: javac, ecj
// milestone: M4
// covers: pitfall:identity-equality
// method: sameValue
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:identity-equality, rule:type-classes
// method: sameValueOrNull
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:identity-equality, rule:type-classes, rule:nonnull-params
// method: sameSeg
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:identity-equality, rule:type-classes, rule:callee-models
// method: sameObject
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PitObjEqualsLikeDriver#run
// covers: pitfall:identity-equality, rule:identity

package pitfall;

// In Java `a == b` on two objects compares identity, and `equals` is what compares values; a hand-written `equals`-like method
// compares the fields. The methods here take two values of a final class and compare them by hand. `sameValue` compares the
// fields; `sameValueOrNull` adds the test of the second argument against `null` that an `equals` has (a comparison with `null` is a
// `nullcmp`, fine: PLAN 7, docs/ownership.md section 6 `identity`); `sameSeg` compares two values of a class whose fields are
// values, through a call of the first method (a value class has final fields of scalars and value classes, section 3 rule 1).
// All three read fields of values and return a `boolean`, so they are accepted.
// `sameObject` is the near miss: `a == b` is `if_acmpne` on two references that are not `null`, which the lifter refuses with
// `IDENTITY` (docs/ir-spec.md L37), since the model has no identity. The evidence `shared-vs-copied`: the driver passes one
// object for both parameters (`true`, the answer is 1) and a deep copy for the second (`false`, the answer is 0). The usual
// fast path of an `equals`, `if (this == o) return true;`, is not a fixture of its own: the field comparison that follows gives
// the same answer for the same object and for a copy, so no witness can show that identity matters there (PLAN 9.4 needs one).
public final class PitObjEqualsLike {
    static boolean sameValue(Pt a, Pt b) { return a.x == b.x && a.y == b.y; }

    static boolean sameValueOrNull(Pt a, Pt b) {
        if (b == null) { return false; }
        return a.x == b.x && a.y == b.y;
    }

    static boolean sameSeg(Seg s, Seg t) { return sameValue(s.from, t.from) && sameValue(s.to, t.to); }

    static boolean sameObject(Pt a, Pt b) { return a == b; }
}

final class Pt {
    final int x;
    final int y;
    Pt(int x, int y) { this.x = x; this.y = y; }
    static Pt gen(int seed) { return new Pt(seed & 1, (seed >> 1) & 1); }
}

final class Seg {
    final Pt from;
    final Pt to;
    Seg(Pt from, Pt to) { this.from = from; this.to = to; }
    static Seg gen(int seed) { return new Seg(Pt.gen(seed), Pt.gen(seed >> 2)); }
}

final class PitObjEqualsLikeDriver {
    static int run(boolean shared) {
        Pt a = new Pt(1, 2);
        Pt b = shared ? a : new Pt(1, 2);
        return PitObjEqualsLike.sameObject(a, b) ? 1 : 0;
    }
}
