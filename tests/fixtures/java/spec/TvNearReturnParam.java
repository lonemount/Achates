// achates-fixture
// source: jvm-spec
// feature: TvNearReturnParam
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: TvNearReturnParamDriver#run
// covers: rule:params-borrowed
// method: same
// method: Acc#add(I)Lspec/Acc;

package spec;

// Near-miss (M12-F1): a method that returns a parameter (`same`): the result and the
// argument are one object, ALIAS_RETURN (`TvNearAmbiguousPath` merges it with a fresh array). `Acc.add` returns `this`, the same code (docs/ownership.md section 6, OwnReturnThis).
public final class TvNearReturnParam {
    static int[] same(int[] a) { return a; }
}

final class Acc {
    int n;

    Acc add(int d) {
        n += d;
        return this;
    }
}

final class TvNearReturnParamDriver {
    static void run() {
        int[] a = new int[4];
        int[] r = TvNearReturnParam.same(a);
        a[0] = 7;
        if (r[0] != 7) { throw new IllegalStateException("not shared"); }
        Acc c = new Acc();
        Acc d = c.add(2);
        c.n = 5;
        if (d.n != 5) { throw new IllegalStateException("not shared"); }
    }
}
