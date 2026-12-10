// achates-fixture
// source: jvm-spec
// feature: TvNearKeepPart
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: TvNearKeepPartDriver#run
// covers: rule:params-borrowed
// method: keep
// method: keepRow

package spec;

// Near-miss (M12-F1): a field that holds a part of a parameter. `keep` stores the parameter array into a field of an object (the caller and
// the object now hold one array), `keepRow` stores a row of a two-dimensional parameter (a part of it). Both are ALIAS_STORE.
public final class TvNearKeepPart {
    static void keep(Slot s, int[] a) { s.w = a; }
    static void keepRow(Slot s, int[][] g) { s.w = g[0]; }
}

final class Slot {
    int[] w = new int[4];
}

final class TvNearKeepPartDriver {
    static void run() {
        Slot s = new Slot();
        int[] a = new int[4];
        TvNearKeepPart.keep(s, a);
        a[0] = 7;
        if (s.w[0] != 7) { throw new IllegalStateException("not shared"); }
        int[][] g = new int[2][4];
        TvNearKeepPart.keepRow(s, g);
        g[0][1] = 3;
        if (s.w[1] != 3) { throw new IllegalStateException("not shared"); }
    }
}
