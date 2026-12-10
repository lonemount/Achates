// achates-fixture
// source: jvm-spec
// feature: TvNearArgsSame
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: TvNearArgsSameDriver#run
// covers: rule:call-sites
// method: callSame

package spec;

// Near-miss (M12-F1): one array passed for two parameters of a callee that writes one and reads the other (check 5 of docs/promise, at a call).
// `both` itself is accepted under `disjoint`; the caller breaks the rule by passing `a` twice, ALIAS_ARGS (docs/ownership.md section 6).
public final class TvNearArgsSame {
    static int both(int[] a, int[] b) {
        a[0] = 1;
        return b[0];
    }
    static int callSame(int[] a) { return both(a, a); }
}

final class TvNearArgsSameDriver {
    static void run() {
        int[] a = new int[4];
        TvNearArgsSame.callSame(a);
    }
}
