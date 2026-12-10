// achates-fixture
// source: ownership-rule
// feature: OwnReturnParam
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnParamDriver#run
// covers: rule:params-borrowed

package ownership;

// `return a` returns the argument itself: the result shares with an argument (docs/promise/same-behavior.md 3.1 item 4(b)),
// and the model, which returns a value, cannot show that (docs/ownership.md section 11 example 2: `retParam`).
public final class OwnReturnParam {
    static int[] retParam(int[] a) { return a; }
}

final class OwnReturnParamDriver {
    static void run() {
        int[] a = new int[3];
        int[] r = OwnReturnParam.retParam(a);
        r[0] = 4;
        if (a[0] != 4) { throw new IllegalStateException("not shared"); }
    }
}
