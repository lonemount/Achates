// Review round 2 (finding F2's kind): a field whose name the emitter does not write into a Lean name (U+20AC, a
// currency sign, is a Java identifier character and neither ASCII nor a letter or digit), beside a loop with a join.
// `achates check` writes the manifest, as on main; `achates lean` refuses the document with exit 2 and the reason.
public class EurF {
    int €v;
    public static int run(int n, EurF c) {
        int x = 0;
        for (int i = 0; i < n; i++) {
            if ((i & 1) == 0) x += c.€v; else x -= 1;
            c.€v = x;
        }
        return x;
    }
    public static int get(EurF c) { return c.€v; }
}
