/**
 * M4-T4b review, finding F2: the JVM's outcome lines (docs/value-format.md 1.2, 5 and 6) for the methods of java/k, each after its input line:
 * a constructor's built object is `ok`, its declared parameters the input, and `post` holds the written parameters (the manifest's `writes`:
 * `w` for all four, since each writes `w.n` directly or through the constructor it calls, docs/ownership.md section 8). Prints
 * `<id>\t<input>\t<output>` for review/M2-T3b's Emit `objects` command. Not product code.
 */
public final class CtorWritesJvm {
    static final String V = "{\"v\":\"achates-value/0.1\"";
    static String w(k.Wrap w) throws Exception { var f = k.Wrap.class.getDeclaredField("n"); f.setAccessible(true); return "{\"n\":" + f.getInt(w) + "}"; }
    static String x(Object o) throws Exception { var f = o.getClass().getDeclaredField("x"); f.setAccessible(true); return "{\"x\":" + f.getInt(o) + "}"; }
    static k.Wrap wrap(int n) throws Exception { k.Wrap w = new k.Wrap(); var f = k.Wrap.class.getDeclaredField("n"); f.setAccessible(true); f.setInt(w, n); return w; }
    static void line(String id, String args, String ok, String post) { System.out.println(id + "\t" + V + ",\"args\":" + args + "}\t" + V + ",\"ok\":" + ok + ",\"post\":[" + post + "]}"); }

    public static void main(String[] a) throws Exception {
        k.Wrap w = wrap(7); k.Pt p = new k.Pt(w, 3);
        line("k.Pt#<init>(Lk/Wrap;I)V", "[{\"n\":7},3]", x(p), w(w));
        w = wrap(7); int r = k.Pt.use(w, 3);
        line("k.Pt#use(Lk/Wrap;I)I", "[{\"n\":7},3]", Integer.toString(r), w(w));
        w = wrap(7); k.Q q = new k.Q(w, 3);
        line("k.Q#<init>(Lk/Wrap;I)V", "[{\"n\":7},3]", x(q), w(w));
        w = wrap(7); r = k.Q.q(w, 3);
        line("k.Q#q(Lk/Wrap;I)I", "[{\"n\":7},3]", Integer.toString(r), w(w));
    }
}
