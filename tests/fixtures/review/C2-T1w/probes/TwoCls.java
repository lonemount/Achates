// C2-T1w review probe (F2), not a fixture of the suite: a method over two classes whose Lean spellings are one
// (sorry.Cls and so_rry.Cls), beside a loop whose block is far within the bound. On main `achates check` writes the
// manifest and `achates lean` refuses the document with exit 2 and the naming reason.
public final class TwoCls {
    public static int both(sorry.Cls a, so_rry.Cls b) {
        return a.v + b.v;
    }

    public static int run(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if ((i & 1) == 0) s += i;
            s ^= 3;
        }
        return s;
    }
}
