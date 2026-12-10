// C2-T1w review probe (F2), not a fixture of the suite: two fields of one class whose Lean spellings are one
// (`sorry` is written `so_rry`: docs/naming.md, the four words), beside a loop whose block is far within the bound.
// On main `achates check` writes the manifest (run and get ACCEPTED) and `achates lean` refuses the document with
// exit 2 and the naming reason. run.sh asks the same of the branch.
public final class Fld {
    final int sorry;
    final int so_rry;

    Fld(int a, int b) {
        this.sorry = a;
        this.so_rry = b;
    }

    public static int run(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if ((i & 1) == 0) s += i;
            s ^= 3;
        }
        return s;
    }

    public static int get(Fld f) {
        return f.sorry + f.so_rry;
    }
}
