// achates-fixture
// source: pitfall
// feature: PitAbsMin
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:abs-min@int, corner:abs-min@long

package pitfall;

// Corner (the JDK's `Math.abs(int)` and `Math.abs(long)`, models of docs/naming.md "JDK models"): the absolute value of `MIN` is
// `MIN`, because the negation wraps (`abs(MIN) = MIN` at both widths). So `Math.abs(x) < 0` holds for `x == MIN`, and a Rust `abs`
// panics (debug) or differs (`unsigned_abs`) there. The differential's edge values reach `MIN` and `MAX`; `absOfMin` and
// `absOfMinLong` pass the constant, which javac and ECJ do not fold into the call.
public final class PitAbsMin {
    static int abs(int x) { return Math.abs(x); }

    static long absLong(long x) { return Math.abs(x); }

    static boolean absNegative(int x) { return Math.abs(x) < 0; }

    static boolean absNegativeLong(long x) { return Math.abs(x) < 0L; }

    static int absOfMin() { return Math.abs(Integer.MIN_VALUE); }

    static long absOfMinLong() { return Math.abs(Long.MIN_VALUE); }
}
